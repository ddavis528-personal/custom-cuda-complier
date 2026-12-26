# pathtrace-prod-pred-mw: test/pathtrace/kernel-prod.cu with -DPT_PRED, compiled; ccv-as source, reassembled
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
        ST_PRED_LOCAL    1, 28   # 0x0052
        ST_LOCAL         R2, 228   # 0x0056
        ST_LOCAL         R4, 192   # 0x005a
        ST_LOCAL         R3, 212   # 0x005e
        BRA_PRED         1, L391e   # 0x0062
        SRAI_P           R0, 3, R3, 31   # 0x0066
        SHRI_P           R0, 3, R0, 30   # 0x006a
        ADD_P            R0, 3, R3, R0, R0   # 0x006e
        SHFL_IDX         R0, 7, R0, 0   # 0x0072
        SRAI_P           R1, 3, R4, 31   # 0x0076
        SHRI_P           R1, 3, R1, 29   # 0x007a
        ADD_P            R1, 3, R4, R1, R0   # 0x007e
        SHFL_IDX         R1, 7, R1, 0   # 0x0082
        C_SRAI           R1, 3   # 0x0086
        C_SRAI           R0, 2   # 0x0088
        ST_LOCAL         R1, 184   # 0x008a
        C_MUL_LO         R0, R1   # 0x008e
        SRAI             R7, R2, 5   # 0x0090
        ST_LOCAL         R0, 188   # 0x0094
        SETP_LE_NP       P1, R0, R0, R7   # 0x0098
        BRA_PRED         1, L391e   # 0x009c
        LD_LOCAL         R0, 200   # 0x00a0
        SRAI             R0, R0, 5   # 0x00a4
        ST_LOCAL         R0, 196   # 0x00a8
        LD_LOCAL         R0, 212   # 0x00ac
        CVT_F32_S32      R0, R0, R0, R0   # 0x00b0
        ST_LOCAL         R0, 168   # 0x00b4
        CVT_F32_S32      R0, R4, R0, R0   # 0x00b8
        ST_LOCAL         R0, 172   # 0x00bc
        LD_LOCAL         R0, 228   # 0x00c0
        ANDI             R1, R0, 7   # 0x00c4
        ST_LOCAL         R1, 204   # 0x00c8
        SHRI             R0, R0, 3   # 0x00cc
        C_ANDI           R0, 3   # 0x00d0
        ST_LOCAL         R0, 208   # 0x00d2
        MOVI48           R13, 1266679808   # 0x00d6
        MOVI48           R12, 2147483647   # 0x00dc
        MOVI48           R6, 8388608   # 0x00e2
        MOVI             R8, 1   # 0x00e8
        MOVI             R0, 0   # 0x00ec
        ST_LOCAL         R0, 88   # 0x00f0
L00f4:  LD_LOCAL         R5, 184   # 0x00f4
        SRAI             R0, R5, 31   # 0x00f8
        XOR              R1, R5, R0, R0   # 0x00fc
        SUB              R0, R1, R0, R0   # 0x0100
        SRAI             R1, R7, 31   # 0x0104
        XOR              R2, R7, R1, R0   # 0x0108
        C_SUB            R2, R1   # 0x010c
        RCP_U32          R1, R0, R0, R0   # 0x010e
        MUL_LO           R3, R1, R0, R0   # 0x0112
        C_NEG            R3, R3   # 0x0116
        MUL_HI_U         R3, R1, R3, R0   # 0x0118
        C_ADD            R1, R3   # 0x011c
        MUL_HI_U         R1, R2, R1, R0   # 0x011e
        MUL_LO           R3, R1, R0, R0   # 0x0122
        C_SUB            R2, R3   # 0x0126
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x0128
        ADDI             R3, R1, 1   # 0x012c
        MOV_P            R1, 1, R3, R0, R0   # 0x0130
        SUB              R3, R2, R0, R0   # 0x0134
        MOV_P            R2, 1, R3, R0, R0   # 0x0138
        SETP_LE_U_NP     P1, R0, R0, R2   # 0x013c
        ADDI             R0, R1, 1   # 0x0140
        MOV_P            R1, 1, R0, R0, R0   # 0x0144
        XOR              R0, R7, R5, R0   # 0x0148
        SETP_LT_NPI      P1, R0, R0, 0   # 0x014c
        C_NEG            R0, R1   # 0x0150
        MOV_P            R1, 1, R0, R0, R0   # 0x0152
        LD_LOCAL         R2, 168   # 0x0156
        FABS_F0          R0, R2, R0, R0   # 0x015a
        C_FMUL           R0, R13   # 0x015e
        AND              R3, R2, R12, R0   # 0x0160
        ST_LOCAL         R3, 12   # 0x0164
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x0168
        ST_PRED_LOCAL    1, 244   # 0x016c
        SEL              R2, 0, R0, R3, R0   # 0x0170
        ST_LOCAL         R2, 40   # 0x0174
        MOVI48           R0, 8388607   # 0x0178
        C_AND            R0, R2   # 0x017e
        MOVI48           R3, 1065353216   # 0x0180
        OR               R14, R0, R3, R0   # 0x0186
        RCP_F32          R0, R14, R0, R0   # 0x018a
        FNEG_F0          R6, R14, R0, R0   # 0x018e
        FFMA_F0          R2, R6, R0, R3   # 0x0192
        FFMA_ACC_F0      R0, R0, R2   # 0x0196
        FFMA_F0          R2, R6, R0, R3   # 0x0198
        MOVI48           R11, 1065353216   # 0x019c
        FFMA_ACC_F0      R0, R0, R2   # 0x01a2
        SHLI             R2, R1, 2   # 0x01a4
        LD_LOCAL         R3, 208   # 0x01a8
        C_OR             R2, R3   # 0x01ac
        C_MUL_LO         R1, R5   # 0x01ae
        ST_LOCAL         R7, 176   # 0x01b0
        SUB              R1, R7, R1, R0   # 0x01b4
        C_SHLI           R1, 3   # 0x01b8
        LD_LOCAL         R3, 204   # 0x01ba
        C_OR             R3, R1   # 0x01be
        MADLO            R4, R2, R4, R3   # 0x01c0
        MOVI             R1, 9781   # 0x01c4
        ST_LOCAL         R4, 180   # 0x01c8
        C_MUL_LO         R1, R4   # 0x01cc
        C_ADDI           R1, 1   # 0x01ce
        SHRI             R4, R1, 16   # 0x01d0
        C_XOR            R1, R4   # 0x01d4
        XORI             R1, R1, 61   # 0x01d6
        MULI             R1, R1, 9   # 0x01da
        SHRI             R4, R1, 4   # 0x01de
        C_XOR            R1, R4   # 0x01e2
        MOVI48           R4, 668265261   # 0x01e4
        C_MUL_LO         R1, R4   # 0x01ea
        SHRI             R4, R1, 15   # 0x01ec
        C_XOR            R1, R4   # 0x01f0
        SETP_LT_U_NP     P1, R0, R8, R1   # 0x01f2
        SEL              R1, 1, R1, R8, R0   # 0x01f6
        SHLI             R4, R1, 13   # 0x01fa
        C_XOR            R1, R4   # 0x01fe
        SHRI             R4, R1, 17   # 0x0200
        C_XOR            R1, R4   # 0x0204
        SHLI             R4, R1, 5   # 0x0206
        XOR              R9, R4, R1, R0   # 0x020a
        SHLI             R1, R9, 13   # 0x020e
        C_XOR            R1, R9   # 0x0212
        SHRI             R4, R1, 17   # 0x0214
        C_XOR            R1, R4   # 0x0218
        SHLI             R4, R1, 5   # 0x021a
        C_XOR            R4, R1   # 0x021e
        CVT_F32_S32      R1, R2, R0, R0   # 0x0220
        ST_LOCAL         R4, 164   # 0x0224
        SHRI             R2, R4, 8   # 0x0228
        CVT_F32_U32      R2, R2, R0, R0   # 0x022c
        MOVI48           R10, 864026624   # 0x0230
        C_FMUL           R2, R10   # 0x0236
        C_FADD           R2, R1   # 0x0238
        ST_LOCAL         R2, 24   # 0x023a
        FABS_F0          R1, R2, R0, R0   # 0x023e
        C_FMUL           R1, R13   # 0x0242
        AND              R4, R2, R12, R0   # 0x0244
        ST_LOCAL         R4, 20   # 0x0248
        MOVI48           R8, 8388608   # 0x024c
        SETP_LT_U_NP     P1, R0, R4, R8   # 0x0252
        ST_PRED_LOCAL    2, 236   # 0x0256
        SEL              R1, 1, R1, R4, R0   # 0x025a
        ST_LOCAL         R1, 52   # 0x025e
        MOVI48           R4, 8388607   # 0x0262
        C_AND            R1, R4   # 0x0268
        MOVI48           R7, 2147483647   # 0x026a
        OR               R12, R1, R11, R0   # 0x0270
        FMUL             R1, R12, R0, R0   # 0x0274
        FFMA_F0          R2, R6, R1, R12   # 0x0278
        FFMA_F0          R5, R2, R0, R1   # 0x027c
        LD_LOCAL         R1, 172   # 0x0280
        FABS_F0          R0, R1, R0, R0   # 0x0284
        C_FMUL           R0, R13   # 0x0288
        C_AND            R1, R7   # 0x028a
        ST_LOCAL         R1, 16   # 0x028c
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x0290
        ST_PRED_LOCAL    2, 228   # 0x0294
        SEL              R0, 1, R0, R1, R0   # 0x0298
        ST_LOCAL         R0, 44   # 0x029c
        C_AND            R0, R4   # 0x02a0
        MOVI48           R1, 1065353216   # 0x02a2
        OR               R2, R0, R1, R0   # 0x02a8
        RCP_F32          R0, R2, R0, R0   # 0x02ac
        FNEG_F0          R8, R2, R0, R0   # 0x02b0
        FFMA_F0          R4, R8, R0, R1   # 0x02b4
        FFMA_ACC_F0      R0, R0, R4   # 0x02b8
        FFMA_F0          R4, R8, R0, R1   # 0x02ba
        FFMA_ACC_F0      R0, R0, R4   # 0x02be
        C_SHRI           R9, 8   # 0x02c0
        CVT_F32_U32      R4, R9, R0, R0   # 0x02c2
        C_FMUL           R4, R10   # 0x02c6
        CVT_F32_S32      R1, R3, R0, R0   # 0x02c8
        C_FADD           R1, R4   # 0x02cc
        ST_LOCAL         R1, 36   # 0x02ce
        FABS_F0          R3, R1, R0, R0   # 0x02d2
        C_FMUL           R3, R13   # 0x02d6
        C_AND            R1, R7   # 0x02d8
        ST_LOCAL         R1, 32   # 0x02da
        MOVI48           R4, 8388608   # 0x02de
        SETP_LT_U_NP     P1, R0, R1, R4   # 0x02e4
        ST_PRED_LOCAL    2, 232   # 0x02e8
        SEL              R1, 1, R3, R1, R0   # 0x02ec
        ST_LOCAL         R1, 48   # 0x02f0
        MOVI48           R3, 8388607   # 0x02f4
        C_AND            R3, R1   # 0x02fa
        MOVI             R7, 0   # 0x02fc
        OR               R10, R3, R11, R0   # 0x0300
        FMUL             R3, R10, R0, R0   # 0x0304
        FFMA_F0          R4, R8, R3, R10   # 0x0308
        FFMA_F0          R0, R4, R0, R3   # 0x030c
        ADDI             R3, R5, -1   # 0x0310
        FSUB             R1, R5, R3, R0   # 0x0314
        MOVI48           R9, 1056964608   # 0x0318
        C_FMUL           R1, R9   # 0x031e
        FFMA_F0          R4, R6, R5, R12   # 0x0320
        FFMA_F0          R1, R14, R1, R4   # 0x0324
        ANDI             R14, R5, 1   # 0x0328
        SETP_NE_NPI      P0, R0, R14, 0   # 0x032c
        SEL              R14, 0, R3, R5, R0   # 0x0330
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0334
        SEL              R13, 1, R14, R5, R0   # 0x0338
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x033c
        MOV_P            R13, 1, R3, R0, R0   # 0x0340
        ADDI             R1, R0, -1   # 0x0344
        FSUB             R14, R0, R1, R0   # 0x0348
        C_FMUL           R14, R9   # 0x034c
        FFMA_F0          R3, R8, R0, R10   # 0x034e
        FFMA_F0          R2, R2, R14, R3   # 0x0352
        ANDI             R14, R0, 1   # 0x0356
        SETP_NE_NPI      P1, R0, R14, 0   # 0x035a
        SEL              R14, 1, R1, R0, R0   # 0x035e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0362
        SEL              R11, 2, R14, R0, R0   # 0x0366
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x036a
        MOV_P            R11, 2, R1, R0, R0   # 0x036e
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x0372
        SEL              R2, 2, R13, R5, R0   # 0x0376
        ADDI             R1, R5, 1   # 0x037a
        FSUB             R5, R1, R5, R0   # 0x037e
        SEL              R13, 0, R1, R2, R0   # 0x0382
        C_FMUL           R5, R9   # 0x0386
        FFMA_F0          R5, R6, R5, R4   # 0x0388
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x038c
        SEL              R13, 2, R13, R2, R0   # 0x0390
        SETP_LT_F_NP     P2, R0, R7, R5   # 0x0394
        MOV_P            R13, 2, R1, R0, R0   # 0x0398
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x039c
        SEL              R14, 2, R11, R0, R0   # 0x03a0
        ADDI             R1, R0, 1   # 0x03a4
        FSUB             R0, R1, R0, R0   # 0x03a8
        SEL              R5, 1, R1, R14, R0   # 0x03ac
        C_FMUL           R0, R9   # 0x03b0
        FFMA_F0          R0, R8, R0, R3   # 0x03b2
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x03b6
        SEL              R5, 1, R5, R14, R0   # 0x03ba
        SETP_LT_F_NP     P1, R0, R7, R0   # 0x03be
        MOV_P            R5, 1, R1, R0, R0   # 0x03c2
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x03c6
        MOV_P            R2, 1, R13, R0, R0   # 0x03ca
        MOVI48           R13, 1266679808   # 0x03ce
        SETP_LT_F_NP     P1, R0, R7, R3   # 0x03d4
        MOV_P            R14, 1, R5, R0, R0   # 0x03d8
        LD_LOCAL         R0, 40   # 0x03dc
        SHRI             R0, R0, 23   # 0x03e0
        MOVI             R9, 24   # 0x03e4
        LD_PRED_LOCAL    1, 244   # 0x03e8
        SEL              R1, 0, R9, R7, R0   # 0x03ec
        SUB              R0, R1, R0, R0   # 0x03f0
        LD_LOCAL         R1, 52   # 0x03f4
        SHRI             R1, R1, 23   # 0x03f8
        LD_PRED_LOCAL    1, 240   # 0x03fc
        SEL              R3, 0, R9, R7, R0   # 0x0400
        C_SUB            R1, R3   # 0x0404
        C_ADD            R0, R1   # 0x0406
        SHRI             R1, R2, 23   # 0x0408
        C_ADD            R0, R1   # 0x040c
        FFMA_F0          R1, R6, R2, R12   # 0x040e
        MOVI             R5, 1   # 0x0412
        SUB              R3, R5, R0, R0   # 0x0416
        SETP_LT_NP       P0, R0, R9, R3   # 0x041a
        MOV_P            R3, 0, R9, R0, R0   # 0x041e
        ADDI             R4, R3, -1   # 0x0422
        SHL              R4, R5, R4, R0   # 0x0426
        C_SHL            R5, R3   # 0x042a
        ADDI             R5, R5, -1   # 0x042c
        MOVI48           R6, 8388607   # 0x0430
        C_AND            R2, R6   # 0x0436
        MOVI48           R6, 8388608   # 0x0438
        C_OR             R6, R2   # 0x043e
        C_AND            R5, R6   # 0x0440
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x0442
        ST_PRED_LOCAL    2, 236   # 0x0446
        MOVI48           R11, 8388608   # 0x044a
        SETP_EQ_NP       P1, R0, R5, R4   # 0x0450
        ST_PRED_LOCAL    2, 240   # 0x0454
        C_SHR            R6, R3   # 0x0458
        ANDI             R3, R6, 1   # 0x045a
        SETP_NE_NPI      P1, R0, R3, 0   # 0x045e
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x0462
        PAND             P1, 2, 1   # 0x0466
        SETP_LT_F_NP     P2, R0, R7, R1   # 0x0468
        POR              P1, 2, 1   # 0x046c
        LD_PRED_LOCAL    4, 236   # 0x046e
        PAND             P1, 2, 1   # 0x0472
        ADDI             R12, R0, -127   # 0x0474
        SHLI             R0, R12, 23   # 0x0478
        C_OR             R0, R2   # 0x047c
        LD_PRED_LOCAL    4, 232   # 0x047e
        POR              P1, 2, 1   # 0x0482
        ADDI_P           R6, 1, R6, 1   # 0x0484
        MOV_P            R6, 0, R7, R0, R0   # 0x0488
        MOVI48           R9, 1065353216   # 0x048c
        C_ADD            R0, R9   # 0x0492
        MOVI48           R1, 4294967169   # 0x0494
        SETP_LT_NP       P1, R0, R1, R12   # 0x049a
        MOV_P            R6, 1, R0, R0, R0   # 0x049e
        LD_LOCAL         R0, 44   # 0x04a2
        SHRI             R0, R0, 23   # 0x04a6
        MOVI             R4, 24   # 0x04aa
        LD_PRED_LOCAL    1, 232   # 0x04ae
        SEL              R1, 0, R4, R7, R0   # 0x04b2
        SUB              R0, R1, R0, R0   # 0x04b6
        LD_LOCAL         R1, 48   # 0x04ba
        SHRI             R1, R1, 23   # 0x04be
        LD_PRED_LOCAL    1, 236   # 0x04c2
        SEL              R2, 0, R4, R7, R0   # 0x04c6
        C_SUB            R1, R2   # 0x04ca
        C_ADD            R0, R1   # 0x04cc
        SHRI             R1, R14, 23   # 0x04ce
        C_ADD            R1, R0   # 0x04d2
        FFMA_F0          R2, R8, R14, R10   # 0x04d4
        MOVI             R5, 1   # 0x04d8
        SUB              R0, R5, R1, R0   # 0x04dc
        SETP_LT_NP       P0, R0, R4, R0   # 0x04e0
        MOV_P            R0, 0, R4, R0, R0   # 0x04e4
        ADDI             R3, R0, -1   # 0x04e8
        SHL              R3, R5, R3, R0   # 0x04ec
        SHL              R4, R5, R0, R0   # 0x04f0
        ADDI             R4, R4, -1   # 0x04f4
        MOVI48           R5, 8388607   # 0x04f8
        C_AND            R5, R14   # 0x04fe
        OR               R8, R5, R11, R0   # 0x0500
        C_AND            R4, R8   # 0x0504
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x0506
        ST_PRED_LOCAL    2, 228   # 0x050a
        MOVI             R10, 0   # 0x050e
        SETP_EQ_NP       P1, R0, R4, R3   # 0x0512
        ST_PRED_LOCAL    2, 232   # 0x0516
        SHR              R0, R8, R0, R0   # 0x051a
        ANDI             R3, R0, 1   # 0x051e
        SETP_NE_NPI      P1, R0, R3, 0   # 0x0522
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0526
        PAND             P1, 2, 1   # 0x052a
        SETP_LT_F_NP     P2, R0, R10, R2   # 0x052c
        POR              P1, 2, 1   # 0x0530
        LD_PRED_LOCAL    4, 228   # 0x0532
        PAND             P1, 2, 1   # 0x0536
        ADDI             R1, R1, -127   # 0x0538
        SHLI             R2, R1, 23   # 0x053c
        C_OR             R2, R5   # 0x0540
        LD_PRED_LOCAL    4, 224   # 0x0542
        POR              P1, 2, 1   # 0x0546
        ADDI_P           R0, 1, R0, 1   # 0x0548
        MOV_P            R0, 0, R10, R0, R0   # 0x054c
        C_ADD            R2, R9   # 0x0550
        MOVI48           R3, 4294967169   # 0x0552
        SETP_LT_NP       P1, R0, R3, R1   # 0x0558
        MOV_P            R0, 1, R2, R0, R0   # 0x055c
        LD_LOCAL         R2, 168   # 0x0560
        LD_LOCAL         R3, 24   # 0x0564
        C_XOR            R2, R3   # 0x0568
        MOVI             R3, 127   # 0x056a
        SETP_LT_NP       P1, R0, R3, R12   # 0x056e
        MOVI             R7, 127   # 0x0572
        MOVI48           R12, 2147483647   # 0x0576
        MOVI48           R14, 2139095040   # 0x057c
        MOV_P            R6, 1, R14, R0, R0   # 0x0582
        LD_LOCAL         R5, 12   # 0x0586
        SETP_EQ_NP       P1, R0, R5, R14   # 0x058a
        MOV_P            R6, 1, R10, R0, R0   # 0x058e
        LD_LOCAL         R4, 20   # 0x0592
        SETP_EQ_NPI      P2, R0, R4, 0   # 0x0596
        MOV_P            R6, 2, R10, R0, R0   # 0x059a
        SETP_EQ_NPI      P2, R0, R5, 0   # 0x059e
        MOV_P            R6, 2, R14, R0, R0   # 0x05a2
        MOVI48           R3, 2147483648   # 0x05a6
        C_AND            R2, R3   # 0x05ac
        MOVI48           R8, 2147483648   # 0x05ae
        SETP_EQ_NP       P2, R0, R4, R14   # 0x05b4
        C_MOV            R3, R4   # 0x05b8
        MOV_P            R6, 2, R14, R0, R0   # 0x05ba
        OR               R4, R6, R2, R0   # 0x05be
        SEL              R2, 1, R12, R4, R0   # 0x05c2
        MOV_P            R4, 2, R2, R0, R0   # 0x05c6
        LD_LOCAL         R2, 172   # 0x05ca
        LD_LOCAL         R6, 36   # 0x05ce
        C_XOR            R2, R6   # 0x05d2
        SETP_LT_NP       P1, R0, R7, R1   # 0x05d4
        MOV_P            R0, 1, R14, R0, R0   # 0x05d8
        LD_LOCAL         R6, 16   # 0x05dc
        SETP_EQ_NP       P1, R0, R6, R14   # 0x05e0
        MOV_P            R0, 1, R10, R0, R0   # 0x05e4
        LD_LOCAL         R7, 32   # 0x05e8
        SETP_EQ_NPI      P2, R0, R7, 0   # 0x05ec
        MOV_P            R0, 2, R10, R0, R0   # 0x05f0
        SETP_EQ_NPI      P2, R0, R6, 0   # 0x05f4
        MOV_P            R0, 2, R14, R0, R0   # 0x05f8
        AND              R1, R2, R8, R0   # 0x05fc
        SETP_EQ_NP       P2, R0, R7, R14   # 0x0600
        MOV_P            R0, 2, R14, R0, R0   # 0x0604
        OR               R11, R0, R1, R0   # 0x0608
        SEL              R0, 1, R12, R11, R0   # 0x060c
        MOV_P            R11, 2, R0, R0, R0   # 0x0610
        OR               R0, R3, R5, R0   # 0x0614
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x0618
        MOV_P            R4, 1, R12, R0, R0   # 0x061c
        OR               R0, R7, R6, R0   # 0x0620
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x0624
        MOV_P            R11, 1, R12, R0, R0   # 0x0628
        SETP_LT_U_NP     P1, R0, R14, R5   # 0x062c
        MOV_P            R4, 1, R12, R0, R0   # 0x0630
        SETP_LT_U_NP     P1, R0, R14, R6   # 0x0634
        MOV_P            R11, 1, R12, R0, R0   # 0x0638
        SETP_LT_U_NP     P1, R0, R14, R3   # 0x063c
        MOV_P            R4, 1, R12, R0, R0   # 0x0640
        SETP_LT_U_NP     P1, R0, R14, R7   # 0x0644
        MOV_P            R11, 1, R12, R0, R0   # 0x0648
        C_FADD           R11, R11   # 0x064c
        MOVI48           R0, 3212836864   # 0x064e
        C_FADD           R11, R0   # 0x0654
        C_FADD           R4, R4   # 0x0656
        MOVI48           R1, 1065353216   # 0x0658
        FSUB             R2, R1, R4, R0   # 0x065e
        MOVI48           R0, 1056964608   # 0x0662
        C_FMUL           R2, R0   # 0x0668
        ST_LOCAL         R2, 44   # 0x066a
        C_FMUL           R11, R0   # 0x066e
        MOVI48           R6, 1056964608   # 0x0670
        FMUL             R0, R11, R11, R0   # 0x0676
        FFMA_ACC_F0      R0, R2, R2   # 0x067a
        C_FADD           R0, R1   # 0x067c
        MOVI48           R4, 1065353216   # 0x067e
        FMUL             R1, R0, R13, R0   # 0x0684
        MOVI48           R8, 8388608   # 0x0688
        SETP_LT_U_NP     P1, R0, R0, R8   # 0x068e
        SEL              R1, 1, R1, R0, R0   # 0x0692
        MOVI             R2, 24   # 0x0696
        SEL              R2, 1, R2, R10, R0   # 0x069a
        SHRI             R3, R1, 23   # 0x069e
        SUB              R2, R3, R2, R0   # 0x06a2
        MOVI48           R7, 8388607   # 0x06a6
        C_AND            R1, R7   # 0x06ac
        ADDI             R2, R2, -127   # 0x06ae
        ANDI             R3, R2, 1   # 0x06b2
        SHLI             R3, R3, 23   # 0x06b6
        C_OR             R1, R3   # 0x06ba
        C_ADD            R1, R4   # 0x06bc
        RSQRT_F32        R3, R1, R0, R0   # 0x06be
        FMUL             R4, R1, R3, R0   # 0x06c2
        C_FMUL           R3, R6   # 0x06c6
        FNEG_F0          R5, R4, R0, R0   # 0x06c8
        FFMA_F0          R5, R5, R3, R6   # 0x06cc
        MOVI48           R9, 1056964608   # 0x06d0
        FFMA_ACC_F0      R4, R4, R5   # 0x06d6
        FNEG_F0          R6, R4, R0, R0   # 0x06d8
        FFMA_ACC_F0      R1, R6, R4   # 0x06dc
        FFMA_ACC_F0      R3, R3, R5   # 0x06de
        FFMA_F0          R1, R1, R3, R4   # 0x06e0
        ANDI             R2, R2, 1022   # 0x06e4
        SHLI             R2, R2, 22   # 0x06e8
        C_ADD            R1, R2   # 0x06ec
        SETP_EQ_NP       P1, R0, R0, R14   # 0x06ee
        MOV_P            R1, 1, R0, R0, R0   # 0x06f2
        AND              R2, R0, R12, R0   # 0x06f6
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x06fa
        MOV_P            R1, 1, R0, R0, R0   # 0x06fe
        SETP_LT_NPI      P1, R0, R0, 0   # 0x0702
        SEL              R0, 1, R12, R1, R0   # 0x0706
        SETP_NE_NPI      P1, R0, R2, 0   # 0x070a
        MOV_P            R1, 1, R0, R0, R0   # 0x070e
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x0712
        MOV_P            R1, 1, R12, R0, R0   # 0x0716
        AND              R2, R1, R12, R0   # 0x071a
        FMUL             R0, R2, R13, R0   # 0x071e
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x0722
        SEL              R3, 0, R0, R2, R0   # 0x0726
        AND              R0, R3, R7, R0   # 0x072a
        MOVI48           R8, 1065353216   # 0x072e
        OR               R4, R0, R8, R0   # 0x0734
        RCP_F32          R5, R4, R0, R0   # 0x0738
        FNEG_F0          R0, R4, R0, R0   # 0x073c
        FFMA_F0          R6, R0, R5, R8   # 0x0740
        FFMA_ACC_F0      R5, R5, R6   # 0x0744
        FFMA_F0          R6, R0, R5, R8   # 0x0746
        FFMA_ACC_F0      R5, R5, R6   # 0x074a
        FFMA_F0          R6, R0, R5, R8   # 0x074c
        FFMA_ACC_F0      R5, R6, R5   # 0x0750
        ADDI             R6, R5, -1   # 0x0752
        FSUB             R7, R5, R6, R0   # 0x0756
        C_FMUL           R7, R9   # 0x075a
        FFMA_ACC_F0      R8, R0, R5   # 0x075c
        FFMA_F0          R4, R4, R7, R8   # 0x075e
        ANDI             R7, R5, 1   # 0x0762
        SETP_NE_NPI      P2, R0, R7, 0   # 0x0766
        SEL              R7, 2, R6, R5, R0   # 0x076a
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x076e
        SEL              R7, 1, R7, R5, R0   # 0x0772
        SETP_LT_F_NPI    P1, R0, R4, 0   # 0x0776
        MOV_P            R7, 1, R6, R0, R0   # 0x077a
        SETP_LT_F_NPI    P1, R0, R8, 0   # 0x077e
        SEL              R4, 1, R7, R5, R0   # 0x0782
        ADDI             R6, R5, 1   # 0x0786
        FSUB             R5, R6, R5, R0   # 0x078a
        MOVI48           R7, 1056964608   # 0x078e
        C_FMUL           R5, R7   # 0x0794
        SEL              R7, 2, R6, R4, R0   # 0x0796
        FFMA_F0          R5, R0, R5, R8   # 0x079a
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x079e
        SEL              R7, 1, R7, R4, R0   # 0x07a2
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x07a6
        MOV_P            R7, 1, R6, R0, R0   # 0x07aa
        SETP_LT_F_NP     P1, R0, R10, R8   # 0x07ae
        MOV_P            R4, 1, R7, R0, R0   # 0x07b2
        SHRI             R3, R3, 23   # 0x07b6
        MOVI             R6, 24   # 0x07ba
        SEL              R5, 0, R6, R10, R0   # 0x07be
        SUB              R3, R5, R3, R0   # 0x07c2
        SHRI             R5, R4, 23   # 0x07c6
        C_ADD            R5, R3   # 0x07ca
        MOVI48           R3, 4294967170   # 0x07cc
        C_SUB            R3, R5   # 0x07d2
        SETP_LT_NP       P0, R0, R6, R3   # 0x07d4
        MOVI             R6, 24   # 0x07d8
        MOV_P            R3, 0, R6, R0, R0   # 0x07dc
        ADDI             R6, R3, -1   # 0x07e0
        MOVI             R7, 1   # 0x07e4
        SHL              R6, R7, R6, R0   # 0x07e8
        C_SHL            R7, R3   # 0x07ec
        MOVI48           R8, 8388607   # 0x07ee
        C_AND            R8, R4   # 0x07f4
        MOVI48           R9, 8388608   # 0x07f6
        C_OR             R9, R8   # 0x07fc
        SHR              R3, R9, R3, R0   # 0x07fe
        ADDI             R7, R7, -1   # 0x0802
        C_AND            R7, R9   # 0x0806
        SETP_LT_U_NP     P1, R0, R6, R7   # 0x0808
        ST_PRED_LOCAL    2, 228   # 0x080c
        SETP_EQ_NP       P1, R0, R7, R6   # 0x0810
        ST_PRED_LOCAL    2, 232   # 0x0814
        SHLI             R6, R5, 23   # 0x0818
        C_OR             R6, R8   # 0x081c
        MOVI48           R7, 1065353216   # 0x081e
        FFMA_F0          R0, R0, R4, R7   # 0x0824
        ANDI             R4, R3, 1   # 0x0828
        SETP_NE_NPI      P1, R0, R4, 0   # 0x082c
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0830
        PAND             P1, 2, 1   # 0x0834
        SETP_LT_F_NP     P2, R0, R10, R0   # 0x0836
        POR              P1, 2, 1   # 0x083a
        LD_PRED_LOCAL    4, 228   # 0x083c
        PAND             P1, 2, 1   # 0x0840
        ADD              R0, R6, R7, R0   # 0x0842
        LD_PRED_LOCAL    4, 224   # 0x0846
        POR              P1, 2, 1   # 0x084a
        ADDI_P           R3, 1, R3, 1   # 0x084c
        MOV_P            R3, 0, R10, R0, R0   # 0x0850
        MOVI48           R4, 4294967169   # 0x0854
        SETP_LT_NP       P1, R0, R4, R5   # 0x085a
        MOV_P            R3, 1, R0, R0, R0   # 0x085e
        MOVI             R0, 127   # 0x0862
        SETP_LT_NP       P1, R0, R0, R5   # 0x0866
        MOV_P            R3, 1, R14, R0, R0   # 0x086a
        SETP_EQ_NP       P1, R0, R2, R14   # 0x086e
        MOV_P            R3, 1, R10, R0, R0   # 0x0872
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x0876
        MOV_P            R3, 1, R14, R0, R0   # 0x087a
        SETP_LT_U_NP     P1, R0, R14, R2   # 0x087e
        MOVI48           R6, 8388608   # 0x0882
        MOVI48           R0, 2147483648   # 0x0888
        C_AND            R0, R1   # 0x088e
        C_OR             R0, R3   # 0x0890
        MOV_P            R0, 1, R12, R0, R0   # 0x0892
        MOVI48           R1, 1080452710   # 0x0896
        ST_LOCAL         R1, 24   # 0x089c
        LD_LOCAL         R1, 44   # 0x08a0
        C_FMUL           R1, R0   # 0x08a4
        ST_LOCAL         R1, 44   # 0x08a6
        C_FMUL           R11, R0   # 0x08aa
        ST_LOCAL         R11, 16   # 0x08ac
        FNEG_F0          R11, R0, R0, R0   # 0x08b0
        MOVI             R3, 0   # 0x08b4
        MOVI             R4, 0   # 0x08b8
        MOVI             R5, 0   # 0x08bc
        MOVI             R0, 0   # 0x08c0
        ST_LOCAL         R0, 32   # 0x08c4
        ST_LOCAL         R0, 36   # 0x08c8
        MOVI48           R0, 1065353216   # 0x08cc
        ST_LOCAL         R0, 152   # 0x08d2
        ST_LOCAL         R0, 156   # 0x08d6
        ST_LOCAL         R0, 160   # 0x08da
        MOVI             R0, 0   # 0x08de
        ST_LOCAL         R0, 120   # 0x08e2
L08e6:  ST_LOCAL         R11, 20   # 0x08e6
        ST_LOCAL         R5, 136   # 0x08ea
        ST_LOCAL         R4, 132   # 0x08ee
        ST_LOCAL         R3, 128   # 0x08f2
        FABS_F0          R1, R11, R0, R0   # 0x08f6
        C_FMUL           R1, R13   # 0x08fa
        AND              R2, R11, R12, R0   # 0x08fc
        ST_LOCAL         R2, 96   # 0x0900
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x0904
        ST_PRED_LOCAL    1, 232   # 0x0908
        ST_LOCAL         R1, 140   # 0x090c
        SEL              R1, 0, R1, R2, R0   # 0x0910
        ST_LOCAL         R1, 48   # 0x0914
        MOVI48           R0, 8388607   # 0x0918
        C_AND            R0, R1   # 0x091e
        MOVI48           R3, 1065353216   # 0x0920
        C_OR             R0, R3   # 0x0926
        RCP_F32          R1, R0, R0, R0   # 0x0928
        FNEG_F0          R4, R0, R0, R0   # 0x092c
        FFMA_F0          R2, R4, R1, R3   # 0x0930
        FFMA_ACC_F0      R1, R1, R2   # 0x0934
        FFMA_F0          R2, R4, R1, R3   # 0x0936
        FFMA_ACC_F0      R1, R1, R2   # 0x093a
        FFMA_F0          R2, R4, R1, R3   # 0x093c
        FFMA_ACC_F0      R1, R2, R1   # 0x0940
        ADDI             R2, R1, -1   # 0x0942
        MOVI48           R11, 8388608   # 0x0946
        FSUB             R6, R1, R2, R0   # 0x094c
        MOVI48           R5, 1056964608   # 0x0950
        C_FMUL           R6, R5   # 0x0956
        MOVI48           R8, 1056964608   # 0x0958
        FFMA_F0          R5, R4, R1, R3   # 0x095e
        FFMA_F0          R0, R0, R6, R5   # 0x0962
        ANDI             R6, R1, 1   # 0x0966
        SETP_NE_NPI      P1, R0, R6, 0   # 0x096a
        SEL              R6, 1, R2, R1, R0   # 0x096e
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0972
        SEL              R6, 2, R6, R1, R0   # 0x0976
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x097a
        MOV_P            R6, 2, R2, R0, R0   # 0x097e
        SETP_LT_F_NPI    P2, R0, R5, 0   # 0x0982
        SEL              R9, 2, R6, R1, R0   # 0x0986
        ADDI             R2, R1, 1   # 0x098a
        FSUB             R0, R2, R1, R0   # 0x098e
        SEL              R1, 1, R2, R9, R0   # 0x0992
        C_FMUL           R0, R8   # 0x0996
        MOVI48           R14, 1056964608   # 0x0998
        FFMA_F0          R6, R4, R0, R5   # 0x099e
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x09a2
        SEL              R3, 1, R1, R9, R0   # 0x09a6
        SETP_LT_F_NP     P1, R0, R10, R6   # 0x09aa
        MOV_P            R3, 1, R2, R0, R0   # 0x09ae
        LD_LOCAL         R1, 16   # 0x09b2
        ST_LOCAL         R1, 16   # 0x09b6
        FABS_F0          R0, R1, R0, R0   # 0x09ba
        C_FMUL           R0, R13   # 0x09be
        AND              R2, R1, R12, R0   # 0x09c0
        ST_LOCAL         R2, 104   # 0x09c4
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x09c8
        ST_PRED_LOCAL    1, 236   # 0x09cc
        ST_LOCAL         R0, 148   # 0x09d0
        SEL              R0, 0, R0, R2, R0   # 0x09d4
        ST_LOCAL         R0, 40   # 0x09d8
        MOVI48           R2, 8388607   # 0x09dc
        AND              R1, R0, R2, R0   # 0x09e2
        MOVI48           R0, 1065353216   # 0x09e6
        OR               R6, R1, R0, R0   # 0x09ec
        RCP_F32          R7, R6, R0, R0   # 0x09f0
        FNEG_F0          R1, R6, R0, R0   # 0x09f4
        ST_LOCAL         R1, 12   # 0x09f8
        FFMA_F0          R8, R1, R7, R0   # 0x09fc
        FFMA_ACC_F0      R7, R7, R8   # 0x0a00
        FFMA_F0          R8, R1, R7, R0   # 0x0a02
        FFMA_ACC_F0      R7, R7, R8   # 0x0a06
        FFMA_F0          R8, R1, R7, R0   # 0x0a08
        FFMA_F0          R8, R8, R7, R7   # 0x0a0c
        ADDI             R11, R8, -1   # 0x0a10
        FSUB             R10, R8, R11, R0   # 0x0a14
        C_FMUL           R10, R14   # 0x0a18
        FFMA_F0          R7, R1, R8, R0   # 0x0a1a
        FFMA_F0          R6, R6, R10, R7   # 0x0a1e
        ANDI             R10, R8, 1   # 0x0a22
        SETP_NE_NPI      P0, R0, R10, 0   # 0x0a26
        ST_PRED_LOCAL    1, 240   # 0x0a2a
        SEL              R10, 0, R11, R8, R0   # 0x0a2e
        MOVI48           R0, 2147483647   # 0x0a32
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x0a38
        SEL              R10, 1, R10, R8, R0   # 0x0a3c
        SETP_LT_F_NPI    P1, R0, R6, 0   # 0x0a40
        MOV_P            R10, 1, R11, R0, R0   # 0x0a44
        LD_LOCAL         R6, 44   # 0x0a48
        ST_LOCAL         R6, 44   # 0x0a4c
        FABS_F0          R1, R6, R0, R0   # 0x0a50
        C_FMUL           R1, R13   # 0x0a54
        AND              R11, R6, R0, R0   # 0x0a56
        ST_LOCAL         R11, 100   # 0x0a5a
        MOVI48           R0, 8388608   # 0x0a5e
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x0a64
        ST_PRED_LOCAL    1, 244   # 0x0a68
        ST_LOCAL         R1, 144   # 0x0a6c
        SEL              R12, 0, R1, R11, R0   # 0x0a70
        AND              R6, R12, R2, R0   # 0x0a74
        MOVI48           R0, 1065353216   # 0x0a78
        OR               R14, R6, R0, R0   # 0x0a7e
        RCP_F32          R11, R14, R0, R0   # 0x0a82
        FNEG_F0          R6, R14, R0, R0   # 0x0a86
        FFMA_F0          R13, R6, R11, R0   # 0x0a8a
        FFMA_ACC_F0      R11, R11, R13   # 0x0a8e
        FFMA_F0          R13, R6, R11, R0   # 0x0a90
        FFMA_ACC_F0      R11, R11, R13   # 0x0a94
        FFMA_F0          R13, R6, R11, R0   # 0x0a96
        MOVI48           R2, 1065353216   # 0x0a9a
        FFMA_F0          R13, R13, R11, R11   # 0x0aa0
        ADDI             R1, R13, -1   # 0x0aa4
        FSUB             R0, R13, R1, R0   # 0x0aa8
        MOVI48           R11, 1056964608   # 0x0aac
        C_FMUL           R0, R11   # 0x0ab2
        FFMA_F0          R11, R6, R13, R2   # 0x0ab4
        FFMA_F0          R0, R14, R0, R11   # 0x0ab8
        ANDI             R14, R13, 1   # 0x0abc
        SETP_NE_NPI      P1, R0, R14, 0   # 0x0ac0
        SEL              R14, 1, R1, R13, R0   # 0x0ac4
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x0ac8
        SEL              R2, 2, R14, R13, R0   # 0x0acc
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x0ad0
        MOV_P            R2, 2, R1, R0, R0   # 0x0ad4
        MOVI             R14, 0   # 0x0ad8
        SETP_LT_F_NP     P2, R0, R14, R5   # 0x0adc
        MOV_P            R9, 2, R3, R0, R0   # 0x0ae0
        SETP_LT_F_NPI    P2, R0, R7, 0   # 0x0ae4
        SEL              R10, 2, R10, R8, R0   # 0x0ae8
        ADDI             R0, R8, 1   # 0x0aec
        FSUB             R1, R0, R8, R0   # 0x0af0
        LD_PRED_LOCAL    4, 232   # 0x0af4
        SEL              R3, 2, R0, R10, R0   # 0x0af8
        MOVI48           R8, 1056964608   # 0x0afc
        C_FMUL           R1, R8   # 0x0b02
        LD_LOCAL         R5, 12   # 0x0b04
        FFMA_F0          R1, R5, R1, R7   # 0x0b08
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x0b0c
        SEL              R3, 2, R3, R10, R0   # 0x0b10
        SETP_LT_F_NP     P2, R0, R14, R1   # 0x0b14
        MOV_P            R3, 2, R0, R0, R0   # 0x0b18
        SETP_LT_F_NPI    P2, R0, R11, 0   # 0x0b1c
        SEL              R14, 2, R2, R13, R0   # 0x0b20
        ADDI             R0, R13, 1   # 0x0b24
        FSUB             R1, R0, R13, R0   # 0x0b28
        MOVI48           R13, 1266679808   # 0x0b2c
        C_FMUL           R1, R8   # 0x0b32
        SEL              R2, 1, R0, R14, R0   # 0x0b34
        FFMA_F0          R1, R6, R1, R11   # 0x0b38
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x0b3c
        SEL              R2, 1, R2, R14, R0   # 0x0b40
        MOVI             R5, 0   # 0x0b44
        SETP_LT_F_NP     P1, R0, R5, R1   # 0x0b48
        MOV_P            R2, 1, R0, R0, R0   # 0x0b4c
        SETP_LT_F_NP     P1, R0, R5, R11   # 0x0b50
        MOV_P            R14, 1, R2, R0, R0   # 0x0b54
        SETP_LT_F_NP     P1, R0, R5, R7   # 0x0b58
        MOV_P            R10, 1, R3, R0, R0   # 0x0b5c
        LD_LOCAL         R0, 48   # 0x0b60
        SHRI             R0, R0, 23   # 0x0b64
        MOVI             R7, 24   # 0x0b68
        LD_PRED_LOCAL    2, 228   # 0x0b6c
        SEL              R1, 1, R7, R5, R0   # 0x0b70
        SUB              R0, R1, R0, R0   # 0x0b74
        SHRI             R1, R9, 23   # 0x0b78
        ADD              R8, R1, R0, R0   # 0x0b7c
        MOVI48           R0, 4294967170   # 0x0b80
        C_SUB            R0, R8   # 0x0b86
        SETP_LT_NP       P0, R0, R7, R0   # 0x0b88
        MOV_P            R0, 0, R7, R0, R0   # 0x0b8c
        MOVI             R1, 1   # 0x0b90
        C_SHL            R1, R0   # 0x0b94
        MOVI             R11, 1   # 0x0b96
        ADDI             R1, R1, -1   # 0x0b9a
        MOVI48           R2, 1065353216   # 0x0b9e
        FFMA_ACC_F0      R2, R4, R9   # 0x0ba4
        MOVI48           R3, 8388607   # 0x0ba6
        AND              R4, R9, R3, R0   # 0x0bac
        MOVI48           R3, 8388608   # 0x0bb0
        C_OR             R3, R4   # 0x0bb6
        C_AND            R1, R3   # 0x0bb8
        C_SHR            R3, R0   # 0x0bba
        ADDI             R0, R0, -1   # 0x0bbc
        SHL              R0, R11, R0, R0   # 0x0bc0
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0bc4
        ST_PRED_LOCAL    2, 228   # 0x0bc8
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0bcc
        ST_PRED_LOCAL    2, 236   # 0x0bd0
        SHLI             R0, R8, 23   # 0x0bd4
        C_OR             R0, R4   # 0x0bd8
        ANDI             R1, R3, 1   # 0x0bda
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0bde
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0be2
        PAND             P1, 2, 1   # 0x0be6
        MOVI             R1, 0   # 0x0be8
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x0bec
        POR              P1, 2, 1   # 0x0bf0
        LD_PRED_LOCAL    4, 232   # 0x0bf2
        PAND             P1, 2, 1   # 0x0bf6
        LD_PRED_LOCAL    4, 224   # 0x0bf8
        POR              P1, 2, 1   # 0x0bfc
        ADDI_P           R3, 1, R3, 1   # 0x0bfe
        MOV_P            R3, 0, R5, R0, R0   # 0x0c02
        MOVI48           R2, 1065353216   # 0x0c06
        C_ADD            R0, R2   # 0x0c0c
        MOVI48           R1, 4294967169   # 0x0c0e
        SETP_LT_NP       P1, R0, R1, R8   # 0x0c14
        MOV_P            R3, 1, R0, R0, R0   # 0x0c18
        SHRI             R0, R12, 23   # 0x0c1c
        LD_PRED_LOCAL    1, 244   # 0x0c20
        SEL              R1, 0, R7, R5, R0   # 0x0c24
        SUB              R0, R1, R0, R0   # 0x0c28
        SHRI             R1, R14, 23   # 0x0c2c
        ADD              R9, R1, R0, R0   # 0x0c30
        MOVI48           R0, 4294967170   # 0x0c34
        C_SUB            R0, R9   # 0x0c3a
        SETP_LT_NP       P0, R0, R7, R0   # 0x0c3c
        MOV_P            R0, 0, R7, R0, R0   # 0x0c40
        SHL              R1, R11, R0, R0   # 0x0c44
        ADDI             R1, R1, -1   # 0x0c48
        FFMA_ACC_F0      R2, R6, R14   # 0x0c4c
        MOVI48           R4, 8388607   # 0x0c4e
        C_AND            R4, R14   # 0x0c54
        MOVI48           R14, 8388607   # 0x0c56
        MOVI48           R6, 8388608   # 0x0c5c
        C_OR             R6, R4   # 0x0c62
        C_AND            R1, R6   # 0x0c64
        C_SHR            R6, R0   # 0x0c66
        ADDI             R0, R0, -1   # 0x0c68
        SHL              R0, R11, R0, R0   # 0x0c6c
        MOVI             R12, 1   # 0x0c70
        SETP_LT_U_NP     P1, R0, R0, R1   # 0x0c74
        ST_PRED_LOCAL    2, 228   # 0x0c78
        SETP_EQ_NP       P1, R0, R1, R0   # 0x0c7c
        ST_PRED_LOCAL    2, 236   # 0x0c80
        SHLI             R0, R9, 23   # 0x0c84
        C_OR             R0, R4   # 0x0c88
        ANDI             R1, R6, 1   # 0x0c8a
        SETP_NE_NPI      P1, R0, R1, 0   # 0x0c8e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0c92
        PAND             P1, 2, 1   # 0x0c96
        MOVI             R1, 0   # 0x0c98
        SETP_LT_F_NP     P2, R0, R1, R2   # 0x0c9c
        POR              P1, 2, 1   # 0x0ca0
        LD_PRED_LOCAL    4, 232   # 0x0ca2
        PAND             P1, 2, 1   # 0x0ca6
        LD_PRED_LOCAL    4, 224   # 0x0ca8
        POR              P1, 2, 1   # 0x0cac
        ADDI_P           R6, 1, R6, 1   # 0x0cae
        MOV_P            R6, 0, R5, R0, R0   # 0x0cb2
        MOVI48           R4, 1065353216   # 0x0cb6
        C_ADD            R0, R4   # 0x0cbc
        MOVI48           R1, 4294967169   # 0x0cbe
        SETP_LT_NP       P1, R0, R1, R9   # 0x0cc4
        MOV_P            R6, 1, R0, R0, R0   # 0x0cc8
        LD_LOCAL         R0, 40   # 0x0ccc
        SHRI             R0, R0, 23   # 0x0cd0
        LD_PRED_LOCAL    1, 236   # 0x0cd4
        SEL              R1, 0, R7, R5, R0   # 0x0cd8
        SUB              R0, R1, R0, R0   # 0x0cdc
        SHRI             R1, R10, 23   # 0x0ce0
        ADD              R2, R1, R0, R0   # 0x0ce4
        MOVI48           R0, 4294967170   # 0x0ce8
        SUB              R1, R0, R2, R0   # 0x0cee
        SETP_LT_NP       P0, R0, R7, R1   # 0x0cf2
        ST_PRED_LOCAL    1, 244   # 0x0cf6
        MOV_P            R1, 0, R7, R0, R0   # 0x0cfa
        LD_LOCAL         R0, 12   # 0x0cfe
        FFMA_ACC_F0      R4, R0, R10   # 0x0d02
        C_AND            R10, R14   # 0x0d04
        SHL              R0, R12, R1, R0   # 0x0d06
        MOVI             R14, 1   # 0x0d0a
        ADDI             R0, R0, -1   # 0x0d0e
        MOVI48           R7, 8388608   # 0x0d12
        OR               R11, R10, R7, R0   # 0x0d18
        AND              R12, R11, R0, R0   # 0x0d1c
        SHR              R0, R11, R1, R0   # 0x0d20
        ADDI             R1, R1, -1   # 0x0d24
        MOVI             R7, 1   # 0x0d28
        ST_LOCAL         R7, 48   # 0x0d2c
        SHL              R1, R14, R1, R0   # 0x0d30
        SETP_LT_U_NP     P1, R0, R1, R12   # 0x0d34
        ST_PRED_LOCAL    2, 228   # 0x0d38
        MOVI48           R11, 8388608   # 0x0d3c
        SETP_EQ_NP       P1, R0, R12, R1   # 0x0d42
        ST_PRED_LOCAL    2, 232   # 0x0d46
        MOVI48           R12, 2147483647   # 0x0d4a
        SHLI             R1, R2, 23   # 0x0d50
        C_OR             R1, R10   # 0x0d54
        ANDI             R10, R0, 1   # 0x0d56
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0d5a
        ST_PRED_LOCAL    2, 236   # 0x0d5e
        MOVI             R7, 0   # 0x0d62
        SETP_LT_F_NP     P2, R0, R7, R4   # 0x0d66
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x0d6a
        LD_PRED_LOCAL    1, 240   # 0x0d6e
        PAND             P1, 1, 0   # 0x0d72
        POR              P1, 2, 1   # 0x0d74
        LD_PRED_LOCAL    4, 228   # 0x0d76
        PAND             P1, 2, 1   # 0x0d7a
        MOVI48           R4, 1065353216   # 0x0d7c
        C_ADD            R1, R4   # 0x0d82
        LD_PRED_LOCAL    4, 224   # 0x0d84
        POR              P1, 2, 1   # 0x0d88
        ADDI_P           R0, 1, R0, 1   # 0x0d8a
        LD_PRED_LOCAL    1, 244   # 0x0d8e
        MOV_P            R0, 0, R5, R0, R0   # 0x0d92
        MOVI48           R4, 4294967169   # 0x0d96
        SETP_LT_NP       P1, R0, R4, R2   # 0x0d9c
        MOV_P            R0, 1, R1, R0, R0   # 0x0da0
        MOVI             R4, 127   # 0x0da4
        SETP_LT_NP       P0, R0, R4, R8   # 0x0da8
        SETP_LT_NP       P2, R0, R4, R9   # 0x0dac
        LD_LOCAL         R9, 44   # 0x0db0
        SETP_LT_NP       P1, R0, R4, R2   # 0x0db4
        MOVI48           R2, 2139095040   # 0x0db8
        MOV_P            R0, 1, R2, R0, R0   # 0x0dbe
        MOV_P            R6, 2, R2, R0, R0   # 0x0dc2
        LD_LOCAL         R8, 100   # 0x0dc6
        SETP_EQ_NP       P1, R0, R8, R2   # 0x0dca
        MOV_P            R6, 1, R5, R0, R0   # 0x0dce
        LD_LOCAL         R7, 104   # 0x0dd2
        SETP_EQ_NP       P1, R0, R7, R2   # 0x0dd6
        MOV_P            R0, 1, R5, R0, R0   # 0x0dda
        MOV_P            R3, 0, R2, R0, R0   # 0x0dde
        LD_LOCAL         R4, 96   # 0x0de2
        SETP_EQ_NP       P1, R0, R4, R2   # 0x0de6
        MOV_P            R3, 1, R5, R0, R0   # 0x0dea
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x0dee
        MOV_P            R3, 1, R2, R0, R0   # 0x0df2
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x0df6
        MOV_P            R0, 1, R2, R0, R0   # 0x0dfa
        SETP_EQ_NPI      P1, R0, R8, 0   # 0x0dfe
        C_MOV            R1, R8   # 0x0e02
        MOV_P            R6, 1, R2, R0, R0   # 0x0e04
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x0e08
        SETP_LT_U_NP     P2, R0, R2, R7   # 0x0e0c
        SETP_LT_U_NP     P1, R0, R2, R4   # 0x0e10
        MOVI48           R4, 2147483648   # 0x0e14
        LD_LOCAL         R1, 20   # 0x0e1a
        C_AND            R1, R4   # 0x0e1e
        LD_LOCAL         R2, 16   # 0x0e20
        C_AND            R2, R4   # 0x0e24
        C_AND            R4, R9   # 0x0e26
        C_OR             R4, R6   # 0x0e28
        C_OR             R2, R0   # 0x0e2a
        C_OR             R3, R1   # 0x0e2c
        MOV_P            R3, 1, R12, R0, R0   # 0x0e2e
        MOV_P            R2, 2, R12, R0, R0   # 0x0e32
        MOV_P            R4, 0, R12, R0, R0   # 0x0e36
        MOVI48           R1, 4294967295   # 0x0e3a
        MOVI48           R0, 4294967295   # 0x0e40
        ST_LOCAL         R0, 40   # 0x0e46
        C_ST_GLOBAL      R1, R15   # 0x0e4a
        MOVI48           R0, 1900671690   # 0x0e4c
        ST_LOCAL         R0, 12   # 0x0e52
        LD_LOCAL         R0, 24   # 0x0e56
        FNEG_F0          R0, R0, R0, R0   # 0x0e5a
        ST_LOCAL         R3, 68   # 0x0e5e
        C_FMUL           R0, R3   # 0x0e62
        ST_LOCAL         R0, 72   # 0x0e64
        LD_LOCAL         R0, 32   # 0x0e68
        FNEG_F0          R0, R0, R0, R0   # 0x0e6c
        ST_LOCAL         R4, 60   # 0x0e70
        C_FMUL           R0, R4   # 0x0e74
        ST_LOCAL         R0, 76   # 0x0e76
        LD_LOCAL         R0, 36   # 0x0e7a
        FNEG_F0          R0, R0, R0, R0   # 0x0e7e
        ST_LOCAL         R2, 64   # 0x0e82
        C_FMUL           R0, R2   # 0x0e86
        ST_LOCAL         R0, 80   # 0x0e88
        LD_PRED_LOCAL    4, 20   # 0x0e8c
        LD_LOCAL         R14, 88   # 0x0e90
L0e94:  MOVI             R0, 32   # 0x0e94
        C_SUB            R0, R5   # 0x0e98
        MOVI48           R1, 321332815   # 0x0e9a
        SHL              R0, R1, R0, R0   # 0x0ea0
        MOVI48           R3, 642665631   # 0x0ea4
        SHR              R2, R3, R5, R0   # 0x0eaa
        C_OR             R0, R2   # 0x0eae
        ADDI             R2, R5, -32   # 0x0eb0
        SHR              R2, R1, R2, R0   # 0x0eb4
        SETP_LT_U_NPI    P1, R0, R5, 32   # 0x0eb8
        MOV_P            R2, 1, R0, R0, R0   # 0x0ebc
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x0ec0
        MOV_P            R2, 1, R3, R0, R0   # 0x0ec4
        ANDI             R0, R2, 1   # 0x0ec8
        SETP_NE_NPI      P1, R0, R0, 0   # 0x0ecc
        BRA_PRED         5, L107c   # 0x0ed0
        MOVI             R0, 2   # 0x0ed4
        LD_GLOBAL        R4, R0, 28   # 0x0ed8
        SHLI             R0, R5, 3   # 0x0edc
        ADDI             R0, R0, 2816   # 0x0ee0
        LD_GLOBAL_IDX    R7, R4, R0, 0, 0   # 0x0ee4
        ADDI             R0, R5, 1   # 0x0ee8
        ST_LOCAL         R0, 52   # 0x0eec
        MULI             R9, R0, 24   # 0x0ef0
        ADDI             R0, R9, 3328   # 0x0ef4
        LD_GLOBAL_IDX    R0, R4, R0, 0, 0   # 0x0ef8
        ADDI             R2, R9, 3340   # 0x0efc
        LD_GLOBAL_IDX    R2, R4, R2, 0, 0   # 0x0f00
        MULI             R12, R7, 24   # 0x0f04
        ADDI             R8, R12, 3328   # 0x0f08
        LD_GLOBAL_IDX    R8, R4, R8, 0, 0   # 0x0f0c
        ADDI             R10, R12, 3340   # 0x0f10
        LD_GLOBAL_IDX    R10, R4, R10, 0, 0   # 0x0f14
        LD_LOCAL         R1, 68   # 0x0f18
        LD_LOCAL         R3, 72   # 0x0f1c
        FFMA_F0          R5, R10, R1, R3   # 0x0f20
        ST_LOCAL         R5, 56   # 0x0f24
        FFMA_F0          R8, R8, R1, R3   # 0x0f28
        FFMA_F0          R11, R2, R1, R3   # 0x0f2c
        FFMA_ACC_F0      R3, R0, R1   # 0x0f30
        ADDI             R2, R12, 3320   # 0x0f32
        LD_GLOBAL_IDX    R13, R4, R2, 0, 0   # 0x0f36
        ADDI             R2, R9, 3320   # 0x0f3a
        LD_GLOBAL_IDX    R2, R4, R2, 0, 0   # 0x0f3e
        ST_LOCAL         R14, 88   # 0x0f42
        ADDI             R14, R9, 3332   # 0x0f46
        LD_GLOBAL_IDX    R0, R4, R14, 0, 0   # 0x0f4a
        ADDI             R14, R12, 3332   # 0x0f4e
        LD_GLOBAL_IDX    R14, R4, R14, 0, 0   # 0x0f52
        LD_LOCAL         R1, 64   # 0x0f56
        LD_LOCAL         R5, 80   # 0x0f5a
        FFMA_F0          R14, R14, R1, R5   # 0x0f5e
        FFMA_F0          R10, R0, R1, R5   # 0x0f62
        FFMA_F0          R2, R2, R1, R5   # 0x0f66
        FFMA_F0          R13, R13, R1, R5   # 0x0f6a
        ADDI             R1, R9, 3336   # 0x0f6e
        ADDI             R9, R9, 3324   # 0x0f72
        LD_GLOBAL_IDX    R5, R4, R9, 0, 0   # 0x0f76
        LD_GLOBAL_IDX    R1, R4, R1, 0, 0   # 0x0f7a
        ADDI             R9, R12, 3324   # 0x0f7e
        LD_GLOBAL_IDX    R9, R4, R9, 0, 0   # 0x0f82
        ADDI             R12, R12, 3336   # 0x0f86
        LD_GLOBAL_IDX    R4, R4, R12, 0, 0   # 0x0f8a
        LD_LOCAL         R6, 60   # 0x0f8e
        LD_LOCAL         R0, 76   # 0x0f92
        FFMA_F0          R12, R4, R6, R0   # 0x0f96
        FFMA_F0          R4, R9, R6, R0   # 0x0f9a
        FFMA_F0          R1, R1, R6, R0   # 0x0f9e
        FFMA_F0          R5, R5, R6, R0   # 0x0fa2
        FMAX             R9, R5, R1, R0   # 0x0fa6
        C_FMIN           R5, R1   # 0x0faa
        FMAX             R1, R2, R10, R0   # 0x0fac
        C_FMIN           R2, R10   # 0x0fb0
        FMAX             R6, R4, R12, R0   # 0x0fb2
        FMAX             R0, R13, R14, R0   # 0x0fb6
        C_FMIN           R0, R6   # 0x0fba
        C_FMAX           R2, R5   # 0x0fbc
        C_FMIN           R1, R9   # 0x0fbe
        FMIN             R5, R3, R11, R0   # 0x0fc0
        C_FMAX           R3, R11   # 0x0fc4
        LD_LOCAL         R10, 56   # 0x0fc6
        FMAX             R6, R8, R10, R0   # 0x0fca
        LD_LOCAL         R9, 12   # 0x0fce
        C_FMIN           R6, R9   # 0x0fd2
        C_FMIN           R3, R9   # 0x0fd4
        C_FMIN           R3, R1   # 0x0fd6
        MOVI             R9, 0   # 0x0fd8
        C_FMAX           R5, R9   # 0x0fdc
        C_FMAX           R5, R2   # 0x0fde
        C_FMIN           R6, R0   # 0x0fe0
        C_FMIN           R4, R12   # 0x0fe2
        MOVI48           R12, 2147483647   # 0x0fe4
        C_FMIN           R13, R14   # 0x0fea
        LD_LOCAL         R14, 88   # 0x0fec
        C_FMAX           R13, R4   # 0x0ff0
        C_FMIN           R8, R10   # 0x0ff2
        MOVI48           R11, 8388608   # 0x0ff4
        C_FMAX           R8, R9   # 0x0ffa
        C_FMAX           R8, R13   # 0x0ffc
        MOVI48           R13, 1266679808   # 0x0ffe
        SETP_LE_F_NP     P2, R0, R8, R6   # 0x1004
        SETP_LT_F_NP     P1, R0, R8, R5   # 0x1008
        SETP_LE_F_NP     P0, R0, R5, R3   # 0x100c
        MOVI             R0, 0   # 0x1010
        ADDI_P           R0, 0, R0, 1   # 0x1014
        MOVI             R1, 0   # 0x1018
        ADDI_P           R1, 2, R1, 1   # 0x101c
        LD_PRED_LOCAL    4, 20   # 0x1020
        AND              R2, R1, R0, R0   # 0x1024
        SEL              R3, 1, R2, R9, R0   # 0x1028
        LD_LOCAL         R9, 44   # 0x102c
        XORI             R4, R0, 1   # 0x1030
        C_OR             R3, R4   # 0x1034
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1036
        LD_LOCAL         R4, 52   # 0x103a
        SEL              R3, 1, R4, R7, R0   # 0x103e
        MOV_P            R7, 0, R4, R0, R0   # 0x1042
        LD_LOCAL         R4, 48   # 0x1046
        ST_GLOBAL_IDX    R3, R15, R4, 1, 0   # 0x104a
        C_OR             R0, R1   # 0x104e
        XORI             R1, R0, 1   # 0x1050
        SUB              R1, R2, R1, R0   # 0x1054
        C_ADD            R4, R1   # 0x1058
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x105a
        ST_LOCAL         R4, 48   # 0x105e
        LD_GLOBAL_IDX    R0, R15, R4, 1, 0   # 0x1062
        MOV_P            R7, 0, R0, R0, R0   # 0x1066
        C_ADDI           R14, 1   # 0x106a
        SETP_NE_NPI      P0, R0, R7, -1   # 0x106c
        C_MOV            R5, R7   # 0x1070
        BRA_PRED         0, L0e94   # 0x1072
        MOVI48           R5, 4294967295   # 0x1076
L107c:  SETP_EQ_NPI      P0, R0, R5, -1   # 0x107c
        BRA_PRED         0, L127e   # 0x1080
        MOVI             R10, 0   # 0x1084
L1088:  MOVI             R0, 32   # 0x1088
        C_SUB            R0, R5   # 0x108c
        MOVI48           R3, 321332815   # 0x108e
        SHL              R1, R3, R0, R0   # 0x1094
        MOVI48           R6, 642665631   # 0x1098
        SHR              R2, R6, R5, R0   # 0x109e
        C_OR             R1, R2   # 0x10a2
        ADDI             R2, R5, -32   # 0x10a4
        C_SHR            R3, R2   # 0x10a8
        SETP_LT_U_NPI    P0, R0, R5, 32   # 0x10aa
        MOV_P            R3, 0, R1, R0, R0   # 0x10ae
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x10b2
        MOV_P            R3, 0, R6, R0, R0   # 0x10b6
        ANDI             R1, R3, 1   # 0x10ba
        SETP_NE_NPI      P0, R0, R1, 0   # 0x10be
        BRA_PRED         0, L1284   # 0x10c2
        MOVI48           R3, 1826150832   # 0x10c6
        SHL              R0, R3, R0, R0   # 0x10cc
        MOVI48           R4, 3652301664   # 0x10d0
        SHR              R1, R4, R5, R0   # 0x10d6
        C_OR             R0, R1   # 0x10da
        SHR              R1, R3, R2, R0   # 0x10dc
        SETP_LT_U_NPI    P0, R0, R5, 32   # 0x10e0
        MOV_P            R1, 0, R0, R0, R0   # 0x10e4
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x10e8
        MOV_P            R1, 0, R4, R0, R0   # 0x10ec
        MOVI             R0, 2   # 0x10f0
        LD_GLOBAL        R2, R0, 28   # 0x10f4
        C_SHLI           R5, 3   # 0x10f8
        ADDI             R0, R5, 2820   # 0x10fa
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x10fe
        ADDI             R3, R5, 2816   # 0x1102
        LD_GLOBAL_IDX    R6, R2, R3, 0, 0   # 0x1106
        C_ANDI           R1, 1   # 0x110a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x110c
        BRA_PRED         4, L1264   # 0x1110
        ADD              R7, R6, R0, R0   # 0x1114
L1118:  MULI             R1, R6, 40   # 0x1118
        MOVI             R0, 2   # 0x111c
        LD_GLOBAL        R2, R0, 28   # 0x1120
        LD_GLOBAL_IDX    R0, R2, R1, 0, 4   # 0x1124
        LD_LOCAL         R3, 32   # 0x1128
        FSUB             R3, R3, R0, R0   # 0x112c
        LD_GLOBAL_IDX    R0, R2, R1, 0, 0   # 0x1130
        LD_LOCAL         R4, 36   # 0x1134
        FSUB             R4, R4, R0, R0   # 0x1138
        LD_LOCAL         R0, 16   # 0x113c
        FMUL             R0, R0, R4, R0   # 0x1140
        FFMA_ACC_F0      R0, R3, R9   # 0x1144
        LD_GLOBAL_IDX    R5, R2, R1, 0, 8   # 0x1146
        LD_LOCAL         R8, 24   # 0x114a
        FSUB             R5, R8, R5, R0   # 0x114e
        LD_LOCAL         R8, 20   # 0x1152
        FFMA_ACC_F0      R0, R5, R8   # 0x1156
        C_FMUL           R4, R4   # 0x1158
        FFMA_F0          R3, R3, R3, R4   # 0x115a
        FFMA_ACC_F0      R3, R5, R5   # 0x115e
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x1160
        FNEG_F0          R2, R1, R0, R0   # 0x1164
        FFMA_F0          R1, R1, R2, R3   # 0x1168
        FNEG_F0          R1, R1, R0, R0   # 0x116c
        FFMA_F0          R2, R0, R0, R1   # 0x1170
        SETP_LT_F_NP     P0, R0, R10, R2   # 0x1174
        PXOR             P0, 0, 2   # 0x1178
        BRA_PRED         0, L125a   # 0x117a
        SETP_LT_U_NP     P0, R0, R2, R11   # 0x117e
        MOVI             R1, 24   # 0x1182
        SEL              R1, 0, R1, R10, R0   # 0x1186
        FMUL             R3, R2, R13, R0   # 0x118a
        SEL              R3, 0, R3, R2, R0   # 0x118e
        MOVI48           R4, 8388607   # 0x1192
        C_AND            R4, R3   # 0x1198
        SHRI             R3, R3, 23   # 0x119a
        SUB              R1, R3, R1, R0   # 0x119e
        ADDI             R1, R1, -127   # 0x11a2
        ANDI             R3, R1, 1   # 0x11a6
        SHLI             R3, R3, 23   # 0x11aa
        C_OR             R3, R4   # 0x11ae
        MOVI48           R4, 1065353216   # 0x11b0
        C_ADD            R3, R4   # 0x11b6
        RSQRT_F32        R4, R3, R0, R0   # 0x11b8
        FMUL             R5, R3, R4, R0   # 0x11bc
        MOVI48           R9, 1056964608   # 0x11c0
        C_FMUL           R4, R9   # 0x11c6
        FNEG_F0          R8, R5, R0, R0   # 0x11c8
        FFMA_F0          R8, R8, R4, R9   # 0x11cc
        FFMA_ACC_F0      R5, R5, R8   # 0x11d0
        FNEG_F0          R9, R5, R0, R0   # 0x11d2
        FFMA_ACC_F0      R3, R9, R5   # 0x11d6
        LD_LOCAL         R9, 44   # 0x11d8
        FFMA_ACC_F0      R4, R4, R8   # 0x11dc
        FFMA_F0          R3, R3, R4, R5   # 0x11de
        ANDI             R1, R1, 1022   # 0x11e2
        SHLI             R1, R1, 22   # 0x11e6
        C_ADD            R1, R3   # 0x11ea
        MOVI48           R5, 2139095040   # 0x11ec
        SETP_EQ_NP       P0, R0, R2, R5   # 0x11f2
        MOV_P            R1, 0, R2, R0, R0   # 0x11f6
        AND              R3, R2, R12, R0   # 0x11fa
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x11fe
        MOV_P            R1, 0, R2, R0, R0   # 0x1202
        SETP_LT_NPI      P0, R0, R2, 0   # 0x1206
        SEL              R2, 0, R12, R1, R0   # 0x120a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x120e
        MOV_P            R1, 0, R2, R0, R0   # 0x1212
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x1216
        MOV_P            R1, 0, R12, R0, R0   # 0x121a
        FNEG_F0          R2, R0, R0, R0   # 0x121e
        FSUB             R0, R1, R0, R0   # 0x1222
        FSUB             R1, R2, R1, R0   # 0x1226
        MOVI48           R3, 953267991   # 0x122a
        SETP_LE_F_NP     P0, R0, R1, R3   # 0x1230
        MOV_P            R1, 0, R0, R0, R0   # 0x1234
        SETP_LT_F_NP     P0, R0, R3, R1   # 0x1238
        LD_LOCAL         R2, 12   # 0x123c
        SETP_LT_F_NP     P1, R0, R1, R2   # 0x1240
        PAND             P0, 0, 1   # 0x1244
        LD_LOCAL         R0, 40   # 0x1246
        MOV_P            R0, 0, R6, R0, R0   # 0x124a
        ST_LOCAL         R0, 40   # 0x124e
        MOV_P            R2, 0, R1, R0, R0   # 0x1252
        ST_LOCAL         R2, 12   # 0x1256
L125a:  C_ADDI           R6, 1   # 0x125a
        SETP_LT_NP       P0, R0, R6, R7   # 0x125c
        BRA_PRED         0, L1118   # 0x1260
L1264:  C_ADDI           R14, 1   # 0x1264
        LD_LOCAL         R0, 48   # 0x1266
        ADDI             R0, R0, -1   # 0x126a
        ST_LOCAL         R0, 48   # 0x126e
        LD_GLOBAL_IDX    R5, R15, R0, 1, 0   # 0x1272
        SETP_EQ_NPI      P0, R0, R5, -1   # 0x1276
        BRA_PRED         4, L1088   # 0x127a
L127e:  MOVI48           R5, 4294967295   # 0x127e
L1284:  SETP_NE_NPI      P0, R0, R5, -1   # 0x1284
        BRA_PRED         0, L0e94   # 0x1288
        LD_LOCAL         R0, 16   # 0x128c
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1290
        PXOR             P0, 0, 2   # 0x1294
        BRA_PRED         0, L14cc   # 0x1296
        MOVI48           R0, 3212836864   # 0x129a
        LD_LOCAL         R1, 36   # 0x12a0
        FSUB             R4, R0, R1, R0   # 0x12a4
        ST_LOCAL         R4, 48   # 0x12a8
        LD_LOCAL         R1, 104   # 0x12ac
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x12b0
        ST_PRED_LOCAL    1, 232   # 0x12b4
        LD_LOCAL         R0, 148   # 0x12b8
        SEL              R2, 0, R0, R1, R0   # 0x12bc
        MOVI48           R0, 8388607   # 0x12c0
        C_AND            R0, R2   # 0x12c6
        MOVI48           R9, 8388607   # 0x12c8
        MOVI48           R8, 1065353216   # 0x12ce
        OR               R1, R0, R8, R0   # 0x12d4
        RCP_F32          R3, R1, R0, R0   # 0x12d8
        FNEG_F0          R0, R1, R0, R0   # 0x12dc
        FFMA_F0          R5, R0, R3, R8   # 0x12e0
        FFMA_ACC_F0      R3, R3, R5   # 0x12e4
        FABS_F0          R5, R4, R0, R0   # 0x12e6
        C_FMUL           R5, R13   # 0x12ea
        FFMA_F0          R6, R0, R3, R8   # 0x12ec
        FFMA_F0          R7, R3, R6, R3   # 0x12f0
        AND              R3, R4, R12, R0   # 0x12f4
        SETP_LT_U_NP     P2, R0, R3, R11   # 0x12f8
        SEL              R6, 2, R5, R3, R0   # 0x12fc
        AND              R5, R6, R9, R0   # 0x1300
        C_OR             R5, R8   # 0x1304
        FMUL             R8, R5, R7, R0   # 0x1306
        FFMA_F0          R9, R0, R8, R5   # 0x130a
        FFMA_F0          R7, R9, R7, R8   # 0x130e
        ADDI             R8, R7, -1   # 0x1312
        FSUB             R9, R7, R8, R0   # 0x1316
        MOVI48           R4, 1056964608   # 0x131a
        C_FMUL           R9, R4   # 0x1320
        FFMA_F0          R10, R0, R7, R5   # 0x1322
        FFMA_F0          R1, R1, R9, R10   # 0x1326
        ANDI             R9, R7, 1   # 0x132a
        SETP_NE_NPI      P1, R0, R9, 0   # 0x132e
        SEL              R9, 1, R8, R7, R0   # 0x1332
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1336
        SEL              R9, 0, R9, R7, R0   # 0x133a
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x133e
        MOV_P            R9, 0, R8, R0, R0   # 0x1342
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1346
        SEL              R1, 0, R9, R7, R0   # 0x134a
        ADDI             R8, R7, 1   # 0x134e
        FSUB             R7, R8, R7, R0   # 0x1352
        C_FMUL           R7, R4   # 0x1356
        SEL              R9, 1, R8, R1, R0   # 0x1358
        FFMA_F0          R7, R0, R7, R10   # 0x135c
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1360
        SEL              R9, 0, R9, R1, R0   # 0x1364
        MOVI             R11, 0   # 0x1368
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x136c
        MOV_P            R9, 0, R8, R0, R0   # 0x1370
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1374
        MOVI48           R11, 8388608   # 0x1378
        MOV_P            R1, 0, R9, R0, R0   # 0x137e
        SHRI             R7, R2, 23   # 0x1382
        MOVI             R2, 0   # 0x1386
        MOVI             R4, 24   # 0x138a
        LD_PRED_LOCAL    1, 232   # 0x138e
        SEL              R8, 0, R4, R2, R0   # 0x1392
        SUB              R7, R8, R7, R0   # 0x1396
        SHRI             R6, R6, 23   # 0x139a
        SEL              R8, 2, R4, R2, R0   # 0x139e
        C_SUB            R6, R8   # 0x13a2
        C_ADD            R6, R7   # 0x13a4
        SHRI             R7, R1, 23   # 0x13a6
        C_ADD            R6, R7   # 0x13aa
        MOVI             R9, 1   # 0x13ac
        SUB              R7, R9, R6, R0   # 0x13b0
        SETP_LT_NP       P0, R0, R4, R7   # 0x13b4
        ST_PRED_LOCAL    1, 232   # 0x13b8
        MOV_P            R7, 0, R4, R0, R0   # 0x13bc
        FFMA_ACC_F0      R5, R0, R1   # 0x13c0
        MOVI48           R0, 8388607   # 0x13c2
        C_AND            R1, R0   # 0x13c8
        ADDI             R0, R7, -1   # 0x13ca
        SHL              R0, R9, R0, R0   # 0x13ce
        SHL              R8, R9, R7, R0   # 0x13d2
        ADDI             R8, R8, -1   # 0x13d6
        OR               R9, R1, R11, R0   # 0x13da
        C_AND            R8, R9   # 0x13de
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x13e0
        ST_PRED_LOCAL    1, 236   # 0x13e4
        MOVI             R10, 0   # 0x13e8
        SETP_EQ_NP       P0, R0, R8, R0   # 0x13ec
        ST_PRED_LOCAL    1, 240   # 0x13f0
        SHR              R0, R9, R7, R0   # 0x13f4
        ANDI             R7, R0, 1   # 0x13f8
        SETP_NE_NPI      P0, R0, R7, 0   # 0x13fc
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1400
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1404
        PAND             P0, 2, 0   # 0x1408
        POR              P0, 1, 0   # 0x140a
        LD_PRED_LOCAL    2, 236   # 0x140c
        PAND             P0, 1, 0   # 0x1410
        ADDI             R5, R6, -127   # 0x1412
        SHLI             R6, R5, 23   # 0x1416
        C_OR             R1, R6   # 0x141a
        LD_PRED_LOCAL    2, 232   # 0x141c
        POR              P0, 1, 0   # 0x1420
        MOVI48           R4, 1065353216   # 0x1422
        C_ADD            R1, R4   # 0x1428
        ADDI_P           R0, 0, R0, 1   # 0x142a
        LD_PRED_LOCAL    1, 232   # 0x142e
        MOV_P            R0, 0, R2, R0, R0   # 0x1432
        MOVI48           R4, 4294967169   # 0x1436
        SETP_LT_NP       P0, R0, R4, R5   # 0x143c
        MOV_P            R0, 0, R1, R0, R0   # 0x1440
        LD_LOCAL         R1, 16   # 0x1444
        LD_LOCAL         R4, 48   # 0x1448
        C_XOR            R1, R4   # 0x144c
        MOVI48           R4, 2147483648   # 0x144e
        C_AND            R1, R4   # 0x1454
        MOVI             R4, 127   # 0x1456
        SETP_LT_NP       P0, R0, R4, R5   # 0x145a
        MOVI48           R5, 2139095040   # 0x145e
        MOV_P            R0, 0, R5, R0, R0   # 0x1464
        LD_LOCAL         R6, 104   # 0x1468
        SETP_EQ_NP       P1, R0, R6, R5   # 0x146c
        MOV_P            R0, 1, R2, R0, R0   # 0x1470
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1474
        MOV_P            R0, 0, R2, R0, R0   # 0x1478
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x147c
        MOV_P            R0, 0, R5, R0, R0   # 0x1480
        SETP_EQ_NP       P0, R0, R3, R5   # 0x1484
        MOV_P            R0, 0, R5, R0, R0   # 0x1488
        C_OR             R0, R1   # 0x148c
        SEL              R1, 1, R12, R0, R0   # 0x148e
        MOV_P            R0, 0, R1, R0, R0   # 0x1492
        OR               R1, R3, R6, R0   # 0x1496
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x149a
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x149e
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x14a2
        MOV_P            R0, 2, R12, R0, R0   # 0x14a6
        MOV_P            R0, 0, R12, R0, R0   # 0x14aa
        MOV_P            R0, 1, R12, R0, R0   # 0x14ae
        MOVI48           R3, 4294967295   # 0x14b2
        LD_LOCAL         R1, 12   # 0x14b8
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x14bc
        LD_PRED_LOCAL    2, 24   # 0x14c0
        BRA_PRED         0, L16f2   # 0x14c4
        BRA              L16f8   # 0x14c8
L14cc:  LD_LOCAL         R1, 104   # 0x14cc
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x14d0
        ST_PRED_LOCAL    1, 232   # 0x14d4
        LD_LOCAL         R0, 148   # 0x14d8
        SEL              R2, 0, R0, R1, R0   # 0x14dc
        MOVI48           R0, 8388607   # 0x14e0
        C_AND            R0, R2   # 0x14e6
        MOVI48           R9, 8388607   # 0x14e8
        MOVI48           R8, 1065353216   # 0x14ee
        OR               R1, R0, R8, R0   # 0x14f4
        RCP_F32          R3, R1, R0, R0   # 0x14f8
        FNEG_F0          R0, R1, R0, R0   # 0x14fc
        FFMA_F0          R4, R0, R3, R8   # 0x1500
        FFMA_ACC_F0      R3, R3, R4   # 0x1504
        LD_LOCAL         R4, 36   # 0x1506
        FSUB             R4, R8, R4, R0   # 0x150a
        ST_LOCAL         R4, 48   # 0x150e
        FABS_F0          R5, R4, R0, R0   # 0x1512
        C_FMUL           R5, R13   # 0x1516
        FFMA_F0          R6, R0, R3, R8   # 0x1518
        FFMA_F0          R7, R3, R6, R3   # 0x151c
        AND              R3, R4, R12, R0   # 0x1520
        SETP_LT_U_NP     P2, R0, R3, R11   # 0x1524
        SEL              R6, 2, R5, R3, R0   # 0x1528
        AND              R5, R6, R9, R0   # 0x152c
        C_OR             R5, R8   # 0x1530
        FMUL             R8, R5, R7, R0   # 0x1532
        FFMA_F0          R9, R0, R8, R5   # 0x1536
        FFMA_F0          R7, R9, R7, R8   # 0x153a
        ADDI             R8, R7, -1   # 0x153e
        FSUB             R9, R7, R8, R0   # 0x1542
        MOVI48           R4, 1056964608   # 0x1546
        C_FMUL           R9, R4   # 0x154c
        FFMA_F0          R10, R0, R7, R5   # 0x154e
        FFMA_F0          R1, R1, R9, R10   # 0x1552
        ANDI             R9, R7, 1   # 0x1556
        SETP_NE_NPI      P1, R0, R9, 0   # 0x155a
        SEL              R9, 1, R8, R7, R0   # 0x155e
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1562
        SEL              R9, 0, R9, R7, R0   # 0x1566
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x156a
        MOV_P            R9, 0, R8, R0, R0   # 0x156e
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1572
        SEL              R1, 0, R9, R7, R0   # 0x1576
        ADDI             R8, R7, 1   # 0x157a
        FSUB             R7, R8, R7, R0   # 0x157e
        C_FMUL           R7, R4   # 0x1582
        SEL              R9, 1, R8, R1, R0   # 0x1584
        FFMA_F0          R7, R0, R7, R10   # 0x1588
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x158c
        SEL              R9, 0, R9, R1, R0   # 0x1590
        MOVI             R11, 0   # 0x1594
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1598
        MOV_P            R9, 0, R8, R0, R0   # 0x159c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x15a0
        MOV_P            R1, 0, R9, R0, R0   # 0x15a4
        SHRI             R2, R2, 23   # 0x15a8
        MOVI             R4, 24   # 0x15ac
        LD_PRED_LOCAL    1, 232   # 0x15b0
        SEL              R7, 0, R4, R11, R0   # 0x15b4
        SUB              R2, R7, R2, R0   # 0x15b8
        SHRI             R6, R6, 23   # 0x15bc
        SEL              R7, 2, R4, R11, R0   # 0x15c0
        MOVI48           R11, 8388608   # 0x15c4
        C_SUB            R6, R7   # 0x15ca
        C_ADD            R2, R6   # 0x15cc
        SHRI             R6, R1, 23   # 0x15ce
        C_ADD            R6, R2   # 0x15d2
        MOVI             R2, 1   # 0x15d4
        SUB              R7, R2, R6, R0   # 0x15d8
        SETP_LT_NP       P0, R0, R4, R7   # 0x15dc
        ST_PRED_LOCAL    1, 232   # 0x15e0
        MOV_P            R7, 0, R4, R0, R0   # 0x15e4
        FFMA_ACC_F0      R5, R0, R1   # 0x15e8
        MOVI48           R0, 8388607   # 0x15ea
        C_AND            R1, R0   # 0x15f0
        ADDI             R0, R7, -1   # 0x15f2
        SHL              R0, R2, R0, R0   # 0x15f6
        SHL              R8, R2, R7, R0   # 0x15fa
        ADDI             R8, R8, -1   # 0x15fe
        OR               R9, R1, R11, R0   # 0x1602
        C_AND            R8, R9   # 0x1606
        SETP_LT_U_NP     P0, R0, R0, R8   # 0x1608
        ST_PRED_LOCAL    1, 236   # 0x160c
        MOVI             R10, 0   # 0x1610
        SETP_EQ_NP       P0, R0, R8, R0   # 0x1614
        ST_PRED_LOCAL    1, 240   # 0x1618
        SHR              R0, R9, R7, R0   # 0x161c
        ANDI             R7, R0, 1   # 0x1620
        SETP_NE_NPI      P0, R0, R7, 0   # 0x1624
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1628
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x162c
        PAND             P0, 2, 0   # 0x1630
        POR              P0, 1, 0   # 0x1632
        LD_PRED_LOCAL    2, 236   # 0x1634
        PAND             P0, 1, 0   # 0x1638
        ADDI             R5, R6, -127   # 0x163a
        SHLI             R6, R5, 23   # 0x163e
        C_OR             R1, R6   # 0x1642
        LD_PRED_LOCAL    2, 232   # 0x1644
        POR              P0, 1, 0   # 0x1648
        MOVI48           R4, 1065353216   # 0x164a
        C_ADD            R1, R4   # 0x1650
        ADDI_P           R0, 0, R0, 1   # 0x1652
        LD_PRED_LOCAL    1, 232   # 0x1656
        MOV_P            R0, 0, R10, R0, R0   # 0x165a
        MOVI48           R4, 4294967169   # 0x165e
        SETP_LT_NP       P0, R0, R4, R5   # 0x1664
        MOV_P            R0, 0, R1, R0, R0   # 0x1668
        MOVI             R1, 127   # 0x166c
        SETP_LT_NP       P0, R0, R1, R5   # 0x1670
        MOVI48           R5, 2139095040   # 0x1674
        MOV_P            R0, 0, R5, R0, R0   # 0x167a
        LD_LOCAL         R6, 104   # 0x167e
        SETP_EQ_NP       P1, R0, R6, R5   # 0x1682
        MOV_P            R0, 1, R10, R0, R0   # 0x1686
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x168a
        MOV_P            R0, 0, R10, R0, R0   # 0x168e
        LD_LOCAL         R1, 16   # 0x1692
        LD_LOCAL         R4, 48   # 0x1696
        C_XOR            R1, R4   # 0x169a
        MOVI48           R4, 2147483648   # 0x169c
        C_AND            R1, R4   # 0x16a2
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x16a4
        MOV_P            R0, 0, R5, R0, R0   # 0x16a8
        SETP_EQ_NP       P0, R0, R3, R5   # 0x16ac
        MOV_P            R0, 0, R5, R0, R0   # 0x16b0
        C_OR             R0, R1   # 0x16b4
        SEL              R1, 1, R12, R0, R0   # 0x16b6
        MOV_P            R0, 0, R1, R0, R0   # 0x16ba
        OR               R1, R3, R6, R0   # 0x16be
        SETP_LT_U_NP     P1, R0, R5, R3   # 0x16c2
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x16c6
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x16ca
        MOV_P            R0, 2, R12, R0, R0   # 0x16ce
        MOV_P            R0, 0, R12, R0, R0   # 0x16d2
        MOV_P            R0, 1, R12, R0, R0   # 0x16d6
        LD_LOCAL         R1, 12   # 0x16da
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x16de
        LD_PRED_LOCAL    2, 24   # 0x16e2
        PXOR             P0, 0, 1   # 0x16e6
        MOVI48           R3, 4294967295   # 0x16e8
        BRA_PRED         0, L16f8   # 0x16ee
L16f2:  ST_LOCAL         R0, 12   # 0x16f2
        C_MOV            R3, R2   # 0x16f6
L16f8:  ST_LOCAL         R3, 48   # 0x16f8
        LD_LOCAL         R0, 44   # 0x16fc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1700
        PXOR             P0, 0, 1   # 0x1704
        BRA_PRED         0, L1936   # 0x1706
        MOVI48           R0, 3212836864   # 0x170a
        LD_LOCAL         R1, 32   # 0x1710
        FSUB             R2, R0, R1, R0   # 0x1714
        ST_LOCAL         R2, 52   # 0x1718
        LD_LOCAL         R1, 100   # 0x171c
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1720
        ST_PRED_LOCAL    1, 232   # 0x1724
        LD_LOCAL         R0, 144   # 0x1728
        SEL              R4, 0, R0, R1, R0   # 0x172c
        MOVI48           R0, 8388607   # 0x1730
        C_AND            R0, R4   # 0x1736
        MOVI48           R9, 8388607   # 0x1738
        MOVI48           R8, 1065353216   # 0x173e
        OR               R1, R0, R8, R0   # 0x1744
        RCP_F32          R3, R1, R0, R0   # 0x1748
        FNEG_F0          R0, R1, R0, R0   # 0x174c
        FFMA_F0          R5, R0, R3, R8   # 0x1750
        FFMA_ACC_F0      R3, R3, R5   # 0x1754
        FABS_F0          R5, R2, R0, R0   # 0x1756
        C_FMUL           R5, R13   # 0x175a
        FFMA_F0          R6, R0, R3, R8   # 0x175c
        FFMA_F0          R7, R3, R6, R3   # 0x1760
        AND              R3, R2, R12, R0   # 0x1764
        SETP_LT_U_NP     P2, R0, R3, R11   # 0x1768
        SEL              R6, 2, R5, R3, R0   # 0x176c
        AND              R5, R6, R9, R0   # 0x1770
        C_OR             R5, R8   # 0x1774
        FMUL             R8, R5, R7, R0   # 0x1776
        FFMA_F0          R9, R0, R8, R5   # 0x177a
        FFMA_F0          R7, R9, R7, R8   # 0x177e
        ADDI             R8, R7, -1   # 0x1782
        FSUB             R9, R7, R8, R0   # 0x1786
        MOVI48           R2, 1056964608   # 0x178a
        C_FMUL           R9, R2   # 0x1790
        FFMA_F0          R10, R0, R7, R5   # 0x1792
        FFMA_F0          R1, R1, R9, R10   # 0x1796
        ANDI             R9, R7, 1   # 0x179a
        SETP_NE_NPI      P1, R0, R9, 0   # 0x179e
        SEL              R9, 1, R8, R7, R0   # 0x17a2
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x17a6
        SEL              R9, 0, R9, R7, R0   # 0x17aa
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x17ae
        MOV_P            R9, 0, R8, R0, R0   # 0x17b2
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x17b6
        SEL              R1, 0, R9, R7, R0   # 0x17ba
        ADDI             R8, R7, 1   # 0x17be
        FSUB             R7, R8, R7, R0   # 0x17c2
        C_FMUL           R7, R2   # 0x17c6
        SEL              R9, 1, R8, R1, R0   # 0x17c8
        FFMA_F0          R7, R0, R7, R10   # 0x17cc
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x17d0
        SEL              R9, 0, R9, R1, R0   # 0x17d4
        MOVI             R11, 0   # 0x17d8
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x17dc
        MOV_P            R9, 0, R8, R0, R0   # 0x17e0
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x17e4
        MOVI48           R11, 8388608   # 0x17e8
        MOVI             R10, 0   # 0x17ee
        MOV_P            R1, 0, R9, R0, R0   # 0x17f2
        SHRI             R4, R4, 23   # 0x17f6
        MOVI             R2, 24   # 0x17fa
        LD_PRED_LOCAL    1, 232   # 0x17fe
        SEL              R7, 0, R2, R10, R0   # 0x1802
        SUB              R4, R7, R4, R0   # 0x1806
        SHRI             R6, R6, 23   # 0x180a
        SEL              R7, 2, R2, R10, R0   # 0x180e
        C_SUB            R6, R7   # 0x1812
        C_ADD            R4, R6   # 0x1814
        SHRI             R6, R1, 23   # 0x1816
        C_ADD            R4, R6   # 0x181a
        MOVI             R8, 1   # 0x181c
        SUB              R6, R8, R4, R0   # 0x1820
        SETP_LT_NP       P0, R0, R2, R6   # 0x1824
        ST_PRED_LOCAL    1, 232   # 0x1828
        MOV_P            R6, 0, R2, R0, R0   # 0x182c
        FFMA_ACC_F0      R5, R0, R1   # 0x1830
        MOVI48           R0, 8388607   # 0x1832
        C_AND            R1, R0   # 0x1838
        ADDI             R0, R6, -1   # 0x183a
        SHL              R0, R8, R0, R0   # 0x183e
        SHL              R7, R8, R6, R0   # 0x1842
        ADDI             R7, R7, -1   # 0x1846
        OR               R8, R1, R11, R0   # 0x184a
        C_AND            R7, R8   # 0x184e
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1850
        ST_PRED_LOCAL    1, 236   # 0x1854
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1858
        ST_PRED_LOCAL    1, 240   # 0x185c
        SHR              R0, R8, R6, R0   # 0x1860
        ANDI             R6, R0, 1   # 0x1864
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1868
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x186c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1870
        PAND             P0, 2, 0   # 0x1874
        POR              P0, 1, 0   # 0x1876
        LD_PRED_LOCAL    2, 236   # 0x1878
        PAND             P0, 1, 0   # 0x187c
        ADDI             R4, R4, -127   # 0x187e
        SHLI             R5, R4, 23   # 0x1882
        C_OR             R1, R5   # 0x1886
        LD_PRED_LOCAL    2, 232   # 0x1888
        POR              P0, 1, 0   # 0x188c
        MOVI48           R2, 1065353216   # 0x188e
        C_ADD            R1, R2   # 0x1894
        ADDI_P           R0, 0, R0, 1   # 0x1896
        LD_PRED_LOCAL    1, 232   # 0x189a
        MOV_P            R0, 0, R10, R0, R0   # 0x189e
        MOVI48           R2, 4294967169   # 0x18a2
        SETP_LT_NP       P0, R0, R2, R4   # 0x18a8
        MOV_P            R0, 0, R1, R0, R0   # 0x18ac
        MOVI             R1, 127   # 0x18b0
        SETP_LT_NP       P0, R0, R1, R4   # 0x18b4
        MOVI48           R4, 2139095040   # 0x18b8
        MOV_P            R0, 0, R4, R0, R0   # 0x18be
        LD_LOCAL         R5, 100   # 0x18c2
        SETP_EQ_NP       P1, R0, R5, R4   # 0x18c6
        MOV_P            R0, 1, R10, R0, R0   # 0x18ca
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x18ce
        MOV_P            R0, 0, R10, R0, R0   # 0x18d2
        LD_LOCAL         R1, 44   # 0x18d6
        LD_LOCAL         R2, 52   # 0x18da
        C_XOR            R1, R2   # 0x18de
        MOVI48           R2, 2147483648   # 0x18e0
        C_AND            R1, R2   # 0x18e6
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x18e8
        MOV_P            R0, 0, R4, R0, R0   # 0x18ec
        SETP_EQ_NP       P0, R0, R3, R4   # 0x18f0
        MOV_P            R0, 0, R4, R0, R0   # 0x18f4
        C_OR             R0, R1   # 0x18f8
        SEL              R1, 1, R12, R0, R0   # 0x18fa
        MOV_P            R0, 0, R1, R0, R0   # 0x18fe
        OR               R1, R3, R5, R0   # 0x1902
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1906
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x190a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x190e
        MOV_P            R0, 2, R12, R0, R0   # 0x1912
        MOV_P            R0, 0, R12, R0, R0   # 0x1916
        MOV_P            R0, 1, R12, R0, R0   # 0x191a
        MOVI             R2, 2   # 0x191e
        LD_LOCAL         R1, 12   # 0x1922
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1926
        LD_PRED_LOCAL    2, 24   # 0x192a
        BRA_PRED         0, L1b5a   # 0x192e
        BRA              L1b62   # 0x1932
L1936:  LD_LOCAL         R1, 100   # 0x1936
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x193a
        ST_PRED_LOCAL    1, 232   # 0x193e
        LD_LOCAL         R0, 144   # 0x1942
        SEL              R4, 0, R0, R1, R0   # 0x1946
        MOVI48           R0, 8388607   # 0x194a
        C_AND            R0, R4   # 0x1950
        MOVI48           R9, 8388607   # 0x1952
        MOVI48           R8, 1065353216   # 0x1958
        OR               R1, R0, R8, R0   # 0x195e
        RCP_F32          R2, R1, R0, R0   # 0x1962
        FNEG_F0          R0, R1, R0, R0   # 0x1966
        FFMA_F0          R3, R0, R2, R8   # 0x196a
        FFMA_ACC_F0      R2, R2, R3   # 0x196e
        LD_LOCAL         R3, 32   # 0x1970
        FSUB             R3, R8, R3, R0   # 0x1974
        ST_LOCAL         R3, 52   # 0x1978
        FABS_F0          R5, R3, R0, R0   # 0x197c
        C_FMUL           R5, R13   # 0x1980
        FFMA_F0          R6, R0, R2, R8   # 0x1982
        FFMA_F0          R7, R2, R6, R2   # 0x1986
        AND              R2, R3, R12, R0   # 0x198a
        SETP_LT_U_NP     P2, R0, R2, R11   # 0x198e
        SEL              R6, 2, R5, R2, R0   # 0x1992
        AND              R5, R6, R9, R0   # 0x1996
        C_OR             R5, R8   # 0x199a
        FMUL             R8, R5, R7, R0   # 0x199c
        FFMA_F0          R9, R0, R8, R5   # 0x19a0
        FFMA_F0          R7, R9, R7, R8   # 0x19a4
        ADDI             R8, R7, -1   # 0x19a8
        FSUB             R9, R7, R8, R0   # 0x19ac
        MOVI48           R3, 1056964608   # 0x19b0
        C_FMUL           R9, R3   # 0x19b6
        FFMA_F0          R10, R0, R7, R5   # 0x19b8
        FFMA_F0          R1, R1, R9, R10   # 0x19bc
        ANDI             R9, R7, 1   # 0x19c0
        SETP_NE_NPI      P1, R0, R9, 0   # 0x19c4
        SEL              R9, 1, R8, R7, R0   # 0x19c8
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x19cc
        SEL              R9, 0, R9, R7, R0   # 0x19d0
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x19d4
        MOV_P            R9, 0, R8, R0, R0   # 0x19d8
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x19dc
        SEL              R1, 0, R9, R7, R0   # 0x19e0
        ADDI             R8, R7, 1   # 0x19e4
        FSUB             R7, R8, R7, R0   # 0x19e8
        C_FMUL           R7, R3   # 0x19ec
        SEL              R9, 1, R8, R1, R0   # 0x19ee
        FFMA_F0          R7, R0, R7, R10   # 0x19f2
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x19f6
        SEL              R9, 0, R9, R1, R0   # 0x19fa
        MOVI             R11, 0   # 0x19fe
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1a02
        MOV_P            R9, 0, R8, R0, R0   # 0x1a06
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1a0a
        MOVI48           R11, 8388608   # 0x1a0e
        MOVI             R10, 0   # 0x1a14
        MOV_P            R1, 0, R9, R0, R0   # 0x1a18
        SHRI             R4, R4, 23   # 0x1a1c
        MOVI             R3, 24   # 0x1a20
        LD_PRED_LOCAL    1, 232   # 0x1a24
        SEL              R7, 0, R3, R10, R0   # 0x1a28
        SUB              R4, R7, R4, R0   # 0x1a2c
        SHRI             R6, R6, 23   # 0x1a30
        SEL              R7, 2, R3, R10, R0   # 0x1a34
        C_SUB            R6, R7   # 0x1a38
        C_ADD            R4, R6   # 0x1a3a
        SHRI             R6, R1, 23   # 0x1a3c
        C_ADD            R4, R6   # 0x1a40
        MOVI             R8, 1   # 0x1a42
        SUB              R6, R8, R4, R0   # 0x1a46
        SETP_LT_NP       P0, R0, R3, R6   # 0x1a4a
        ST_PRED_LOCAL    1, 232   # 0x1a4e
        MOV_P            R6, 0, R3, R0, R0   # 0x1a52
        FFMA_ACC_F0      R5, R0, R1   # 0x1a56
        MOVI48           R0, 8388607   # 0x1a58
        C_AND            R1, R0   # 0x1a5e
        ADDI             R0, R6, -1   # 0x1a60
        SHL              R0, R8, R0, R0   # 0x1a64
        SHL              R7, R8, R6, R0   # 0x1a68
        ADDI             R7, R7, -1   # 0x1a6c
        OR               R8, R1, R11, R0   # 0x1a70
        C_AND            R7, R8   # 0x1a74
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1a76
        ST_PRED_LOCAL    1, 236   # 0x1a7a
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1a7e
        ST_PRED_LOCAL    1, 240   # 0x1a82
        SHR              R0, R8, R6, R0   # 0x1a86
        ANDI             R6, R0, 1   # 0x1a8a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1a8e
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1a92
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1a96
        PAND             P0, 2, 0   # 0x1a9a
        POR              P0, 1, 0   # 0x1a9c
        LD_PRED_LOCAL    2, 236   # 0x1a9e
        PAND             P0, 1, 0   # 0x1aa2
        ADDI             R4, R4, -127   # 0x1aa4
        SHLI             R5, R4, 23   # 0x1aa8
        C_OR             R1, R5   # 0x1aac
        LD_PRED_LOCAL    2, 232   # 0x1aae
        POR              P0, 1, 0   # 0x1ab2
        MOVI48           R3, 1065353216   # 0x1ab4
        C_ADD            R1, R3   # 0x1aba
        ADDI_P           R0, 0, R0, 1   # 0x1abc
        LD_PRED_LOCAL    1, 232   # 0x1ac0
        MOV_P            R0, 0, R10, R0, R0   # 0x1ac4
        MOVI48           R3, 4294967169   # 0x1ac8
        SETP_LT_NP       P0, R0, R3, R4   # 0x1ace
        MOV_P            R0, 0, R1, R0, R0   # 0x1ad2
        MOVI             R1, 127   # 0x1ad6
        SETP_LT_NP       P0, R0, R1, R4   # 0x1ada
        MOVI48           R4, 2139095040   # 0x1ade
        MOV_P            R0, 0, R4, R0, R0   # 0x1ae4
        LD_LOCAL         R5, 100   # 0x1ae8
        SETP_EQ_NP       P1, R0, R5, R4   # 0x1aec
        MOV_P            R0, 1, R10, R0, R0   # 0x1af0
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x1af4
        MOV_P            R0, 0, R10, R0, R0   # 0x1af8
        LD_LOCAL         R1, 44   # 0x1afc
        LD_LOCAL         R3, 52   # 0x1b00
        C_XOR            R1, R3   # 0x1b04
        MOVI48           R3, 2147483648   # 0x1b06
        C_AND            R1, R3   # 0x1b0c
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x1b0e
        MOV_P            R0, 0, R4, R0, R0   # 0x1b12
        SETP_EQ_NP       P0, R0, R2, R4   # 0x1b16
        MOV_P            R0, 0, R4, R0, R0   # 0x1b1a
        C_OR             R0, R1   # 0x1b1e
        SEL              R1, 1, R12, R0, R0   # 0x1b20
        MOV_P            R0, 0, R1, R0, R0   # 0x1b24
        OR               R1, R2, R5, R0   # 0x1b28
        SETP_LT_U_NP     P1, R0, R4, R2   # 0x1b2c
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x1b30
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1b34
        MOV_P            R0, 2, R12, R0, R0   # 0x1b38
        MOV_P            R0, 0, R12, R0, R0   # 0x1b3c
        MOV_P            R0, 1, R12, R0, R0   # 0x1b40
        LD_LOCAL         R1, 12   # 0x1b44
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1b48
        LD_PRED_LOCAL    2, 24   # 0x1b4c
        PXOR             P0, 0, 1   # 0x1b50
        MOVI             R2, 3   # 0x1b52
        BRA_PRED         0, L1b62   # 0x1b56
L1b5a:  ST_LOCAL         R0, 12   # 0x1b5a
        ST_LOCAL         R2, 48   # 0x1b5e
L1b62:  LD_LOCAL         R0, 20   # 0x1b62
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1b66
        PXOR             P0, 0, 1   # 0x1b6a
        BRA_PRED         0, L1da2   # 0x1b6c
        MOVI48           R0, 3212836864   # 0x1b70
        LD_LOCAL         R1, 24   # 0x1b76
        FSUB             R2, R0, R1, R0   # 0x1b7a
        ST_LOCAL         R2, 52   # 0x1b7e
        LD_LOCAL         R1, 96   # 0x1b82
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1b86
        ST_PRED_LOCAL    1, 232   # 0x1b8a
        LD_LOCAL         R0, 140   # 0x1b8e
        SEL              R4, 0, R0, R1, R0   # 0x1b92
        MOVI48           R0, 8388607   # 0x1b96
        C_AND            R0, R4   # 0x1b9c
        MOVI48           R9, 8388607   # 0x1b9e
        MOVI48           R8, 1065353216   # 0x1ba4
        OR               R1, R0, R8, R0   # 0x1baa
        RCP_F32          R3, R1, R0, R0   # 0x1bae
        FNEG_F0          R0, R1, R0, R0   # 0x1bb2
        FFMA_F0          R5, R0, R3, R8   # 0x1bb6
        FFMA_ACC_F0      R3, R3, R5   # 0x1bba
        FABS_F0          R5, R2, R0, R0   # 0x1bbc
        C_FMUL           R5, R13   # 0x1bc0
        FFMA_F0          R6, R0, R3, R8   # 0x1bc2
        FFMA_F0          R7, R3, R6, R3   # 0x1bc6
        AND              R3, R2, R12, R0   # 0x1bca
        SETP_LT_U_NP     P2, R0, R3, R11   # 0x1bce
        SEL              R6, 2, R5, R3, R0   # 0x1bd2
        AND              R5, R6, R9, R0   # 0x1bd6
        C_OR             R5, R8   # 0x1bda
        FMUL             R8, R5, R7, R0   # 0x1bdc
        FFMA_F0          R9, R0, R8, R5   # 0x1be0
        FFMA_F0          R7, R9, R7, R8   # 0x1be4
        ADDI             R8, R7, -1   # 0x1be8
        FSUB             R9, R7, R8, R0   # 0x1bec
        MOVI48           R2, 1056964608   # 0x1bf0
        C_FMUL           R9, R2   # 0x1bf6
        FFMA_F0          R10, R0, R7, R5   # 0x1bf8
        FFMA_F0          R1, R1, R9, R10   # 0x1bfc
        ANDI             R9, R7, 1   # 0x1c00
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1c04
        SEL              R9, 1, R8, R7, R0   # 0x1c08
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1c0c
        SEL              R9, 0, R9, R7, R0   # 0x1c10
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1c14
        MOV_P            R9, 0, R8, R0, R0   # 0x1c18
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1c1c
        SEL              R1, 0, R9, R7, R0   # 0x1c20
        ADDI             R8, R7, 1   # 0x1c24
        FSUB             R7, R8, R7, R0   # 0x1c28
        C_FMUL           R7, R2   # 0x1c2c
        SEL              R9, 1, R8, R1, R0   # 0x1c2e
        FFMA_F0          R7, R0, R7, R10   # 0x1c32
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1c36
        SEL              R9, 0, R9, R1, R0   # 0x1c3a
        MOVI             R11, 0   # 0x1c3e
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1c42
        MOV_P            R9, 0, R8, R0, R0   # 0x1c46
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1c4a
        MOVI48           R11, 8388608   # 0x1c4e
        MOVI             R10, 0   # 0x1c54
        MOV_P            R1, 0, R9, R0, R0   # 0x1c58
        SHRI             R4, R4, 23   # 0x1c5c
        MOVI             R2, 24   # 0x1c60
        LD_PRED_LOCAL    1, 232   # 0x1c64
        SEL              R7, 0, R2, R10, R0   # 0x1c68
        SUB              R4, R7, R4, R0   # 0x1c6c
        SHRI             R6, R6, 23   # 0x1c70
        SEL              R7, 2, R2, R10, R0   # 0x1c74
        C_SUB            R6, R7   # 0x1c78
        C_ADD            R4, R6   # 0x1c7a
        SHRI             R6, R1, 23   # 0x1c7c
        C_ADD            R4, R6   # 0x1c80
        MOVI             R8, 1   # 0x1c82
        SUB              R6, R8, R4, R0   # 0x1c86
        SETP_LT_NP       P0, R0, R2, R6   # 0x1c8a
        ST_PRED_LOCAL    1, 232   # 0x1c8e
        MOV_P            R6, 0, R2, R0, R0   # 0x1c92
        FFMA_ACC_F0      R5, R0, R1   # 0x1c96
        MOVI48           R0, 8388607   # 0x1c98
        C_AND            R1, R0   # 0x1c9e
        ADDI             R0, R6, -1   # 0x1ca0
        SHL              R0, R8, R0, R0   # 0x1ca4
        SHL              R7, R8, R6, R0   # 0x1ca8
        ADDI             R7, R7, -1   # 0x1cac
        OR               R8, R1, R11, R0   # 0x1cb0
        C_AND            R7, R8   # 0x1cb4
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1cb6
        ST_PRED_LOCAL    1, 236   # 0x1cba
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1cbe
        ST_PRED_LOCAL    1, 240   # 0x1cc2
        SHR              R0, R8, R6, R0   # 0x1cc6
        ANDI             R6, R0, 1   # 0x1cca
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1cce
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1cd2
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1cd6
        PAND             P0, 2, 0   # 0x1cda
        POR              P0, 1, 0   # 0x1cdc
        LD_PRED_LOCAL    2, 236   # 0x1cde
        PAND             P0, 1, 0   # 0x1ce2
        ADDI             R4, R4, -127   # 0x1ce4
        SHLI             R5, R4, 23   # 0x1ce8
        C_OR             R1, R5   # 0x1cec
        LD_PRED_LOCAL    2, 232   # 0x1cee
        POR              P0, 1, 0   # 0x1cf2
        MOVI48           R2, 1065353216   # 0x1cf4
        C_ADD            R1, R2   # 0x1cfa
        ADDI_P           R0, 0, R0, 1   # 0x1cfc
        LD_PRED_LOCAL    1, 232   # 0x1d00
        MOV_P            R0, 0, R10, R0, R0   # 0x1d04
        MOVI48           R2, 4294967169   # 0x1d08
        SETP_LT_NP       P0, R0, R2, R4   # 0x1d0e
        MOV_P            R0, 0, R1, R0, R0   # 0x1d12
        MOVI             R1, 127   # 0x1d16
        SETP_LT_NP       P0, R0, R1, R4   # 0x1d1a
        MOVI48           R4, 2139095040   # 0x1d1e
        MOV_P            R0, 0, R4, R0, R0   # 0x1d24
        LD_LOCAL         R6, 96   # 0x1d28
        SETP_EQ_NP       P1, R0, R6, R4   # 0x1d2c
        MOV_P            R0, 1, R10, R0, R0   # 0x1d30
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1d34
        MOV_P            R0, 0, R10, R0, R0   # 0x1d38
        LD_LOCAL         R5, 20   # 0x1d3c
        LD_LOCAL         R1, 52   # 0x1d40
        C_XOR            R1, R5   # 0x1d44
        MOVI48           R2, 2147483648   # 0x1d46
        C_AND            R1, R2   # 0x1d4c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x1d4e
        MOV_P            R0, 0, R4, R0, R0   # 0x1d52
        SETP_EQ_NP       P0, R0, R3, R4   # 0x1d56
        MOV_P            R0, 0, R4, R0, R0   # 0x1d5a
        C_OR             R0, R1   # 0x1d5e
        SEL              R1, 1, R12, R0, R0   # 0x1d60
        MOV_P            R0, 0, R1, R0, R0   # 0x1d64
        OR               R1, R3, R6, R0   # 0x1d68
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1d6c
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x1d70
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1d74
        MOV_P            R0, 2, R12, R0, R0   # 0x1d78
        MOV_P            R0, 0, R12, R0, R0   # 0x1d7c
        MOV_P            R0, 1, R12, R0, R0   # 0x1d80
        MOVI             R2, 4   # 0x1d84
        LD_LOCAL         R1, 12   # 0x1d88
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1d8c
        LD_PRED_LOCAL    4, 20   # 0x1d90
        C_MOV            R1, R5   # 0x1d94
        LD_LOCAL         R3, 48   # 0x1d96
        BRA_PRED         0, L1fd2   # 0x1d9a
        BRA              L1fd8   # 0x1d9e
L1da2:  MOVI48           R0, 1082130432   # 0x1da2
        LD_LOCAL         R1, 24   # 0x1da8
        FSUB             R2, R0, R1, R0   # 0x1dac
        ST_LOCAL         R2, 52   # 0x1db0
        LD_LOCAL         R1, 96   # 0x1db4
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x1db8
        ST_PRED_LOCAL    1, 232   # 0x1dbc
        LD_LOCAL         R0, 140   # 0x1dc0
        SEL              R4, 0, R0, R1, R0   # 0x1dc4
        MOVI48           R0, 8388607   # 0x1dc8
        C_AND            R0, R4   # 0x1dce
        MOVI48           R9, 8388607   # 0x1dd0
        MOVI48           R8, 1065353216   # 0x1dd6
        OR               R1, R0, R8, R0   # 0x1ddc
        RCP_F32          R3, R1, R0, R0   # 0x1de0
        FNEG_F0          R0, R1, R0, R0   # 0x1de4
        FFMA_F0          R5, R0, R3, R8   # 0x1de8
        FFMA_ACC_F0      R3, R3, R5   # 0x1dec
        FABS_F0          R5, R2, R0, R0   # 0x1dee
        C_FMUL           R5, R13   # 0x1df2
        FFMA_F0          R6, R0, R3, R8   # 0x1df4
        FFMA_F0          R7, R3, R6, R3   # 0x1df8
        AND              R3, R2, R12, R0   # 0x1dfc
        SETP_LT_U_NP     P2, R0, R3, R11   # 0x1e00
        SEL              R6, 2, R5, R3, R0   # 0x1e04
        AND              R5, R6, R9, R0   # 0x1e08
        C_OR             R5, R8   # 0x1e0c
        FMUL             R8, R5, R7, R0   # 0x1e0e
        FFMA_F0          R9, R0, R8, R5   # 0x1e12
        FFMA_F0          R7, R9, R7, R8   # 0x1e16
        ADDI             R8, R7, -1   # 0x1e1a
        FSUB             R9, R7, R8, R0   # 0x1e1e
        MOVI48           R2, 1056964608   # 0x1e22
        C_FMUL           R9, R2   # 0x1e28
        FFMA_F0          R10, R0, R7, R5   # 0x1e2a
        FFMA_F0          R1, R1, R9, R10   # 0x1e2e
        ANDI             R9, R7, 1   # 0x1e32
        SETP_NE_NPI      P1, R0, R9, 0   # 0x1e36
        SEL              R9, 1, R8, R7, R0   # 0x1e3a
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x1e3e
        SEL              R9, 0, R9, R7, R0   # 0x1e42
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x1e46
        MOV_P            R9, 0, R8, R0, R0   # 0x1e4a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1e4e
        SEL              R1, 0, R9, R7, R0   # 0x1e52
        ADDI             R8, R7, 1   # 0x1e56
        FSUB             R7, R8, R7, R0   # 0x1e5a
        C_FMUL           R7, R2   # 0x1e5e
        SEL              R9, 1, R8, R1, R0   # 0x1e60
        FFMA_F0          R7, R0, R7, R10   # 0x1e64
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x1e68
        SEL              R9, 0, R9, R1, R0   # 0x1e6c
        MOVI             R11, 0   # 0x1e70
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x1e74
        MOV_P            R9, 0, R8, R0, R0   # 0x1e78
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x1e7c
        MOVI48           R11, 8388608   # 0x1e80
        MOVI             R10, 0   # 0x1e86
        MOV_P            R1, 0, R9, R0, R0   # 0x1e8a
        SHRI             R4, R4, 23   # 0x1e8e
        MOVI             R2, 24   # 0x1e92
        LD_PRED_LOCAL    1, 232   # 0x1e96
        SEL              R7, 0, R2, R10, R0   # 0x1e9a
        SUB              R4, R7, R4, R0   # 0x1e9e
        SHRI             R6, R6, 23   # 0x1ea2
        SEL              R7, 2, R2, R10, R0   # 0x1ea6
        C_SUB            R6, R7   # 0x1eaa
        C_ADD            R4, R6   # 0x1eac
        SHRI             R6, R1, 23   # 0x1eae
        C_ADD            R4, R6   # 0x1eb2
        MOVI             R8, 1   # 0x1eb4
        SUB              R6, R8, R4, R0   # 0x1eb8
        SETP_LT_NP       P0, R0, R2, R6   # 0x1ebc
        ST_PRED_LOCAL    1, 232   # 0x1ec0
        MOV_P            R6, 0, R2, R0, R0   # 0x1ec4
        FFMA_ACC_F0      R5, R0, R1   # 0x1ec8
        MOVI48           R0, 8388607   # 0x1eca
        C_AND            R1, R0   # 0x1ed0
        ADDI             R0, R6, -1   # 0x1ed2
        SHL              R0, R8, R0, R0   # 0x1ed6
        SHL              R7, R8, R6, R0   # 0x1eda
        ADDI             R7, R7, -1   # 0x1ede
        OR               R8, R1, R11, R0   # 0x1ee2
        C_AND            R7, R8   # 0x1ee6
        SETP_LT_U_NP     P0, R0, R0, R7   # 0x1ee8
        ST_PRED_LOCAL    1, 236   # 0x1eec
        SETP_EQ_NP       P0, R0, R7, R0   # 0x1ef0
        ST_PRED_LOCAL    1, 240   # 0x1ef4
        SHR              R0, R8, R6, R0   # 0x1ef8
        ANDI             R6, R0, 1   # 0x1efc
        SETP_NE_NPI      P0, R0, R6, 0   # 0x1f00
        SETP_LT_F_NP     P1, R0, R10, R5   # 0x1f04
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1f08
        PAND             P0, 2, 0   # 0x1f0c
        POR              P0, 1, 0   # 0x1f0e
        LD_PRED_LOCAL    2, 236   # 0x1f10
        PAND             P0, 1, 0   # 0x1f14
        ADDI             R4, R4, -127   # 0x1f16
        SHLI             R5, R4, 23   # 0x1f1a
        C_OR             R1, R5   # 0x1f1e
        LD_PRED_LOCAL    2, 232   # 0x1f20
        POR              P0, 1, 0   # 0x1f24
        MOVI48           R2, 1065353216   # 0x1f26
        C_ADD            R1, R2   # 0x1f2c
        ADDI_P           R0, 0, R0, 1   # 0x1f2e
        LD_PRED_LOCAL    1, 232   # 0x1f32
        MOV_P            R0, 0, R10, R0, R0   # 0x1f36
        MOVI48           R2, 4294967169   # 0x1f3a
        SETP_LT_NP       P0, R0, R2, R4   # 0x1f40
        MOV_P            R0, 0, R1, R0, R0   # 0x1f44
        MOVI             R1, 127   # 0x1f48
        SETP_LT_NP       P0, R0, R1, R4   # 0x1f4c
        MOVI48           R4, 2139095040   # 0x1f50
        MOV_P            R0, 0, R4, R0, R0   # 0x1f56
        LD_LOCAL         R6, 96   # 0x1f5a
        SETP_EQ_NP       P1, R0, R6, R4   # 0x1f5e
        MOV_P            R0, 1, R10, R0, R0   # 0x1f62
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1f66
        MOV_P            R0, 0, R10, R0, R0   # 0x1f6a
        LD_LOCAL         R5, 20   # 0x1f6e
        LD_LOCAL         R1, 52   # 0x1f72
        C_XOR            R1, R5   # 0x1f76
        MOVI48           R2, 2147483648   # 0x1f78
        C_AND            R1, R2   # 0x1f7e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x1f80
        MOV_P            R0, 0, R4, R0, R0   # 0x1f84
        SETP_EQ_NP       P0, R0, R3, R4   # 0x1f88
        MOV_P            R0, 0, R4, R0, R0   # 0x1f8c
        C_OR             R0, R1   # 0x1f90
        SEL              R1, 1, R12, R0, R0   # 0x1f92
        MOV_P            R0, 0, R1, R0, R0   # 0x1f96
        OR               R1, R3, R6, R0   # 0x1f9a
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x1f9e
        SETP_LT_U_NP     P0, R0, R4, R6   # 0x1fa2
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1fa6
        MOV_P            R0, 2, R12, R0, R0   # 0x1faa
        MOV_P            R0, 0, R12, R0, R0   # 0x1fae
        MOV_P            R0, 1, R12, R0, R0   # 0x1fb2
        LD_LOCAL         R1, 12   # 0x1fb6
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x1fba
        LD_PRED_LOCAL    4, 20   # 0x1fbe
        PXOR             P0, 0, 2   # 0x1fc2
        MOVI             R2, 5   # 0x1fc4
        C_MOV            R1, R5   # 0x1fc8
        LD_LOCAL         R3, 48   # 0x1fca
        BRA_PRED         0, L1fd8   # 0x1fce
L1fd2:  ST_LOCAL         R0, 12   # 0x1fd2
        C_MOV            R3, R2   # 0x1fd6
L1fd8:  MOVI             R0, 2   # 0x1fd8
        SETP_LT_NP       P0, R0, R0, R3   # 0x1fdc
        LD_LOCAL         R4, 108   # 0x1fe0
        LD_LOCAL         R5, 112   # 0x1fe4
        LD_LOCAL         R6, 124   # 0x1fe8
        LD_LOCAL         R11, 84   # 0x1fec
        LD_LOCAL         R8, 92   # 0x1ff0
        LD_LOCAL         R9, 116   # 0x1ff4
        BRA_PRED         0, L2022   # 0x1ff8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x1ffc
        LD_LOCAL         R2, 16   # 0x2000
        BRA_PRED         0, L205c   # 0x2004
        SETP_EQ_NPI      P0, R0, R3, 1   # 0x2008
        BRA_PRED         0, L2096   # 0x200c
        C_MOV            R7, R3   # 0x2010
        SETP_EQ_NPI      P1, R0, R3, 2   # 0x2012
        BRA_PRED         5, L20dc   # 0x2016
        MOVI48           R4, 1065353216   # 0x201a
        C_BRA            L207e   # 0x2020
L2022:  SETP_EQ_NPI      P0, R0, R3, 3   # 0x2022
        LD_LOCAL         R2, 16   # 0x2026
        BRA_PRED         0, L2076   # 0x202a
        SETP_EQ_NPI      P0, R0, R3, 4   # 0x202e
        BRA_PRED         0, L20ba   # 0x2032
        C_MOV            R7, R3   # 0x2036
        SETP_EQ_NPI      P1, R0, R3, 5   # 0x2038
        BRA_PRED         5, L20dc   # 0x203c
        MOVI48           R5, 3212836864   # 0x2040
        MOVI             R11, 0   # 0x2046
        MOVI             R8, 0   # 0x204a
        MOVI             R9, 0   # 0x204e
        MOVI             R6, 0   # 0x2052
        MOVI             R4, 0   # 0x2056
        C_BRA            L20dc   # 0x205a
L205c:  C_MOV            R7, R3   # 0x205c
        MOVI             R4, 0   # 0x205e
        MOVI48           R6, 1065353216   # 0x2062
        MOVI48           R8, 1048576000   # 0x2068
        MOVI48           R11, 1061158912   # 0x206e
        C_BRA            L20ae   # 0x2074
L2076:  C_MOV            R7, R3   # 0x2076
        MOVI48           R4, 3212836864   # 0x2078
L207e:  MOVI             R6, 0   # 0x207e
        MOVI48           R11, 1061158912   # 0x2082
        MOVI48           R8, 1061158912   # 0x2088
        MOVI48           R9, 1061158912   # 0x208e
        C_BRA            L20b4   # 0x2094
L2096:  C_MOV            R7, R3   # 0x2096
        MOVI             R4, 0   # 0x2098
        MOVI48           R6, 3212836864   # 0x209c
        MOVI48           R8, 1061158912   # 0x20a2
        MOVI48           R11, 1048576000   # 0x20a8
L20ae:  MOVI48           R9, 1048576000   # 0x20ae
L20b4:  MOVI             R5, 0   # 0x20b4
        C_BRA            L20dc   # 0x20b8
L20ba:  C_MOV            R7, R3   # 0x20ba
        MOVI48           R5, 1065353216   # 0x20bc
        MOVI             R6, 0   # 0x20c2
        MOVI48           R11, 1061158912   # 0x20c6
        MOVI48           R8, 1061158912   # 0x20cc
        MOVI48           R9, 1061158912   # 0x20d2
        MOVI             R4, 0   # 0x20d8
L20dc:  ST_LOCAL         R11, 84   # 0x20dc
        ST_LOCAL         R8, 92   # 0x20e0
        LD_LOCAL         R0, 24   # 0x20e4
        LD_LOCAL         R3, 12   # 0x20e8
        FFMA_F0          R8, R1, R3, R0   # 0x20ec
        LD_LOCAL         R0, 32   # 0x20f0
        LD_LOCAL         R1, 44   # 0x20f4
        FFMA_F0          R11, R1, R3, R0   # 0x20f8
        LD_LOCAL         R0, 36   # 0x20fc
        FFMA_F0          R3, R2, R3, R0   # 0x2100
        MOVI48           R0, 4294967295   # 0x2104
        SETP_LT_NP       P0, R0, R0, R7   # 0x210a
        ST_LOCAL         R3, 48   # 0x210e
        ST_LOCAL         R11, 52   # 0x2112
        ST_LOCAL         R8, 56   # 0x2116
        BRA_PRED         4, L2132   # 0x211a
        MOVI             R0, 0   # 0x211e
        ST_LOCAL         R0, 40   # 0x2122
        MOVI             R3, 0   # 0x2126
        MOVI             R11, 0   # 0x212a
        BRA              L23fe   # 0x212e
L2132:  MOVI             R0, 2   # 0x2132
        LD_GLOBAL        R1, R0, 28   # 0x2136
        LD_LOCAL         R0, 40   # 0x213a
        ST_LOCAL         R0, 40   # 0x213e
        MULI             R4, R0, 40   # 0x2142
        ST_LOCAL         R4, 60   # 0x2146
        LD_GLOBAL_IDX    R0, R1, R4, 0, 8   # 0x214a
        FSUB             R5, R8, R0, R0   # 0x214e
        ST_LOCAL         R5, 112   # 0x2152
        LD_GLOBAL_IDX    R0, R1, R4, 0, 4   # 0x2156
        FSUB             R2, R11, R0, R0   # 0x215a
        ST_LOCAL         R2, 108   # 0x215e
        LD_GLOBAL_IDX    R0, R1, R4, 0, 0   # 0x2162
        FSUB             R0, R3, R0, R0   # 0x2166
        ST_LOCAL         R0, 12   # 0x216a
        FMUL             R0, R0, R0, R0   # 0x216e
        FFMA_ACC_F0      R0, R2, R2   # 0x2172
        FFMA_ACC_F0      R0, R5, R5   # 0x2174
        FMUL             R4, R0, R13, R0   # 0x2176
        MOVI48           R11, 8388608   # 0x217a
        SETP_LT_U_NP     P0, R0, R0, R11   # 0x2180
        SEL              R4, 0, R4, R0, R0   # 0x2184
        MOVI             R2, 24   # 0x2188
        SEL              R5, 0, R2, R10, R0   # 0x218c
        SHRI             R6, R4, 23   # 0x2190
        SUB              R5, R6, R5, R0   # 0x2194
        MOVI48           R2, 8388607   # 0x2198
        C_AND            R4, R2   # 0x219e
        MOVI48           R10, 8388607   # 0x21a0
        ADDI             R5, R5, -127   # 0x21a6
        ANDI             R6, R5, 1   # 0x21aa
        SHLI             R6, R6, 23   # 0x21ae
        C_OR             R4, R6   # 0x21b2
        MOVI48           R2, 1065353216   # 0x21b4
        C_ADD            R4, R2   # 0x21ba
        RSQRT_F32        R6, R4, R0, R0   # 0x21bc
        FMUL             R7, R4, R6, R0   # 0x21c0
        MOVI48           R3, 1056964608   # 0x21c4
        C_FMUL           R6, R3   # 0x21ca
        FNEG_F0          R8, R7, R0, R0   # 0x21cc
        FFMA_F0          R8, R8, R6, R3   # 0x21d0
        FFMA_ACC_F0      R7, R7, R8   # 0x21d4
        FNEG_F0          R9, R7, R0, R0   # 0x21d6
        FFMA_ACC_F0      R4, R9, R7   # 0x21da
        FFMA_ACC_F0      R6, R6, R8   # 0x21dc
        FFMA_F0          R4, R4, R6, R7   # 0x21de
        ANDI             R5, R5, 1022   # 0x21e2
        SHLI             R5, R5, 22   # 0x21e6
        C_ADD            R4, R5   # 0x21ea
        MOVI48           R3, 2139095040   # 0x21ec
        SETP_EQ_NP       P0, R0, R0, R3   # 0x21f2
        MOV_P            R4, 0, R0, R0, R0   # 0x21f6
        AND              R5, R0, R12, R0   # 0x21fa
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x21fe
        MOV_P            R4, 0, R0, R0, R0   # 0x2202
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2206
        SEL              R0, 0, R12, R4, R0   # 0x220a
        SETP_NE_NPI      P0, R0, R5, 0   # 0x220e
        MOV_P            R4, 0, R0, R0, R0   # 0x2212
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x2216
        MOV_P            R4, 0, R12, R0, R0   # 0x221a
        AND              R5, R4, R12, R0   # 0x221e
        FMUL             R0, R5, R13, R0   # 0x2222
        SETP_LT_U_NP     P1, R0, R5, R11   # 0x2226
        SEL              R6, 1, R0, R5, R0   # 0x222a
        AND              R0, R6, R10, R0   # 0x222e
        OR               R7, R0, R2, R0   # 0x2232
        RCP_F32          R8, R7, R0, R0   # 0x2236
        FNEG_F0          R0, R7, R0, R0   # 0x223a
        FFMA_F0          R9, R0, R8, R2   # 0x223e
        FFMA_ACC_F0      R8, R8, R9   # 0x2242
        FFMA_F0          R9, R0, R8, R2   # 0x2244
        FFMA_ACC_F0      R8, R8, R9   # 0x2248
        FFMA_F0          R9, R0, R8, R2   # 0x224a
        FFMA_ACC_F0      R8, R9, R8   # 0x224e
        ADDI             R9, R8, -1   # 0x2250
        MOVI             R13, 0   # 0x2254
        FSUB             R10, R8, R9, R0   # 0x2258
        MOVI48           R3, 1056964608   # 0x225c
        C_FMUL           R10, R3   # 0x2262
        FFMA_F0          R11, R0, R8, R2   # 0x2264
        FFMA_F0          R7, R7, R10, R11   # 0x2268
        ANDI             R10, R8, 1   # 0x226c
        SETP_NE_NPI      P2, R0, R10, 0   # 0x2270
        SEL              R10, 2, R9, R8, R0   # 0x2274
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x2278
        SEL              R10, 0, R10, R8, R0   # 0x227c
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x2280
        MOV_P            R10, 0, R9, R0, R0   # 0x2284
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x2288
        SEL              R7, 0, R10, R8, R0   # 0x228c
        ADDI             R9, R8, 1   # 0x2290
        FSUB             R8, R9, R8, R0   # 0x2294
        C_FMUL           R8, R3   # 0x2298
        SEL              R10, 2, R9, R7, R0   # 0x229a
        FFMA_F0          R8, R0, R8, R11   # 0x229e
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x22a2
        SEL              R10, 0, R10, R7, R0   # 0x22a6
        SETP_LT_F_NP     P0, R0, R13, R8   # 0x22aa
        MOV_P            R10, 0, R9, R0, R0   # 0x22ae
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x22b2
        MOV_P            R7, 0, R10, R0, R0   # 0x22b6
        SHRI             R6, R6, 23   # 0x22ba
        MOVI             R3, 24   # 0x22be
        SEL              R8, 1, R3, R13, R0   # 0x22c2
        MOVI48           R13, 1266679808   # 0x22c6
        SUB              R6, R8, R6, R0   # 0x22cc
        SHRI             R8, R7, 23   # 0x22d0
        C_ADD            R6, R8   # 0x22d4
        MOVI48           R8, 4294967170   # 0x22d6
        C_SUB            R8, R6   # 0x22dc
        SETP_LT_NP       P0, R0, R3, R8   # 0x22de
        ST_PRED_LOCAL    1, 232   # 0x22e2
        MOV_P            R8, 0, R3, R0, R0   # 0x22e6
        FFMA_F0          R9, R0, R7, R2   # 0x22ea
        MOVI48           R0, 8388607   # 0x22ee
        C_AND            R7, R0   # 0x22f4
        ADDI             R0, R8, -1   # 0x22f6
        MOVI             R11, 1   # 0x22fa
        SHL              R10, R11, R0, R0   # 0x22fe
        C_SHL            R11, R8   # 0x2302
        MOVI48           R0, 8388608   # 0x2304
        OR               R12, R7, R0, R0   # 0x230a
        SHR              R0, R12, R8, R0   # 0x230e
        ADDI             R8, R11, -1   # 0x2312
        C_AND            R8, R12   # 0x2316
        MOVI48           R12, 2147483647   # 0x2318
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x231e
        ST_PRED_LOCAL    1, 236   # 0x2322
        LD_LOCAL         R3, 20   # 0x2326
        SETP_EQ_NP       P0, R0, R8, R10   # 0x232a
        ST_PRED_LOCAL    1, 240   # 0x232e
        MOVI             R3, 0   # 0x2332
        SHLI             R8, R6, 23   # 0x2336
        C_OR             R7, R8   # 0x233a
        ANDI             R8, R0, 1   # 0x233c
        SETP_NE_NPI      P0, R0, R8, 0   # 0x2340
        SETP_LT_F_NP     P1, R0, R3, R9   # 0x2344
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x2348
        PAND             P0, 2, 0   # 0x234c
        LD_PRED_LOCAL    4, 20   # 0x234e
        POR              P0, 1, 0   # 0x2352
        LD_PRED_LOCAL    2, 236   # 0x2354
        PAND             P0, 1, 0   # 0x2358
        C_ADD            R7, R2   # 0x235a
        LD_PRED_LOCAL    2, 232   # 0x235c
        POR              P0, 1, 0   # 0x2360
        ADDI_P           R0, 0, R0, 1   # 0x2362
        LD_PRED_LOCAL    1, 232   # 0x2366
        MOV_P            R0, 0, R3, R0, R0   # 0x236a
        MOVI48           R2, 4294967169   # 0x236e
        SETP_LT_NP       P0, R0, R2, R6   # 0x2374
        MOV_P            R0, 0, R7, R0, R0   # 0x2378
        MOVI             R2, 127   # 0x237c
        SETP_LT_NP       P0, R0, R2, R6   # 0x2380
        MOVI48           R2, 2139095040   # 0x2384
        MOV_P            R0, 0, R2, R0, R0   # 0x238a
        SETP_EQ_NP       P0, R0, R5, R2   # 0x238e
        MOV_P            R0, 0, R3, R0, R0   # 0x2392
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x2396
        MOV_P            R0, 0, R2, R0, R0   # 0x239a
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x239e
        LD_LOCAL         R5, 112   # 0x23a2
        MOVI48           R2, 2147483648   # 0x23a6
        C_AND            R4, R2   # 0x23ac
        LD_LOCAL         R2, 16   # 0x23ae
        OR               R6, R0, R4, R0   # 0x23b2
        MOV_P            R6, 0, R12, R0, R0   # 0x23b6
        LD_LOCAL         R0, 40   # 0x23ba
        C_SHLI           R0, 2   # 0x23be
        ADDI             R4, R0, 2560   # 0x23c0
        LD_LOCAL         R8, 60   # 0x23c4
        LD_GLOBAL_IDX    R11, R1, R8, 0, 36   # 0x23c8
        LD_GLOBAL_IDX    R10, R1, R8, 0, 32   # 0x23cc
        LD_GLOBAL_IDX    R0, R1, R8, 0, 28   # 0x23d0
        LD_GLOBAL_IDX    R9, R1, R8, 0, 24   # 0x23d4
        LD_GLOBAL_IDX    R7, R1, R8, 0, 20   # 0x23d8
        ST_LOCAL         R7, 92   # 0x23dc
        LD_GLOBAL_IDX    R7, R1, R8, 0, 16   # 0x23e0
        ST_LOCAL         R7, 84   # 0x23e4
        LD_GLOBAL_IDX    R1, R1, R4, 0, 0   # 0x23e8
        ST_LOCAL         R1, 40   # 0x23ec
        LD_LOCAL         R4, 108   # 0x23f0
        C_FMUL           R5, R6   # 0x23f4
        C_FMUL           R4, R6   # 0x23f6
        LD_LOCAL         R1, 12   # 0x23f8
        C_FMUL           R6, R1   # 0x23fc
L23fe:  LD_LOCAL         R1, 156   # 0x23fe
        C_FMUL           R10, R1   # 0x2402
        ST_LOCAL         R10, 12   # 0x2404
        LD_LOCAL         R1, 160   # 0x2408
        FMUL             R10, R1, R0, R0   # 0x240c
        LD_LOCAL         R1, 152   # 0x2410
        C_FMUL           R11, R1   # 0x2414
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x2416
        MOVI             R7, 2   # 0x241a
        ST_LOCAL         R4, 108   # 0x241e
        ST_LOCAL         R5, 112   # 0x2422
        ST_LOCAL         R6, 124   # 0x2426
        C_MOV            R1, R11   # 0x242a
        ST_LOCAL         R14, 88   # 0x242c
        BRA_PRED         0, L26d8   # 0x2430
        ST_LOCAL         R1, 60   # 0x2434
        FMUL             R0, R2, R6, R0   # 0x2438
        LD_LOCAL         R1, 44   # 0x243c
        FFMA_ACC_F0      R0, R4, R1   # 0x2440
        LD_LOCAL         R1, 20   # 0x2442
        FFMA_F0          R2, R5, R1, R0   # 0x2446
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x244a
        FNEG_F0          R3, R5, R0, R0   # 0x244e
        MOV_P            R3, 1, R5, R0, R0   # 0x2452
        FNEG_F0          R1, R4, R0, R0   # 0x2456
        MOV_P            R1, 1, R4, R0, R0   # 0x245a
        FNEG_F0          R8, R6, R0, R0   # 0x245e
        MOV_P            R8, 1, R6, R0, R0   # 0x2462
        LD_LOCAL         R0, 120   # 0x2466
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x246a
        ST_LOCAL         R1, 64   # 0x246e
        ST_LOCAL         R3, 68   # 0x2472
        BRA_PRED         0, L26f6   # 0x2476
        LD_LOCAL         R3, 92   # 0x247a
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x247e
        SEL              R4, 0, R3, R9, R0   # 0x2482
        LD_LOCAL         R11, 84   # 0x2486
        SETP_LT_F_NP     P0, R0, R9, R11   # 0x248a
        SEL              R0, 0, R11, R4, R0   # 0x248e
        SETP_LT_F_NP     P0, R0, R3, R11   # 0x2492
        MOV_P            R4, 0, R0, R0, R0   # 0x2496
        LD_LOCAL         R1, 164   # 0x249a
        SHLI             R0, R1, 13   # 0x249e
        C_XOR            R0, R1   # 0x24a2
        SHRI             R5, R0, 17   # 0x24a4
        C_XOR            R0, R5   # 0x24a8
        SHLI             R5, R0, 5   # 0x24aa
        C_XOR            R0, R5   # 0x24ae
        ST_LOCAL         R0, 164   # 0x24b0
        SHRI             R0, R0, 8   # 0x24b4
        CVT_F32_U32      R5, R0, R0, R0   # 0x24b8
        MOVI48           R0, 864026624   # 0x24bc
        C_FMUL           R5, R0   # 0x24c2
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x24c4
        BRA_PRED         0, L26bc   # 0x24c8
        FABS_F0          R0, R4, R0, R0   # 0x24cc
        C_FMUL           R0, R13   # 0x24d0
        AND              R6, R4, R12, R0   # 0x24d2
        ST_LOCAL         R11, 84   # 0x24d6
        MOVI48           R1, 8388608   # 0x24da
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x24e0
        SEL              R7, 1, R0, R6, R0   # 0x24e4
        MOVI48           R0, 8388607   # 0x24e8
        C_AND            R0, R7   # 0x24ee
        MOVI48           R1, 1065353216   # 0x24f0
        ST_LOCAL         R3, 92   # 0x24f6
        ST_LOCAL         R8, 76   # 0x24fa
        OR               R8, R0, R1, R0   # 0x24fe
        ST_LOCAL         R9, 116   # 0x2502
        RCP_F32          R9, R8, R0, R0   # 0x2506
        FNEG_F0          R0, R8, R0, R0   # 0x250a
        ST_LOCAL         R10, 72   # 0x250e
        FFMA_F0          R10, R0, R9, R1   # 0x2512
        FFMA_ACC_F0      R9, R9, R10   # 0x2516
        FFMA_F0          R10, R0, R9, R1   # 0x2518
        FFMA_ACC_F0      R9, R9, R10   # 0x251c
        FFMA_F0          R10, R0, R9, R1   # 0x251e
        FFMA_ACC_F0      R9, R10, R9   # 0x2522
        ADDI             R10, R9, -1   # 0x2524
        FSUB             R11, R9, R10, R0   # 0x2528
        MOVI48           R3, 1056964608   # 0x252c
        C_FMUL           R11, R3   # 0x2532
        FFMA_F0          R12, R0, R9, R1   # 0x2534
        FFMA_F0          R8, R8, R11, R12   # 0x2538
        ANDI             R11, R9, 1   # 0x253c
        SETP_NE_NPI      P2, R0, R11, 0   # 0x2540
        SEL              R11, 2, R10, R9, R0   # 0x2544
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x2548
        SEL              R11, 0, R11, R9, R0   # 0x254c
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x2550
        MOV_P            R11, 0, R10, R0, R0   # 0x2554
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x2558
        SEL              R8, 0, R11, R9, R0   # 0x255c
        ADDI             R10, R9, 1   # 0x2560
        FSUB             R9, R10, R9, R0   # 0x2564
        C_FMUL           R9, R3   # 0x2568
        SEL              R11, 2, R10, R8, R0   # 0x256a
        FFMA_F0          R9, R0, R9, R12   # 0x256e
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x2572
        SEL              R11, 0, R11, R8, R0   # 0x2576
        MOVI             R13, 0   # 0x257a
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x257e
        MOV_P            R11, 0, R10, R0, R0   # 0x2582
        MOVI             R9, 0   # 0x2586
        SETP_LT_F_NP     P0, R0, R9, R12   # 0x258a
        MOV_P            R8, 0, R11, R0, R0   # 0x258e
        SHRI             R7, R7, 23   # 0x2592
        MOVI             R3, 0   # 0x2596
        MOVI             R11, 24   # 0x259a
        SEL              R9, 1, R11, R3, R0   # 0x259e
        SUB              R7, R9, R7, R0   # 0x25a2
        SHRI             R9, R8, 23   # 0x25a6
        C_ADD            R7, R9   # 0x25aa
        MOVI48           R9, 4294967170   # 0x25ac
        C_SUB            R9, R7   # 0x25b2
        SETP_LT_NP       P0, R0, R11, R9   # 0x25b4
        ST_PRED_LOCAL    1, 232   # 0x25b8
        MOV_P            R9, 0, R11, R0, R0   # 0x25bc
        FFMA_F0          R10, R0, R8, R1   # 0x25c0
        MOVI48           R0, 8388607   # 0x25c4
        C_AND            R8, R0   # 0x25ca
        ADDI             R0, R9, -1   # 0x25cc
        MOVI             R12, 1   # 0x25d0
        SHL              R11, R12, R0, R0   # 0x25d4
        C_SHL            R12, R9   # 0x25d8
        MOVI48           R0, 8388608   # 0x25da
        OR               R13, R8, R0, R0   # 0x25e0
        SHR              R0, R13, R9, R0   # 0x25e4
        ADDI             R9, R12, -1   # 0x25e8
        C_AND            R9, R13   # 0x25ec
        MOVI48           R13, 1266679808   # 0x25ee
        SETP_LT_U_NP     P0, R0, R11, R9   # 0x25f4
        ST_PRED_LOCAL    1, 236   # 0x25f8
        MOVI48           R12, 2147483647   # 0x25fc
        SETP_EQ_NP       P0, R0, R9, R11   # 0x2602
        ST_PRED_LOCAL    1, 240   # 0x2606
        LD_LOCAL         R3, 20   # 0x260a
        SHLI             R9, R7, 23   # 0x260e
        C_OR             R8, R9   # 0x2612
        ANDI             R9, R0, 1   # 0x2614
        SETP_NE_NPI      P0, R0, R9, 0   # 0x2618
        MOVI             R9, 0   # 0x261c
        SETP_LT_F_NP     P1, R0, R9, R10   # 0x2620
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x2624
        LD_LOCAL         R10, 72   # 0x2628
        PAND             P0, 2, 0   # 0x262c
        LD_PRED_LOCAL    4, 20   # 0x262e
        POR              P0, 1, 0   # 0x2632
        LD_PRED_LOCAL    2, 236   # 0x2634
        PAND             P0, 1, 0   # 0x2638
        C_ADD            R8, R1   # 0x263a
        LD_PRED_LOCAL    2, 232   # 0x263c
        POR              P0, 1, 0   # 0x2640
        ADDI_P           R0, 0, R0, 1   # 0x2642
        MOVI             R11, 0   # 0x2646
        LD_PRED_LOCAL    1, 232   # 0x264a
        MOV_P            R0, 0, R11, R0, R0   # 0x264e
        MOVI48           R1, 4294967169   # 0x2652
        SETP_LT_NP       P0, R0, R1, R7   # 0x2658
        LD_LOCAL         R9, 116   # 0x265c
        MOV_P            R0, 0, R8, R0, R0   # 0x2660
        LD_LOCAL         R8, 76   # 0x2664
        LD_LOCAL         R3, 92   # 0x2668
        MOVI             R1, 127   # 0x266c
        SETP_LT_NP       P0, R0, R1, R7   # 0x2670
        MOVI48           R1, 2139095040   # 0x2674
        MOV_P            R0, 0, R1, R0, R0   # 0x267a
        SETP_EQ_NP       P0, R0, R6, R1   # 0x267e
        MOV_P            R0, 0, R11, R0, R0   # 0x2682
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2686
        MOVI             R7, 0   # 0x268a
        LD_LOCAL         R11, 84   # 0x268e
        MOV_P            R0, 0, R1, R0, R0   # 0x2692
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x2696
        MOVI48           R1, 2147483648   # 0x269a
        AND              R6, R4, R1, R0   # 0x26a0
        C_OR             R0, R6   # 0x26a4
        LD_LOCAL         R6, 124   # 0x26a6
        MOV_P            R0, 0, R12, R0, R0   # 0x26aa
        C_FMUL           R11, R0   # 0x26ae
        ST_LOCAL         R11, 84   # 0x26b0
        C_FMUL           R3, R0   # 0x26b4
        ST_LOCAL         R3, 92   # 0x26b6
        C_FMUL           R9, R0   # 0x26ba
L26bc:  LD_LOCAL         R1, 60   # 0x26bc
        LD_LOCAL         R3, 48   # 0x26c0
        LD_LOCAL         R11, 52   # 0x26c4
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x26c8
        LD_LOCAL         R4, 108   # 0x26cc
        LD_LOCAL         R5, 112   # 0x26d0
        BRA_PRED         4, L26fe   # 0x26d4
L26d8:  LD_LOCAL         R3, 128   # 0x26d8
        LD_LOCAL         R4, 132   # 0x26dc
        LD_LOCAL         R5, 136   # 0x26e0
        MOVI48           R6, 8388608   # 0x26e4
        LD_LOCAL         R0, 12   # 0x26ea
        LD_LOCAL         R11, 20   # 0x26ee
        BRA              L3894   # 0x26f2
L26f6:  LD_LOCAL         R3, 48   # 0x26f6
        LD_LOCAL         R11, 52   # 0x26fa
L26fe:  LD_LOCAL         R0, 152   # 0x26fe
        C_FMUL           R0, R9   # 0x2702
        ST_LOCAL         R0, 152   # 0x2704
        LD_LOCAL         R0, 156   # 0x2708
        LD_LOCAL         R1, 92   # 0x270c
        C_FMUL           R0, R1   # 0x2710
        ST_LOCAL         R0, 156   # 0x2712
        LD_LOCAL         R0, 160   # 0x2716
        LD_LOCAL         R1, 84   # 0x271a
        C_FMUL           R0, R1   # 0x271e
        ST_LOCAL         R0, 160   # 0x2720
        LD_LOCAL         R1, 40   # 0x2724
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x2728
        BRA_PRED         0, L2e36   # 0x272c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2730
        ST_LOCAL         R9, 116   # 0x2734
        BRA_PRED         0, L2e9e   # 0x2738
        C_MOV            R14, R8   # 0x273c
        ST_LOCAL         R10, 72   # 0x273e
        LD_LOCAL         R0, 92   # 0x2742
        ST_LOCAL         R0, 92   # 0x2746
        LD_LOCAL         R0, 84   # 0x274a
        ST_LOCAL         R0, 84   # 0x274e
        MOVI48           R1, 1065353216   # 0x2752
        MOVI48           R5, 864026624   # 0x2758
        MOVI             R9, 24   # 0x275e
        MOVI48           R6, 3212836864   # 0x2762
        LD_LOCAL         R7, 164   # 0x2768
        MOVI48           R8, 8388608   # 0x276c
L2772:  SHLI             R0, R7, 13   # 0x2772
        C_XOR            R0, R7   # 0x2776
        SHRI             R2, R0, 17   # 0x2778
        C_XOR            R0, R2   # 0x277c
        SHLI             R2, R0, 5   # 0x277e
        C_XOR            R2, R0   # 0x2782
        SHLI             R0, R2, 13   # 0x2784
        C_XOR            R0, R2   # 0x2788
        SHRI             R3, R0, 17   # 0x278a
        C_XOR            R0, R3   # 0x278e
        SHLI             R3, R0, 5   # 0x2790
        XOR              R7, R3, R0, R0   # 0x2794
        C_SHRI           R2, 8   # 0x2798
        SHRI             R0, R7, 8   # 0x279a
        CVT_F32_U32      R0, R0, R0, R0   # 0x279e
        CVT_F32_U32      R2, R2, R0, R0   # 0x27a2
        C_FMUL           R0, R5   # 0x27a6
        C_FMUL           R2, R5   # 0x27a8
        C_FADD           R0, R0   # 0x27aa
        C_FADD           R2, R2   # 0x27ac
        C_FADD           R0, R6   # 0x27ae
        C_FADD           R2, R6   # 0x27b0
        FMUL             R3, R0, R0, R0   # 0x27b2
        FFMA_ACC_F0      R3, R2, R2   # 0x27b6
        SETP_LE_F_NP     P0, R0, R1, R3   # 0x27b8
        BRA_PRED         0, L2772   # 0x27bc
        ST_LOCAL         R7, 164   # 0x27c0
        FSUB             R7, R1, R3, R0   # 0x27c4
        FMUL             R3, R7, R13, R0   # 0x27c8
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x27cc
        SEL              R3, 0, R3, R7, R0   # 0x27d0
        MOVI             R4, 0   # 0x27d4
        SEL              R4, 0, R9, R4, R0   # 0x27d8
        SHRI             R5, R3, 23   # 0x27dc
        SUB              R4, R5, R4, R0   # 0x27e0
        MOVI48           R5, 8388607   # 0x27e4
        C_AND            R3, R5   # 0x27ea
        ADDI             R6, R4, -127   # 0x27ec
        ANDI             R4, R6, 1   # 0x27f0
        SHLI             R4, R4, 23   # 0x27f4
        C_OR             R3, R4   # 0x27f8
        C_ADD            R3, R1   # 0x27fa
        RSQRT_F32        R4, R3, R0, R0   # 0x27fc
        FMUL             R5, R3, R4, R0   # 0x2800
        MOVI             R12, 24   # 0x2804
        MOVI48           R9, 1056964608   # 0x2808
        C_FMUL           R4, R9   # 0x280e
        FNEG_F0          R8, R5, R0, R0   # 0x2810
        FFMA_F0          R8, R8, R4, R9   # 0x2814
        FFMA_ACC_F0      R5, R5, R8   # 0x2818
        FNEG_F0          R9, R5, R0, R0   # 0x281a
        FFMA_ACC_F0      R3, R9, R5   # 0x281e
        FFMA_ACC_F0      R4, R4, R8   # 0x2820
        FFMA_F0          R9, R3, R4, R5   # 0x2822
        LD_LOCAL         R3, 124   # 0x2826
        FABS_F0          R3, R3, R0, R0   # 0x282a
        MOVI48           R4, 1036831949   # 0x282e
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x2834
        MOVI             R10, 0   # 0x2838
        SEL              R4, 0, R10, R1, R0   # 0x283c
        SEL              R5, 0, R1, R10, R0   # 0x2840
        ST_LOCAL         R14, 76   # 0x2844
        FMUL             R3, R5, R14, R0   # 0x2848
        LD_LOCAL         R11, 64   # 0x284c
        FMUL             R8, R4, R11, R0   # 0x2850
        FSUB             R3, R8, R3, R0   # 0x2854
        ST_LOCAL         R3, 20   # 0x2858
        LD_LOCAL         R1, 68   # 0x285c
        C_FMUL           R4, R1   # 0x2860
        FMUL             R8, R14, R10, R0   # 0x2862
        FSUB             R4, R8, R4, R0   # 0x2866
        C_FMUL           R5, R1   # 0x286a
        FMUL             R8, R11, R10, R0   # 0x286c
        FSUB             R1, R5, R8, R0   # 0x2870
        ST_LOCAL         R1, 16   # 0x2874
        FMUL             R8, R1, R1, R0   # 0x2878
        FFMA_ACC_F0      R8, R4, R4   # 0x287c
        FFMA_ACC_F0      R8, R3, R3   # 0x287e
        FMUL             R10, R8, R13, R0   # 0x2880
        MOVI48           R1, 8388608   # 0x2884
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x288a
        SEL              R10, 0, R10, R8, R0   # 0x288e
        MOVI             R1, 0   # 0x2892
        SEL              R11, 0, R12, R1, R0   # 0x2896
        MOVI48           R1, 1065353216   # 0x289a
        SHRI             R12, R10, 23   # 0x28a0
        SUB              R11, R12, R11, R0   # 0x28a4
        MOVI48           R3, 8388607   # 0x28a8
        AND              R12, R10, R3, R0   # 0x28ae
        ADDI             R10, R11, -127   # 0x28b2
        ANDI             R11, R10, 1   # 0x28b6
        SHLI             R11, R11, 23   # 0x28ba
        C_OR             R11, R12   # 0x28be
        C_ADD            R11, R1   # 0x28c0
        RSQRT_F32        R12, R11, R0, R0   # 0x28c2
        MOVI48           R14, 1266679808   # 0x28c6
        FMUL             R13, R11, R12, R0   # 0x28cc
        MOVI48           R1, 1056964608   # 0x28d0
        C_FMUL           R12, R1   # 0x28d6
        FNEG_F0          R5, R13, R0, R0   # 0x28d8
        FFMA_F0          R5, R5, R12, R1   # 0x28dc
        FFMA_ACC_F0      R13, R13, R5   # 0x28e0
        FNEG_F0          R1, R13, R0, R0   # 0x28e2
        FFMA_F0          R1, R1, R13, R11   # 0x28e6
        FFMA_F0          R5, R12, R5, R12   # 0x28ea
        FFMA_F0          R1, R1, R5, R13   # 0x28ee
        ANDI             R5, R6, 1022   # 0x28f2
        SHLI             R5, R5, 22   # 0x28f6
        ADD              R6, R9, R5, R0   # 0x28fa
        MOVI48           R11, 2139095040   # 0x28fe
        SETP_EQ_NP       P0, R0, R7, R11   # 0x2904
        MOV_P            R6, 0, R7, R0, R0   # 0x2908
        MOVI48           R9, 2147483647   # 0x290c
        AND              R12, R7, R9, R0   # 0x2912
        ST_LOCAL         R12, 40   # 0x2916
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x291a
        MOV_P            R6, 0, R7, R0, R0   # 0x291e
        SETP_LT_NPI      P0, R0, R7, 0   # 0x2922
        SEL              R5, 0, R9, R6, R0   # 0x2926
        SETP_NE_NPI      P0, R0, R12, 0   # 0x292a
        MOV_P            R6, 0, R5, R0, R0   # 0x292e
        ST_LOCAL         R6, 44   # 0x2932
        ANDI             R5, R10, 1022   # 0x2936
        SHLI             R5, R5, 22   # 0x293a
        ADD              R7, R1, R5, R0   # 0x293e
        SETP_EQ_NP       P0, R0, R8, R11   # 0x2942
        MOV_P            R7, 0, R8, R0, R0   # 0x2946
        AND              R1, R8, R9, R0   # 0x294a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x294e
        MOV_P            R7, 0, R8, R0, R0   # 0x2952
        SETP_LT_NPI      P0, R0, R8, 0   # 0x2956
        SEL              R5, 0, R9, R7, R0   # 0x295a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x295e
        MOV_P            R7, 0, R5, R0, R0   # 0x2962
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x2966
        MOV_P            R7, 0, R9, R0, R0   # 0x296a
        AND              R8, R7, R9, R0   # 0x296e
        FMUL             R1, R8, R14, R0   # 0x2972
        MOVI48           R5, 8388608   # 0x2976
        SETP_LT_U_NP     P1, R0, R8, R5   # 0x297c
        SEL              R11, 1, R1, R8, R0   # 0x2980
        AND              R1, R11, R3, R0   # 0x2984
        MOVI48           R9, 1065353216   # 0x2988
        C_OR             R1, R9   # 0x298e
        RCP_F32          R5, R1, R0, R0   # 0x2990
        FNEG_F0          R10, R1, R0, R0   # 0x2994
        FFMA_F0          R12, R10, R5, R9   # 0x2998
        FFMA_ACC_F0      R5, R5, R12   # 0x299c
        FFMA_F0          R12, R10, R5, R9   # 0x299e
        FFMA_ACC_F0      R5, R5, R12   # 0x29a2
        FFMA_F0          R12, R10, R5, R9   # 0x29a4
        MOVI48           R6, 1065353216   # 0x29a8
        FFMA_ACC_F0      R5, R12, R5   # 0x29ae
        ADDI             R12, R5, -1   # 0x29b0
        FSUB             R13, R5, R12, R0   # 0x29b4
        MOVI48           R3, 1056964608   # 0x29b8
        C_FMUL           R13, R3   # 0x29be
        FFMA_F0          R14, R10, R5, R6   # 0x29c0
        FFMA_F0          R1, R1, R13, R14   # 0x29c4
        ANDI             R13, R5, 1   # 0x29c8
        SETP_NE_NPI      P2, R0, R13, 0   # 0x29cc
        SEL              R13, 2, R12, R5, R0   # 0x29d0
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x29d4
        SEL              R9, 0, R13, R5, R0   # 0x29d8
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x29dc
        MOV_P            R9, 0, R12, R0, R0   # 0x29e0
        SETP_LT_F_NPI    P0, R0, R14, 0   # 0x29e4
        SEL              R1, 0, R9, R5, R0   # 0x29e8
        ADDI             R9, R5, 1   # 0x29ec
        FSUB             R5, R9, R5, R0   # 0x29f0
        SEL              R12, 2, R9, R1, R0   # 0x29f4
        C_FMUL           R5, R3   # 0x29f8
        FFMA_F0          R5, R10, R5, R14   # 0x29fa
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x29fe
        SEL              R12, 0, R12, R1, R0   # 0x2a02
        MOVI             R13, 0   # 0x2a06
        SETP_LT_F_NP     P0, R0, R13, R5   # 0x2a0a
        MOV_P            R12, 0, R9, R0, R0   # 0x2a0e
        MOVI             R5, 0   # 0x2a12
        SETP_LT_F_NP     P0, R0, R5, R14   # 0x2a16
        MOV_P            R1, 0, R12, R0, R0   # 0x2a1a
        SHRI             R5, R11, 23   # 0x2a1e
        MOVI             R12, 24   # 0x2a22
        MOVI             R6, 0   # 0x2a26
        SEL              R9, 1, R12, R6, R0   # 0x2a2a
        SUB              R5, R9, R5, R0   # 0x2a2e
        SHRI             R9, R1, 23   # 0x2a32
        ADD              R11, R9, R5, R0   # 0x2a36
        MOVI48           R5, 4294967170   # 0x2a3a
        C_SUB            R5, R11   # 0x2a40
        SETP_LT_NP       P0, R0, R12, R5   # 0x2a42
        ST_PRED_LOCAL    1, 232   # 0x2a46
        MOV_P            R5, 0, R12, R0, R0   # 0x2a4a
        MOVI             R6, 1   # 0x2a4e
        SHL              R9, R6, R5, R0   # 0x2a52
        ADDI             R9, R9, -1   # 0x2a56
        MOVI48           R14, 1065353216   # 0x2a5a
        FFMA_F0          R12, R10, R1, R14   # 0x2a60
        MOVI48           R3, 8388607   # 0x2a64
        C_AND            R1, R3   # 0x2a6a
        MOVI48           R10, 8388608   # 0x2a6c
        C_OR             R10, R1   # 0x2a72
        C_AND            R9, R10   # 0x2a74
        C_SHR            R10, R5   # 0x2a76
        ADDI             R5, R5, -1   # 0x2a78
        SHL              R5, R6, R5, R0   # 0x2a7c
        SETP_LT_U_NP     P0, R0, R5, R9   # 0x2a80
        ST_PRED_LOCAL    1, 236   # 0x2a84
        MOVI48           R13, 1266679808   # 0x2a88
        SETP_EQ_NP       P1, R0, R9, R5   # 0x2a8e
        SHLI             R5, R11, 23   # 0x2a92
        C_OR             R1, R5   # 0x2a96
        ANDI             R5, R10, 1   # 0x2a98
        SETP_NE_NPI      P0, R0, R5, 0   # 0x2a9c
        SETP_EQ_F_NPI    P2, R0, R12, 0   # 0x2aa0
        PAND             P0, 2, 0   # 0x2aa4
        MOVI             R5, 0   # 0x2aa6
        SETP_LT_F_NP     P2, R0, R5, R12   # 0x2aaa
        MOVI48           R12, 2147483647   # 0x2aae
        POR              P0, 2, 0   # 0x2ab4
        PAND             P0, 1, 0   # 0x2ab6
        LD_PRED_LOCAL    2, 232   # 0x2ab8
        POR              P0, 1, 0   # 0x2abc
        ADDI_P           R10, 0, R10, 1   # 0x2abe
        MOVI             R9, 0   # 0x2ac2
        LD_PRED_LOCAL    1, 232   # 0x2ac6
        MOV_P            R10, 0, R9, R0, R0   # 0x2aca
        C_ADD            R1, R14   # 0x2ace
        MOVI48           R5, 4294967169   # 0x2ad0
        SETP_LT_NP       P0, R0, R5, R11   # 0x2ad6
        MOV_P            R10, 0, R1, R0, R0   # 0x2ada
        MOVI             R1, 127   # 0x2ade
        SETP_LT_NP       P0, R0, R1, R11   # 0x2ae2
        MOVI48           R5, 2139095040   # 0x2ae6
        MOV_P            R10, 0, R5, R0, R0   # 0x2aec
        SETP_EQ_NP       P0, R0, R8, R5   # 0x2af0
        MOV_P            R10, 0, R9, R0, R0   # 0x2af4
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x2af8
        MOV_P            R10, 0, R5, R0, R0   # 0x2afc
        MOVI48           R1, 2147483648   # 0x2b00
        C_AND            R1, R7   # 0x2b06
        C_OR             R1, R10   # 0x2b08
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x2b0a
        MOV_P            R1, 0, R12, R0, R0   # 0x2b0e
        LD_LOCAL         R14, 20   # 0x2b12
        C_FMUL           R14, R1   # 0x2b16
        C_FMUL           R4, R1   # 0x2b18
        LD_LOCAL         R3, 16   # 0x2b1a
        C_FMUL           R1, R3   # 0x2b1e
        LD_LOCAL         R6, 64   # 0x2b20
        FMUL             R5, R6, R1, R0   # 0x2b24
        LD_LOCAL         R8, 76   # 0x2b28
        FMUL             R7, R8, R4, R0   # 0x2b2c
        FSUB             R3, R7, R5, R0   # 0x2b30
        FMUL             R7, R8, R14, R0   # 0x2b34
        C_MOV            R10, R8   # 0x2b38
        LD_LOCAL         R5, 68   # 0x2b3a
        FMUL             R8, R5, R1, R0   # 0x2b3e
        FSUB             R7, R8, R7, R0   # 0x2b42
        FMUL             R8, R5, R4, R0   # 0x2b46
        FMUL             R9, R6, R14, R0   # 0x2b4a
        FSUB             R8, R9, R8, R0   # 0x2b4e
        C_FMUL           R14, R2   # 0x2b52
        C_FMUL           R4, R2   # 0x2b54
        C_FMUL           R1, R2   # 0x2b56
        FFMA_ACC_F0      R1, R8, R0   # 0x2b58
        FFMA_F0          R2, R7, R0, R4   # 0x2b5a
        FFMA_F0          R0, R3, R0, R14   # 0x2b5e
        MOVI48           R3, 953267991   # 0x2b62
        LD_LOCAL         R4, 56   # 0x2b68
        FFMA_ACC_F0      R4, R5, R3   # 0x2b6c
        ST_LOCAL         R4, 24   # 0x2b6e
        LD_LOCAL         R4, 52   # 0x2b72
        FFMA_ACC_F0      R4, R6, R3   # 0x2b76
        ST_LOCAL         R4, 32   # 0x2b78
        LD_LOCAL         R4, 48   # 0x2b7c
        FFMA_F0          R3, R10, R3, R4   # 0x2b80
        ST_LOCAL         R3, 36   # 0x2b84
        LD_LOCAL         R3, 40   # 0x2b88
        MOVI48           R4, 2139095040   # 0x2b8c
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x2b92
        LD_LOCAL         R3, 44   # 0x2b96
        MOV_P            R3, 0, R12, R0, R0   # 0x2b9a
        FFMA_F0          R11, R5, R3, R0   # 0x2b9e
        FFMA_F0          R14, R6, R3, R2   # 0x2ba2
        FFMA_F0          R0, R10, R3, R1   # 0x2ba6
        ST_LOCAL         R0, 16   # 0x2baa
        FMUL             R0, R0, R0, R0   # 0x2bae
        FFMA_ACC_F0      R0, R14, R14   # 0x2bb2
        FFMA_ACC_F0      R0, R11, R11   # 0x2bb4
        FMUL             R2, R0, R13, R0   # 0x2bb6
        MOVI48           R9, 8388608   # 0x2bba
        SETP_LT_U_NP     P0, R0, R0, R9   # 0x2bc0
        SEL              R2, 0, R2, R0, R0   # 0x2bc4
        MOVI             R1, 0   # 0x2bc8
        MOVI             R3, 24   # 0x2bcc
        SEL              R3, 0, R3, R1, R0   # 0x2bd0
        SHRI             R4, R2, 23   # 0x2bd4
        SUB              R3, R4, R3, R0   # 0x2bd8
        MOVI48           R8, 8388607   # 0x2bdc
        C_AND            R2, R8   # 0x2be2
        ADDI             R3, R3, -127   # 0x2be4
        ANDI             R4, R3, 1   # 0x2be8
        SHLI             R4, R4, 23   # 0x2bec
        C_OR             R2, R4   # 0x2bf0
        MOVI48           R1, 1065353216   # 0x2bf2
        C_ADD            R2, R1   # 0x2bf8
        RSQRT_F32        R4, R2, R0, R0   # 0x2bfa
        FMUL             R5, R2, R4, R0   # 0x2bfe
        MOVI48           R1, 1056964608   # 0x2c02
        C_FMUL           R4, R1   # 0x2c08
        FNEG_F0          R6, R5, R0, R0   # 0x2c0a
        FFMA_F0          R6, R6, R4, R1   # 0x2c0e
        MOVI48           R10, 1056964608   # 0x2c12
        FFMA_ACC_F0      R5, R5, R6   # 0x2c18
        FNEG_F0          R7, R5, R0, R0   # 0x2c1a
        FFMA_ACC_F0      R2, R7, R5   # 0x2c1e
        FFMA_ACC_F0      R4, R4, R6   # 0x2c20
        FFMA_F0          R2, R2, R4, R5   # 0x2c22
        ANDI             R3, R3, 1022   # 0x2c26
        SHLI             R3, R3, 22   # 0x2c2a
        C_ADD            R2, R3   # 0x2c2e
        MOVI48           R1, 2139095040   # 0x2c30
        SETP_EQ_NP       P0, R0, R0, R1   # 0x2c36
        MOV_P            R2, 0, R0, R0, R0   # 0x2c3a
        AND              R3, R0, R12, R0   # 0x2c3e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2c42
        MOV_P            R2, 0, R0, R0, R0   # 0x2c46
        SETP_LT_NPI      P0, R0, R0, 0   # 0x2c4a
        SEL              R0, 0, R12, R2, R0   # 0x2c4e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2c52
        MOV_P            R2, 0, R0, R0, R0   # 0x2c56
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2c5a
        MOV_P            R2, 0, R12, R0, R0   # 0x2c5e
        AND              R3, R2, R12, R0   # 0x2c62
        FMUL             R0, R3, R13, R0   # 0x2c66
        SETP_LT_U_NP     P1, R0, R3, R9   # 0x2c6a
        SEL              R4, 1, R0, R3, R0   # 0x2c6e
        AND              R0, R4, R8, R0   # 0x2c72
        MOVI48           R1, 1065353216   # 0x2c76
        OR               R5, R0, R1, R0   # 0x2c7c
        RCP_F32          R6, R5, R0, R0   # 0x2c80
        FNEG_F0          R0, R5, R0, R0   # 0x2c84
        FFMA_F0          R7, R0, R6, R1   # 0x2c88
        FFMA_ACC_F0      R6, R6, R7   # 0x2c8c
        FFMA_F0          R7, R0, R6, R1   # 0x2c8e
        FFMA_ACC_F0      R6, R6, R7   # 0x2c92
        FFMA_F0          R7, R0, R6, R1   # 0x2c94
        FFMA_ACC_F0      R6, R7, R6   # 0x2c98
        ADDI             R7, R6, -1   # 0x2c9a
        FSUB             R8, R6, R7, R0   # 0x2c9e
        C_FMUL           R8, R10   # 0x2ca2
        FFMA_F0          R9, R0, R6, R1   # 0x2ca4
        FFMA_F0          R5, R5, R8, R9   # 0x2ca8
        ANDI             R8, R6, 1   # 0x2cac
        SETP_NE_NPI      P2, R0, R8, 0   # 0x2cb0
        SEL              R8, 2, R7, R6, R0   # 0x2cb4
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x2cb8
        SEL              R8, 0, R8, R6, R0   # 0x2cbc
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x2cc0
        MOV_P            R8, 0, R7, R0, R0   # 0x2cc4
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x2cc8
        SEL              R5, 0, R8, R6, R0   # 0x2ccc
        ADDI             R7, R6, 1   # 0x2cd0
        FSUB             R6, R7, R6, R0   # 0x2cd4
        MOVI48           R8, 1056964608   # 0x2cd8
        C_FMUL           R6, R8   # 0x2cde
        SEL              R8, 2, R7, R5, R0   # 0x2ce0
        FFMA_F0          R6, R0, R6, R9   # 0x2ce4
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x2ce8
        SEL              R8, 0, R8, R5, R0   # 0x2cec
        MOVI             R10, 0   # 0x2cf0
        SETP_LT_F_NP     P0, R0, R10, R6   # 0x2cf4
        MOV_P            R8, 0, R7, R0, R0   # 0x2cf8
        MOVI             R6, 0   # 0x2cfc
        SETP_LT_F_NP     P0, R0, R6, R9   # 0x2d00
        MOV_P            R5, 0, R8, R0, R0   # 0x2d04
        SHRI             R4, R4, 23   # 0x2d08
        MOVI             R7, 24   # 0x2d0c
        MOVI             R6, 0   # 0x2d10
        SEL              R6, 1, R7, R6, R0   # 0x2d14
        SUB              R4, R6, R4, R0   # 0x2d18
        SHRI             R6, R5, 23   # 0x2d1c
        C_ADD            R4, R6   # 0x2d20
        MOVI48           R6, 4294967170   # 0x2d22
        C_SUB            R6, R4   # 0x2d28
        SETP_LT_NP       P0, R0, R7, R6   # 0x2d2a
        ST_PRED_LOCAL    1, 232   # 0x2d2e
        MOVI             R7, 24   # 0x2d32
        MOV_P            R6, 0, R7, R0, R0   # 0x2d36
        FFMA_F0          R7, R0, R5, R1   # 0x2d3a
        MOVI48           R0, 8388607   # 0x2d3e
        C_AND            R5, R0   # 0x2d44
        ADDI             R0, R6, -1   # 0x2d46
        MOVI             R9, 1   # 0x2d4a
        SHL              R8, R9, R0, R0   # 0x2d4e
        C_SHL            R9, R6   # 0x2d52
        MOVI48           R0, 8388608   # 0x2d54
        OR               R10, R5, R0, R0   # 0x2d5a
        SHR              R0, R10, R6, R0   # 0x2d5e
        ADDI             R6, R9, -1   # 0x2d62
        C_AND            R6, R10   # 0x2d66
        MOVI             R10, 0   # 0x2d68
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x2d6c
        ST_PRED_LOCAL    1, 236   # 0x2d70
        SETP_EQ_NP       P0, R0, R6, R8   # 0x2d74
        ST_PRED_LOCAL    1, 240   # 0x2d78
        SHLI             R6, R4, 23   # 0x2d7c
        C_OR             R5, R6   # 0x2d80
        ANDI             R6, R0, 1   # 0x2d82
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2d86
        SETP_LT_F_NP     P1, R0, R10, R7   # 0x2d8a
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x2d8e
        MOVI             R7, 0   # 0x2d92
        PAND             P0, 2, 0   # 0x2d96
        POR              P0, 1, 0   # 0x2d98
        LD_PRED_LOCAL    2, 236   # 0x2d9a
        PAND             P0, 1, 0   # 0x2d9e
        C_ADD            R5, R1   # 0x2da0
        LD_PRED_LOCAL    2, 232   # 0x2da2
        POR              P0, 1, 0   # 0x2da6
        ADDI_P           R0, 0, R0, 1   # 0x2da8
        LD_PRED_LOCAL    1, 232   # 0x2dac
        MOV_P            R0, 0, R7, R0, R0   # 0x2db0
        MOVI48           R1, 4294967169   # 0x2db4
        SETP_LT_NP       P0, R0, R1, R4   # 0x2dba
        MOV_P            R0, 0, R5, R0, R0   # 0x2dbe
        MOVI             R1, 127   # 0x2dc2
        SETP_LT_NP       P0, R0, R1, R4   # 0x2dc6
        MOVI48           R1, 2139095040   # 0x2dca
        MOV_P            R0, 0, R1, R0, R0   # 0x2dd0
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2dd4
        MOV_P            R0, 0, R7, R0, R0   # 0x2dd8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x2ddc
        MOV_P            R0, 0, R1, R0, R0   # 0x2de0
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x2de4
        MOVI48           R1, 2147483648   # 0x2de8
        C_AND            R2, R1   # 0x2dee
        C_OR             R0, R2   # 0x2df0
        MOV_P            R0, 0, R12, R0, R0   # 0x2df2
        C_FMUL           R11, R0   # 0x2df6
        C_FMUL           R14, R0   # 0x2df8
        ST_LOCAL         R14, 44   # 0x2dfa
        MOVI48           R6, 8388608   # 0x2dfe
        LD_LOCAL         R1, 16   # 0x2e04
        C_FMUL           R0, R1   # 0x2e08
        ST_LOCAL         R0, 16   # 0x2e0a
        LD_LOCAL         R3, 128   # 0x2e0e
        LD_LOCAL         R4, 132   # 0x2e12
        LD_LOCAL         R5, 136   # 0x2e16
        LD_LOCAL         R0, 84   # 0x2e1a
        LD_LOCAL         R0, 92   # 0x2e1e
        LD_LOCAL         R9, 116   # 0x2e22
        LD_LOCAL         R1, 60   # 0x2e26
        LD_LOCAL         R0, 12   # 0x2e2a
        LD_LOCAL         R10, 72   # 0x2e2e
        BRA              L3894   # 0x2e32
L2e36:  MOVI48           R0, 953267991   # 0x2e36
        LD_LOCAL         R1, 56   # 0x2e3c
        LD_LOCAL         R14, 68   # 0x2e40
        FFMA_ACC_F0      R1, R14, R0   # 0x2e44
        ST_LOCAL         R1, 24   # 0x2e46
        LD_LOCAL         R1, 64   # 0x2e4a
        FFMA_F0          R1, R1, R0, R11   # 0x2e4e
        ST_LOCAL         R1, 32   # 0x2e52
        LD_LOCAL         R1, 60   # 0x2e56
        FFMA_F0          R0, R8, R0, R3   # 0x2e5a
        ST_LOCAL         R0, 36   # 0x2e5e
        MOVI48           R0, 3221225472   # 0x2e62
        C_FMUL           R2, R0   # 0x2e68
        LD_LOCAL         R11, 20   # 0x2e6a
        FFMA_ACC_F0      R11, R5, R2   # 0x2e6e
        LD_LOCAL         R0, 44   # 0x2e70
        FFMA_ACC_F0      R0, R4, R2   # 0x2e74
        ST_LOCAL         R0, 44   # 0x2e76
        LD_LOCAL         R0, 16   # 0x2e7a
        FFMA_ACC_F0      R0, R6, R2   # 0x2e7e
        ST_LOCAL         R0, 16   # 0x2e80
        MOVI             R7, 0   # 0x2e84
        LD_LOCAL         R3, 128   # 0x2e88
        LD_LOCAL         R4, 132   # 0x2e8c
        LD_LOCAL         R5, 136   # 0x2e90
        MOVI48           R6, 8388608   # 0x2e94
        BRA              L3890   # 0x2e9a
L2e9e:  SETP_LT_F_NPI    P0, R0, R2, 0   # 0x2e9e
        MOVI48           R0, 1055100474   # 0x2ea2
        MOVI48           R1, 1074790400   # 0x2ea8
        SEL              R0, 0, R0, R1, R0   # 0x2eae
        ST_LOCAL         R0, 32   # 0x2eb2
        LD_LOCAL         R7, 20   # 0x2eb6
        LD_LOCAL         R11, 16   # 0x2eba
        FMUL             R1, R11, R8, R0   # 0x2ebe
        LD_LOCAL         R0, 44   # 0x2ec2
        LD_LOCAL         R3, 64   # 0x2ec6
        FFMA_ACC_F0      R1, R0, R3   # 0x2eca
        LD_LOCAL         R9, 68   # 0x2ecc
        FFMA_F0          R14, R7, R9, R1   # 0x2ed0
        MOVI48           R1, 3221225472   # 0x2ed4
        FMUL             R1, R2, R1, R0   # 0x2eda
        FFMA_ACC_F0      R7, R5, R1   # 0x2ede
        ST_LOCAL         R7, 80   # 0x2ee0
        FFMA_F0          R7, R4, R1, R0   # 0x2ee4
        ST_LOCAL         R7, 96   # 0x2ee8
        FFMA_F0          R1, R6, R1, R11   # 0x2eec
        ST_LOCAL         R1, 100   # 0x2ef0
        ST_LOCAL         R14, 24   # 0x2ef4
        FMUL             R1, R14, R14, R0   # 0x2ef8
        MOVI48           R7, 1065353216   # 0x2efc
        FSUB             R1, R7, R1, R0   # 0x2f02
        LD_LOCAL         R0, 32   # 0x2f06
        C_FMUL           R1, R0   # 0x2f0a
        FSUB             R1, R7, R1, R0   # 0x2f0c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2f10
        PXOR             P0, 0, 2   # 0x2f14
        MOVI             R11, 24   # 0x2f16
        C_MOV            R14, R5   # 0x2f1a
        ST_LOCAL         R1, 40   # 0x2f1c
        BRA_PRED         4, L3574   # 0x2f20
        ST_LOCAL         R8, 76   # 0x2f24
        ST_LOCAL         R10, 72   # 0x2f28
        LD_LOCAL         R0, 92   # 0x2f2c
        ST_LOCAL         R0, 92   # 0x2f30
        LD_LOCAL         R0, 84   # 0x2f34
        ST_LOCAL         R0, 84   # 0x2f38
        FMUL             R0, R1, R13, R0   # 0x2f3c
        MOVI48           R5, 8388608   # 0x2f40
        C_MOV            R3, R1   # 0x2f46
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x2f48
        SEL              R0, 0, R0, R3, R0   # 0x2f4c
        MOVI             R10, 0   # 0x2f50
        SEL              R1, 0, R11, R10, R0   # 0x2f54
        C_MOV            R9, R4   # 0x2f58
        SHRI             R4, R0, 23   # 0x2f5a
        SUB              R1, R4, R1, R0   # 0x2f5e
        MOVI48           R4, 8388607   # 0x2f62
        C_AND            R0, R4   # 0x2f68
        ADDI             R1, R1, -127   # 0x2f6a
        ANDI             R4, R1, 1   # 0x2f6e
        SHLI             R4, R4, 23   # 0x2f72
        C_OR             R0, R4   # 0x2f76
        C_ADD            R0, R7   # 0x2f78
        RSQRT_F32        R4, R0, R0, R0   # 0x2f7a
        C_MOV            R5, R6   # 0x2f7e
        FMUL             R6, R0, R4, R0   # 0x2f80
        MOVI48           R8, 1056964608   # 0x2f84
        C_FMUL           R4, R8   # 0x2f8a
        FNEG_F0          R7, R6, R0, R0   # 0x2f8c
        FFMA_F0          R7, R7, R4, R8   # 0x2f90
        FFMA_ACC_F0      R6, R6, R7   # 0x2f94
        FNEG_F0          R8, R6, R0, R0   # 0x2f96
        FFMA_ACC_F0      R0, R8, R6   # 0x2f9a
        FFMA_ACC_F0      R4, R4, R7   # 0x2f9c
        FFMA_F0          R0, R0, R4, R6   # 0x2f9e
        ANDI             R1, R1, 1022   # 0x2fa2
        SHLI             R1, R1, 22   # 0x2fa6
        C_ADD            R0, R1   # 0x2faa
        MOVI48           R1, 2139095040   # 0x2fac
        SETP_EQ_NP       P0, R0, R3, R1   # 0x2fb2
        MOVI48           R7, 2139095040   # 0x2fb6
        MOV_P            R0, 0, R3, R0, R0   # 0x2fbc
        AND              R1, R3, R12, R0   # 0x2fc0
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2fc4
        MOV_P            R0, 0, R3, R0, R0   # 0x2fc8
        SETP_LT_NPI      P0, R0, R3, 0   # 0x2fcc
        SEL              R4, 0, R12, R0, R0   # 0x2fd0
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2fd4
        MOV_P            R0, 0, R4, R0, R0   # 0x2fd8
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x2fdc
        MOVI48           R2, 1059760811   # 0x2fe0
        MOVI48           R4, 1069547520   # 0x2fe6
        SEL              R2, 0, R2, R4, R0   # 0x2fec
        POR              P1, 0, 0   # 0x2ff0
        ST_PRED_LOCAL    2, 228   # 0x2ff2
        SETP_LT_U_NP     P0, R0, R7, R1   # 0x2ff6
        MOV_P            R0, 0, R12, R0, R0   # 0x2ffa
        LD_LOCAL         R4, 16   # 0x2ffe
        C_FMUL           R4, R2   # 0x3002
        LD_LOCAL         R3, 44   # 0x3004
        C_FMUL           R3, R2   # 0x3008
        LD_LOCAL         R6, 20   # 0x300a
        C_FMUL           R6, R2   # 0x300e
        LD_LOCAL         R1, 24   # 0x3010
        C_FMUL           R2, R1   # 0x3014
        C_FADD           R2, R0   # 0x3016
        FNEG_F0          R1, R2, R0, R0   # 0x3018
        MOV_P            R1, 1, R2, R0, R0   # 0x301c
        FMUL             R0, R14, R1, R0   # 0x3020
        FSUB             R2, R6, R0, R0   # 0x3024
        ST_LOCAL         R2, 16   # 0x3028
        FMUL             R0, R9, R1, R0   # 0x302c
        FSUB             R3, R3, R0, R0   # 0x3030
        MOVI48           R6, 8388607   # 0x3034
        C_FMUL           R1, R5   # 0x303a
        FSUB             R0, R4, R1, R0   # 0x303c
        FMUL             R1, R0, R0, R0   # 0x3040
        FFMA_ACC_F0      R1, R3, R3   # 0x3044
        FFMA_F0          R7, R2, R2, R1   # 0x3046
        FMUL             R1, R7, R13, R0   # 0x304a
        MOVI48           R2, 8388608   # 0x304e
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x3054
        SEL              R1, 0, R1, R7, R0   # 0x3058
        SEL              R4, 0, R11, R10, R0   # 0x305c
        SHRI             R8, R1, 23   # 0x3060
        SUB              R4, R8, R4, R0   # 0x3064
        C_AND            R1, R6   # 0x3068
        ADDI             R4, R4, -127   # 0x306a
        ANDI             R8, R4, 1   # 0x306e
        SHLI             R8, R8, 23   # 0x3072
        C_OR             R1, R8   # 0x3076
        MOVI48           R2, 1065353216   # 0x3078
        C_ADD            R1, R2   # 0x307e
        RSQRT_F32        R8, R1, R0, R0   # 0x3080
        FMUL             R9, R1, R8, R0   # 0x3084
        MOVI48           R2, 1056964608   # 0x3088
        C_FMUL           R8, R2   # 0x308e
        MOVI             R6, 0   # 0x3090
        FNEG_F0          R10, R9, R0, R0   # 0x3094
        FFMA_F0          R10, R10, R8, R2   # 0x3098
        MOVI48           R5, 1056964608   # 0x309c
        FFMA_ACC_F0      R9, R9, R10   # 0x30a2
        MOVI48           R2, 8388608   # 0x30a4
        FNEG_F0          R11, R9, R0, R0   # 0x30aa
        FFMA_ACC_F0      R1, R11, R9   # 0x30ae
        FFMA_ACC_F0      R8, R8, R10   # 0x30b0
        FFMA_F0          R1, R1, R8, R9   # 0x30b2
        ANDI             R4, R4, 1022   # 0x30b6
        SHLI             R4, R4, 22   # 0x30ba
        C_ADD            R4, R1   # 0x30be
        MOVI48           R9, 2139095040   # 0x30c0
        SETP_EQ_NP       P0, R0, R7, R9   # 0x30c6
        MOV_P            R4, 0, R7, R0, R0   # 0x30ca
        AND              R1, R7, R12, R0   # 0x30ce
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x30d2
        MOV_P            R4, 0, R7, R0, R0   # 0x30d6
        SETP_LT_NPI      P0, R0, R7, 0   # 0x30da
        SEL              R7, 0, R12, R4, R0   # 0x30de
        SETP_NE_NPI      P0, R0, R1, 0   # 0x30e2
        MOV_P            R4, 0, R7, R0, R0   # 0x30e6
        SETP_LT_U_NP     P0, R0, R9, R1   # 0x30ea
        MOV_P            R4, 0, R12, R0, R0   # 0x30ee
        AND              R7, R4, R12, R0   # 0x30f2
        FMUL             R1, R7, R13, R0   # 0x30f6
        SETP_LT_U_NP     P2, R0, R7, R2   # 0x30fa
        SEL              R9, 2, R1, R7, R0   # 0x30fe
        MOVI48           R1, 8388607   # 0x3102
        C_AND            R1, R9   # 0x3108
        MOVI48           R2, 1065353216   # 0x310a
        C_OR             R1, R2   # 0x3110
        RCP_F32          R10, R1, R0, R0   # 0x3112
        FNEG_F0          R8, R1, R0, R0   # 0x3116
        FFMA_F0          R11, R8, R10, R2   # 0x311a
        FFMA_ACC_F0      R10, R10, R11   # 0x311e
        FFMA_F0          R11, R8, R10, R2   # 0x3120
        FFMA_ACC_F0      R10, R10, R11   # 0x3124
        FFMA_F0          R11, R8, R10, R2   # 0x3126
        FFMA_F0          R11, R11, R10, R10   # 0x312a
        ADDI             R10, R11, -1   # 0x312e
        FSUB             R12, R11, R10, R0   # 0x3132
        C_FMUL           R12, R5   # 0x3136
        FFMA_F0          R13, R8, R11, R2   # 0x3138
        FFMA_F0          R1, R1, R12, R13   # 0x313c
        ANDI             R12, R11, 1   # 0x3140
        SETP_NE_NPI      P1, R0, R12, 0   # 0x3144
        SEL              R12, 1, R10, R11, R0   # 0x3148
        MOVI             R2, 24   # 0x314c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3150
        SEL              R12, 0, R12, R11, R0   # 0x3154
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3158
        MOV_P            R12, 0, R10, R0, R0   # 0x315c
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x3160
        SEL              R10, 0, R12, R11, R0   # 0x3164
        ADDI             R1, R11, 1   # 0x3168
        FSUB             R11, R1, R11, R0   # 0x316c
        SEL              R12, 1, R1, R10, R0   # 0x3170
        C_FMUL           R11, R5   # 0x3174
        FFMA_F0          R11, R8, R11, R13   # 0x3176
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x317a
        SEL              R12, 0, R12, R10, R0   # 0x317e
        SETP_LT_F_NP     P0, R0, R6, R11   # 0x3182
        MOV_P            R12, 0, R1, R0, R0   # 0x3186
        SETP_LT_F_NP     P0, R0, R6, R13   # 0x318a
        MOV_P            R10, 0, R12, R0, R0   # 0x318e
        SHRI             R1, R9, 23   # 0x3192
        SEL              R9, 2, R2, R6, R0   # 0x3196
        SUB              R1, R9, R1, R0   # 0x319a
        SHRI             R9, R10, 23   # 0x319e
        ADD              R11, R9, R1, R0   # 0x31a2
        MOVI48           R1, 4294967170   # 0x31a6
        C_SUB            R1, R11   # 0x31ac
        SETP_LT_NP       P0, R0, R2, R1   # 0x31ae
        ST_PRED_LOCAL    1, 236   # 0x31b2
        MOV_P            R1, 0, R2, R0, R0   # 0x31b6
        ADDI             R9, R1, -1   # 0x31ba
        MOVI             R2, 1   # 0x31be
        SHL              R12, R2, R9, R0   # 0x31c2
        SHL              R13, R2, R1, R0   # 0x31c6
        MOVI48           R2, 8388607   # 0x31ca
        AND              R14, R10, R2, R0   # 0x31d0
        MOVI48           R2, 8388608   # 0x31d4
        OR               R5, R14, R2, R0   # 0x31da
        SHR              R9, R5, R1, R0   # 0x31de
        ADDI             R1, R13, -1   # 0x31e2
        MOVI48           R13, 1056964608   # 0x31e6
        C_AND            R1, R5   # 0x31ec
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x31ee
        ST_PRED_LOCAL    1, 240   # 0x31f2
        SETP_EQ_NP       P0, R0, R1, R12   # 0x31f6
        ST_PRED_LOCAL    1, 244   # 0x31fa
        MOVI48           R12, 2147483647   # 0x31fe
        SHLI             R1, R11, 23   # 0x3204
        C_OR             R1, R14   # 0x3208
        MOVI48           R2, 1065353216   # 0x320a
        FFMA_F0          R5, R8, R10, R2   # 0x3210
        ANDI             R8, R9, 1   # 0x3214
        SETP_NE_NPI      P0, R0, R8, 0   # 0x3218
        SETP_LT_F_NP     P1, R0, R6, R5   # 0x321c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x3220
        PAND             P0, 2, 0   # 0x3224
        POR              P0, 1, 0   # 0x3226
        LD_PRED_LOCAL    2, 240   # 0x3228
        PAND             P0, 1, 0   # 0x322c
        C_ADD            R1, R2   # 0x322e
        LD_PRED_LOCAL    2, 236   # 0x3230
        POR              P0, 1, 0   # 0x3234
        ADDI_P           R9, 0, R9, 1   # 0x3236
        LD_PRED_LOCAL    1, 236   # 0x323a
        MOV_P            R9, 0, R6, R0, R0   # 0x323e
        MOVI48           R2, 4294967169   # 0x3242
        SETP_LT_NP       P0, R0, R2, R11   # 0x3248
        MOV_P            R9, 0, R1, R0, R0   # 0x324c
        MOVI             R1, 127   # 0x3250
        SETP_LT_NP       P0, R0, R1, R11   # 0x3254
        MOVI48           R2, 2139095040   # 0x3258
        MOV_P            R9, 0, R2, R0, R0   # 0x325e
        SETP_EQ_NP       P0, R0, R7, R2   # 0x3262
        MOV_P            R9, 0, R6, R0, R0   # 0x3266
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x326a
        MOV_P            R9, 0, R2, R0, R0   # 0x326e
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x3272
        MOVI48           R7, 1065353216   # 0x3276
        MOVI48           R1, 2147483648   # 0x327c
        C_AND            R1, R4   # 0x3282
        OR               R4, R9, R1, R0   # 0x3284
        MOV_P            R4, 0, R12, R0, R0   # 0x3288
        C_FMUL           R3, R4   # 0x328c
        C_FMUL           R0, R4   # 0x328e
        ST_LOCAL         R0, 44   # 0x3290
        LD_LOCAL         R1, 124   # 0x3294
        FMUL             R1, R1, R0, R0   # 0x3298
        ST_LOCAL         R3, 20   # 0x329c
        LD_LOCAL         R0, 108   # 0x32a0
        FFMA_ACC_F0      R1, R3, R0   # 0x32a4
        LD_LOCAL         R0, 16   # 0x32a6
        C_FMUL           R4, R0   # 0x32aa
        LD_LOCAL         R0, 112   # 0x32ac
        FFMA_ACC_F0      R1, R4, R0   # 0x32b0
        LD_LOCAL         R0, 24   # 0x32b2
        FNEG_F0          R3, R0, R0, R0   # 0x32b6
        LD_PRED_LOCAL    1, 232   # 0x32ba
        MOV_P            R1, 0, R3, R0, R0   # 0x32be
        LD_LOCAL         R5, 164   # 0x32c2
        SHLI             R3, R5, 13   # 0x32c6
        C_XOR            R3, R5   # 0x32ca
        SHRI             R5, R3, 17   # 0x32cc
        C_XOR            R3, R5   # 0x32d0
        SHLI             R5, R3, 5   # 0x32d2
        C_XOR            R3, R5   # 0x32d6
        ST_LOCAL         R3, 164   # 0x32d8
        SHRI             R3, R3, 8   # 0x32dc
        CVT_F32_U32      R5, R3, R0, R0   # 0x32e0
        MOVI48           R3, 864026624   # 0x32e4
        C_FMUL           R5, R3   # 0x32ea
        FSUB             R1, R7, R1, R0   # 0x32ec
        FMUL             R3, R1, R1, R0   # 0x32f0
        MOVI48           R6, 1064682127   # 0x32f4
        FMUL             R6, R3, R6, R0   # 0x32fa
        C_FMUL           R3, R6   # 0x32fe
        C_FMUL           R3, R1   # 0x3300
        MOVI48           R1, 1025758986   # 0x3302
        C_FADD           R3, R1   # 0x3308
        FMUL             R6, R3, R13, R0   # 0x330a
        MOVI48           R1, 1048576000   # 0x330e
        C_FADD           R6, R1   # 0x3314
        SETP_LT_F_NP     P0, R0, R5, R6   # 0x3316
        LD_PRED_LOCAL    2, 24   # 0x331a
        PXOR             P0, 0, 1   # 0x331e
        BRA_PRED         0, L35c8   # 0x3320
        MOVI48           R0, 953267991   # 0x3324
        LD_LOCAL         R1, 56   # 0x332a
        LD_LOCAL         R2, 68   # 0x332e
        FFMA_ACC_F0      R1, R2, R0   # 0x3332
        ST_LOCAL         R1, 24   # 0x3334
        LD_LOCAL         R1, 52   # 0x3338
        LD_LOCAL         R2, 64   # 0x333c
        FFMA_ACC_F0      R1, R2, R0   # 0x3340
        ST_LOCAL         R1, 32   # 0x3342
        LD_LOCAL         R1, 48   # 0x3346
        LD_LOCAL         R2, 76   # 0x334a
        FFMA_F0          R0, R2, R0, R1   # 0x334e
        ST_LOCAL         R0, 36   # 0x3352
        FABS_F0          R1, R6, R0, R0   # 0x3356
        MOVI48           R8, 1266679808   # 0x335a
        C_FMUL           R1, R8   # 0x3360
        MOVI48           R5, 8388607   # 0x3362
        AND              R0, R6, R12, R0   # 0x3368
        MOVI48           R2, 8388608   # 0x336c
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x3372
        ST_PRED_LOCAL    1, 232   # 0x3376
        MOVI48           R11, 8388608   # 0x337a
        SEL              R4, 0, R1, R0, R0   # 0x3380
        AND              R1, R4, R5, R0   # 0x3384
        MOVI48           R14, 8388607   # 0x3388
        OR               R5, R1, R7, R0   # 0x338e
        RCP_F32          R1, R5, R0, R0   # 0x3392
        FNEG_F0          R2, R5, R0, R0   # 0x3396
        MOVI48           R10, 1065353216   # 0x339a
        FFMA_F0          R7, R2, R1, R10   # 0x33a0
        FFMA_ACC_F0      R1, R1, R7   # 0x33a4
        FABS_F0          R7, R3, R0, R0   # 0x33a6
        C_FMUL           R7, R8   # 0x33aa
        FFMA_F0          R8, R2, R1, R10   # 0x33ac
        FFMA_F0          R9, R1, R8, R1   # 0x33b0
        AND              R1, R3, R12, R0   # 0x33b4
        SETP_LT_U_NP     P2, R0, R1, R11   # 0x33b8
        SEL              R8, 2, R7, R1, R0   # 0x33bc
        AND              R7, R8, R14, R0   # 0x33c0
        C_OR             R7, R10   # 0x33c4
        FMUL             R10, R7, R9, R0   # 0x33c6
        FFMA_F0          R11, R2, R10, R7   # 0x33ca
        FFMA_F0          R9, R11, R9, R10   # 0x33ce
        ADDI             R10, R9, -1   # 0x33d2
        FSUB             R11, R9, R10, R0   # 0x33d6
        C_FMUL           R11, R13   # 0x33da
        FFMA_F0          R12, R2, R9, R7   # 0x33dc
        FFMA_F0          R5, R5, R11, R12   # 0x33e0
        ANDI             R11, R9, 1   # 0x33e4
        SETP_NE_NPI      P1, R0, R11, 0   # 0x33e8
        SEL              R11, 1, R10, R9, R0   # 0x33ec
        MOVI48           R14, 1056964608   # 0x33f0
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x33f6
        SEL              R11, 0, R11, R9, R0   # 0x33fa
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x33fe
        MOV_P            R11, 0, R10, R0, R0   # 0x3402
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x3406
        SEL              R5, 0, R11, R9, R0   # 0x340a
        ADDI             R10, R9, 1   # 0x340e
        FSUB             R9, R10, R9, R0   # 0x3412
        C_FMUL           R9, R14   # 0x3416
        SEL              R11, 1, R10, R5, R0   # 0x3418
        FFMA_F0          R9, R2, R9, R12   # 0x341c
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x3420
        SEL              R11, 0, R11, R5, R0   # 0x3424
        MOVI             R13, 0   # 0x3428
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x342c
        MOV_P            R11, 0, R10, R0, R0   # 0x3430
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x3434
        MOVI48           R12, 2147483647   # 0x3438
        MOV_P            R5, 0, R11, R0, R0   # 0x343e
        SHRI             R4, R4, 23   # 0x3442
        MOVI             R10, 24   # 0x3446
        LD_PRED_LOCAL    1, 232   # 0x344a
        SEL              R9, 0, R10, R13, R0   # 0x344e
        SUB              R4, R9, R4, R0   # 0x3452
        SHRI             R8, R8, 23   # 0x3456
        SEL              R9, 2, R10, R13, R0   # 0x345a
        C_SUB            R8, R9   # 0x345e
        C_ADD            R4, R8   # 0x3460
        SHRI             R8, R5, 23   # 0x3462
        C_ADD            R4, R8   # 0x3466
        MOVI             R11, 1   # 0x3468
        SUB              R8, R11, R4, R0   # 0x346c
        SETP_LT_NP       P0, R0, R10, R8   # 0x3470
        ST_PRED_LOCAL    1, 232   # 0x3474
        MOV_P            R8, 0, R10, R0, R0   # 0x3478
        FFMA_ACC_F0      R7, R2, R5   # 0x347c
        MOVI48           R2, 8388607   # 0x347e
        C_AND            R5, R2   # 0x3484
        ADDI             R2, R8, -1   # 0x3486
        SHL              R2, R11, R2, R0   # 0x348a
        SHL              R9, R11, R8, R0   # 0x348e
        ADDI             R9, R9, -1   # 0x3492
        MOVI48           R10, 8388608   # 0x3496
        C_OR             R10, R5   # 0x349c
        C_AND            R9, R10   # 0x349e
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x34a0
        ST_PRED_LOCAL    1, 236   # 0x34a4
        SETP_EQ_NP       P0, R0, R9, R2   # 0x34a8
        ST_PRED_LOCAL    1, 240   # 0x34ac
        SHR              R2, R10, R8, R0   # 0x34b0
        ANDI             R8, R2, 1   # 0x34b4
        SETP_NE_NPI      P0, R0, R8, 0   # 0x34b8
        SETP_LT_F_NP     P1, R0, R13, R7   # 0x34bc
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x34c0
        PAND             P0, 2, 0   # 0x34c4
        POR              P0, 1, 0   # 0x34c6
        LD_PRED_LOCAL    2, 236   # 0x34c8
        PAND             P0, 1, 0   # 0x34cc
        ADDI             R4, R4, -127   # 0x34ce
        SHLI             R7, R4, 23   # 0x34d2
        C_OR             R5, R7   # 0x34d6
        LD_PRED_LOCAL    2, 232   # 0x34d8
        POR              P0, 1, 0   # 0x34dc
        MOVI48           R7, 1065353216   # 0x34de
        C_ADD            R5, R7   # 0x34e4
        ADDI_P           R2, 0, R2, 1   # 0x34e6
        LD_PRED_LOCAL    1, 232   # 0x34ea
        MOV_P            R2, 0, R13, R0, R0   # 0x34ee
        MOVI48           R7, 4294967169   # 0x34f2
        SETP_LT_NP       P0, R0, R7, R4   # 0x34f8
        MOV_P            R2, 0, R5, R0, R0   # 0x34fc
        MOVI             R5, 127   # 0x3500
        SETP_LT_NP       P0, R0, R5, R4   # 0x3504
        MOVI48           R5, 2139095040   # 0x3508
        MOV_P            R2, 0, R5, R0, R0   # 0x350e
        SETP_EQ_NP       P1, R0, R0, R5   # 0x3512
        MOV_P            R2, 1, R13, R0, R0   # 0x3516
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x351a
        MOV_P            R2, 0, R13, R0, R0   # 0x351e
        C_XOR            R3, R6   # 0x3522
        MOVI48           R4, 2147483648   # 0x3524
        C_AND            R3, R4   # 0x352a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x352c
        MOV_P            R2, 0, R5, R0, R0   # 0x3530
        SETP_EQ_NP       P0, R0, R1, R5   # 0x3534
        MOV_P            R2, 0, R5, R0, R0   # 0x3538
        OR               R6, R2, R3, R0   # 0x353c
        SEL              R2, 1, R12, R6, R0   # 0x3540
        MOV_P            R6, 0, R2, R0, R0   # 0x3544
        OR               R2, R1, R0, R0   # 0x3548
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x354c
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x3550
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x3554
        MOV_P            R6, 2, R12, R0, R0   # 0x3558
        MOV_P            R6, 0, R12, R0, R0   # 0x355c
        MOV_P            R6, 1, R12, R0, R0   # 0x3560
        LD_LOCAL         R11, 80   # 0x3564
        LD_LOCAL         R2, 96   # 0x3568
        LD_LOCAL         R8, 100   # 0x356c
        BRA              L382a   # 0x3570
L3574:  MOVI48           R0, 953267991   # 0x3574
        LD_LOCAL         R1, 56   # 0x357a
        FFMA_ACC_F0      R1, R9, R0   # 0x357e
        ST_LOCAL         R1, 24   # 0x3580
        LD_LOCAL         R1, 52   # 0x3584
        FFMA_ACC_F0      R1, R3, R0   # 0x3588
        ST_LOCAL         R1, 32   # 0x358a
        LD_LOCAL         R1, 48   # 0x358e
        FFMA_F0          R0, R8, R0, R1   # 0x3592
        ST_LOCAL         R0, 36   # 0x3596
        MOVI             R7, 4   # 0x359a
        LD_LOCAL         R3, 128   # 0x359e
        LD_LOCAL         R4, 132   # 0x35a2
        LD_LOCAL         R5, 136   # 0x35a6
        LD_LOCAL         R9, 116   # 0x35aa
        MOVI48           R6, 8388608   # 0x35ae
        LD_LOCAL         R1, 60   # 0x35b4
        LD_LOCAL         R11, 80   # 0x35b8
        LD_LOCAL         R2, 96   # 0x35bc
        LD_LOCAL         R8, 100   # 0x35c0
        BRA              L3878   # 0x35c4
L35c8:  MOVI48           R1, 3100751639   # 0x35c8
        LD_LOCAL         R5, 56   # 0x35ce
        MOVI48           R2, 1065353216   # 0x35d2
        LD_LOCAL         R7, 68   # 0x35d8
        FFMA_ACC_F0      R5, R7, R1   # 0x35dc
        ST_LOCAL         R5, 24   # 0x35de
        LD_LOCAL         R5, 52   # 0x35e2
        LD_LOCAL         R7, 64   # 0x35e6
        FFMA_ACC_F0      R5, R7, R1   # 0x35ea
        ST_LOCAL         R5, 32   # 0x35ec
        LD_LOCAL         R5, 48   # 0x35f0
        LD_LOCAL         R7, 76   # 0x35f4
        FFMA_F0          R1, R7, R1, R5   # 0x35f8
        ST_LOCAL         R1, 36   # 0x35fc
        FSUB             R0, R2, R6, R0   # 0x3600
        ST_LOCAL         R0, 16   # 0x3604
        FABS_F0          R6, R0, R0, R0   # 0x3608
        MOVI48           R5, 1266679808   # 0x360c
        C_FMUL           R6, R5   # 0x3612
        AND              R1, R0, R12, R0   # 0x3614
        MOVI48           R0, 8388608   # 0x3618
        SETP_LT_U_NP     P0, R0, R1, R0   # 0x361e
        ST_PRED_LOCAL    1, 232   # 0x3622
        MOVI48           R13, 8388608   # 0x3626
        SEL              R8, 0, R6, R1, R0   # 0x362c
        MOVI48           R0, 8388607   # 0x3630
        AND              R6, R8, R0, R0   # 0x3636
        OR               R11, R6, R2, R0   # 0x363a
        RCP_F32          R6, R11, R0, R0   # 0x363e
        FNEG_F0          R7, R11, R0, R0   # 0x3642
        FFMA_F0          R9, R7, R6, R2   # 0x3646
        FFMA_F0          R9, R6, R9, R6   # 0x364a
        FSUB             R6, R2, R3, R0   # 0x364e
        FABS_F0          R10, R6, R0, R0   # 0x3652
        C_FMUL           R10, R5   # 0x3656
        FFMA_F0          R3, R7, R9, R2   # 0x3658
        MOVI48           R5, 8388607   # 0x365c
        MOVI48           R0, 2147483647   # 0x3662
        FFMA_F0          R12, R9, R3, R9   # 0x3668
        AND              R3, R6, R0, R0   # 0x366c
        SETP_LT_U_NP     P2, R0, R3, R13   # 0x3670
        SEL              R10, 2, R10, R3, R0   # 0x3674
        AND              R9, R10, R5, R0   # 0x3678
        C_OR             R9, R2   # 0x367c
        MOVI48           R0, 1056964608   # 0x367e
        FMUL             R13, R9, R12, R0   # 0x3684
        FFMA_F0          R14, R7, R13, R9   # 0x3688
        FFMA_F0          R12, R14, R12, R13   # 0x368c
        ADDI             R13, R12, -1   # 0x3690
        FSUB             R14, R12, R13, R0   # 0x3694
        C_FMUL           R14, R0   # 0x3698
        FFMA_F0          R0, R7, R12, R9   # 0x369a
        FFMA_F0          R11, R11, R14, R0   # 0x369e
        ANDI             R14, R12, 1   # 0x36a2
        SETP_NE_NPI      P1, R0, R14, 0   # 0x36a6
        SEL              R14, 1, R13, R12, R0   # 0x36aa
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x36ae
        SEL              R5, 0, R14, R12, R0   # 0x36b2
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x36b6
        MOV_P            R5, 0, R13, R0, R0   # 0x36ba
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x36be
        SEL              R5, 0, R5, R12, R0   # 0x36c2
        ADDI             R11, R12, 1   # 0x36c6
        FSUB             R12, R11, R12, R0   # 0x36ca
        MOVI48           R13, 1056964608   # 0x36ce
        C_FMUL           R12, R13   # 0x36d4
        SEL              R13, 1, R11, R5, R0   # 0x36d6
        FFMA_F0          R12, R7, R12, R0   # 0x36da
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x36de
        SEL              R13, 0, R13, R5, R0   # 0x36e2
        MOVI             R14, 0   # 0x36e6
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x36ea
        MOV_P            R13, 0, R11, R0, R0   # 0x36ee
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x36f2
        MOV_P            R5, 0, R13, R0, R0   # 0x36f6
        SHRI             R0, R8, 23   # 0x36fa
        MOVI             R11, 24   # 0x36fe
        LD_PRED_LOCAL    1, 232   # 0x3702
        SEL              R8, 0, R11, R14, R0   # 0x3706
        SUB              R0, R8, R0, R0   # 0x370a
        SHRI             R8, R10, 23   # 0x370e
        SEL              R10, 2, R11, R14, R0   # 0x3712
        C_SUB            R8, R10   # 0x3716
        C_ADD            R0, R8   # 0x3718
        SHRI             R8, R5, 23   # 0x371a
        C_ADD            R0, R8   # 0x371e
        MOVI             R12, 1   # 0x3720
        SUB              R8, R12, R0, R0   # 0x3724
        SETP_LT_NP       P0, R0, R11, R8   # 0x3728
        ST_PRED_LOCAL    1, 232   # 0x372c
        MOV_P            R8, 0, R11, R0, R0   # 0x3730
        FFMA_ACC_F0      R9, R7, R5   # 0x3734
        MOVI48           R7, 8388607   # 0x3736
        C_AND            R5, R7   # 0x373c
        ADDI             R7, R8, -1   # 0x373e
        SHL              R7, R12, R7, R0   # 0x3742
        SHL              R10, R12, R8, R0   # 0x3746
        ADDI             R10, R10, -1   # 0x374a
        MOVI48           R11, 8388608   # 0x374e
        C_OR             R11, R5   # 0x3754
        C_AND            R10, R11   # 0x3756
        SETP_LT_U_NP     P0, R0, R7, R10   # 0x3758
        ST_PRED_LOCAL    1, 236   # 0x375c
        MOVI48           R12, 2147483647   # 0x3760
        SETP_EQ_NP       P0, R0, R10, R7   # 0x3766
        ST_PRED_LOCAL    1, 240   # 0x376a
        SHR              R7, R11, R8, R0   # 0x376e
        ANDI             R8, R7, 1   # 0x3772
        SETP_NE_NPI      P0, R0, R8, 0   # 0x3776
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x377a
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x377e
        PAND             P0, 2, 0   # 0x3782
        POR              P0, 1, 0   # 0x3784
        LD_PRED_LOCAL    2, 236   # 0x3786
        PAND             P0, 1, 0   # 0x378a
        ADDI             R0, R0, -127   # 0x378c
        SHLI             R8, R0, 23   # 0x3790
        C_OR             R5, R8   # 0x3794
        LD_PRED_LOCAL    2, 232   # 0x3796
        POR              P0, 1, 0   # 0x379a
        C_ADD            R5, R2   # 0x379c
        ADDI_P           R7, 0, R7, 1   # 0x379e
        LD_PRED_LOCAL    1, 232   # 0x37a2
        MOV_P            R7, 0, R14, R0, R0   # 0x37a6
        MOVI48           R2, 4294967169   # 0x37aa
        SETP_LT_NP       P0, R0, R2, R0   # 0x37b0
        MOV_P            R7, 0, R5, R0, R0   # 0x37b4
        MOVI             R2, 127   # 0x37b8
        SETP_LT_NP       P0, R0, R2, R0   # 0x37bc
        MOVI48           R8, 2139095040   # 0x37c0
        MOV_P            R7, 0, R8, R0, R0   # 0x37c6
        SETP_EQ_NP       P1, R0, R1, R8   # 0x37ca
        MOV_P            R7, 1, R14, R0, R0   # 0x37ce
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x37d2
        MOV_P            R7, 0, R14, R0, R0   # 0x37d6
        LD_LOCAL         R0, 16   # 0x37da
        C_XOR            R0, R6   # 0x37de
        MOVI48           R2, 2147483648   # 0x37e0
        C_AND            R0, R2   # 0x37e6
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x37e8
        MOV_P            R7, 0, R8, R0, R0   # 0x37ec
        SETP_EQ_NP       P0, R0, R3, R8   # 0x37f0
        MOV_P            R7, 0, R8, R0, R0   # 0x37f4
        OR               R6, R7, R0, R0   # 0x37f8
        SEL              R0, 1, R12, R6, R0   # 0x37fc
        MOV_P            R6, 0, R0, R0, R0   # 0x3800
        OR               R0, R3, R1, R0   # 0x3804
        SETP_LT_U_NP     P1, R0, R8, R3   # 0x3808
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x380c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3810
        MOV_P            R6, 2, R12, R0, R0   # 0x3814
        MOV_P            R6, 0, R12, R0, R0   # 0x3818
        MOV_P            R6, 1, R12, R0, R0   # 0x381c
        LD_LOCAL         R8, 44   # 0x3820
        LD_LOCAL         R2, 20   # 0x3824
        C_MOV            R11, R4   # 0x3828
L382a:  LD_LOCAL         R0, 160   # 0x382a
        C_FMUL           R0, R6   # 0x382e
        ST_LOCAL         R0, 160   # 0x3830
        LD_LOCAL         R0, 156   # 0x3834
        C_FMUL           R0, R6   # 0x3838
        ST_LOCAL         R0, 156   # 0x383a
        LD_LOCAL         R0, 152   # 0x383e
        C_FMUL           R0, R6   # 0x3842
        ST_LOCAL         R0, 152   # 0x3844
        MOVI             R7, 0   # 0x3848
        MOVI48           R13, 1266679808   # 0x384c
        MOVI48           R6, 8388608   # 0x3852
        LD_LOCAL         R3, 128   # 0x3858
        LD_LOCAL         R4, 132   # 0x385c
        LD_LOCAL         R5, 136   # 0x3860
        LD_LOCAL         R0, 84   # 0x3864
        LD_LOCAL         R0, 92   # 0x3868
        LD_LOCAL         R9, 116   # 0x386c
        LD_LOCAL         R1, 60   # 0x3870
        LD_LOCAL         R10, 72   # 0x3874
L3878:  LD_LOCAL         R0, 40   # 0x3878
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x387c
        BRA_PRED         0, L3888   # 0x3880
        MOVI             R7, 0   # 0x3884
L3888:  ST_LOCAL         R8, 16   # 0x3888
        ST_LOCAL         R2, 44   # 0x388c
L3890:  LD_LOCAL         R0, 12   # 0x3890
L3894:  ST_LOCAL         R9, 116   # 0x3894
        LD_LOCAL         R2, 92   # 0x3898
        ST_LOCAL         R2, 92   # 0x389c
        LD_LOCAL         R2, 84   # 0x38a0
        ST_LOCAL         R2, 84   # 0x38a4
        C_FADD           R5, R10   # 0x38a8
        C_FADD           R4, R0   # 0x38aa
        C_FADD           R3, R1   # 0x38ac
        ORI              R0, R7, 4   # 0x38ae
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x38b2
        MOVI             R10, 0   # 0x38b6
        BRA_PRED         4, L38d0   # 0x38ba
        LD_LOCAL         R0, 120   # 0x38be
        C_ADDI           R0, 1   # 0x38c2
        ST_LOCAL         R0, 120   # 0x38c4
        SETP_NE_NPI      P1, R0, R0, 8   # 0x38c8
        BRA_PRED         1, L08e6   # 0x38cc
L38d0:  MOVI             R0, 2   # 0x38d0
        LD_GLOBAL        R0, R0, 36   # 0x38d4
        MOVI             R1, 12   # 0x38d8
        LD_LOCAL         R2, 180   # 0x38dc
        MAD_ACC          R0, R2, R1   # 0x38e0
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x38e2
        C_FADD           R5, R1   # 0x38e6
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x38e8
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x38ec
        C_FADD           R4, R1   # 0x38f0
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x38f2
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x38f6
        C_FADD           R3, R1   # 0x38fa
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x38fc
        LD_LOCAL         R7, 176   # 0x3900
        LD_LOCAL         R0, 196   # 0x3904
        C_ADD            R7, R0   # 0x3908
        LD_LOCAL         R0, 188   # 0x390a
        SETP_LT_NP       P0, R0, R7, R0   # 0x390e
        LD_LOCAL         R4, 192   # 0x3912
        MOVI             R8, 1   # 0x3916
        BRA_PRED         0, L00f4   # 0x391a
L391e:  LD_LOCAL         R0, 224   # 0x391e
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3922
        BRA_PRED         0, L725e   # 0x3926
        LD_LOCAL         R2, 228   # 0x392a
        SRAI             R0, R2, 5   # 0x392e
        ST_LOCAL         R0, 220   # 0x3932
        LD_LOCAL         R0, 200   # 0x3936
        C_SRAI           R0, 5   # 0x393a
        ST_LOCAL         R0, 200   # 0x393c
        LD_LOCAL         R1, 212   # 0x3940
        SRAI             R0, R1, 31   # 0x3944
        SHRI             R0, R0, 30   # 0x3948
        C_ADD            R0, R1   # 0x394c
        CVT_F32_S32      R1, R1, R0, R0   # 0x394e
        ST_LOCAL         R1, 172   # 0x3952
        SRAI             R1, R4, 31   # 0x3956
        SHRI             R1, R1, 29   # 0x395a
        ADD              R3, R4, R1, R0   # 0x395e
        CVT_F32_S32      R1, R4, R0, R0   # 0x3962
        ST_LOCAL         R1, 176   # 0x3966
        ANDI             R1, R2, 7   # 0x396a
        ST_LOCAL         R1, 208   # 0x396e
        SHRI             R1, R2, 3   # 0x3972
        C_ANDI           R1, 3   # 0x3976
        ST_LOCAL         R1, 212   # 0x3978
        C_SRAI           R3, 3   # 0x397c
        C_SRAI           R0, 2   # 0x397e
        ST_LOCAL         R3, 204   # 0x3980
        C_MUL_LO         R0, R3   # 0x3984
        ST_LOCAL         R0, 188   # 0x3986
        MOVI48           R13, 1266679808   # 0x398a
        MOVI48           R9, 2147483647   # 0x3990
        MOVI48           R14, 8388607   # 0x3996
        MOVI             R0, 1   # 0x399c
        ST_LOCAL         R0, 216   # 0x39a0
        LD_LOCAL         R2, 88   # 0x39a4
L39a8:  ST_LOCAL         R2, 88   # 0x39a8
        LD_LOCAL         R0, 220   # 0x39ac
        LD_LOCAL         R1, 188   # 0x39b0
        SETP_LE_NP       P0, R0, R1, R0   # 0x39b4
        MOVI             R0, 0   # 0x39b8
        ST_LOCAL         R0, 52   # 0x39bc
        BRA_PRED         0, L723a   # 0x39c0
        MOVI             R0, 6271   # 0x39c4
        LD_LOCAL         R1, 216   # 0x39c8
        C_MUL_LO         R0, R1   # 0x39cc
        C_ADDI           R0, 1   # 0x39ce
        ST_LOCAL         R0, 196   # 0x39d0
        LD_LOCAL         R7, 220   # 0x39d4
        MOVI             R0, 0   # 0x39d8
        ST_LOCAL         R0, 52   # 0x39dc
L39e0:  LD_LOCAL         R5, 204   # 0x39e0
        SRAI             R0, R5, 31   # 0x39e4
        XOR              R1, R5, R0, R0   # 0x39e8
        SUB              R0, R1, R0, R0   # 0x39ec
        SRAI             R1, R7, 31   # 0x39f0
        XOR              R2, R7, R1, R0   # 0x39f4
        C_SUB            R2, R1   # 0x39f8
        RCP_U32          R1, R0, R0, R0   # 0x39fa
        MUL_LO           R3, R1, R0, R0   # 0x39fe
        C_NEG            R3, R3   # 0x3a02
        MUL_HI_U         R3, R1, R3, R0   # 0x3a04
        C_ADD            R1, R3   # 0x3a08
        MUL_HI_U         R1, R2, R1, R0   # 0x3a0a
        MUL_LO           R3, R1, R0, R0   # 0x3a0e
        C_SUB            R2, R3   # 0x3a12
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x3a14
        ADDI             R3, R1, 1   # 0x3a18
        MOV_P            R1, 0, R3, R0, R0   # 0x3a1c
        SUB              R3, R2, R0, R0   # 0x3a20
        MOV_P            R2, 0, R3, R0, R0   # 0x3a24
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x3a28
        ADDI             R0, R1, 1   # 0x3a2c
        MOV_P            R1, 0, R0, R0, R0   # 0x3a30
        XOR              R0, R7, R5, R0   # 0x3a34
        SETP_LT_NPI      P0, R0, R0, 0   # 0x3a38
        C_NEG            R0, R1   # 0x3a3c
        MOV_P            R1, 0, R0, R0, R0   # 0x3a3e
        LD_LOCAL         R2, 172   # 0x3a42
        FABS_F0          R0, R2, R0, R0   # 0x3a46
        C_FMUL           R0, R13   # 0x3a4a
        AND              R3, R2, R9, R0   # 0x3a4c
        ST_LOCAL         R3, 12   # 0x3a50
        MOVI48           R2, 8388608   # 0x3a54
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x3a5a
        ST_PRED_LOCAL    1, 232   # 0x3a5e
        SEL              R0, 0, R0, R3, R0   # 0x3a62
        ST_LOCAL         R0, 40   # 0x3a66
        C_AND            R0, R14   # 0x3a6a
        MOVI48           R2, 1065353216   # 0x3a6c
        OR               R14, R0, R2, R0   # 0x3a72
        RCP_F32          R0, R14, R0, R0   # 0x3a76
        FNEG_F0          R6, R14, R0, R0   # 0x3a7a
        MOVI48           R3, 1065353216   # 0x3a7e
        FFMA_F0          R2, R6, R0, R3   # 0x3a84
        FFMA_ACC_F0      R0, R0, R2   # 0x3a88
        FFMA_F0          R2, R6, R0, R3   # 0x3a8a
        FFMA_ACC_F0      R0, R0, R2   # 0x3a8e
        SHLI             R2, R1, 2   # 0x3a90
        LD_LOCAL         R3, 212   # 0x3a94
        C_OR             R2, R3   # 0x3a98
        C_MUL_LO         R1, R5   # 0x3a9a
        ST_LOCAL         R7, 180   # 0x3a9c
        SUB              R1, R7, R1, R0   # 0x3aa0
        C_SHLI           R1, 3   # 0x3aa4
        LD_LOCAL         R3, 208   # 0x3aa6
        C_OR             R3, R1   # 0x3aaa
        MADLO            R5, R2, R4, R3   # 0x3aac
        MOVI             R1, 9781   # 0x3ab0
        LD_LOCAL         R4, 196   # 0x3ab4
        ST_LOCAL         R5, 184   # 0x3ab8
        MADLO            R1, R5, R1, R4   # 0x3abc
        SHRI             R4, R1, 16   # 0x3ac0
        C_XOR            R1, R4   # 0x3ac4
        XORI             R1, R1, 61   # 0x3ac6
        MULI             R1, R1, 9   # 0x3aca
        SHRI             R4, R1, 4   # 0x3ace
        C_XOR            R1, R4   # 0x3ad2
        MOVI48           R4, 668265261   # 0x3ad4
        C_MUL_LO         R1, R4   # 0x3ada
        SHRI             R4, R1, 15   # 0x3adc
        C_XOR            R1, R4   # 0x3ae0
        MOVI             R5, 1   # 0x3ae2
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x3ae6
        SEL              R1, 0, R1, R5, R0   # 0x3aea
        SHLI             R4, R1, 13   # 0x3aee
        C_XOR            R1, R4   # 0x3af2
        SHRI             R4, R1, 17   # 0x3af4
        C_XOR            R1, R4   # 0x3af8
        SHLI             R4, R1, 5   # 0x3afa
        XOR              R9, R4, R1, R0   # 0x3afe
        SHLI             R1, R9, 13   # 0x3b02
        C_XOR            R1, R9   # 0x3b06
        SHRI             R4, R1, 17   # 0x3b08
        C_XOR            R1, R4   # 0x3b0c
        SHLI             R4, R1, 5   # 0x3b0e
        C_XOR            R4, R1   # 0x3b12
        CVT_F32_S32      R1, R2, R0, R0   # 0x3b14
        ST_LOCAL         R4, 168   # 0x3b18
        SHRI             R2, R4, 8   # 0x3b1c
        CVT_F32_U32      R4, R2, R0, R0   # 0x3b20
        MOVI48           R10, 864026624   # 0x3b24
        C_FMUL           R4, R10   # 0x3b2a
        C_FADD           R4, R1   # 0x3b2c
        ST_LOCAL         R4, 24   # 0x3b2e
        FABS_F0          R1, R4, R0, R0   # 0x3b32
        C_FMUL           R1, R13   # 0x3b36
        MOVI48           R2, 2147483647   # 0x3b38
        C_AND            R4, R2   # 0x3b3e
        ST_LOCAL         R4, 20   # 0x3b40
        MOVI48           R7, 8388608   # 0x3b44
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x3b4a
        ST_PRED_LOCAL    1, 244   # 0x3b4e
        SEL              R1, 0, R1, R4, R0   # 0x3b52
        ST_LOCAL         R1, 56   # 0x3b56
        MOVI48           R8, 8388607   # 0x3b5a
        C_AND            R1, R8   # 0x3b60
        MOVI48           R4, 1065353216   # 0x3b62
        OR               R12, R1, R4, R0   # 0x3b68
        FMUL             R1, R12, R0, R0   # 0x3b6c
        FFMA_F0          R2, R6, R1, R12   # 0x3b70
        FFMA_F0          R5, R2, R0, R1   # 0x3b74
        LD_LOCAL         R2, 176   # 0x3b78
        FABS_F0          R0, R2, R0, R0   # 0x3b7c
        C_FMUL           R0, R13   # 0x3b80
        MOVI48           R1, 2147483647   # 0x3b82
        C_AND            R1, R2   # 0x3b88
        ST_LOCAL         R1, 16   # 0x3b8a
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x3b8e
        ST_PRED_LOCAL    1, 236   # 0x3b92
        MOVI48           R11, 8388608   # 0x3b96
        SEL              R0, 0, R0, R1, R0   # 0x3b9c
        ST_LOCAL         R0, 44   # 0x3ba0
        C_AND            R0, R8   # 0x3ba4
        OR               R2, R0, R4, R0   # 0x3ba6
        MOVI48           R7, 1065353216   # 0x3baa
        RCP_F32          R0, R2, R0, R0   # 0x3bb0
        FNEG_F0          R8, R2, R0, R0   # 0x3bb4
        MOVI48           R1, 1065353216   # 0x3bb8
        FFMA_F0          R4, R8, R0, R1   # 0x3bbe
        FFMA_ACC_F0      R0, R0, R4   # 0x3bc2
        FFMA_F0          R4, R8, R0, R1   # 0x3bc4
        FFMA_ACC_F0      R0, R0, R4   # 0x3bc8
        C_SHRI           R9, 8   # 0x3bca
        CVT_F32_U32      R4, R9, R0, R0   # 0x3bcc
        C_FMUL           R4, R10   # 0x3bd0
        CVT_F32_S32      R9, R3, R0, R0   # 0x3bd2
        C_FADD           R9, R4   # 0x3bd6
        ST_LOCAL         R9, 36   # 0x3bd8
        FABS_F0          R3, R9, R0, R0   # 0x3bdc
        C_FMUL           R3, R13   # 0x3be0
        MOVI48           R1, 2147483647   # 0x3be2
        C_AND            R1, R9   # 0x3be8
        ST_LOCAL         R1, 32   # 0x3bea
        SETP_LT_U_NP     P0, R0, R1, R11   # 0x3bee
        ST_PRED_LOCAL    1, 240   # 0x3bf2
        SEL              R1, 0, R3, R1, R0   # 0x3bf6
        ST_LOCAL         R1, 48   # 0x3bfa
        MOVI48           R3, 8388607   # 0x3bfe
        C_AND            R3, R1   # 0x3c04
        OR               R10, R3, R7, R0   # 0x3c06
        FMUL             R3, R10, R0, R0   # 0x3c0a
        FFMA_F0          R4, R8, R3, R10   # 0x3c0e
        FFMA_F0          R0, R4, R0, R3   # 0x3c12
        ADDI             R3, R5, -1   # 0x3c16
        FSUB             R1, R5, R3, R0   # 0x3c1a
        MOVI48           R9, 1056964608   # 0x3c1e
        C_FMUL           R1, R9   # 0x3c24
        FFMA_F0          R4, R6, R5, R12   # 0x3c26
        FFMA_F0          R1, R14, R1, R4   # 0x3c2a
        ANDI             R14, R5, 1   # 0x3c2e
        SETP_NE_NPI      P2, R0, R14, 0   # 0x3c32
        SEL              R14, 2, R3, R5, R0   # 0x3c36
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3c3a
        SEL              R13, 0, R14, R5, R0   # 0x3c3e
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3c42
        MOV_P            R13, 0, R3, R0, R0   # 0x3c46
        ADDI             R1, R0, -1   # 0x3c4a
        FSUB             R14, R0, R1, R0   # 0x3c4e
        C_FMUL           R14, R9   # 0x3c52
        FFMA_F0          R3, R8, R0, R10   # 0x3c54
        FFMA_F0          R2, R2, R14, R3   # 0x3c58
        ANDI             R14, R0, 1   # 0x3c5c
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3c60
        SEL              R14, 1, R1, R0, R0   # 0x3c64
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x3c68
        SEL              R11, 0, R14, R0, R0   # 0x3c6c
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3c70
        MOV_P            R11, 0, R1, R0, R0   # 0x3c74
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x3c78
        SEL              R2, 0, R13, R5, R0   # 0x3c7c
        ADDI             R1, R5, 1   # 0x3c80
        FSUB             R5, R1, R5, R0   # 0x3c84
        SEL              R13, 2, R1, R2, R0   # 0x3c88
        C_FMUL           R5, R9   # 0x3c8c
        FFMA_F0          R5, R6, R5, R4   # 0x3c8e
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x3c92
        SEL              R13, 0, R13, R2, R0   # 0x3c96
        MOVI             R7, 0   # 0x3c9a
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x3c9e
        MOV_P            R13, 0, R1, R0, R0   # 0x3ca2
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3ca6
        SEL              R14, 0, R11, R0, R0   # 0x3caa
        ADDI             R1, R0, 1   # 0x3cae
        FSUB             R0, R1, R0, R0   # 0x3cb2
        SEL              R5, 1, R1, R14, R0   # 0x3cb6
        C_FMUL           R0, R9   # 0x3cba
        FFMA_F0          R0, R8, R0, R3   # 0x3cbc
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x3cc0
        SEL              R5, 0, R5, R14, R0   # 0x3cc4
        SETP_LT_F_NP     P0, R0, R7, R0   # 0x3cc8
        MOV_P            R5, 0, R1, R0, R0   # 0x3ccc
        SETP_LT_F_NP     P0, R0, R7, R4   # 0x3cd0
        MOV_P            R2, 0, R13, R0, R0   # 0x3cd4
        MOVI48           R13, 1266679808   # 0x3cd8
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x3cde
        MOV_P            R14, 0, R5, R0, R0   # 0x3ce2
        LD_LOCAL         R0, 40   # 0x3ce6
        SHRI             R0, R0, 23   # 0x3cea
        MOVI             R11, 24   # 0x3cee
        LD_PRED_LOCAL    1, 232   # 0x3cf2
        SEL              R1, 0, R11, R7, R0   # 0x3cf6
        SUB              R0, R1, R0, R0   # 0x3cfa
        LD_LOCAL         R1, 56   # 0x3cfe
        SHRI             R1, R1, 23   # 0x3d02
        LD_PRED_LOCAL    1, 244   # 0x3d06
        SEL              R3, 0, R11, R7, R0   # 0x3d0a
        MOVI             R9, 0   # 0x3d0e
        C_SUB            R1, R3   # 0x3d12
        C_ADD            R0, R1   # 0x3d14
        SHRI             R1, R2, 23   # 0x3d16
        C_ADD            R0, R1   # 0x3d1a
        FFMA_F0          R1, R6, R2, R12   # 0x3d1c
        MOVI             R5, 1   # 0x3d20
        SUB              R3, R5, R0, R0   # 0x3d24
        SETP_LT_NP       P0, R0, R11, R3   # 0x3d28
        ST_PRED_LOCAL    1, 232   # 0x3d2c
        MOV_P            R3, 0, R11, R0, R0   # 0x3d30
        ADDI             R4, R3, -1   # 0x3d34
        SHL              R4, R5, R4, R0   # 0x3d38
        C_SHL            R5, R3   # 0x3d3c
        ADDI             R5, R5, -1   # 0x3d3e
        MOVI48           R6, 8388607   # 0x3d42
        C_AND            R2, R6   # 0x3d48
        MOVI48           R6, 8388608   # 0x3d4a
        C_OR             R6, R2   # 0x3d50
        C_AND            R5, R6   # 0x3d52
        SETP_LT_U_NP     P0, R0, R4, R5   # 0x3d54
        ST_PRED_LOCAL    1, 244   # 0x3d58
        MOVI48           R7, 8388607   # 0x3d5c
        SETP_EQ_NP       P1, R0, R5, R4   # 0x3d62
        C_SHR            R6, R3   # 0x3d66
        ANDI             R3, R6, 1   # 0x3d68
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3d6c
        SETP_EQ_F_NPI    P2, R0, R1, 0   # 0x3d70
        PAND             P0, 2, 0   # 0x3d74
        SETP_LT_F_NP     P2, R0, R9, R1   # 0x3d76
        POR              P0, 2, 0   # 0x3d7a
        PAND             P0, 1, 0   # 0x3d7c
        ADDI             R12, R0, -127   # 0x3d7e
        SHLI             R0, R12, 23   # 0x3d82
        C_OR             R0, R2   # 0x3d86
        LD_PRED_LOCAL    2, 240   # 0x3d88
        POR              P0, 1, 0   # 0x3d8c
        ADDI_P           R6, 0, R6, 1   # 0x3d8e
        LD_PRED_LOCAL    1, 232   # 0x3d92
        MOV_P            R6, 0, R9, R0, R0   # 0x3d96
        MOVI48           R11, 1065353216   # 0x3d9a
        C_ADD            R0, R11   # 0x3da0
        MOVI48           R1, 4294967169   # 0x3da2
        SETP_LT_NP       P0, R0, R1, R12   # 0x3da8
        MOV_P            R6, 0, R0, R0, R0   # 0x3dac
        LD_LOCAL         R0, 44   # 0x3db0
        SHRI             R0, R0, 23   # 0x3db4
        MOVI             R5, 24   # 0x3db8
        LD_PRED_LOCAL    1, 236   # 0x3dbc
        SEL              R1, 0, R5, R9, R0   # 0x3dc0
        SUB              R0, R1, R0, R0   # 0x3dc4
        LD_LOCAL         R1, 48   # 0x3dc8
        SHRI             R1, R1, 23   # 0x3dcc
        LD_PRED_LOCAL    1, 240   # 0x3dd0
        SEL              R2, 0, R5, R9, R0   # 0x3dd4
        C_SUB            R1, R2   # 0x3dd8
        C_ADD            R0, R1   # 0x3dda
        SHRI             R1, R14, 23   # 0x3ddc
        C_ADD            R1, R0   # 0x3de0
        FFMA_F0          R2, R8, R14, R10   # 0x3de2
        MOVI             R4, 1   # 0x3de6
        SUB              R0, R4, R1, R0   # 0x3dea
        SETP_LT_NP       P0, R0, R5, R0   # 0x3dee
        ST_PRED_LOCAL    1, 232   # 0x3df2
        MOV_P            R0, 0, R5, R0, R0   # 0x3df6
        ADDI             R3, R0, -1   # 0x3dfa
        SHL              R3, R4, R3, R0   # 0x3dfe
        C_SHL            R4, R0   # 0x3e02
        ADDI             R4, R4, -1   # 0x3e04
        AND              R5, R14, R7, R0   # 0x3e08
        MOVI48           R14, 8388607   # 0x3e0c
        MOVI48           R7, 2147483647   # 0x3e12
        MOVI48           R8, 8388608   # 0x3e18
        C_OR             R8, R5   # 0x3e1e
        C_AND            R4, R8   # 0x3e20
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x3e22
        ST_PRED_LOCAL    1, 236   # 0x3e26
        SETP_EQ_NP       P1, R0, R4, R3   # 0x3e2a
        SHR              R0, R8, R0, R0   # 0x3e2e
        ANDI             R3, R0, 1   # 0x3e32
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3e36
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x3e3a
        PAND             P0, 2, 0   # 0x3e3e
        SETP_LT_F_NP     P2, R0, R9, R2   # 0x3e40
        POR              P0, 2, 0   # 0x3e44
        PAND             P0, 1, 0   # 0x3e46
        ADDI             R1, R1, -127   # 0x3e48
        SHLI             R2, R1, 23   # 0x3e4c
        C_OR             R2, R5   # 0x3e50
        LD_PRED_LOCAL    2, 232   # 0x3e52
        POR              P0, 1, 0   # 0x3e56
        ADDI_P           R0, 0, R0, 1   # 0x3e58
        LD_PRED_LOCAL    1, 232   # 0x3e5c
        MOV_P            R0, 0, R9, R0, R0   # 0x3e60
        C_ADD            R2, R11   # 0x3e64
        MOVI48           R3, 4294967169   # 0x3e66
        SETP_LT_NP       P0, R0, R3, R1   # 0x3e6c
        MOV_P            R0, 0, R2, R0, R0   # 0x3e70
        LD_LOCAL         R2, 172   # 0x3e74
        LD_LOCAL         R3, 24   # 0x3e78
        C_XOR            R2, R3   # 0x3e7c
        MOVI             R3, 127   # 0x3e7e
        SETP_LT_NP       P0, R0, R3, R12   # 0x3e82
        MOVI             R8, 127   # 0x3e86
        MOVI48           R12, 2139095040   # 0x3e8a
        MOV_P            R6, 0, R12, R0, R0   # 0x3e90
        LD_LOCAL         R5, 12   # 0x3e94
        SETP_EQ_NP       P1, R0, R5, R12   # 0x3e98
        MOV_P            R6, 1, R9, R0, R0   # 0x3e9c
        LD_LOCAL         R4, 20   # 0x3ea0
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x3ea4
        MOV_P            R6, 0, R9, R0, R0   # 0x3ea8
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x3eac
        MOV_P            R6, 0, R12, R0, R0   # 0x3eb0
        MOVI48           R3, 2147483648   # 0x3eb4
        C_AND            R2, R3   # 0x3eba
        MOVI48           R10, 2147483648   # 0x3ebc
        SETP_EQ_NP       P0, R0, R4, R12   # 0x3ec2
        C_MOV            R3, R4   # 0x3ec6
        MOV_P            R6, 0, R12, R0, R0   # 0x3ec8
        OR               R4, R6, R2, R0   # 0x3ecc
        SEL              R2, 1, R7, R4, R0   # 0x3ed0
        MOV_P            R4, 0, R2, R0, R0   # 0x3ed4
        LD_LOCAL         R2, 176   # 0x3ed8
        LD_LOCAL         R6, 36   # 0x3edc
        C_XOR            R2, R6   # 0x3ee0
        SETP_LT_NP       P0, R0, R8, R1   # 0x3ee2
        MOV_P            R0, 0, R12, R0, R0   # 0x3ee6
        LD_LOCAL         R6, 16   # 0x3eea
        SETP_EQ_NP       P1, R0, R6, R12   # 0x3eee
        MOV_P            R0, 1, R9, R0, R0   # 0x3ef2
        LD_LOCAL         R8, 32   # 0x3ef6
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x3efa
        MOV_P            R0, 0, R9, R0, R0   # 0x3efe
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x3f02
        MOV_P            R0, 0, R12, R0, R0   # 0x3f06
        AND              R1, R2, R10, R0   # 0x3f0a
        SETP_EQ_NP       P0, R0, R8, R12   # 0x3f0e
        MOV_P            R0, 0, R12, R0, R0   # 0x3f12
        OR               R10, R0, R1, R0   # 0x3f16
        SEL              R0, 1, R7, R10, R0   # 0x3f1a
        MOV_P            R10, 0, R0, R0, R0   # 0x3f1e
        OR               R0, R3, R5, R0   # 0x3f22
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3f26
        MOV_P            R4, 0, R7, R0, R0   # 0x3f2a
        OR               R0, R8, R6, R0   # 0x3f2e
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x3f32
        MOV_P            R10, 0, R7, R0, R0   # 0x3f36
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x3f3a
        MOV_P            R4, 0, R7, R0, R0   # 0x3f3e
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x3f42
        MOV_P            R10, 0, R7, R0, R0   # 0x3f46
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x3f4a
        MOV_P            R4, 0, R7, R0, R0   # 0x3f4e
        SETP_LT_U_NP     P0, R0, R12, R8   # 0x3f52
        MOV_P            R10, 0, R7, R0, R0   # 0x3f56
        C_FADD           R10, R10   # 0x3f5a
        MOVI48           R0, 3212836864   # 0x3f5c
        C_FADD           R10, R0   # 0x3f62
        C_FADD           R4, R4   # 0x3f64
        MOVI48           R2, 1065353216   # 0x3f66
        FSUB             R11, R2, R4, R0   # 0x3f6c
        MOVI48           R0, 1056964608   # 0x3f70
        C_FMUL           R11, R0   # 0x3f76
        C_FMUL           R10, R0   # 0x3f78
        MOVI48           R6, 1056964608   # 0x3f7a
        FMUL             R0, R10, R10, R0   # 0x3f80
        FFMA_F0          R1, R11, R11, R0   # 0x3f84
        C_FADD           R1, R2   # 0x3f88
        FMUL             R0, R1, R13, R0   # 0x3f8a
        MOVI48           R8, 8388608   # 0x3f8e
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x3f94
        SEL              R0, 0, R0, R1, R0   # 0x3f98
        MOVI             R2, 24   # 0x3f9c
        SEL              R2, 0, R2, R9, R0   # 0x3fa0
        SHRI             R3, R0, 23   # 0x3fa4
        SUB              R2, R3, R2, R0   # 0x3fa8
        C_AND            R0, R14   # 0x3fac
        ADDI             R2, R2, -127   # 0x3fae
        ANDI             R3, R2, 1   # 0x3fb2
        SHLI             R3, R3, 23   # 0x3fb6
        C_OR             R0, R3   # 0x3fba
        MOVI48           R9, 1065353216   # 0x3fbc
        C_ADD            R0, R9   # 0x3fc2
        RSQRT_F32        R3, R0, R0, R0   # 0x3fc4
        FMUL             R4, R0, R3, R0   # 0x3fc8
        C_FMUL           R3, R6   # 0x3fcc
        FNEG_F0          R5, R4, R0, R0   # 0x3fce
        FFMA_F0          R5, R5, R3, R6   # 0x3fd2
        FFMA_ACC_F0      R4, R4, R5   # 0x3fd6
        FNEG_F0          R6, R4, R0, R0   # 0x3fd8
        FFMA_ACC_F0      R0, R6, R4   # 0x3fdc
        FFMA_ACC_F0      R3, R3, R5   # 0x3fde
        FFMA_F0          R0, R0, R3, R4   # 0x3fe0
        ANDI             R2, R2, 1022   # 0x3fe4
        SHLI             R2, R2, 22   # 0x3fe8
        C_ADD            R0, R2   # 0x3fec
        SETP_EQ_NP       P0, R0, R1, R12   # 0x3fee
        MOV_P            R0, 0, R1, R0, R0   # 0x3ff2
        AND              R2, R1, R7, R0   # 0x3ff6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x3ffa
        MOV_P            R0, 0, R1, R0, R0   # 0x3ffe
        SETP_LT_NPI      P0, R0, R1, 0   # 0x4002
        SEL              R1, 0, R7, R0, R0   # 0x4006
        SETP_NE_NPI      P0, R0, R2, 0   # 0x400a
        MOV_P            R0, 0, R1, R0, R0   # 0x400e
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x4012
        MOV_P            R0, 0, R7, R0, R0   # 0x4016
        AND              R1, R0, R7, R0   # 0x401a
        FMUL             R2, R1, R13, R0   # 0x401e
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x4022
        SEL              R3, 1, R2, R1, R0   # 0x4026
        AND              R2, R3, R14, R0   # 0x402a
        OR               R4, R2, R9, R0   # 0x402e
        RCP_F32          R5, R4, R0, R0   # 0x4032
        FNEG_F0          R2, R4, R0, R0   # 0x4036
        MOVI48           R8, 1065353216   # 0x403a
        FFMA_F0          R6, R2, R5, R8   # 0x4040
        FFMA_ACC_F0      R5, R5, R6   # 0x4044
        FFMA_F0          R6, R2, R5, R8   # 0x4046
        FFMA_ACC_F0      R5, R5, R6   # 0x404a
        FFMA_F0          R6, R2, R5, R8   # 0x404c
        FFMA_ACC_F0      R5, R6, R5   # 0x4050
        ADDI             R6, R5, -1   # 0x4052
        FSUB             R7, R5, R6, R0   # 0x4056
        MOVI48           R9, 1056964608   # 0x405a
        C_FMUL           R7, R9   # 0x4060
        FFMA_ACC_F0      R8, R2, R5   # 0x4062
        FFMA_F0          R4, R4, R7, R8   # 0x4064
        ANDI             R7, R5, 1   # 0x4068
        SETP_NE_NPI      P2, R0, R7, 0   # 0x406c
        SEL              R7, 2, R6, R5, R0   # 0x4070
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x4074
        SEL              R7, 0, R7, R5, R0   # 0x4078
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x407c
        MOV_P            R7, 0, R6, R0, R0   # 0x4080
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x4084
        SEL              R4, 0, R7, R5, R0   # 0x4088
        ADDI             R6, R5, 1   # 0x408c
        FSUB             R5, R6, R5, R0   # 0x4090
        MOVI48           R7, 1056964608   # 0x4094
        C_FMUL           R5, R7   # 0x409a
        SEL              R7, 2, R6, R4, R0   # 0x409c
        FFMA_F0          R5, R2, R5, R8   # 0x40a0
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x40a4
        SEL              R7, 0, R7, R4, R0   # 0x40a8
        MOVI             R9, 0   # 0x40ac
        SETP_LT_F_NP     P0, R0, R9, R5   # 0x40b0
        MOV_P            R7, 0, R6, R0, R0   # 0x40b4
        SETP_LT_F_NP     P0, R0, R9, R8   # 0x40b8
        MOV_P            R4, 0, R7, R0, R0   # 0x40bc
        SHRI             R3, R3, 23   # 0x40c0
        MOVI             R6, 24   # 0x40c4
        SEL              R5, 1, R6, R9, R0   # 0x40c8
        SUB              R3, R5, R3, R0   # 0x40cc
        SHRI             R5, R4, 23   # 0x40d0
        C_ADD            R5, R3   # 0x40d4
        MOVI48           R3, 4294967170   # 0x40d6
        C_SUB            R3, R5   # 0x40dc
        SETP_LT_NP       P0, R0, R6, R3   # 0x40de
        ST_PRED_LOCAL    1, 232   # 0x40e2
        MOVI             R6, 24   # 0x40e6
        MOV_P            R3, 0, R6, R0, R0   # 0x40ea
        ADDI             R6, R3, -1   # 0x40ee
        MOVI             R7, 1   # 0x40f2
        SHL              R6, R7, R6, R0   # 0x40f6
        C_SHL            R7, R3   # 0x40fa
        AND              R8, R4, R14, R0   # 0x40fc
        MOVI48           R9, 8388608   # 0x4100
        C_OR             R9, R8   # 0x4106
        SHR              R3, R9, R3, R0   # 0x4108
        ADDI             R7, R7, -1   # 0x410c
        C_AND            R7, R9   # 0x4110
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x4112
        ST_PRED_LOCAL    1, 236   # 0x4116
        MOVI48           R9, 2147483647   # 0x411a
        SETP_EQ_NP       P1, R0, R7, R6   # 0x4120
        SHLI             R6, R5, 23   # 0x4124
        C_OR             R6, R8   # 0x4128
        MOVI48           R7, 1065353216   # 0x412a
        ST_LOCAL         R7, 156   # 0x4130
        FFMA_F0          R2, R2, R4, R7   # 0x4134
        ANDI             R4, R3, 1   # 0x4138
        SETP_NE_NPI      P0, R0, R4, 0   # 0x413c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x4140
        PAND             P0, 2, 0   # 0x4144
        MOVI             R4, 0   # 0x4146
        SETP_LT_F_NP     P2, R0, R4, R2   # 0x414a
        POR              P0, 2, 0   # 0x414e
        PAND             P0, 1, 0   # 0x4150
        MOVI48           R2, 1065353216   # 0x4152
        C_ADD            R2, R6   # 0x4158
        LD_PRED_LOCAL    2, 232   # 0x415a
        POR              P0, 1, 0   # 0x415e
        ADDI_P           R3, 0, R3, 1   # 0x4160
        LD_PRED_LOCAL    1, 232   # 0x4164
        MOV_P            R3, 0, R4, R0, R0   # 0x4168
        MOVI             R6, 0   # 0x416c
        MOVI48           R4, 4294967169   # 0x4170
        SETP_LT_NP       P0, R0, R4, R5   # 0x4176
        MOV_P            R3, 0, R2, R0, R0   # 0x417a
        MOVI             R2, 127   # 0x417e
        SETP_LT_NP       P0, R0, R2, R5   # 0x4182
        MOV_P            R3, 0, R12, R0, R0   # 0x4186
        SETP_EQ_NP       P0, R0, R1, R12   # 0x418a
        MOV_P            R3, 0, R6, R0, R0   # 0x418e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4192
        MOV_P            R3, 0, R12, R0, R0   # 0x4196
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x419a
        MOVI48           R1, 2147483648   # 0x419e
        C_AND            R0, R1   # 0x41a4
        C_OR             R0, R3   # 0x41a6
        MOV_P            R0, 0, R9, R0, R0   # 0x41a8
        MOVI48           R1, 1080452710   # 0x41ac
        ST_LOCAL         R1, 32   # 0x41b2
        C_FMUL           R11, R0   # 0x41b6
        ST_LOCAL         R11, 20   # 0x41b8
        C_FMUL           R10, R0   # 0x41bc
        ST_LOCAL         R10, 16   # 0x41be
        FNEG_F0          R2, R0, R0, R0   # 0x41c2
        MOVI             R3, 0   # 0x41c6
        MOVI             R4, 0   # 0x41ca
        MOVI             R5, 0   # 0x41ce
        MOVI             R0, 0   # 0x41d2
        ST_LOCAL         R0, 36   # 0x41d6
        ST_LOCAL         R0, 40   # 0x41da
        MOVI48           R0, 1065353216   # 0x41de
        ST_LOCAL         R0, 160   # 0x41e4
        ST_LOCAL         R0, 164   # 0x41e8
        MOVI             R0, 0   # 0x41ec
        ST_LOCAL         R0, 124   # 0x41f0
L41f4:  ST_LOCAL         R2, 24   # 0x41f4
        ST_LOCAL         R5, 140   # 0x41f8
        ST_LOCAL         R4, 136   # 0x41fc
        ST_LOCAL         R3, 132   # 0x4200
        FABS_F0          R3, R2, R0, R0   # 0x4204
        C_FMUL           R3, R13   # 0x4208
        C_AND            R2, R9   # 0x420a
        ST_LOCAL         R2, 108   # 0x420c
        MOVI48           R1, 8388608   # 0x4210
        SETP_LT_U_NP     P0, R0, R2, R1   # 0x4216
        ST_PRED_LOCAL    1, 236   # 0x421a
        ST_LOCAL         R3, 144   # 0x421e
        SEL              R0, 0, R3, R2, R0   # 0x4222
        ST_LOCAL         R0, 48   # 0x4226
        MOVI48           R10, 8388607   # 0x422a
        C_AND            R0, R10   # 0x4230
        MOVI48           R6, 1065353216   # 0x4232
        C_OR             R0, R6   # 0x4238
        RCP_F32          R2, R0, R0, R0   # 0x423a
        FNEG_F0          R5, R0, R0, R0   # 0x423e
        FFMA_F0          R3, R5, R2, R6   # 0x4242
        FFMA_ACC_F0      R2, R2, R3   # 0x4246
        FFMA_F0          R3, R5, R2, R6   # 0x4248
        FFMA_ACC_F0      R2, R2, R3   # 0x424c
        FFMA_F0          R3, R5, R2, R6   # 0x424e
        FFMA_ACC_F0      R2, R3, R2   # 0x4252
        ADDI             R3, R2, -1   # 0x4254
        FSUB             R4, R2, R3, R0   # 0x4258
        MOVI48           R7, 1056964608   # 0x425c
        C_FMUL           R4, R7   # 0x4262
        MOVI48           R8, 1056964608   # 0x4264
        FFMA_F0          R7, R5, R2, R6   # 0x426a
        MOVI48           R12, 1065353216   # 0x426e
        FFMA_F0          R0, R0, R4, R7   # 0x4274
        ANDI             R4, R2, 1   # 0x4278
        SETP_NE_NPI      P1, R0, R4, 0   # 0x427c
        SEL              R4, 1, R3, R2, R0   # 0x4280
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4284
        SEL              R4, 0, R4, R2, R0   # 0x4288
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x428c
        MOV_P            R4, 0, R3, R0, R0   # 0x4290
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x4294
        SEL              R6, 0, R4, R2, R0   # 0x4298
        ADDI             R0, R2, 1   # 0x429c
        FSUB             R2, R0, R2, R0   # 0x42a0
        SEL              R3, 1, R0, R6, R0   # 0x42a4
        C_FMUL           R2, R8   # 0x42a8
        MOVI48           R14, 1056964608   # 0x42aa
        FFMA_F0          R4, R5, R2, R7   # 0x42b0
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x42b4
        SEL              R2, 0, R3, R6, R0   # 0x42b8
        MOVI             R3, 0   # 0x42bc
        SETP_LT_F_NP     P0, R0, R3, R4   # 0x42c0
        MOV_P            R2, 0, R0, R0, R0   # 0x42c4
        LD_LOCAL         R0, 16   # 0x42c8
        ST_LOCAL         R0, 16   # 0x42cc
        FABS_F0          R3, R0, R0, R0   # 0x42d0
        C_FMUL           R3, R13   # 0x42d4
        AND              R4, R0, R9, R0   # 0x42d6
        ST_LOCAL         R4, 116   # 0x42da
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x42de
        ST_PRED_LOCAL    1, 232   # 0x42e2
        ST_LOCAL         R3, 152   # 0x42e6
        SEL              R0, 0, R3, R4, R0   # 0x42ea
        ST_LOCAL         R0, 44   # 0x42ee
        C_AND            R0, R10   # 0x42f2
        MOVI48           R4, 2147483647   # 0x42f4
        OR               R9, R0, R12, R0   # 0x42fa
        RCP_F32          R3, R9, R0, R0   # 0x42fe
        FNEG_F0          R0, R9, R0, R0   # 0x4302
        ST_LOCAL         R0, 12   # 0x4306
        FFMA_F0          R8, R0, R3, R12   # 0x430a
        FFMA_ACC_F0      R3, R3, R8   # 0x430e
        FFMA_F0          R8, R0, R3, R12   # 0x4310
        FFMA_ACC_F0      R3, R3, R8   # 0x4314
        FFMA_F0          R8, R0, R3, R12   # 0x4316
        FFMA_ACC_F0      R3, R8, R3   # 0x431a
        ADDI             R10, R3, -1   # 0x431c
        FSUB             R11, R3, R10, R0   # 0x4320
        C_FMUL           R11, R14   # 0x4324
        FFMA_F0          R8, R0, R3, R12   # 0x4326
        FFMA_F0          R9, R9, R11, R8   # 0x432a
        ANDI             R11, R3, 1   # 0x432e
        SETP_NE_NPI      P2, R0, R11, 0   # 0x4332
        SEL              R11, 2, R10, R3, R0   # 0x4336
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x433a
        SEL              R12, 0, R11, R3, R0   # 0x433e
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4342
        MOV_P            R12, 0, R10, R0, R0   # 0x4346
        LD_LOCAL         R9, 20   # 0x434a
        ST_LOCAL         R9, 20   # 0x434e
        FABS_F0          R0, R9, R0, R0   # 0x4352
        C_FMUL           R0, R13   # 0x4356
        C_AND            R4, R9   # 0x4358
        ST_LOCAL         R4, 112   # 0x435a
        SETP_LT_U_NP     P0, R0, R4, R1   # 0x435e
        ST_PRED_LOCAL    1, 240   # 0x4362
        ST_LOCAL         R0, 148   # 0x4366
        SEL              R1, 0, R0, R4, R0   # 0x436a
        ST_LOCAL         R1, 56   # 0x436e
        MOVI48           R0, 8388607   # 0x4372
        AND              R9, R1, R0, R0   # 0x4378
        MOVI48           R4, 1065353216   # 0x437c
        OR               R14, R9, R4, R0   # 0x4382
        RCP_F32          R9, R14, R0, R0   # 0x4386
        FNEG_F0          R10, R14, R0, R0   # 0x438a
        FFMA_F0          R13, R10, R9, R4   # 0x438e
        FFMA_ACC_F0      R9, R9, R13   # 0x4392
        FFMA_F0          R13, R10, R9, R4   # 0x4394
        FFMA_ACC_F0      R9, R9, R13   # 0x4398
        FFMA_F0          R13, R10, R9, R4   # 0x439a
        FFMA_F0          R13, R13, R9, R9   # 0x439e
        ADDI             R1, R13, -1   # 0x43a2
        FSUB             R0, R13, R1, R0   # 0x43a6
        MOVI48           R9, 1056964608   # 0x43aa
        C_FMUL           R0, R9   # 0x43b0
        FFMA_F0          R9, R10, R13, R4   # 0x43b2
        FFMA_F0          R0, R14, R0, R9   # 0x43b6
        ANDI             R14, R13, 1   # 0x43ba
        SETP_NE_NPI      P1, R0, R14, 0   # 0x43be
        SEL              R14, 1, R1, R13, R0   # 0x43c2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x43c6
        SEL              R11, 0, R14, R13, R0   # 0x43ca
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x43ce
        MOV_P            R11, 0, R1, R0, R0   # 0x43d2
        MOVI             R14, 0   # 0x43d6
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x43da
        MOV_P            R6, 0, R2, R0, R0   # 0x43de
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x43e2
        SEL              R7, 0, R12, R3, R0   # 0x43e6
        ADDI             R0, R3, 1   # 0x43ea
        FSUB             R1, R0, R3, R0   # 0x43ee
        SEL              R2, 2, R0, R7, R0   # 0x43f2
        MOVI48           R4, 1056964608   # 0x43f6
        C_FMUL           R1, R4   # 0x43fc
        LD_LOCAL         R3, 12   # 0x43fe
        FFMA_F0          R1, R3, R1, R8   # 0x4402
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x4406
        SEL              R2, 0, R2, R7, R0   # 0x440a
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x440e
        MOV_P            R2, 0, R0, R0, R0   # 0x4412
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4416
        SEL              R12, 0, R11, R13, R0   # 0x441a
        ADDI             R0, R13, 1   # 0x441e
        FSUB             R1, R0, R13, R0   # 0x4422
        MOVI48           R13, 1266679808   # 0x4426
        C_FMUL           R1, R4   # 0x442c
        SEL              R3, 1, R0, R12, R0   # 0x442e
        FFMA_F0          R1, R10, R1, R9   # 0x4432
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x4436
        SEL              R3, 0, R3, R12, R0   # 0x443a
        MOVI             R4, 0   # 0x443e
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x4442
        MOV_P            R3, 0, R0, R0, R0   # 0x4446
        SETP_LT_F_NP     P0, R0, R4, R9   # 0x444a
        MOV_P            R12, 0, R3, R0, R0   # 0x444e
        SETP_LT_F_NP     P0, R0, R4, R8   # 0x4452
        MOV_P            R7, 0, R2, R0, R0   # 0x4456
        LD_LOCAL         R0, 48   # 0x445a
        SHRI             R0, R0, 23   # 0x445e
        MOVI             R9, 0   # 0x4462
        MOVI             R4, 24   # 0x4466
        LD_PRED_LOCAL    1, 236   # 0x446a
        SEL              R1, 0, R4, R9, R0   # 0x446e
        SUB              R0, R1, R0, R0   # 0x4472
        SHRI             R1, R6, 23   # 0x4476
        ADD              R8, R1, R0, R0   # 0x447a
        MOVI48           R0, 4294967170   # 0x447e
        C_SUB            R0, R8   # 0x4484
        SETP_LT_NP       P0, R0, R4, R0   # 0x4486
        ST_PRED_LOCAL    1, 236   # 0x448a
        MOV_P            R0, 0, R4, R0, R0   # 0x448e
        MOVI             R14, 1   # 0x4492
        SHL              R2, R14, R0, R0   # 0x4496
        ADDI             R2, R2, -1   # 0x449a
        MOVI48           R1, 1065353216   # 0x449e
        FFMA_F0          R3, R5, R6, R1   # 0x44a4
        MOVI48           R1, 8388607   # 0x44a8
        AND              R5, R6, R1, R0   # 0x44ae
        MOVI48           R1, 8388608   # 0x44b2
        OR               R6, R5, R1, R0   # 0x44b8
        C_AND            R2, R6   # 0x44bc
        C_SHR            R6, R0   # 0x44be
        ADDI             R0, R0, -1   # 0x44c0
        SHL              R0, R14, R0, R0   # 0x44c4
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x44c8
        ST_PRED_LOCAL    1, 244   # 0x44cc
        SETP_EQ_NP       P1, R0, R2, R0   # 0x44d0
        SHLI             R0, R8, 23   # 0x44d4
        C_OR             R0, R5   # 0x44d8
        ANDI             R2, R6, 1   # 0x44da
        SETP_NE_NPI      P0, R0, R2, 0   # 0x44de
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x44e2
        PAND             P0, 2, 0   # 0x44e6
        MOVI             R1, 0   # 0x44e8
        SETP_LT_F_NP     P2, R0, R1, R3   # 0x44ec
        POR              P0, 2, 0   # 0x44f0
        PAND             P0, 1, 0   # 0x44f2
        LD_PRED_LOCAL    2, 240   # 0x44f4
        POR              P0, 1, 0   # 0x44f8
        ADDI_P           R6, 0, R6, 1   # 0x44fa
        LD_PRED_LOCAL    1, 236   # 0x44fe
        MOV_P            R6, 0, R9, R0, R0   # 0x4502
        MOVI48           R1, 1065353216   # 0x4506
        C_ADD            R0, R1   # 0x450c
        MOVI48           R2, 4294967169   # 0x450e
        SETP_LT_NP       P0, R0, R2, R8   # 0x4514
        MOV_P            R6, 0, R0, R0, R0   # 0x4518
        LD_LOCAL         R0, 56   # 0x451c
        SHRI             R0, R0, 23   # 0x4520
        LD_PRED_LOCAL    1, 240   # 0x4524
        SEL              R2, 0, R4, R9, R0   # 0x4528
        SUB              R0, R2, R0, R0   # 0x452c
        SHRI             R2, R12, 23   # 0x4530
        ADD              R11, R2, R0, R0   # 0x4534
        MOVI48           R0, 4294967170   # 0x4538
        C_SUB            R0, R11   # 0x453e
        SETP_LT_NP       P0, R0, R4, R0   # 0x4540
        ST_PRED_LOCAL    1, 236   # 0x4544
        MOV_P            R0, 0, R4, R0, R0   # 0x4548
        SHL              R2, R14, R0, R0   # 0x454c
        ADDI             R2, R2, -1   # 0x4550
        FFMA_F0          R3, R10, R12, R1   # 0x4554
        MOVI48           R1, 8388607   # 0x4558
        AND              R10, R12, R1, R0   # 0x455e
        MOVI48           R1, 8388608   # 0x4562
        OR               R5, R10, R1, R0   # 0x4568
        C_AND            R2, R5   # 0x456c
        C_SHR            R5, R0   # 0x456e
        ADDI             R0, R0, -1   # 0x4570
        SHL              R0, R14, R0, R0   # 0x4574
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x4578
        ST_PRED_LOCAL    1, 240   # 0x457c
        SETP_EQ_NP       P1, R0, R2, R0   # 0x4580
        SHLI             R0, R11, 23   # 0x4584
        C_OR             R0, R10   # 0x4588
        ANDI             R2, R5, 1   # 0x458a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x458e
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4592
        PAND             P0, 2, 0   # 0x4596
        MOVI             R2, 0   # 0x4598
        SETP_LT_F_NP     P2, R0, R2, R3   # 0x459c
        POR              P0, 2, 0   # 0x45a0
        PAND             P0, 1, 0   # 0x45a2
        LD_PRED_LOCAL    2, 236   # 0x45a4
        POR              P0, 1, 0   # 0x45a8
        ADDI_P           R5, 0, R5, 1   # 0x45aa
        LD_PRED_LOCAL    1, 236   # 0x45ae
        MOV_P            R5, 0, R9, R0, R0   # 0x45b2
        MOVI48           R10, 1065353216   # 0x45b6
        C_ADD            R0, R10   # 0x45bc
        MOVI48           R2, 4294967169   # 0x45be
        SETP_LT_NP       P0, R0, R2, R11   # 0x45c4
        MOV_P            R5, 0, R0, R0, R0   # 0x45c8
        LD_LOCAL         R0, 44   # 0x45cc
        SHRI             R0, R0, 23   # 0x45d0
        LD_PRED_LOCAL    1, 232   # 0x45d4
        SEL              R2, 0, R4, R9, R0   # 0x45d8
        SUB              R0, R2, R0, R0   # 0x45dc
        SHRI             R2, R7, 23   # 0x45e0
        C_ADD            R2, R0   # 0x45e4
        MOVI48           R0, 4294967170   # 0x45e6
        SUB              R3, R0, R2, R0   # 0x45ec
        SETP_LT_NP       P0, R0, R4, R3   # 0x45f0
        ST_PRED_LOCAL    1, 232   # 0x45f4
        MOV_P            R3, 0, R4, R0, R0   # 0x45f8
        LD_LOCAL         R0, 12   # 0x45fc
        FFMA_F0          R4, R0, R7, R10   # 0x4600
        MOVI48           R0, 8388607   # 0x4604
        C_AND            R7, R0   # 0x460a
        SHL              R0, R14, R3, R0   # 0x460c
        ADDI             R0, R0, -1   # 0x4610
        OR               R10, R7, R1, R0   # 0x4614
        AND              R12, R10, R0, R0   # 0x4618
        SHR              R0, R10, R3, R0   # 0x461c
        ADDI             R3, R3, -1   # 0x4620
        MOVI             R1, 1   # 0x4624
        ST_LOCAL         R1, 48   # 0x4628
        SHL              R3, R14, R3, R0   # 0x462c
        SETP_LT_U_NP     P0, R0, R3, R12   # 0x4630
        ST_PRED_LOCAL    1, 236   # 0x4634
        MOVI48           R1, 1065353216   # 0x4638
        SETP_EQ_NP       P0, R0, R12, R3   # 0x463e
        ST_PRED_LOCAL    1, 240   # 0x4642
        SHLI             R3, R2, 23   # 0x4646
        C_OR             R3, R7   # 0x464a
        ANDI             R7, R0, 1   # 0x464c
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4650
        MOVI             R7, 0   # 0x4654
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x4658
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x465c
        PAND             P0, 2, 0   # 0x4660
        POR              P0, 1, 0   # 0x4662
        LD_PRED_LOCAL    2, 236   # 0x4664
        PAND             P0, 1, 0   # 0x4668
        C_ADD            R3, R1   # 0x466a
        LD_PRED_LOCAL    2, 232   # 0x466c
        POR              P0, 1, 0   # 0x4670
        ADDI_P           R0, 0, R0, 1   # 0x4672
        LD_PRED_LOCAL    1, 232   # 0x4676
        MOV_P            R0, 0, R9, R0, R0   # 0x467a
        MOVI48           R1, 4294967169   # 0x467e
        SETP_LT_NP       P0, R0, R1, R2   # 0x4684
        MOV_P            R0, 0, R3, R0, R0   # 0x4688
        MOVI             R1, 127   # 0x468c
        SETP_LT_NP       P1, R0, R1, R8   # 0x4690
        SETP_LT_NP       P0, R0, R1, R11   # 0x4694
        MOVI48           R11, 8388607   # 0x4698
        SETP_LT_NP       P2, R0, R1, R2   # 0x469e
        MOVI48           R1, 2139095040   # 0x46a2
        MOV_P            R0, 2, R1, R0, R0   # 0x46a8
        MOV_P            R5, 0, R1, R0, R0   # 0x46ac
        LD_LOCAL         R7, 112   # 0x46b0
        SETP_EQ_NP       P0, R0, R7, R1   # 0x46b4
        MOV_P            R5, 0, R9, R0, R0   # 0x46b8
        LD_LOCAL         R4, 116   # 0x46bc
        SETP_EQ_NP       P0, R0, R4, R1   # 0x46c0
        MOV_P            R0, 0, R9, R0, R0   # 0x46c4
        MOV_P            R6, 1, R1, R0, R0   # 0x46c8
        LD_LOCAL         R3, 108   # 0x46cc
        SETP_EQ_NP       P0, R0, R3, R1   # 0x46d0
        MOV_P            R6, 0, R9, R0, R0   # 0x46d4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x46d8
        MOV_P            R6, 0, R1, R0, R0   # 0x46dc
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x46e0
        MOV_P            R0, 0, R1, R0, R0   # 0x46e4
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x46e8
        C_MOV            R2, R7   # 0x46ec
        MOV_P            R5, 0, R1, R0, R0   # 0x46ee
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x46f2
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x46f6
        SETP_LT_U_NP     P1, R0, R1, R3   # 0x46fa
        MOVI48           R1, 2147483648   # 0x46fe
        LD_LOCAL         R2, 24   # 0x4704
        C_AND            R2, R1   # 0x4708
        LD_LOCAL         R3, 16   # 0x470a
        C_AND            R3, R1   # 0x470e
        LD_LOCAL         R4, 20   # 0x4710
        C_AND            R4, R1   # 0x4714
        C_OR             R4, R5   # 0x4716
        C_OR             R3, R0   # 0x4718
        C_OR             R2, R6   # 0x471a
        MOVI48           R0, 2147483647   # 0x471c
        MOV_P            R2, 1, R0, R0, R0   # 0x4722
        MOV_P            R3, 2, R0, R0, R0   # 0x4726
        MOV_P            R4, 0, R0, R0, R0   # 0x472a
        MOVI48           R1, 4294967295   # 0x472e
        MOVI48           R0, 4294967295   # 0x4734
        ST_LOCAL         R0, 44   # 0x473a
        ST_GLOBAL        R1, R15, 100   # 0x473e
        MOVI48           R0, 1900671690   # 0x4742
        ST_LOCAL         R0, 12   # 0x4748
        LD_LOCAL         R0, 32   # 0x474c
        FNEG_F0          R0, R0, R0, R0   # 0x4750
        ST_LOCAL         R2, 72   # 0x4754
        C_FMUL           R0, R2   # 0x4758
        ST_LOCAL         R0, 76   # 0x475a
        LD_LOCAL         R0, 36   # 0x475e
        FNEG_F0          R0, R0, R0, R0   # 0x4762
        ST_LOCAL         R4, 64   # 0x4766
        C_FMUL           R0, R4   # 0x476a
        ST_LOCAL         R0, 80   # 0x476c
        LD_LOCAL         R0, 40   # 0x4770
        FNEG_F0          R0, R0, R0, R0   # 0x4774
        ST_LOCAL         R3, 68   # 0x4778
        C_FMUL           R0, R3   # 0x477c
        ST_LOCAL         R0, 84   # 0x477e
        LD_PRED_LOCAL    4, 20   # 0x4782
L4786:  MOVI             R0, 32   # 0x4786
        C_SUB            R0, R9   # 0x478a
        MOVI48           R1, 321332815   # 0x478c
        SHL              R0, R1, R0, R0   # 0x4792
        MOVI48           R4, 642665631   # 0x4796
        SHR              R2, R4, R9, R0   # 0x479c
        C_OR             R0, R2   # 0x47a0
        ADDI             R2, R9, -32   # 0x47a2
        SHR              R2, R1, R2, R0   # 0x47a6
        SETP_LT_U_NPI    P0, R0, R9, 32   # 0x47aa
        MOV_P            R2, 0, R0, R0, R0   # 0x47ae
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x47b2
        MOV_P            R2, 0, R4, R0, R0   # 0x47b6
        ANDI             R0, R2, 1   # 0x47ba
        SETP_NE_NPI      P0, R0, R0, 0   # 0x47be
        BRA_PRED         4, L4966   # 0x47c2
        MOVI             R0, 2   # 0x47c6
        LD_GLOBAL        R8, R0, 28   # 0x47ca
        SHLI             R0, R9, 3   # 0x47ce
        ADDI             R0, R0, 2816   # 0x47d2
        LD_GLOBAL_IDX    R12, R8, R0, 0, 0   # 0x47d6
        ADDI             R0, R9, 1   # 0x47da
        ST_LOCAL         R0, 56   # 0x47de
        MULI             R0, R0, 24   # 0x47e2
        ADDI             R2, R0, 3328   # 0x47e6
        LD_GLOBAL_IDX    R3, R8, R2, 0, 0   # 0x47ea
        ADDI             R2, R0, 3340   # 0x47ee
        LD_GLOBAL_IDX    R5, R8, R2, 0, 0   # 0x47f2
        MULI             R11, R12, 24   # 0x47f6
        ADDI             R2, R11, 3328   # 0x47fa
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x47fe
        ADDI             R7, R11, 3340   # 0x4802
        LD_GLOBAL_IDX    R7, R8, R7, 0, 0   # 0x4806
        LD_LOCAL         R1, 72   # 0x480a
        LD_LOCAL         R4, 76   # 0x480e
        FFMA_F0          R6, R7, R1, R4   # 0x4812
        ST_LOCAL         R6, 60   # 0x4816
        FFMA_F0          R2, R2, R1, R4   # 0x481a
        FFMA_F0          R13, R5, R1, R4   # 0x481e
        FFMA_F0          R14, R3, R1, R4   # 0x4822
        ADDI             R3, R11, 3320   # 0x4826
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x482a
        ADDI             R5, R0, 3320   # 0x482e
        LD_GLOBAL_IDX    R5, R8, R5, 0, 0   # 0x4832
        ADDI             R10, R0, 3332   # 0x4836
        LD_GLOBAL_IDX    R4, R8, R10, 0, 0   # 0x483a
        ADDI             R10, R11, 3332   # 0x483e
        LD_GLOBAL_IDX    R10, R8, R10, 0, 0   # 0x4842
        LD_LOCAL         R1, 68   # 0x4846
        LD_LOCAL         R6, 84   # 0x484a
        FFMA_F0          R10, R10, R1, R6   # 0x484e
        FFMA_F0          R4, R4, R1, R6   # 0x4852
        FFMA_F0          R5, R5, R1, R6   # 0x4856
        FFMA_F0          R3, R3, R1, R6   # 0x485a
        ADDI             R6, R0, 3336   # 0x485e
        ADDI             R0, R0, 3324   # 0x4862
        LD_GLOBAL_IDX    R9, R8, R0, 0, 0   # 0x4866
        LD_GLOBAL_IDX    R6, R8, R6, 0, 0   # 0x486a
        ADDI             R0, R11, 3324   # 0x486e
        LD_GLOBAL_IDX    R1, R8, R0, 0, 0   # 0x4872
        ADDI             R11, R11, 3336   # 0x4876
        LD_GLOBAL_IDX    R8, R8, R11, 0, 0   # 0x487a
        LD_LOCAL         R7, 64   # 0x487e
        LD_LOCAL         R0, 80   # 0x4882
        FFMA_F0          R11, R8, R7, R0   # 0x4886
        FFMA_F0          R8, R1, R7, R0   # 0x488a
        FFMA_F0          R6, R6, R7, R0   # 0x488e
        FFMA_F0          R1, R9, R7, R0   # 0x4892
        FMAX             R7, R1, R6, R0   # 0x4896
        C_FMIN           R1, R6   # 0x489a
        FMAX             R0, R5, R4, R0   # 0x489c
        C_FMIN           R5, R4   # 0x48a0
        FMAX             R6, R8, R11, R0   # 0x48a2
        FMAX             R4, R3, R10, R0   # 0x48a6
        C_FMIN           R4, R6   # 0x48aa
        C_FMAX           R5, R1   # 0x48ac
        C_FMIN           R0, R7   # 0x48ae
        FMIN             R1, R14, R13, R0   # 0x48b0
        C_FMAX           R14, R13   # 0x48b4
        LD_LOCAL         R9, 60   # 0x48b6
        FMAX             R6, R2, R9, R0   # 0x48ba
        LD_LOCAL         R7, 12   # 0x48be
        C_FMIN           R6, R7   # 0x48c2
        C_FMIN           R14, R7   # 0x48c4
        C_FMIN           R14, R0   # 0x48c6
        MOVI             R7, 0   # 0x48c8
        C_FMAX           R1, R7   # 0x48cc
        C_FMAX           R1, R5   # 0x48ce
        C_FMIN           R6, R4   # 0x48d0
        C_FMIN           R8, R11   # 0x48d2
        MOVI48           R11, 8388607   # 0x48d4
        C_FMIN           R3, R10   # 0x48da
        C_FMAX           R3, R8   # 0x48dc
        C_FMIN           R2, R9   # 0x48de
        C_FMAX           R2, R7   # 0x48e0
        C_FMAX           R2, R3   # 0x48e2
        SETP_LE_F_NP     P0, R0, R2, R6   # 0x48e4
        SETP_LT_F_NP     P1, R0, R2, R1   # 0x48e8
        SETP_LE_F_NP     P2, R0, R1, R14   # 0x48ec
        MOVI             R0, 0   # 0x48f0
        ADDI_P           R0, 2, R0, 1   # 0x48f4
        LD_PRED_LOCAL    4, 20   # 0x48f8
        MOVI             R1, 0   # 0x48fc
        ADDI_P           R1, 0, R1, 1   # 0x4900
        AND              R2, R1, R0, R0   # 0x4904
        SEL              R3, 1, R2, R7, R0   # 0x4908
        XORI             R4, R0, 1   # 0x490c
        C_OR             R3, R4   # 0x4910
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4912
        LD_LOCAL         R4, 56   # 0x4916
        SEL              R3, 1, R4, R12, R0   # 0x491a
        MOV_P            R12, 0, R4, R0, R0   # 0x491e
        MOVI48           R13, 1266679808   # 0x4922
        LD_LOCAL         R4, 48   # 0x4928
        ST_GLOBAL_IDX    R3, R15, R4, 1, 100   # 0x492c
        C_OR             R0, R1   # 0x4930
        XORI             R1, R0, 1   # 0x4932
        SUB              R1, R2, R1, R0   # 0x4936
        C_ADD            R4, R1   # 0x493a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x493c
        ST_LOCAL         R4, 48   # 0x4940
        LD_GLOBAL_IDX    R0, R15, R4, 1, 100   # 0x4944
        MOV_P            R12, 0, R0, R0, R0   # 0x4948
        LD_LOCAL         R0, 52   # 0x494c
        C_ADDI           R0, 1   # 0x4950
        ST_LOCAL         R0, 52   # 0x4952
        SETP_NE_NPI      P0, R0, R12, -1   # 0x4956
        C_MOV            R9, R12   # 0x495a
        BRA_PRED         0, L4786   # 0x495c
        MOVI48           R9, 4294967295   # 0x4960
L4966:  SETP_EQ_NPI      P0, R0, R9, -1   # 0x4966
        BRA_PRED         4, L4984   # 0x496a
        MOVI48           R9, 4294967295   # 0x496e
        MOVI48           R14, 8388608   # 0x4974
        MOVI48           R10, 1065353216   # 0x497a
        BRA              L4b98   # 0x4980
L4984:  MOVI48           R8, 2147483647   # 0x4984
        MOVI48           R14, 8388608   # 0x498a
        MOVI48           R10, 1065353216   # 0x4990
        MOVI             R7, 0   # 0x4996
L499a:  MOVI             R0, 32   # 0x499a
        C_SUB            R0, R9   # 0x499e
        MOVI48           R3, 321332815   # 0x49a0
        SHL              R1, R3, R0, R0   # 0x49a6
        MOVI48           R5, 642665631   # 0x49aa
        SHR              R2, R5, R9, R0   # 0x49b0
        C_OR             R1, R2   # 0x49b4
        ADDI             R2, R9, -32   # 0x49b6
        C_SHR            R3, R2   # 0x49ba
        SETP_LT_U_NPI    P0, R0, R9, 32   # 0x49bc
        MOV_P            R3, 0, R1, R0, R0   # 0x49c0
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x49c4
        MOV_P            R3, 0, R5, R0, R0   # 0x49c8
        ANDI             R1, R3, 1   # 0x49cc
        SETP_NE_NPI      P0, R0, R1, 0   # 0x49d0
        BRA_PRED         0, L4b98   # 0x49d4
        MOVI48           R3, 1826150832   # 0x49d8
        SHL              R0, R3, R0, R0   # 0x49de
        MOVI48           R4, 3652301664   # 0x49e2
        SHR              R1, R4, R9, R0   # 0x49e8
        C_OR             R0, R1   # 0x49ec
        SHR              R1, R3, R2, R0   # 0x49ee
        SETP_LT_U_NPI    P0, R0, R9, 32   # 0x49f2
        MOV_P            R1, 0, R0, R0, R0   # 0x49f6
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x49fa
        MOV_P            R1, 0, R4, R0, R0   # 0x49fe
        MOVI             R0, 2   # 0x4a02
        LD_GLOBAL        R2, R0, 28   # 0x4a06
        C_SHLI           R9, 3   # 0x4a0a
        ADDI             R0, R9, 2820   # 0x4a0c
        LD_GLOBAL_IDX    R0, R2, R0, 0, 0   # 0x4a10
        ADDI             R3, R9, 2816   # 0x4a14
        LD_GLOBAL_IDX    R9, R2, R3, 0, 0   # 0x4a18
        C_ANDI           R1, 1   # 0x4a1c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4a1e
        BRA_PRED         4, L4b70   # 0x4a22
        ADD              R12, R9, R0, R0   # 0x4a26
L4a2a:  MULI             R0, R9, 40   # 0x4a2a
        MOVI             R1, 2   # 0x4a2e
        LD_GLOBAL        R1, R1, 28   # 0x4a32
        LD_GLOBAL_IDX    R2, R1, R0, 0, 4   # 0x4a36
        LD_LOCAL         R3, 36   # 0x4a3a
        FSUB             R3, R3, R2, R0   # 0x4a3e
        LD_GLOBAL_IDX    R2, R1, R0, 0, 0   # 0x4a42
        LD_LOCAL         R4, 40   # 0x4a46
        FSUB             R4, R4, R2, R0   # 0x4a4a
        LD_LOCAL         R2, 16   # 0x4a4e
        FMUL             R2, R2, R4, R0   # 0x4a52
        LD_LOCAL         R5, 20   # 0x4a56
        FFMA_ACC_F0      R2, R3, R5   # 0x4a5a
        LD_GLOBAL_IDX    R5, R1, R0, 0, 8   # 0x4a5c
        LD_LOCAL         R6, 32   # 0x4a60
        FSUB             R5, R6, R5, R0   # 0x4a64
        LD_LOCAL         R6, 24   # 0x4a68
        FFMA_ACC_F0      R2, R5, R6   # 0x4a6c
        C_FMUL           R4, R4   # 0x4a6e
        FFMA_F0          R3, R3, R3, R4   # 0x4a70
        FFMA_ACC_F0      R3, R5, R5   # 0x4a74
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4a76
        FNEG_F0          R1, R0, R0, R0   # 0x4a7a
        FFMA_F0          R0, R0, R1, R3   # 0x4a7e
        FNEG_F0          R0, R0, R0, R0   # 0x4a82
        FFMA_F0          R3, R2, R2, R0   # 0x4a86
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x4a8a
        PXOR             P0, 0, 2   # 0x4a8e
        BRA_PRED         0, L4b66   # 0x4a90
        SETP_LT_U_NP     P0, R0, R3, R14   # 0x4a94
        MOVI             R0, 24   # 0x4a98
        SEL              R0, 0, R0, R7, R0   # 0x4a9c
        FMUL             R1, R3, R13, R0   # 0x4aa0
        SEL              R1, 0, R1, R3, R0   # 0x4aa4
        AND              R4, R1, R11, R0   # 0x4aa8
        SHRI             R1, R1, 23   # 0x4aac
        SUB              R0, R1, R0, R0   # 0x4ab0
        ADDI             R0, R0, -127   # 0x4ab4
        ANDI             R1, R0, 1   # 0x4ab8
        SHLI             R1, R1, 23   # 0x4abc
        C_OR             R1, R4   # 0x4ac0
        C_ADD            R1, R10   # 0x4ac2
        RSQRT_F32        R4, R1, R0, R0   # 0x4ac4
        FMUL             R5, R1, R4, R0   # 0x4ac8
        MOVI48           R7, 1056964608   # 0x4acc
        C_FMUL           R4, R7   # 0x4ad2
        FNEG_F0          R6, R5, R0, R0   # 0x4ad4
        FFMA_F0          R6, R6, R4, R7   # 0x4ad8
        FFMA_ACC_F0      R5, R5, R6   # 0x4adc
        FNEG_F0          R7, R5, R0, R0   # 0x4ade
        FFMA_ACC_F0      R1, R7, R5   # 0x4ae2
        MOVI             R7, 0   # 0x4ae4
        FFMA_ACC_F0      R4, R4, R6   # 0x4ae8
        FFMA_F0          R1, R1, R4, R5   # 0x4aea
        ANDI             R0, R0, 1022   # 0x4aee
        SHLI             R0, R0, 22   # 0x4af2
        C_ADD            R0, R1   # 0x4af6
        MOVI48           R5, 2139095040   # 0x4af8
        SETP_EQ_NP       P0, R0, R3, R5   # 0x4afe
        MOV_P            R0, 0, R3, R0, R0   # 0x4b02
        AND              R1, R3, R8, R0   # 0x4b06
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4b0a
        MOV_P            R0, 0, R3, R0, R0   # 0x4b0e
        SETP_LT_NPI      P0, R0, R3, 0   # 0x4b12
        SEL              R3, 0, R8, R0, R0   # 0x4b16
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4b1a
        MOV_P            R0, 0, R3, R0, R0   # 0x4b1e
        SETP_LT_U_NP     P0, R0, R5, R1   # 0x4b22
        MOV_P            R0, 0, R8, R0, R0   # 0x4b26
        FNEG_F0          R1, R2, R0, R0   # 0x4b2a
        FSUB             R2, R0, R2, R0   # 0x4b2e
        FSUB             R0, R1, R0, R0   # 0x4b32
        MOVI48           R3, 953267991   # 0x4b36
        SETP_LE_F_NP     P0, R0, R0, R3   # 0x4b3c
        MOV_P            R0, 0, R2, R0, R0   # 0x4b40
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x4b44
        LD_LOCAL         R2, 12   # 0x4b48
        SETP_LT_F_NP     P1, R0, R0, R2   # 0x4b4c
        PAND             P0, 0, 1   # 0x4b50
        LD_LOCAL         R1, 44   # 0x4b52
        MOV_P            R1, 0, R9, R0, R0   # 0x4b56
        ST_LOCAL         R1, 44   # 0x4b5a
        MOV_P            R2, 0, R0, R0, R0   # 0x4b5e
        ST_LOCAL         R2, 12   # 0x4b62
L4b66:  C_ADDI           R9, 1   # 0x4b66
        SETP_LT_NP       P0, R0, R9, R12   # 0x4b68
        BRA_PRED         0, L4a2a   # 0x4b6c
L4b70:  LD_LOCAL         R0, 52   # 0x4b70
        C_ADDI           R0, 1   # 0x4b74
        ST_LOCAL         R0, 52   # 0x4b76
        LD_LOCAL         R0, 48   # 0x4b7a
        ADDI             R0, R0, -1   # 0x4b7e
        ST_LOCAL         R0, 48   # 0x4b82
        LD_GLOBAL_IDX    R9, R15, R0, 1, 100   # 0x4b86
        SETP_EQ_NPI      P0, R0, R9, -1   # 0x4b8a
        BRA_PRED         4, L499a   # 0x4b8e
        MOVI48           R9, 4294967295   # 0x4b92
L4b98:  SETP_NE_NPI      P0, R0, R9, -1   # 0x4b98
        BRA_PRED         0, L4786   # 0x4b9c
        LD_LOCAL         R0, 16   # 0x4ba0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4ba4
        PXOR             P0, 0, 2   # 0x4ba8
        BRA_PRED         0, L4dd2   # 0x4baa
        MOVI48           R0, 3212836864   # 0x4bae
        LD_LOCAL         R1, 40   # 0x4bb4
        FSUB             R4, R0, R1, R0   # 0x4bb8
        ST_LOCAL         R4, 48   # 0x4bbc
        LD_LOCAL         R12, 116   # 0x4bc0
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x4bc4
        ST_PRED_LOCAL    1, 232   # 0x4bc8
        LD_LOCAL         R0, 152   # 0x4bcc
        SEL              R0, 0, R0, R12, R0   # 0x4bd0
        AND              R1, R0, R11, R0   # 0x4bd4
        OR               R6, R1, R10, R0   # 0x4bd8
        RCP_F32          R1, R6, R0, R0   # 0x4bdc
        FNEG_F0          R2, R6, R0, R0   # 0x4be0
        FFMA_F0          R3, R2, R1, R10   # 0x4be4
        FFMA_ACC_F0      R1, R1, R3   # 0x4be8
        FABS_F0          R3, R4, R0, R0   # 0x4bea
        C_FMUL           R3, R13   # 0x4bee
        FFMA_F0          R5, R2, R1, R10   # 0x4bf0
        FFMA_F0          R7, R1, R5, R1   # 0x4bf4
        MOVI48           R1, 2147483647   # 0x4bf8
        C_AND            R1, R4   # 0x4bfe
        SETP_LT_U_NP     P2, R0, R1, R14   # 0x4c00
        SEL              R5, 2, R3, R1, R0   # 0x4c04
        AND              R3, R5, R11, R0   # 0x4c08
        C_OR             R3, R10   # 0x4c0c
        FMUL             R8, R3, R7, R0   # 0x4c0e
        FFMA_F0          R9, R2, R8, R3   # 0x4c12
        FFMA_F0          R7, R9, R7, R8   # 0x4c16
        ADDI             R8, R7, -1   # 0x4c1a
        FSUB             R9, R7, R8, R0   # 0x4c1e
        MOVI48           R4, 1056964608   # 0x4c22
        C_FMUL           R9, R4   # 0x4c28
        FFMA_F0          R10, R2, R7, R3   # 0x4c2a
        FFMA_F0          R6, R6, R9, R10   # 0x4c2e
        ANDI             R9, R7, 1   # 0x4c32
        SETP_NE_NPI      P1, R0, R9, 0   # 0x4c36
        SEL              R9, 1, R8, R7, R0   # 0x4c3a
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4c3e
        SEL              R9, 0, R9, R7, R0   # 0x4c42
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4c46
        MOV_P            R9, 0, R8, R0, R0   # 0x4c4a
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4c4e
        SEL              R6, 0, R9, R7, R0   # 0x4c52
        ADDI             R8, R7, 1   # 0x4c56
        FSUB             R7, R8, R7, R0   # 0x4c5a
        C_FMUL           R7, R4   # 0x4c5e
        SEL              R9, 1, R8, R6, R0   # 0x4c60
        FFMA_F0          R7, R2, R7, R10   # 0x4c64
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4c68
        SEL              R9, 0, R9, R6, R0   # 0x4c6c
        MOVI             R11, 0   # 0x4c70
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4c74
        MOV_P            R9, 0, R8, R0, R0   # 0x4c78
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4c7c
        MOV_P            R6, 0, R9, R0, R0   # 0x4c80
        SHRI             R7, R0, 23   # 0x4c84
        MOVI             R0, 0   # 0x4c88
        MOVI             R4, 24   # 0x4c8c
        LD_PRED_LOCAL    1, 232   # 0x4c90
        SEL              R8, 0, R4, R0, R0   # 0x4c94
        SUB              R7, R8, R7, R0   # 0x4c98
        SHRI             R5, R5, 23   # 0x4c9c
        SEL              R8, 2, R4, R0, R0   # 0x4ca0
        C_SUB            R5, R8   # 0x4ca4
        C_ADD            R5, R7   # 0x4ca6
        SHRI             R7, R6, 23   # 0x4ca8
        C_ADD            R5, R7   # 0x4cac
        MOVI             R9, 1   # 0x4cae
        SUB              R7, R9, R5, R0   # 0x4cb2
        SETP_LT_NP       P0, R0, R4, R7   # 0x4cb6
        ST_PRED_LOCAL    1, 232   # 0x4cba
        MOV_P            R7, 0, R4, R0, R0   # 0x4cbe
        FFMA_ACC_F0      R3, R2, R6   # 0x4cc2
        MOVI48           R2, 8388607   # 0x4cc4
        C_AND            R6, R2   # 0x4cca
        ADDI             R2, R7, -1   # 0x4ccc
        SHL              R2, R9, R2, R0   # 0x4cd0
        SHL              R8, R9, R7, R0   # 0x4cd4
        ADDI             R8, R8, -1   # 0x4cd8
        OR               R9, R6, R14, R0   # 0x4cdc
        C_AND            R8, R9   # 0x4ce0
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x4ce2
        ST_PRED_LOCAL    1, 236   # 0x4ce6
        MOVI48           R10, 1065353216   # 0x4cea
        SETP_EQ_NP       P0, R0, R8, R2   # 0x4cf0
        ST_PRED_LOCAL    1, 240   # 0x4cf4
        SHR              R2, R9, R7, R0   # 0x4cf8
        ANDI             R7, R2, 1   # 0x4cfc
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4d00
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x4d04
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4d08
        PAND             P0, 2, 0   # 0x4d0c
        POR              P0, 1, 0   # 0x4d0e
        LD_PRED_LOCAL    2, 236   # 0x4d10
        PAND             P0, 1, 0   # 0x4d14
        ADDI             R3, R5, -127   # 0x4d16
        SHLI             R5, R3, 23   # 0x4d1a
        C_OR             R5, R6   # 0x4d1e
        LD_PRED_LOCAL    2, 232   # 0x4d20
        POR              P0, 1, 0   # 0x4d24
        C_ADD            R5, R10   # 0x4d26
        ADDI_P           R2, 0, R2, 1   # 0x4d28
        LD_PRED_LOCAL    1, 232   # 0x4d2c
        MOV_P            R2, 0, R0, R0, R0   # 0x4d30
        MOVI48           R4, 4294967169   # 0x4d34
        SETP_LT_NP       P0, R0, R4, R3   # 0x4d3a
        MOV_P            R2, 0, R5, R0, R0   # 0x4d3e
        LD_LOCAL         R4, 16   # 0x4d42
        LD_LOCAL         R5, 48   # 0x4d46
        C_XOR            R4, R5   # 0x4d4a
        MOVI48           R5, 2147483648   # 0x4d4c
        C_AND            R4, R5   # 0x4d52
        MOVI             R5, 127   # 0x4d54
        SETP_LT_NP       P0, R0, R5, R3   # 0x4d58
        MOVI48           R5, 2139095040   # 0x4d5c
        MOV_P            R2, 0, R5, R0, R0   # 0x4d62
        SETP_EQ_NP       P1, R0, R12, R5   # 0x4d66
        MOV_P            R2, 1, R0, R0, R0   # 0x4d6a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4d6e
        MOV_P            R2, 0, R0, R0, R0   # 0x4d72
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x4d76
        MOV_P            R2, 0, R5, R0, R0   # 0x4d7a
        SETP_EQ_NP       P0, R0, R1, R5   # 0x4d7e
        MOV_P            R2, 0, R5, R0, R0   # 0x4d82
        C_OR             R2, R4   # 0x4d86
        MOVI48           R3, 2147483647   # 0x4d88
        SEL              R3, 1, R3, R2, R0   # 0x4d8e
        MOV_P            R2, 0, R3, R0, R0   # 0x4d92
        OR               R3, R1, R12, R0   # 0x4d96
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x4d9a
        SETP_LT_U_NP     P0, R0, R5, R12   # 0x4d9e
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x4da2
        MOVI48           R1, 2147483647   # 0x4da6
        MOV_P            R2, 2, R1, R0, R0   # 0x4dac
        MOV_P            R2, 0, R1, R0, R0   # 0x4db0
        MOV_P            R2, 1, R1, R0, R0   # 0x4db4
        MOVI48           R3, 4294967295   # 0x4db8
        LD_LOCAL         R1, 12   # 0x4dbe
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4dc2
        LD_PRED_LOCAL    2, 24   # 0x4dc6
        BRA_PRED         0, L4fea   # 0x4dca
        BRA              L4ff0   # 0x4dce
L4dd2:  LD_LOCAL         R12, 116   # 0x4dd2
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x4dd6
        ST_PRED_LOCAL    1, 232   # 0x4dda
        LD_LOCAL         R0, 152   # 0x4dde
        SEL              R0, 0, R0, R12, R0   # 0x4de2
        AND              R1, R0, R11, R0   # 0x4de6
        OR               R6, R1, R10, R0   # 0x4dea
        RCP_F32          R1, R6, R0, R0   # 0x4dee
        FNEG_F0          R2, R6, R0, R0   # 0x4df2
        FFMA_F0          R3, R2, R1, R10   # 0x4df6
        FFMA_ACC_F0      R1, R1, R3   # 0x4dfa
        LD_LOCAL         R3, 40   # 0x4dfc
        FSUB             R4, R10, R3, R0   # 0x4e00
        ST_LOCAL         R4, 48   # 0x4e04
        FABS_F0          R3, R4, R0, R0   # 0x4e08
        C_FMUL           R3, R13   # 0x4e0c
        FFMA_F0          R5, R2, R1, R10   # 0x4e0e
        FFMA_F0          R7, R1, R5, R1   # 0x4e12
        MOVI48           R1, 2147483647   # 0x4e16
        C_AND            R1, R4   # 0x4e1c
        SETP_LT_U_NP     P2, R0, R1, R14   # 0x4e1e
        SEL              R5, 2, R3, R1, R0   # 0x4e22
        AND              R3, R5, R11, R0   # 0x4e26
        C_OR             R3, R10   # 0x4e2a
        FMUL             R8, R3, R7, R0   # 0x4e2c
        FFMA_F0          R9, R2, R8, R3   # 0x4e30
        FFMA_F0          R7, R9, R7, R8   # 0x4e34
        ADDI             R8, R7, -1   # 0x4e38
        FSUB             R9, R7, R8, R0   # 0x4e3c
        MOVI48           R4, 1056964608   # 0x4e40
        C_FMUL           R9, R4   # 0x4e46
        FFMA_F0          R10, R2, R7, R3   # 0x4e48
        FFMA_F0          R6, R6, R9, R10   # 0x4e4c
        ANDI             R9, R7, 1   # 0x4e50
        SETP_NE_NPI      P1, R0, R9, 0   # 0x4e54
        SEL              R9, 1, R8, R7, R0   # 0x4e58
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x4e5c
        SEL              R9, 0, R9, R7, R0   # 0x4e60
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x4e64
        MOV_P            R9, 0, R8, R0, R0   # 0x4e68
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4e6c
        SEL              R6, 0, R9, R7, R0   # 0x4e70
        ADDI             R8, R7, 1   # 0x4e74
        FSUB             R7, R8, R7, R0   # 0x4e78
        C_FMUL           R7, R4   # 0x4e7c
        SEL              R9, 1, R8, R6, R0   # 0x4e7e
        FFMA_F0          R7, R2, R7, R10   # 0x4e82
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x4e86
        SEL              R9, 0, R9, R6, R0   # 0x4e8a
        MOVI             R11, 0   # 0x4e8e
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x4e92
        MOV_P            R9, 0, R8, R0, R0   # 0x4e96
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x4e9a
        MOV_P            R6, 0, R9, R0, R0   # 0x4e9e
        SHRI             R0, R0, 23   # 0x4ea2
        MOVI             R4, 24   # 0x4ea6
        LD_PRED_LOCAL    1, 232   # 0x4eaa
        SEL              R7, 0, R4, R11, R0   # 0x4eae
        SUB              R0, R7, R0, R0   # 0x4eb2
        SHRI             R5, R5, 23   # 0x4eb6
        SEL              R7, 2, R4, R11, R0   # 0x4eba
        C_SUB            R5, R7   # 0x4ebe
        C_ADD            R0, R5   # 0x4ec0
        SHRI             R5, R6, 23   # 0x4ec2
        C_ADD            R5, R0   # 0x4ec6
        MOVI             R0, 1   # 0x4ec8
        SUB              R7, R0, R5, R0   # 0x4ecc
        SETP_LT_NP       P0, R0, R4, R7   # 0x4ed0
        ST_PRED_LOCAL    1, 232   # 0x4ed4
        MOV_P            R7, 0, R4, R0, R0   # 0x4ed8
        FFMA_ACC_F0      R3, R2, R6   # 0x4edc
        MOVI48           R2, 8388607   # 0x4ede
        C_AND            R6, R2   # 0x4ee4
        ADDI             R2, R7, -1   # 0x4ee6
        SHL              R2, R0, R2, R0   # 0x4eea
        SHL              R8, R0, R7, R0   # 0x4eee
        ADDI             R8, R8, -1   # 0x4ef2
        OR               R9, R6, R14, R0   # 0x4ef6
        C_AND            R8, R9   # 0x4efa
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x4efc
        ST_PRED_LOCAL    1, 236   # 0x4f00
        MOVI48           R10, 1065353216   # 0x4f04
        SETP_EQ_NP       P0, R0, R8, R2   # 0x4f0a
        ST_PRED_LOCAL    1, 240   # 0x4f0e
        SHR              R2, R9, R7, R0   # 0x4f12
        ANDI             R7, R2, 1   # 0x4f16
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4f1a
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x4f1e
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x4f22
        PAND             P0, 2, 0   # 0x4f26
        POR              P0, 1, 0   # 0x4f28
        LD_PRED_LOCAL    2, 236   # 0x4f2a
        PAND             P0, 1, 0   # 0x4f2e
        ADDI             R3, R5, -127   # 0x4f30
        SHLI             R5, R3, 23   # 0x4f34
        C_OR             R5, R6   # 0x4f38
        LD_PRED_LOCAL    2, 232   # 0x4f3a
        POR              P0, 1, 0   # 0x4f3e
        C_ADD            R5, R10   # 0x4f40
        ADDI_P           R2, 0, R2, 1   # 0x4f42
        LD_PRED_LOCAL    1, 232   # 0x4f46
        MOV_P            R2, 0, R11, R0, R0   # 0x4f4a
        MOVI48           R4, 4294967169   # 0x4f4e
        SETP_LT_NP       P0, R0, R4, R3   # 0x4f54
        MOV_P            R2, 0, R5, R0, R0   # 0x4f58
        MOVI             R4, 127   # 0x4f5c
        SETP_LT_NP       P0, R0, R4, R3   # 0x4f60
        MOVI48           R5, 2139095040   # 0x4f64
        MOV_P            R2, 0, R5, R0, R0   # 0x4f6a
        SETP_EQ_NP       P1, R0, R12, R5   # 0x4f6e
        MOV_P            R2, 1, R11, R0, R0   # 0x4f72
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4f76
        MOV_P            R2, 0, R11, R0, R0   # 0x4f7a
        LD_LOCAL         R3, 16   # 0x4f7e
        LD_LOCAL         R4, 48   # 0x4f82
        C_XOR            R3, R4   # 0x4f86
        MOVI48           R4, 2147483648   # 0x4f88
        C_AND            R3, R4   # 0x4f8e
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x4f90
        MOV_P            R2, 0, R5, R0, R0   # 0x4f94
        SETP_EQ_NP       P0, R0, R1, R5   # 0x4f98
        MOV_P            R2, 0, R5, R0, R0   # 0x4f9c
        C_OR             R2, R3   # 0x4fa0
        MOVI48           R3, 2147483647   # 0x4fa2
        SEL              R3, 1, R3, R2, R0   # 0x4fa8
        MOV_P            R2, 0, R3, R0, R0   # 0x4fac
        OR               R3, R1, R12, R0   # 0x4fb0
        SETP_LT_U_NP     P1, R0, R5, R1   # 0x4fb4
        SETP_LT_U_NP     P0, R0, R5, R12   # 0x4fb8
        SETP_EQ_NPI      P2, R0, R3, 0   # 0x4fbc
        MOVI48           R1, 2147483647   # 0x4fc0
        MOV_P            R2, 2, R1, R0, R0   # 0x4fc6
        MOV_P            R2, 0, R1, R0, R0   # 0x4fca
        MOV_P            R2, 1, R1, R0, R0   # 0x4fce
        LD_LOCAL         R1, 12   # 0x4fd2
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4fd6
        LD_PRED_LOCAL    2, 24   # 0x4fda
        PXOR             P0, 0, 1   # 0x4fde
        MOVI48           R3, 4294967295   # 0x4fe0
        BRA_PRED         0, L4ff0   # 0x4fe6
L4fea:  ST_LOCAL         R2, 12   # 0x4fea
        C_MOV            R3, R0   # 0x4fee
L4ff0:  ST_LOCAL         R3, 48   # 0x4ff0
        LD_LOCAL         R0, 20   # 0x4ff4
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4ff8
        PXOR             P0, 0, 1   # 0x4ffc
        BRA_PRED         0, L522a   # 0x4ffe
        MOVI48           R0, 3212836864   # 0x5002
        LD_LOCAL         R1, 36   # 0x5008
        FSUB             R8, R0, R1, R0   # 0x500c
        ST_LOCAL         R8, 56   # 0x5010
        LD_LOCAL         R12, 112   # 0x5014
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x5018
        ST_PRED_LOCAL    1, 232   # 0x501c
        LD_LOCAL         R0, 148   # 0x5020
        SEL              R3, 0, R0, R12, R0   # 0x5024
        MOVI48           R0, 8388607   # 0x5028
        AND              R1, R3, R0, R0   # 0x502e
        OR               R6, R1, R10, R0   # 0x5032
        RCP_F32          R1, R6, R0, R0   # 0x5036
        FNEG_F0          R2, R6, R0, R0   # 0x503a
        FFMA_F0          R4, R2, R1, R10   # 0x503e
        FFMA_ACC_F0      R1, R1, R4   # 0x5042
        FABS_F0          R4, R8, R0, R0   # 0x5044
        C_FMUL           R4, R13   # 0x5048
        FFMA_F0          R5, R2, R1, R10   # 0x504a
        FFMA_F0          R7, R1, R5, R1   # 0x504e
        MOVI48           R1, 2147483647   # 0x5052
        C_AND            R1, R8   # 0x5058
        SETP_LT_U_NP     P2, R0, R1, R14   # 0x505a
        SEL              R5, 2, R4, R1, R0   # 0x505e
        AND              R4, R5, R0, R0   # 0x5062
        C_OR             R4, R10   # 0x5066
        FMUL             R8, R4, R7, R0   # 0x5068
        FFMA_F0          R9, R2, R8, R4   # 0x506c
        FFMA_F0          R7, R9, R7, R8   # 0x5070
        ADDI             R8, R7, -1   # 0x5074
        FSUB             R9, R7, R8, R0   # 0x5078
        MOVI48           R0, 1056964608   # 0x507c
        C_FMUL           R9, R0   # 0x5082
        FFMA_F0          R10, R2, R7, R4   # 0x5084
        FFMA_F0          R6, R6, R9, R10   # 0x5088
        ANDI             R9, R7, 1   # 0x508c
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5090
        SEL              R9, 1, R8, R7, R0   # 0x5094
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x5098
        SEL              R9, 0, R9, R7, R0   # 0x509c
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x50a0
        MOV_P            R9, 0, R8, R0, R0   # 0x50a4
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x50a8
        SEL              R6, 0, R9, R7, R0   # 0x50ac
        ADDI             R8, R7, 1   # 0x50b0
        FSUB             R7, R8, R7, R0   # 0x50b4
        C_FMUL           R7, R0   # 0x50b8
        SEL              R9, 1, R8, R6, R0   # 0x50ba
        FFMA_F0          R7, R2, R7, R10   # 0x50be
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x50c2
        SEL              R9, 0, R9, R6, R0   # 0x50c6
        MOVI             R11, 0   # 0x50ca
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x50ce
        MOV_P            R9, 0, R8, R0, R0   # 0x50d2
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x50d6
        MOVI48           R10, 1065353216   # 0x50da
        MOV_P            R6, 0, R9, R0, R0   # 0x50e0
        SHRI             R3, R3, 23   # 0x50e4
        MOVI             R0, 24   # 0x50e8
        LD_PRED_LOCAL    1, 232   # 0x50ec
        SEL              R7, 0, R0, R11, R0   # 0x50f0
        SUB              R3, R7, R3, R0   # 0x50f4
        SHRI             R5, R5, 23   # 0x50f8
        SEL              R7, 2, R0, R11, R0   # 0x50fc
        MOVI48           R11, 8388607   # 0x5100
        C_SUB            R5, R7   # 0x5106
        C_ADD            R3, R5   # 0x5108
        SHRI             R5, R6, 23   # 0x510a
        C_ADD            R3, R5   # 0x510e
        MOVI             R8, 1   # 0x5110
        SUB              R5, R8, R3, R0   # 0x5114
        SETP_LT_NP       P0, R0, R0, R5   # 0x5118
        ST_PRED_LOCAL    1, 232   # 0x511c
        MOV_P            R5, 0, R0, R0, R0   # 0x5120
        FFMA_ACC_F0      R4, R2, R6   # 0x5124
        C_AND            R6, R11   # 0x5126
        ADDI             R2, R5, -1   # 0x5128
        SHL              R2, R8, R2, R0   # 0x512c
        SHL              R7, R8, R5, R0   # 0x5130
        ADDI             R7, R7, -1   # 0x5134
        OR               R8, R6, R14, R0   # 0x5138
        C_AND            R7, R8   # 0x513c
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x513e
        ST_PRED_LOCAL    1, 236   # 0x5142
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5146
        ST_PRED_LOCAL    1, 240   # 0x514a
        MOVI             R7, 0   # 0x514e
        SHR              R2, R8, R5, R0   # 0x5152
        ANDI             R5, R2, 1   # 0x5156
        SETP_NE_NPI      P0, R0, R5, 0   # 0x515a
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x515e
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5162
        PAND             P0, 2, 0   # 0x5166
        POR              P0, 1, 0   # 0x5168
        LD_PRED_LOCAL    2, 236   # 0x516a
        PAND             P0, 1, 0   # 0x516e
        ADDI             R3, R3, -127   # 0x5170
        SHLI             R4, R3, 23   # 0x5174
        C_OR             R4, R6   # 0x5178
        LD_PRED_LOCAL    2, 232   # 0x517a
        POR              P0, 1, 0   # 0x517e
        C_ADD            R4, R10   # 0x5180
        ADDI_P           R2, 0, R2, 1   # 0x5182
        LD_PRED_LOCAL    1, 232   # 0x5186
        MOV_P            R2, 0, R7, R0, R0   # 0x518a
        MOVI48           R0, 4294967169   # 0x518e
        SETP_LT_NP       P0, R0, R0, R3   # 0x5194
        MOV_P            R2, 0, R4, R0, R0   # 0x5198
        MOVI             R0, 127   # 0x519c
        SETP_LT_NP       P0, R0, R0, R3   # 0x51a0
        MOVI48           R4, 2139095040   # 0x51a4
        MOV_P            R2, 0, R4, R0, R0   # 0x51aa
        SETP_EQ_NP       P1, R0, R12, R4   # 0x51ae
        MOV_P            R2, 1, R7, R0, R0   # 0x51b2
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x51b6
        MOV_P            R2, 0, R7, R0, R0   # 0x51ba
        LD_LOCAL         R0, 20   # 0x51be
        LD_LOCAL         R3, 56   # 0x51c2
        C_XOR            R0, R3   # 0x51c6
        MOVI48           R3, 2147483648   # 0x51c8
        C_AND            R0, R3   # 0x51ce
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x51d0
        MOV_P            R2, 0, R4, R0, R0   # 0x51d4
        SETP_EQ_NP       P0, R0, R1, R4   # 0x51d8
        MOV_P            R2, 0, R4, R0, R0   # 0x51dc
        C_OR             R2, R0   # 0x51e0
        MOVI48           R0, 2147483647   # 0x51e2
        SEL              R0, 1, R0, R2, R0   # 0x51e8
        MOV_P            R2, 0, R0, R0, R0   # 0x51ec
        OR               R0, R1, R12, R0   # 0x51f0
        SETP_LT_U_NP     P1, R0, R4, R1   # 0x51f4
        SETP_LT_U_NP     P0, R0, R4, R12   # 0x51f8
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x51fc
        MOVI48           R0, 2147483647   # 0x5200
        MOV_P            R2, 2, R0, R0, R0   # 0x5206
        MOV_P            R2, 0, R0, R0, R0   # 0x520a
        MOV_P            R2, 1, R0, R0, R0   # 0x520e
        MOVI             R0, 2   # 0x5212
        LD_LOCAL         R1, 12   # 0x5216
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x521a
        LD_PRED_LOCAL    2, 24   # 0x521e
        BRA_PRED         0, L544a   # 0x5222
        BRA              L5452   # 0x5226
L522a:  LD_LOCAL         R12, 112   # 0x522a
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x522e
        ST_PRED_LOCAL    1, 232   # 0x5232
        LD_LOCAL         R0, 148   # 0x5236
        SEL              R3, 0, R0, R12, R0   # 0x523a
        MOVI48           R8, 8388607   # 0x523e
        AND              R0, R3, R8, R0   # 0x5244
        OR               R6, R0, R10, R0   # 0x5248
        RCP_F32          R0, R6, R0, R0   # 0x524c
        FNEG_F0          R2, R6, R0, R0   # 0x5250
        FFMA_F0          R1, R2, R0, R10   # 0x5254
        FFMA_ACC_F0      R0, R0, R1   # 0x5258
        LD_LOCAL         R1, 36   # 0x525a
        FSUB             R1, R10, R1, R0   # 0x525e
        ST_LOCAL         R1, 56   # 0x5262
        FABS_F0          R4, R1, R0, R0   # 0x5266
        C_FMUL           R4, R13   # 0x526a
        FFMA_F0          R5, R2, R0, R10   # 0x526c
        FFMA_F0          R7, R0, R5, R0   # 0x5270
        MOVI48           R0, 2147483647   # 0x5274
        C_AND            R0, R1   # 0x527a
        SETP_LT_U_NP     P2, R0, R0, R14   # 0x527c
        SEL              R5, 2, R4, R0, R0   # 0x5280
        AND              R4, R5, R8, R0   # 0x5284
        C_OR             R4, R10   # 0x5288
        FMUL             R8, R4, R7, R0   # 0x528a
        FFMA_F0          R9, R2, R8, R4   # 0x528e
        FFMA_F0          R7, R9, R7, R8   # 0x5292
        ADDI             R8, R7, -1   # 0x5296
        FSUB             R9, R7, R8, R0   # 0x529a
        MOVI48           R1, 1056964608   # 0x529e
        C_FMUL           R9, R1   # 0x52a4
        FFMA_F0          R10, R2, R7, R4   # 0x52a6
        FFMA_F0          R6, R6, R9, R10   # 0x52aa
        ANDI             R9, R7, 1   # 0x52ae
        SETP_NE_NPI      P1, R0, R9, 0   # 0x52b2
        SEL              R9, 1, R8, R7, R0   # 0x52b6
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x52ba
        SEL              R9, 0, R9, R7, R0   # 0x52be
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x52c2
        MOV_P            R9, 0, R8, R0, R0   # 0x52c6
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x52ca
        SEL              R6, 0, R9, R7, R0   # 0x52ce
        ADDI             R8, R7, 1   # 0x52d2
        FSUB             R7, R8, R7, R0   # 0x52d6
        C_FMUL           R7, R1   # 0x52da
        SEL              R9, 1, R8, R6, R0   # 0x52dc
        FFMA_F0          R7, R2, R7, R10   # 0x52e0
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x52e4
        SEL              R9, 0, R9, R6, R0   # 0x52e8
        MOVI             R11, 0   # 0x52ec
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x52f0
        MOV_P            R9, 0, R8, R0, R0   # 0x52f4
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x52f8
        MOVI48           R10, 1065353216   # 0x52fc
        MOV_P            R6, 0, R9, R0, R0   # 0x5302
        SHRI             R3, R3, 23   # 0x5306
        MOVI             R1, 24   # 0x530a
        LD_PRED_LOCAL    1, 232   # 0x530e
        SEL              R7, 0, R1, R11, R0   # 0x5312
        SUB              R3, R7, R3, R0   # 0x5316
        SHRI             R5, R5, 23   # 0x531a
        SEL              R7, 2, R1, R11, R0   # 0x531e
        MOVI48           R11, 8388607   # 0x5322
        C_SUB            R5, R7   # 0x5328
        C_ADD            R3, R5   # 0x532a
        SHRI             R5, R6, 23   # 0x532c
        C_ADD            R3, R5   # 0x5330
        MOVI             R8, 1   # 0x5332
        SUB              R5, R8, R3, R0   # 0x5336
        SETP_LT_NP       P0, R0, R1, R5   # 0x533a
        ST_PRED_LOCAL    1, 232   # 0x533e
        MOV_P            R5, 0, R1, R0, R0   # 0x5342
        FFMA_ACC_F0      R4, R2, R6   # 0x5346
        C_AND            R6, R11   # 0x5348
        ADDI             R2, R5, -1   # 0x534a
        SHL              R2, R8, R2, R0   # 0x534e
        SHL              R7, R8, R5, R0   # 0x5352
        ADDI             R7, R7, -1   # 0x5356
        OR               R8, R6, R14, R0   # 0x535a
        C_AND            R7, R8   # 0x535e
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x5360
        ST_PRED_LOCAL    1, 236   # 0x5364
        SETP_EQ_NP       P0, R0, R7, R2   # 0x5368
        ST_PRED_LOCAL    1, 240   # 0x536c
        MOVI             R7, 0   # 0x5370
        SHR              R2, R8, R5, R0   # 0x5374
        ANDI             R5, R2, 1   # 0x5378
        SETP_NE_NPI      P0, R0, R5, 0   # 0x537c
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x5380
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x5384
        PAND             P0, 2, 0   # 0x5388
        POR              P0, 1, 0   # 0x538a
        LD_PRED_LOCAL    2, 236   # 0x538c
        PAND             P0, 1, 0   # 0x5390
        ADDI             R3, R3, -127   # 0x5392
        SHLI             R4, R3, 23   # 0x5396
        C_OR             R4, R6   # 0x539a
        LD_PRED_LOCAL    2, 232   # 0x539c
        POR              P0, 1, 0   # 0x53a0
        C_ADD            R4, R10   # 0x53a2
        ADDI_P           R2, 0, R2, 1   # 0x53a4
        LD_PRED_LOCAL    1, 232   # 0x53a8
        MOV_P            R2, 0, R7, R0, R0   # 0x53ac
        MOVI48           R1, 4294967169   # 0x53b0
        SETP_LT_NP       P0, R0, R1, R3   # 0x53b6
        MOV_P            R2, 0, R4, R0, R0   # 0x53ba
        MOVI             R1, 127   # 0x53be
        SETP_LT_NP       P0, R0, R1, R3   # 0x53c2
        MOVI48           R4, 2139095040   # 0x53c6
        MOV_P            R2, 0, R4, R0, R0   # 0x53cc
        SETP_EQ_NP       P1, R0, R12, R4   # 0x53d0
        MOV_P            R2, 1, R7, R0, R0   # 0x53d4
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x53d8
        MOV_P            R2, 0, R7, R0, R0   # 0x53dc
        LD_LOCAL         R1, 20   # 0x53e0
        LD_LOCAL         R3, 56   # 0x53e4
        C_XOR            R1, R3   # 0x53e8
        MOVI48           R3, 2147483648   # 0x53ea
        C_AND            R1, R3   # 0x53f0
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x53f2
        MOV_P            R2, 0, R4, R0, R0   # 0x53f6
        SETP_EQ_NP       P0, R0, R0, R4   # 0x53fa
        MOV_P            R2, 0, R4, R0, R0   # 0x53fe
        C_OR             R2, R1   # 0x5402
        MOVI48           R1, 2147483647   # 0x5404
        SEL              R1, 1, R1, R2, R0   # 0x540a
        MOV_P            R2, 0, R1, R0, R0   # 0x540e
        OR               R1, R0, R12, R0   # 0x5412
        SETP_LT_U_NP     P1, R0, R4, R0   # 0x5416
        SETP_LT_U_NP     P0, R0, R4, R12   # 0x541a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x541e
        MOVI48           R0, 2147483647   # 0x5422
        MOV_P            R2, 2, R0, R0, R0   # 0x5428
        MOV_P            R2, 0, R0, R0, R0   # 0x542c
        MOV_P            R2, 1, R0, R0, R0   # 0x5430
        LD_LOCAL         R0, 12   # 0x5434
        SETP_LT_F_NP     P0, R0, R2, R0   # 0x5438
        LD_PRED_LOCAL    2, 24   # 0x543c
        PXOR             P0, 0, 1   # 0x5440
        MOVI             R0, 3   # 0x5442
        BRA_PRED         0, L5452   # 0x5446
L544a:  ST_LOCAL         R2, 12   # 0x544a
        ST_LOCAL         R0, 48   # 0x544e
L5452:  LD_LOCAL         R0, 24   # 0x5452
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5456
        PXOR             P0, 0, 1   # 0x545a
        BRA_PRED         0, L5688   # 0x545c
        MOVI48           R0, 3212836864   # 0x5460
        LD_LOCAL         R1, 32   # 0x5466
        FSUB             R5, R0, R1, R0   # 0x546a
        LD_LOCAL         R12, 108   # 0x546e
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x5472
        ST_PRED_LOCAL    1, 232   # 0x5476
        LD_LOCAL         R0, 144   # 0x547a
        SEL              R3, 0, R0, R12, R0   # 0x547e
        AND              R1, R3, R11, R0   # 0x5482
        OR               R6, R1, R10, R0   # 0x5486
        RCP_F32          R1, R6, R0, R0   # 0x548a
        FNEG_F0          R2, R6, R0, R0   # 0x548e
        FFMA_F0          R4, R2, R1, R10   # 0x5492
        FFMA_ACC_F0      R1, R1, R4   # 0x5496
        C_MOV            R0, R5   # 0x5498
        ST_LOCAL         R0, 56   # 0x549a
        FABS_F0          R4, R0, R0, R0   # 0x549e
        C_FMUL           R4, R13   # 0x54a2
        FFMA_F0          R5, R2, R1, R10   # 0x54a4
        FFMA_F0          R7, R1, R5, R1   # 0x54a8
        MOVI48           R1, 2147483647   # 0x54ac
        C_AND            R1, R0   # 0x54b2
        SETP_LT_U_NP     P2, R0, R1, R14   # 0x54b4
        SEL              R5, 2, R4, R1, R0   # 0x54b8
        AND              R4, R5, R11, R0   # 0x54bc
        C_OR             R4, R10   # 0x54c0
        FMUL             R8, R4, R7, R0   # 0x54c2
        FFMA_F0          R9, R2, R8, R4   # 0x54c6
        FFMA_F0          R7, R9, R7, R8   # 0x54ca
        ADDI             R8, R7, -1   # 0x54ce
        FSUB             R9, R7, R8, R0   # 0x54d2
        MOVI48           R0, 1056964608   # 0x54d6
        C_FMUL           R9, R0   # 0x54dc
        FFMA_F0          R10, R2, R7, R4   # 0x54de
        FFMA_F0          R6, R6, R9, R10   # 0x54e2
        ANDI             R9, R7, 1   # 0x54e6
        SETP_NE_NPI      P1, R0, R9, 0   # 0x54ea
        SEL              R9, 1, R8, R7, R0   # 0x54ee
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x54f2
        SEL              R9, 0, R9, R7, R0   # 0x54f6
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x54fa
        MOV_P            R9, 0, R8, R0, R0   # 0x54fe
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x5502
        SEL              R6, 0, R9, R7, R0   # 0x5506
        ADDI             R8, R7, 1   # 0x550a
        FSUB             R7, R8, R7, R0   # 0x550e
        C_FMUL           R7, R0   # 0x5512
        SEL              R9, 1, R8, R6, R0   # 0x5514
        FFMA_F0          R7, R2, R7, R10   # 0x5518
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x551c
        SEL              R9, 0, R9, R6, R0   # 0x5520
        MOVI             R11, 0   # 0x5524
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x5528
        MOV_P            R9, 0, R8, R0, R0   # 0x552c
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x5530
        MOVI48           R10, 1065353216   # 0x5534
        MOV_P            R6, 0, R9, R0, R0   # 0x553a
        SHRI             R3, R3, 23   # 0x553e
        MOVI             R0, 24   # 0x5542
        LD_PRED_LOCAL    1, 232   # 0x5546
        SEL              R7, 0, R0, R11, R0   # 0x554a
        SUB              R3, R7, R3, R0   # 0x554e
        SHRI             R5, R5, 23   # 0x5552
        SEL              R7, 2, R0, R11, R0   # 0x5556
        C_SUB            R5, R7   # 0x555a
        C_ADD            R3, R5   # 0x555c
        SHRI             R5, R6, 23   # 0x555e
        C_ADD            R3, R5   # 0x5562
        MOVI             R8, 1   # 0x5564
        SUB              R5, R8, R3, R0   # 0x5568
        SETP_LT_NP       P0, R0, R0, R5   # 0x556c
        ST_PRED_LOCAL    1, 232   # 0x5570
        MOV_P            R5, 0, R0, R0, R0   # 0x5574
        FFMA_ACC_F0      R4, R2, R6   # 0x5578
        MOVI48           R0, 8388607   # 0x557a
        C_AND            R6, R0   # 0x5580
        ADDI             R2, R5, -1   # 0x5582
        SHL              R2, R8, R2, R0   # 0x5586
        SHL              R7, R8, R5, R0   # 0x558a
        ADDI             R7, R7, -1   # 0x558e
        OR               R8, R6, R14, R0   # 0x5592
        C_AND            R7, R8   # 0x5596
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x5598
        ST_PRED_LOCAL    1, 236   # 0x559c
        SETP_EQ_NP       P0, R0, R7, R2   # 0x55a0
        ST_PRED_LOCAL    1, 240   # 0x55a4
        MOVI             R7, 0   # 0x55a8
        SHR              R2, R8, R5, R0   # 0x55ac
        ANDI             R5, R2, 1   # 0x55b0
        SETP_NE_NPI      P0, R0, R5, 0   # 0x55b4
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x55b8
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x55bc
        PAND             P0, 2, 0   # 0x55c0
        POR              P0, 1, 0   # 0x55c2
        LD_PRED_LOCAL    2, 236   # 0x55c4
        PAND             P0, 1, 0   # 0x55c8
        ADDI             R3, R3, -127   # 0x55ca
        SHLI             R4, R3, 23   # 0x55ce
        C_OR             R4, R6   # 0x55d2
        LD_PRED_LOCAL    2, 232   # 0x55d4
        POR              P0, 1, 0   # 0x55d8
        C_ADD            R4, R10   # 0x55da
        ADDI_P           R2, 0, R2, 1   # 0x55dc
        LD_PRED_LOCAL    1, 232   # 0x55e0
        MOV_P            R2, 0, R7, R0, R0   # 0x55e4
        MOVI48           R0, 4294967169   # 0x55e8
        SETP_LT_NP       P0, R0, R0, R3   # 0x55ee
        MOV_P            R2, 0, R4, R0, R0   # 0x55f2
        MOVI             R0, 127   # 0x55f6
        SETP_LT_NP       P0, R0, R0, R3   # 0x55fa
        MOVI48           R9, 2139095040   # 0x55fe
        MOV_P            R2, 0, R9, R0, R0   # 0x5604
        SETP_EQ_NP       P1, R0, R12, R9   # 0x5608
        MOV_P            R2, 1, R7, R0, R0   # 0x560c
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x5610
        MOV_P            R2, 0, R7, R0, R0   # 0x5614
        LD_LOCAL         R0, 24   # 0x5618
        LD_LOCAL         R3, 56   # 0x561c
        C_XOR            R0, R3   # 0x5620
        MOVI48           R3, 2147483648   # 0x5622
        C_AND            R0, R3   # 0x5628
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x562a
        MOV_P            R2, 0, R9, R0, R0   # 0x562e
        SETP_EQ_NP       P0, R0, R1, R9   # 0x5632
        MOV_P            R2, 0, R9, R0, R0   # 0x5636
        C_OR             R0, R2   # 0x563a
        MOVI48           R2, 2147483647   # 0x563c
        SEL              R2, 1, R2, R0, R0   # 0x5642
        MOV_P            R0, 0, R2, R0, R0   # 0x5646
        OR               R2, R1, R12, R0   # 0x564a
        SETP_LT_U_NP     P1, R0, R9, R1   # 0x564e
        SETP_LT_U_NP     P0, R0, R9, R12   # 0x5652
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x5656
        MOVI48           R1, 2147483647   # 0x565a
        MOV_P            R0, 2, R1, R0, R0   # 0x5660
        MOV_P            R0, 0, R1, R0, R0   # 0x5664
        MOV_P            R0, 1, R1, R0, R0   # 0x5668
        MOVI             R1, 4   # 0x566c
        LD_LOCAL         R2, 12   # 0x5670
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x5674
        LD_PRED_LOCAL    4, 20   # 0x5678
        LD_LOCAL         R6, 48   # 0x567c
        BRA_PRED         0, L58ae   # 0x5680
        BRA              L58b4   # 0x5684
L5688:  MOVI48           R0, 1082130432   # 0x5688
        LD_LOCAL         R1, 32   # 0x568e
        FSUB             R5, R0, R1, R0   # 0x5692
        LD_LOCAL         R12, 108   # 0x5696
        SETP_LT_U_NP     P0, R0, R12, R14   # 0x569a
        ST_PRED_LOCAL    1, 232   # 0x569e
        LD_LOCAL         R0, 144   # 0x56a2
        SEL              R3, 0, R0, R12, R0   # 0x56a6
        AND              R1, R3, R11, R0   # 0x56aa
        OR               R6, R1, R10, R0   # 0x56ae
        RCP_F32          R1, R6, R0, R0   # 0x56b2
        FNEG_F0          R2, R6, R0, R0   # 0x56b6
        FFMA_F0          R4, R2, R1, R10   # 0x56ba
        FFMA_ACC_F0      R1, R1, R4   # 0x56be
        C_MOV            R0, R5   # 0x56c0
        ST_LOCAL         R0, 56   # 0x56c2
        FABS_F0          R4, R0, R0, R0   # 0x56c6
        C_FMUL           R4, R13   # 0x56ca
        FFMA_F0          R5, R2, R1, R10   # 0x56cc
        FFMA_F0          R7, R1, R5, R1   # 0x56d0
        MOVI48           R1, 2147483647   # 0x56d4
        C_AND            R1, R0   # 0x56da
        SETP_LT_U_NP     P2, R0, R1, R14   # 0x56dc
        SEL              R5, 2, R4, R1, R0   # 0x56e0
        AND              R4, R5, R11, R0   # 0x56e4
        C_OR             R4, R10   # 0x56e8
        FMUL             R8, R4, R7, R0   # 0x56ea
        FFMA_F0          R9, R2, R8, R4   # 0x56ee
        FFMA_F0          R7, R9, R7, R8   # 0x56f2
        ADDI             R8, R7, -1   # 0x56f6
        FSUB             R9, R7, R8, R0   # 0x56fa
        MOVI48           R0, 1056964608   # 0x56fe
        C_FMUL           R9, R0   # 0x5704
        FFMA_F0          R10, R2, R7, R4   # 0x5706
        FFMA_F0          R6, R6, R9, R10   # 0x570a
        ANDI             R9, R7, 1   # 0x570e
        SETP_NE_NPI      P1, R0, R9, 0   # 0x5712
        SEL              R9, 1, R8, R7, R0   # 0x5716
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x571a
        SEL              R9, 0, R9, R7, R0   # 0x571e
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x5722
        MOV_P            R9, 0, R8, R0, R0   # 0x5726
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x572a
        SEL              R6, 0, R9, R7, R0   # 0x572e
        ADDI             R8, R7, 1   # 0x5732
        FSUB             R7, R8, R7, R0   # 0x5736
        C_FMUL           R7, R0   # 0x573a
        SEL              R9, 1, R8, R6, R0   # 0x573c
        FFMA_F0          R7, R2, R7, R10   # 0x5740
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5744
        SEL              R9, 0, R9, R6, R0   # 0x5748
        MOVI             R11, 0   # 0x574c
        SETP_LT_F_NP     P0, R0, R11, R7   # 0x5750
        MOV_P            R9, 0, R8, R0, R0   # 0x5754
        SETP_LT_F_NP     P0, R0, R11, R10   # 0x5758
        MOVI48           R10, 1065353216   # 0x575c
        MOV_P            R6, 0, R9, R0, R0   # 0x5762
        SHRI             R3, R3, 23   # 0x5766
        MOVI             R0, 24   # 0x576a
        LD_PRED_LOCAL    1, 232   # 0x576e
        SEL              R7, 0, R0, R11, R0   # 0x5772
        SUB              R3, R7, R3, R0   # 0x5776
        SHRI             R5, R5, 23   # 0x577a
        SEL              R7, 2, R0, R11, R0   # 0x577e
        C_SUB            R5, R7   # 0x5782
        C_ADD            R3, R5   # 0x5784
        SHRI             R5, R6, 23   # 0x5786
        C_ADD            R3, R5   # 0x578a
        MOVI             R8, 1   # 0x578c
        SUB              R5, R8, R3, R0   # 0x5790
        SETP_LT_NP       P0, R0, R0, R5   # 0x5794
        ST_PRED_LOCAL    1, 232   # 0x5798
        MOV_P            R5, 0, R0, R0, R0   # 0x579c
        FFMA_ACC_F0      R4, R2, R6   # 0x57a0
        MOVI48           R0, 8388607   # 0x57a2
        C_AND            R6, R0   # 0x57a8
        ADDI             R2, R5, -1   # 0x57aa
        SHL              R2, R8, R2, R0   # 0x57ae
        SHL              R7, R8, R5, R0   # 0x57b2
        ADDI             R7, R7, -1   # 0x57b6
        OR               R8, R6, R14, R0   # 0x57ba
        C_AND            R7, R8   # 0x57be
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x57c0
        ST_PRED_LOCAL    1, 236   # 0x57c4
        SETP_EQ_NP       P0, R0, R7, R2   # 0x57c8
        ST_PRED_LOCAL    1, 240   # 0x57cc
        MOVI             R7, 0   # 0x57d0
        SHR              R2, R8, R5, R0   # 0x57d4
        ANDI             R5, R2, 1   # 0x57d8
        SETP_NE_NPI      P0, R0, R5, 0   # 0x57dc
        SETP_LT_F_NP     P1, R0, R7, R4   # 0x57e0
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x57e4
        PAND             P0, 2, 0   # 0x57e8
        POR              P0, 1, 0   # 0x57ea
        LD_PRED_LOCAL    2, 236   # 0x57ec
        PAND             P0, 1, 0   # 0x57f0
        ADDI             R3, R3, -127   # 0x57f2
        SHLI             R4, R3, 23   # 0x57f6
        C_OR             R4, R6   # 0x57fa
        LD_PRED_LOCAL    2, 232   # 0x57fc
        POR              P0, 1, 0   # 0x5800
        C_ADD            R4, R10   # 0x5802
        ADDI_P           R2, 0, R2, 1   # 0x5804
        LD_PRED_LOCAL    1, 232   # 0x5808
        MOV_P            R2, 0, R7, R0, R0   # 0x580c
        MOVI48           R0, 4294967169   # 0x5810
        SETP_LT_NP       P0, R0, R0, R3   # 0x5816
        MOV_P            R2, 0, R4, R0, R0   # 0x581a
        MOVI             R0, 127   # 0x581e
        SETP_LT_NP       P0, R0, R0, R3   # 0x5822
        MOVI48           R9, 2139095040   # 0x5826
        MOV_P            R2, 0, R9, R0, R0   # 0x582c
        SETP_EQ_NP       P1, R0, R12, R9   # 0x5830
        MOV_P            R2, 1, R7, R0, R0   # 0x5834
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x5838
        MOV_P            R2, 0, R7, R0, R0   # 0x583c
        LD_LOCAL         R0, 24   # 0x5840
        LD_LOCAL         R3, 56   # 0x5844
        C_XOR            R0, R3   # 0x5848
        MOVI48           R3, 2147483648   # 0x584a
        C_AND            R0, R3   # 0x5850
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x5852
        MOV_P            R2, 0, R9, R0, R0   # 0x5856
        SETP_EQ_NP       P0, R0, R1, R9   # 0x585a
        MOV_P            R2, 0, R9, R0, R0   # 0x585e
        C_OR             R0, R2   # 0x5862
        MOVI48           R2, 2147483647   # 0x5864
        SEL              R2, 1, R2, R0, R0   # 0x586a
        MOV_P            R0, 0, R2, R0, R0   # 0x586e
        OR               R2, R1, R12, R0   # 0x5872
        SETP_LT_U_NP     P1, R0, R9, R1   # 0x5876
        SETP_LT_U_NP     P0, R0, R9, R12   # 0x587a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x587e
        MOVI48           R1, 2147483647   # 0x5882
        MOV_P            R0, 2, R1, R0, R0   # 0x5888
        MOV_P            R0, 0, R1, R0, R0   # 0x588c
        MOV_P            R0, 1, R1, R0, R0   # 0x5890
        LD_LOCAL         R1, 12   # 0x5894
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x5898
        LD_PRED_LOCAL    4, 20   # 0x589c
        PXOR             P0, 0, 2   # 0x58a0
        MOVI             R1, 5   # 0x58a2
        LD_LOCAL         R6, 48   # 0x58a6
        BRA_PRED         0, L58b4   # 0x58aa
L58ae:  ST_LOCAL         R0, 12   # 0x58ae
        C_MOV            R6, R1   # 0x58b2
L58b4:  MOVI             R0, 2   # 0x58b4
        SETP_LT_NP       P0, R0, R0, R6   # 0x58b8
        LD_LOCAL         R4, 100   # 0x58bc
        LD_LOCAL         R5, 104   # 0x58c0
        LD_LOCAL         R11, 128   # 0x58c4
        LD_LOCAL         R10, 96   # 0x58c8
        LD_LOCAL         R12, 92   # 0x58cc
        LD_LOCAL         R8, 120   # 0x58d0
        LD_LOCAL         R3, 20   # 0x58d4
        BRA_PRED         0, L5906   # 0x58d8
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x58dc
        LD_LOCAL         R0, 16   # 0x58e0
        LD_LOCAL         R2, 24   # 0x58e4
        BRA_PRED         0, L5944   # 0x58e8
        SETP_EQ_NPI      P0, R0, R6, 1   # 0x58ec
        BRA_PRED         0, L597e   # 0x58f0
        C_MOV            R1, R6   # 0x58f4
        SETP_EQ_NPI      P1, R0, R6, 2   # 0x58f6
        BRA_PRED         5, L59c4   # 0x58fa
        MOVI48           R4, 1065353216   # 0x58fe
        C_BRA            L5966   # 0x5904
L5906:  SETP_EQ_NPI      P0, R0, R6, 3   # 0x5906
        LD_LOCAL         R0, 16   # 0x590a
        LD_LOCAL         R2, 24   # 0x590e
        BRA_PRED         0, L595e   # 0x5912
        SETP_EQ_NPI      P0, R0, R6, 4   # 0x5916
        BRA_PRED         0, L59a2   # 0x591a
        C_MOV            R1, R6   # 0x591e
        SETP_EQ_NPI      P1, R0, R6, 5   # 0x5920
        BRA_PRED         5, L59c4   # 0x5924
        MOVI48           R5, 3212836864   # 0x5928
        MOVI             R10, 0   # 0x592e
        MOVI             R12, 0   # 0x5932
        MOVI             R8, 0   # 0x5936
        MOVI             R11, 0   # 0x593a
        MOVI             R4, 0   # 0x593e
        C_BRA            L59c4   # 0x5942
L5944:  C_MOV            R1, R6   # 0x5944
        MOVI             R4, 0   # 0x5946
        MOVI48           R11, 1065353216   # 0x594a
        MOVI48           R12, 1048576000   # 0x5950
        MOVI48           R10, 1061158912   # 0x5956
        C_BRA            L5996   # 0x595c
L595e:  C_MOV            R1, R6   # 0x595e
        MOVI48           R4, 3212836864   # 0x5960
L5966:  MOVI             R11, 0   # 0x5966
        MOVI48           R10, 1061158912   # 0x596a
        MOVI48           R12, 1061158912   # 0x5970
        MOVI48           R8, 1061158912   # 0x5976
        C_BRA            L599c   # 0x597c
L597e:  C_MOV            R1, R6   # 0x597e
        MOVI             R4, 0   # 0x5980
        MOVI48           R11, 3212836864   # 0x5984
        MOVI48           R12, 1061158912   # 0x598a
        MOVI48           R10, 1048576000   # 0x5990
L5996:  MOVI48           R8, 1048576000   # 0x5996
L599c:  MOVI             R5, 0   # 0x599c
        C_BRA            L59c4   # 0x59a0
L59a2:  C_MOV            R1, R6   # 0x59a2
        MOVI48           R5, 1065353216   # 0x59a4
        MOVI             R11, 0   # 0x59aa
        MOVI48           R10, 1061158912   # 0x59ae
        MOVI48           R12, 1061158912   # 0x59b4
        MOVI48           R8, 1061158912   # 0x59ba
        MOVI             R4, 0   # 0x59c0
L59c4:  ST_LOCAL         R12, 92   # 0x59c4
        ST_LOCAL         R10, 96   # 0x59c8
        LD_LOCAL         R0, 32   # 0x59cc
        LD_LOCAL         R12, 12   # 0x59d0
        FFMA_F0          R6, R2, R12, R0   # 0x59d4
        LD_LOCAL         R0, 36   # 0x59d8
        FFMA_F0          R10, R3, R12, R0   # 0x59dc
        LD_LOCAL         R0, 40   # 0x59e0
        LD_LOCAL         R2, 16   # 0x59e4
        FFMA_F0          R12, R2, R12, R0   # 0x59e8
        MOVI48           R0, 4294967295   # 0x59ec
        SETP_LT_NP       P0, R0, R0, R1   # 0x59f2
        ST_LOCAL         R12, 48   # 0x59f6
        ST_LOCAL         R10, 56   # 0x59fa
        ST_LOCAL         R6, 60   # 0x59fe
        BRA_PRED         4, L5a1a   # 0x5a02
        MOVI             R1, 0   # 0x5a06
        MOVI             R2, 0   # 0x5a0a
        MOVI             R12, 0   # 0x5a0e
        MOVI             R10, 0   # 0x5a12
        BRA              L5ce4   # 0x5a16
L5a1a:  MOVI             R0, 2   # 0x5a1a
        LD_GLOBAL        R0, R0, 28   # 0x5a1e
        LD_LOCAL         R1, 44   # 0x5a22
        ST_LOCAL         R1, 44   # 0x5a26
        MULI             R1, R1, 40   # 0x5a2a
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x5a2e
        FSUB             R3, R6, R2, R0   # 0x5a32
        ST_LOCAL         R3, 104   # 0x5a36
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x5a3a
        FSUB             R4, R10, R2, R0   # 0x5a3e
        ST_LOCAL         R4, 100   # 0x5a42
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x5a46
        FSUB             R2, R12, R2, R0   # 0x5a4a
        ST_LOCAL         R2, 12   # 0x5a4e
        FMUL             R2, R2, R2, R0   # 0x5a52
        FFMA_ACC_F0      R2, R4, R4   # 0x5a56
        FFMA_ACC_F0      R2, R3, R3   # 0x5a58
        FMUL             R3, R2, R13, R0   # 0x5a5a
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x5a5e
        SEL              R3, 0, R3, R2, R0   # 0x5a62
        MOVI             R4, 24   # 0x5a66
        SEL              R5, 0, R4, R7, R0   # 0x5a6a
        SHRI             R6, R3, 23   # 0x5a6e
        SUB              R5, R6, R5, R0   # 0x5a72
        MOVI48           R11, 8388607   # 0x5a76
        C_AND            R3, R11   # 0x5a7c
        ADDI             R5, R5, -127   # 0x5a7e
        ANDI             R6, R5, 1   # 0x5a82
        SHLI             R6, R6, 23   # 0x5a86
        C_OR             R3, R6   # 0x5a8a
        MOVI48           R10, 1065353216   # 0x5a8c
        C_ADD            R3, R10   # 0x5a92
        RSQRT_F32        R6, R3, R0, R0   # 0x5a94
        FMUL             R7, R3, R6, R0   # 0x5a98
        MOVI48           R4, 1056964608   # 0x5a9c
        C_FMUL           R6, R4   # 0x5aa2
        FNEG_F0          R8, R7, R0, R0   # 0x5aa4
        FFMA_F0          R8, R8, R6, R4   # 0x5aa8
        FFMA_ACC_F0      R7, R7, R8   # 0x5aac
        MOVI48           R12, 2139095040   # 0x5aae
        FNEG_F0          R9, R7, R0, R0   # 0x5ab4
        FFMA_ACC_F0      R3, R9, R7   # 0x5ab8
        FFMA_ACC_F0      R6, R6, R8   # 0x5aba
        FFMA_F0          R3, R3, R6, R7   # 0x5abc
        ANDI             R5, R5, 1022   # 0x5ac0
        SHLI             R5, R5, 22   # 0x5ac4
        C_ADD            R5, R3   # 0x5ac8
        SETP_EQ_NP       P0, R0, R2, R12   # 0x5aca
        MOV_P            R5, 0, R2, R0, R0   # 0x5ace
        MOVI48           R7, 2147483647   # 0x5ad2
        AND              R3, R2, R7, R0   # 0x5ad8
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x5adc
        MOV_P            R5, 0, R2, R0, R0   # 0x5ae0
        SETP_LT_NPI      P0, R0, R2, 0   # 0x5ae4
        SEL              R2, 0, R7, R5, R0   # 0x5ae8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5aec
        MOV_P            R5, 0, R2, R0, R0   # 0x5af0
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x5af4
        MOV_P            R5, 0, R7, R0, R0   # 0x5af8
        AND              R6, R5, R7, R0   # 0x5afc
        FMUL             R2, R6, R13, R0   # 0x5b00
        MOVI48           R3, 8388608   # 0x5b04
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x5b0a
        SEL              R3, 1, R2, R6, R0   # 0x5b0e
        AND              R2, R3, R11, R0   # 0x5b12
        OR               R7, R2, R10, R0   # 0x5b16
        RCP_F32          R8, R7, R0, R0   # 0x5b1a
        FNEG_F0          R2, R7, R0, R0   # 0x5b1e
        FFMA_F0          R9, R2, R8, R10   # 0x5b22
        FFMA_ACC_F0      R8, R8, R9   # 0x5b26
        FFMA_F0          R9, R2, R8, R10   # 0x5b28
        FFMA_ACC_F0      R8, R8, R9   # 0x5b2c
        FFMA_F0          R9, R2, R8, R10   # 0x5b2e
        FFMA_ACC_F0      R8, R9, R8   # 0x5b32
        ADDI             R9, R8, -1   # 0x5b34
        MOVI48           R14, 1065353216   # 0x5b38
        FSUB             R10, R8, R9, R0   # 0x5b3e
        C_FMUL           R10, R4   # 0x5b42
        FFMA_F0          R11, R2, R8, R14   # 0x5b44
        FFMA_F0          R7, R7, R10, R11   # 0x5b48
        ANDI             R10, R8, 1   # 0x5b4c
        SETP_NE_NPI      P2, R0, R10, 0   # 0x5b50
        SEL              R10, 2, R9, R8, R0   # 0x5b54
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5b58
        SEL              R10, 0, R10, R8, R0   # 0x5b5c
        SETP_LT_F_NPI    P0, R0, R7, 0   # 0x5b60
        MOV_P            R10, 0, R9, R0, R0   # 0x5b64
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x5b68
        SEL              R7, 0, R10, R8, R0   # 0x5b6c
        ADDI             R9, R8, 1   # 0x5b70
        FSUB             R8, R9, R8, R0   # 0x5b74
        C_FMUL           R8, R4   # 0x5b78
        SEL              R10, 2, R9, R7, R0   # 0x5b7a
        FFMA_F0          R8, R2, R8, R11   # 0x5b7e
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x5b82
        SEL              R10, 0, R10, R7, R0   # 0x5b86
        MOVI             R4, 0   # 0x5b8a
        SETP_LT_F_NP     P0, R0, R4, R8   # 0x5b8e
        MOV_P            R10, 0, R9, R0, R0   # 0x5b92
        SETP_LT_F_NP     P0, R0, R4, R11   # 0x5b96
        MOV_P            R7, 0, R10, R0, R0   # 0x5b9a
        SHRI             R3, R3, 23   # 0x5b9e
        MOVI             R9, 24   # 0x5ba2
        SEL              R8, 1, R9, R4, R0   # 0x5ba6
        SUB              R3, R8, R3, R0   # 0x5baa
        SHRI             R8, R7, 23   # 0x5bae
        C_ADD            R3, R8   # 0x5bb2
        MOVI48           R4, 4294967170   # 0x5bb4
        SUB              R8, R4, R3, R0   # 0x5bba
        SETP_LT_NP       P0, R0, R9, R8   # 0x5bbe
        ST_PRED_LOCAL    1, 232   # 0x5bc2
        MOVI             R4, 24   # 0x5bc6
        MOV_P            R8, 0, R4, R0, R0   # 0x5bca
        FFMA_F0          R9, R2, R7, R14   # 0x5bce
        MOVI48           R2, 8388607   # 0x5bd2
        C_AND            R7, R2   # 0x5bd8
        ADDI             R2, R8, -1   # 0x5bda
        MOVI             R4, 1   # 0x5bde
        SHL              R10, R4, R2, R0   # 0x5be2
        SHL              R11, R4, R8, R0   # 0x5be6
        MOVI48           R2, 8388608   # 0x5bea
        OR               R12, R7, R2, R0   # 0x5bf0
        SHR              R2, R12, R8, R0   # 0x5bf4
        ADDI             R8, R11, -1   # 0x5bf8
        C_AND            R8, R12   # 0x5bfc
        SETP_LT_U_NP     P0, R0, R10, R8   # 0x5bfe
        ST_PRED_LOCAL    1, 236   # 0x5c02
        SETP_EQ_NP       P0, R0, R8, R10   # 0x5c06
        ST_PRED_LOCAL    1, 240   # 0x5c0a
        SHLI             R8, R3, 23   # 0x5c0e
        C_OR             R7, R8   # 0x5c12
        ANDI             R8, R2, 1   # 0x5c14
        SETP_NE_NPI      P0, R0, R8, 0   # 0x5c18
        MOVI             R4, 0   # 0x5c1c
        SETP_LT_F_NP     P1, R0, R4, R9   # 0x5c20
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x5c24
        MOVI48           R9, 2139095040   # 0x5c28
        PAND             P0, 2, 0   # 0x5c2e
        LD_PRED_LOCAL    4, 20   # 0x5c30
        POR              P0, 1, 0   # 0x5c34
        LD_PRED_LOCAL    2, 236   # 0x5c36
        PAND             P0, 1, 0   # 0x5c3a
        C_ADD            R7, R14   # 0x5c3c
        LD_PRED_LOCAL    2, 232   # 0x5c3e
        POR              P0, 1, 0   # 0x5c42
        ADDI_P           R2, 0, R2, 1   # 0x5c44
        LD_PRED_LOCAL    1, 232   # 0x5c48
        MOV_P            R2, 0, R4, R0, R0   # 0x5c4c
        MOVI48           R4, 4294967169   # 0x5c50
        SETP_LT_NP       P0, R0, R4, R3   # 0x5c56
        MOVI             R4, 127   # 0x5c5a
        MOV_P            R2, 0, R7, R0, R0   # 0x5c5e
        MOVI             R7, 0   # 0x5c62
        SETP_LT_NP       P0, R0, R4, R3   # 0x5c66
        MOVI48           R4, 2147483648   # 0x5c6a
        MOV_P            R2, 0, R9, R0, R0   # 0x5c70
        SETP_EQ_NP       P0, R0, R6, R9   # 0x5c74
        MOV_P            R2, 0, R7, R0, R0   # 0x5c78
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x5c7c
        MOV_P            R2, 0, R9, R0, R0   # 0x5c80
        SETP_LT_U_NP     P0, R0, R9, R6   # 0x5c84
        AND              R3, R5, R4, R0   # 0x5c88
        LD_LOCAL         R5, 104   # 0x5c8c
        LD_LOCAL         R4, 100   # 0x5c90
        OR               R11, R2, R3, R0   # 0x5c94
        MOVI48           R2, 2147483647   # 0x5c98
        MOV_P            R11, 0, R2, R0, R0   # 0x5c9e
        MOVI48           R14, 8388608   # 0x5ca2
        LD_LOCAL         R2, 44   # 0x5ca8
        C_SHLI           R2, 2   # 0x5cac
        ADDI             R3, R2, 2560   # 0x5cae
        LD_GLOBAL_IDX    R10, R0, R1, 0, 36   # 0x5cb2
        LD_GLOBAL_IDX    R12, R0, R1, 0, 32   # 0x5cb6
        LD_GLOBAL_IDX    R2, R0, R1, 0, 28   # 0x5cba
        LD_GLOBAL_IDX    R8, R0, R1, 0, 24   # 0x5cbe
        LD_GLOBAL_IDX    R6, R0, R1, 0, 20   # 0x5cc2
        ST_LOCAL         R6, 92   # 0x5cc6
        LD_GLOBAL_IDX    R1, R0, R1, 0, 16   # 0x5cca
        ST_LOCAL         R1, 96   # 0x5cce
        LD_GLOBAL_IDX    R1, R0, R3, 0, 0   # 0x5cd2
        LD_LOCAL         R3, 20   # 0x5cd6
        C_FMUL           R5, R11   # 0x5cda
        C_FMUL           R4, R11   # 0x5cdc
        LD_LOCAL         R0, 12   # 0x5cde
        C_FMUL           R11, R0   # 0x5ce2
L5ce4:  LD_LOCAL         R0, 160   # 0x5ce4
        C_FMUL           R12, R0   # 0x5ce8
        ST_LOCAL         R12, 44   # 0x5cea
        LD_LOCAL         R0, 164   # 0x5cee
        FMUL             R12, R0, R2, R0   # 0x5cf2
        LD_LOCAL         R0, 156   # 0x5cf6
        C_FMUL           R10, R0   # 0x5cfa
        ST_LOCAL         R10, 12   # 0x5cfc
        SETP_LT_F_NP     P0, R0, R7, R2   # 0x5d00
        MOVI             R10, 2   # 0x5d04
        ST_LOCAL         R4, 100   # 0x5d08
        ST_LOCAL         R5, 104   # 0x5d0c
        ST_LOCAL         R11, 128   # 0x5d10
        BRA_PRED         4, L5d3c   # 0x5d14
        MOVI48           R9, 2147483647   # 0x5d18
        LD_LOCAL         R3, 132   # 0x5d1e
        LD_LOCAL         R4, 136   # 0x5d22
        LD_LOCAL         R5, 140   # 0x5d26
        LD_LOCAL         R2, 24   # 0x5d2a
        MOVI48           R14, 8388607   # 0x5d2e
        LD_LOCAL         R0, 44   # 0x5d34
        BRA              L71b4   # 0x5d38
L5d3c:  ST_LOCAL         R1, 72   # 0x5d3c
        LD_LOCAL         R0, 16   # 0x5d40
        FMUL             R0, R0, R11, R0   # 0x5d44
        FFMA_ACC_F0      R0, R4, R3   # 0x5d48
        LD_LOCAL         R2, 24   # 0x5d4a
        FFMA_ACC_F0      R0, R5, R2   # 0x5d4e
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x5d50
        FNEG_F0          R2, R5, R0, R0   # 0x5d54
        MOV_P            R2, 1, R5, R0, R0   # 0x5d58
        ST_LOCAL         R2, 68   # 0x5d5c
        FNEG_F0          R2, R4, R0, R0   # 0x5d60
        MOV_P            R2, 1, R4, R0, R0   # 0x5d64
        ST_LOCAL         R2, 64   # 0x5d68
        FNEG_F0          R6, R11, R0, R0   # 0x5d6c
        MOV_P            R6, 1, R11, R0, R0   # 0x5d70
        LD_LOCAL         R2, 124   # 0x5d74
        SETP_LT_U_NPI    P0, R0, R2, 3   # 0x5d78
        BRA_PRED         0, L5fd4   # 0x5d7c
        LD_LOCAL         R10, 92   # 0x5d80
        SETP_LT_F_NP     P0, R0, R8, R10   # 0x5d84
        SEL              R4, 0, R10, R8, R0   # 0x5d88
        LD_LOCAL         R1, 96   # 0x5d8c
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x5d90
        SEL              R2, 0, R1, R4, R0   # 0x5d94
        SETP_LT_F_NP     P0, R0, R10, R1   # 0x5d98
        MOV_P            R4, 0, R2, R0, R0   # 0x5d9c
        LD_LOCAL         R3, 168   # 0x5da0
        SHLI             R2, R3, 13   # 0x5da4
        C_XOR            R2, R3   # 0x5da8
        SHRI             R3, R2, 17   # 0x5daa
        C_XOR            R2, R3   # 0x5dae
        SHLI             R3, R2, 5   # 0x5db0
        C_XOR            R2, R3   # 0x5db4
        ST_LOCAL         R2, 168   # 0x5db6
        SHRI             R2, R2, 8   # 0x5dba
        CVT_F32_U32      R5, R2, R0, R0   # 0x5dbe
        MOVI48           R2, 864026624   # 0x5dc2
        C_FMUL           R5, R2   # 0x5dc8
        MOVI             R2, 2   # 0x5dca
        ST_LOCAL         R2, 84   # 0x5dce
        SETP_LE_F_NP     P0, R0, R4, R5   # 0x5dd2
        BRA_PRED         0, L5fdc   # 0x5dd6
        FABS_F0          R2, R4, R0, R0   # 0x5dda
        C_FMUL           R2, R13   # 0x5dde
        MOVI48           R3, 2147483647   # 0x5de0
        AND              R7, R4, R3, R0   # 0x5de6
        SETP_LT_U_NP     P1, R0, R7, R14   # 0x5dea
        SEL              R3, 1, R2, R7, R0   # 0x5dee
        MOVI48           R2, 8388607   # 0x5df2
        C_AND            R2, R3   # 0x5df8
        ST_LOCAL         R1, 96   # 0x5dfa
        ST_LOCAL         R6, 76   # 0x5dfe
        MOVI48           R6, 1065353216   # 0x5e02
        ST_LOCAL         R10, 92   # 0x5e08
        C_MOV            R13, R8   # 0x5e0c
        OR               R8, R2, R6, R0   # 0x5e0e
        RCP_F32          R9, R8, R0, R0   # 0x5e12
        FNEG_F0          R2, R8, R0, R0   # 0x5e16
        FFMA_F0          R10, R2, R9, R6   # 0x5e1a
        FFMA_ACC_F0      R9, R9, R10   # 0x5e1e
        FFMA_F0          R10, R2, R9, R6   # 0x5e20
        FFMA_ACC_F0      R9, R9, R10   # 0x5e24
        FFMA_F0          R10, R2, R9, R6   # 0x5e26
        FFMA_ACC_F0      R9, R10, R9   # 0x5e2a
        ADDI             R10, R9, -1   # 0x5e2c
        FSUB             R11, R9, R10, R0   # 0x5e30
        MOVI48           R14, 1056964608   # 0x5e34
        C_FMUL           R11, R14   # 0x5e3a
        ST_LOCAL         R13, 120   # 0x5e3c
        ST_LOCAL         R12, 80   # 0x5e40
        FFMA_F0          R12, R2, R9, R6   # 0x5e44
        FFMA_F0          R8, R8, R11, R12   # 0x5e48
        ANDI             R11, R9, 1   # 0x5e4c
        SETP_NE_NPI      P2, R0, R11, 0   # 0x5e50
        SEL              R11, 2, R10, R9, R0   # 0x5e54
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x5e58
        SEL              R11, 0, R11, R9, R0   # 0x5e5c
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x5e60
        MOV_P            R11, 0, R10, R0, R0   # 0x5e64
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x5e68
        SEL              R8, 0, R11, R9, R0   # 0x5e6c
        ADDI             R10, R9, 1   # 0x5e70
        FSUB             R9, R10, R9, R0   # 0x5e74
        C_FMUL           R9, R14   # 0x5e78
        SEL              R11, 2, R10, R8, R0   # 0x5e7a
        FFMA_F0          R9, R2, R9, R12   # 0x5e7e
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x5e82
        SEL              R11, 0, R11, R8, R0   # 0x5e86
        MOVI             R13, 0   # 0x5e8a
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x5e8e
        MOV_P            R11, 0, R10, R0, R0   # 0x5e92
        MOVI             R9, 0   # 0x5e96
        SETP_LT_F_NP     P0, R0, R9, R12   # 0x5e9a
        MOV_P            R8, 0, R11, R0, R0   # 0x5e9e
        SHRI             R3, R3, 23   # 0x5ea2
        MOVI             R1, 0   # 0x5ea6
        MOVI             R12, 24   # 0x5eaa
        SEL              R9, 1, R12, R1, R0   # 0x5eae
        SUB              R3, R9, R3, R0   # 0x5eb2
        SHRI             R9, R8, 23   # 0x5eb6
        C_ADD            R3, R9   # 0x5eba
        MOVI48           R9, 4294967170   # 0x5ebc
        C_SUB            R9, R3   # 0x5ec2
        SETP_LT_NP       P0, R0, R12, R9   # 0x5ec4
        ST_PRED_LOCAL    1, 232   # 0x5ec8
        MOV_P            R9, 0, R12, R0, R0   # 0x5ecc
        FFMA_F0          R11, R2, R8, R6   # 0x5ed0
        MOVI48           R2, 8388607   # 0x5ed4
        C_AND            R8, R2   # 0x5eda
        ADDI             R2, R9, -1   # 0x5edc
        MOVI             R13, 1   # 0x5ee0
        SHL              R12, R13, R2, R0   # 0x5ee4
        C_SHL            R13, R9   # 0x5ee8
        MOVI48           R2, 8388608   # 0x5eea
        OR               R14, R8, R2, R0   # 0x5ef0
        SHR              R2, R14, R9, R0   # 0x5ef4
        ADDI             R9, R13, -1   # 0x5ef8
        C_AND            R9, R14   # 0x5efc
        SETP_LT_U_NP     P0, R0, R12, R9   # 0x5efe
        ST_PRED_LOCAL    1, 236   # 0x5f02
        MOVI48           R13, 1266679808   # 0x5f06
        SETP_EQ_NP       P0, R0, R9, R12   # 0x5f0c
        ST_PRED_LOCAL    1, 240   # 0x5f10
        LD_LOCAL         R12, 80   # 0x5f14
        LD_LOCAL         R14, 120   # 0x5f18
        SHLI             R9, R3, 23   # 0x5f1c
        C_OR             R8, R9   # 0x5f20
        ANDI             R9, R2, 1   # 0x5f22
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5f26
        MOVI             R9, 0   # 0x5f2a
        SETP_LT_F_NP     P1, R0, R9, R11   # 0x5f2e
        SETP_EQ_F_NPI    P2, R0, R11, 0   # 0x5f32
        LD_LOCAL         R11, 128   # 0x5f36
        PAND             P0, 2, 0   # 0x5f3a
        LD_PRED_LOCAL    4, 20   # 0x5f3c
        POR              P0, 1, 0   # 0x5f40
        LD_PRED_LOCAL    2, 236   # 0x5f42
        PAND             P0, 1, 0   # 0x5f46
        C_ADD            R8, R6   # 0x5f48
        LD_PRED_LOCAL    2, 232   # 0x5f4a
        POR              P0, 1, 0   # 0x5f4e
        ADDI_P           R2, 0, R2, 1   # 0x5f50
        LD_PRED_LOCAL    1, 232   # 0x5f54
        MOV_P            R2, 0, R1, R0, R0   # 0x5f58
        MOVI48           R6, 4294967169   # 0x5f5c
        SETP_LT_NP       P0, R0, R6, R3   # 0x5f62
        MOVI48           R9, 2139095040   # 0x5f66
        MOV_P            R2, 0, R8, R0, R0   # 0x5f6c
        C_MOV            R8, R14   # 0x5f70
        MOVI48           R14, 8388607   # 0x5f72
        LD_LOCAL         R10, 92   # 0x5f78
        MOVI             R6, 127   # 0x5f7c
        SETP_LT_NP       P0, R0, R6, R3   # 0x5f80
        LD_LOCAL         R6, 76   # 0x5f84
        LD_LOCAL         R1, 96   # 0x5f88
        MOV_P            R2, 0, R9, R0, R0   # 0x5f8c
        SETP_EQ_NP       P0, R0, R7, R9   # 0x5f90
        MOVI             R3, 0   # 0x5f94
        ST_LOCAL         R3, 84   # 0x5f98
        MOV_P            R2, 0, R3, R0, R0   # 0x5f9c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x5fa0
        MOV_P            R2, 0, R9, R0, R0   # 0x5fa4
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x5fa8
        MOVI             R7, 0   # 0x5fac
        MOVI48           R3, 2147483648   # 0x5fb0
        C_AND            R3, R4   # 0x5fb6
        C_OR             R2, R3   # 0x5fb8
        MOVI48           R3, 2147483647   # 0x5fba
        MOV_P            R2, 0, R3, R0, R0   # 0x5fc0
        C_FMUL           R1, R2   # 0x5fc4
        ST_LOCAL         R1, 96   # 0x5fc6
        C_FMUL           R10, R2   # 0x5fca
        ST_LOCAL         R10, 92   # 0x5fcc
        C_FMUL           R8, R2   # 0x5fd0
        C_BRA            L5fe2   # 0x5fd2
L5fd4:  MOVI48           R14, 8388607   # 0x5fd4
        C_BRA            L5ff6   # 0x5fda
L5fdc:  MOVI48           R14, 8388607   # 0x5fdc
L5fe2:  SETP_LE_F_NP     P0, R0, R4, R5   # 0x5fe2
        LD_LOCAL         R4, 100   # 0x5fe6
        LD_LOCAL         R5, 104   # 0x5fea
        LD_LOCAL         R3, 20   # 0x5fee
        BRA_PRED         0, L678a   # 0x5ff2
L5ff6:  LD_LOCAL         R2, 156   # 0x5ff6
        C_FMUL           R2, R8   # 0x5ffa
        ST_LOCAL         R2, 156   # 0x5ffc
        LD_LOCAL         R2, 160   # 0x6000
        LD_LOCAL         R1, 92   # 0x6004
        C_FMUL           R2, R1   # 0x6008
        ST_LOCAL         R2, 160   # 0x600a
        LD_LOCAL         R2, 164   # 0x600e
        LD_LOCAL         R10, 96   # 0x6012
        C_FMUL           R2, R10   # 0x6016
        ST_LOCAL         R2, 164   # 0x6018
        LD_LOCAL         R1, 72   # 0x601c
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x6020
        BRA_PRED         0, L6720   # 0x6024
        SETP_NE_NPI      P0, R0, R1, 0   # 0x6028
        ST_LOCAL         R8, 120   # 0x602c
        BRA_PRED         0, L67ac   # 0x6030
        ST_LOCAL         R6, 76   # 0x6034
        ST_LOCAL         R12, 80   # 0x6038
        LD_LOCAL         R0, 92   # 0x603c
        ST_LOCAL         R0, 92   # 0x6040
        ST_LOCAL         R10, 96   # 0x6044
        MOVI48           R4, 1065353216   # 0x6048
        MOVI48           R5, 864026624   # 0x604e
        MOVI48           R6, 3212836864   # 0x6054
        LD_LOCAL         R7, 168   # 0x605a
L605e:  SHLI             R0, R7, 13   # 0x605e
        C_XOR            R0, R7   # 0x6062
        SHRI             R1, R0, 17   # 0x6064
        C_XOR            R0, R1   # 0x6068
        SHLI             R1, R0, 5   # 0x606a
        C_XOR            R1, R0   # 0x606e
        SHLI             R0, R1, 13   # 0x6070
        C_XOR            R0, R1   # 0x6074
        SHRI             R2, R0, 17   # 0x6076
        C_XOR            R0, R2   # 0x607a
        SHLI             R2, R0, 5   # 0x607c
        XOR              R7, R2, R0, R0   # 0x6080
        C_SHRI           R1, 8   # 0x6084
        SHRI             R0, R7, 8   # 0x6086
        CVT_F32_U32      R0, R0, R0, R0   # 0x608a
        CVT_F32_U32      R1, R1, R0, R0   # 0x608e
        C_FMUL           R0, R5   # 0x6092
        C_FMUL           R1, R5   # 0x6094
        C_FADD           R0, R0   # 0x6096
        C_FADD           R1, R1   # 0x6098
        C_FADD           R0, R6   # 0x609a
        C_FADD           R1, R6   # 0x609c
        FMUL             R2, R0, R0, R0   # 0x609e
        FFMA_ACC_F0      R2, R1, R1   # 0x60a2
        SETP_LE_F_NP     P0, R0, R4, R2   # 0x60a4
        BRA_PRED         0, L605e   # 0x60a8
        ST_LOCAL         R7, 168   # 0x60ac
        FSUB             R8, R4, R2, R0   # 0x60b0
        FMUL             R2, R8, R13, R0   # 0x60b4
        MOVI48           R3, 8388608   # 0x60b8
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x60be
        SEL              R2, 0, R2, R8, R0   # 0x60c2
        MOVI48           R6, 1065353216   # 0x60c6
        MOVI             R3, 0   # 0x60cc
        MOVI             R4, 24   # 0x60d0
        SEL              R3, 0, R4, R3, R0   # 0x60d4
        MOVI             R10, 0   # 0x60d8
        SHRI             R4, R2, 23   # 0x60dc
        SUB              R3, R4, R3, R0   # 0x60e0
        C_AND            R2, R14   # 0x60e4
        ADDI             R5, R3, -127   # 0x60e6
        ANDI             R3, R5, 1   # 0x60ea
        SHLI             R3, R3, 23   # 0x60ee
        C_OR             R2, R3   # 0x60f2
        C_ADD            R2, R6   # 0x60f4
        RSQRT_F32        R3, R2, R0, R0   # 0x60f6
        FMUL             R4, R2, R3, R0   # 0x60fa
        MOVI48           R9, 1056964608   # 0x60fe
        C_FMUL           R3, R9   # 0x6104
        FNEG_F0          R7, R4, R0, R0   # 0x6106
        FFMA_F0          R7, R7, R3, R9   # 0x610a
        FFMA_ACC_F0      R4, R4, R7   # 0x610e
        FNEG_F0          R9, R4, R0, R0   # 0x6110
        FFMA_ACC_F0      R2, R9, R4   # 0x6114
        FFMA_ACC_F0      R3, R3, R7   # 0x6116
        FFMA_F0          R2, R2, R3, R4   # 0x6118
        ST_LOCAL         R2, 32   # 0x611c
        FABS_F0          R2, R11, R0, R0   # 0x6120
        MOVI48           R3, 1036831949   # 0x6124
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x612a
        MOVI             R7, 0   # 0x612e
        SEL              R3, 0, R7, R6, R0   # 0x6132
        SEL              R4, 0, R6, R7, R0   # 0x6136
        LD_LOCAL         R11, 76   # 0x613a
        FMUL             R2, R4, R11, R0   # 0x613e
        LD_LOCAL         R12, 64   # 0x6142
        FMUL             R9, R3, R12, R0   # 0x6146
        FSUB             R14, R9, R2, R0   # 0x614a
        ST_LOCAL         R14, 24   # 0x614e
        LD_LOCAL         R2, 68   # 0x6152
        C_FMUL           R3, R2   # 0x6156
        FMUL             R9, R11, R7, R0   # 0x6158
        FSUB             R3, R9, R3, R0   # 0x615c
        ST_LOCAL         R3, 20   # 0x6160
        C_FMUL           R4, R2   # 0x6164
        FMUL             R9, R12, R7, R0   # 0x6166
        FSUB             R2, R4, R9, R0   # 0x616a
        ST_LOCAL         R2, 16   # 0x616e
        FMUL             R9, R2, R2, R0   # 0x6172
        FFMA_ACC_F0      R9, R3, R3   # 0x6176
        FFMA_ACC_F0      R9, R14, R14   # 0x6178
        FMUL             R11, R9, R13, R0   # 0x617a
        MOVI48           R3, 8388608   # 0x617e
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x6184
        SEL              R11, 0, R11, R9, R0   # 0x6188
        MOVI             R2, 24   # 0x618c
        SEL              R12, 0, R2, R10, R0   # 0x6190
        MOVI48           R2, 1266679808   # 0x6194
        SHRI             R13, R11, 23   # 0x619a
        SUB              R12, R13, R12, R0   # 0x619e
        MOVI48           R4, 8388607   # 0x61a2
        AND              R13, R11, R4, R0   # 0x61a8
        ADDI             R11, R12, -127   # 0x61ac
        ANDI             R12, R11, 1   # 0x61b0
        SHLI             R12, R12, 23   # 0x61b4
        C_OR             R12, R13   # 0x61b8
        C_ADD            R12, R6   # 0x61ba
        RSQRT_F32        R13, R12, R0, R0   # 0x61bc
        FMUL             R14, R12, R13, R0   # 0x61c0
        MOVI48           R6, 1056964608   # 0x61c4
        C_FMUL           R13, R6   # 0x61ca
        FNEG_F0          R4, R14, R0, R0   # 0x61cc
        FFMA_F0          R4, R4, R13, R6   # 0x61d0
        MOVI48           R10, 1056964608   # 0x61d4
        FFMA_ACC_F0      R14, R14, R4   # 0x61da
        FNEG_F0          R6, R14, R0, R0   # 0x61dc
        FFMA_F0          R6, R6, R14, R12   # 0x61e0
        FFMA_F0          R4, R13, R4, R13   # 0x61e4
        FFMA_F0          R4, R6, R4, R14   # 0x61e8
        ANDI             R5, R5, 1022   # 0x61ec
        SHLI             R5, R5, 22   # 0x61f0
        LD_LOCAL         R6, 32   # 0x61f4
        C_ADD            R5, R6   # 0x61f8
        MOVI48           R7, 2139095040   # 0x61fa
        SETP_EQ_NP       P0, R0, R8, R7   # 0x6200
        MOV_P            R5, 0, R8, R0, R0   # 0x6204
        MOVI48           R12, 2147483647   # 0x6208
        AND              R13, R8, R12, R0   # 0x620e
        ST_LOCAL         R13, 72   # 0x6212
        SETP_EQ_NPI      P0, R0, R13, 0   # 0x6216
        MOV_P            R5, 0, R8, R0, R0   # 0x621a
        SETP_LT_NPI      P0, R0, R8, 0   # 0x621e
        SEL              R6, 0, R12, R5, R0   # 0x6222
        SETP_NE_NPI      P0, R0, R13, 0   # 0x6226
        MOV_P            R5, 0, R6, R0, R0   # 0x622a
        ANDI             R6, R11, 1022   # 0x622e
        SHLI             R6, R6, 22   # 0x6232
        ADD              R8, R4, R6, R0   # 0x6236
        SETP_EQ_NP       P0, R0, R9, R7   # 0x623a
        MOV_P            R8, 0, R9, R0, R0   # 0x623e
        AND              R4, R9, R12, R0   # 0x6242
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x6246
        MOV_P            R8, 0, R9, R0, R0   # 0x624a
        SETP_LT_NPI      P0, R0, R9, 0   # 0x624e
        SEL              R6, 0, R12, R8, R0   # 0x6252
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6256
        MOV_P            R8, 0, R6, R0, R0   # 0x625a
        SETP_LT_U_NP     P0, R0, R7, R4   # 0x625e
        MOV_P            R8, 0, R12, R0, R0   # 0x6262
        AND              R9, R8, R12, R0   # 0x6266
        FMUL             R4, R9, R2, R0   # 0x626a
        SETP_LT_U_NP     P1, R0, R9, R3   # 0x626e
        SEL              R12, 1, R4, R9, R0   # 0x6272
        MOVI48           R2, 8388607   # 0x6276
        AND              R4, R12, R2, R0   # 0x627c
        MOVI48           R2, 1065353216   # 0x6280
        C_OR             R4, R2   # 0x6286
        RCP_F32          R6, R4, R0, R0   # 0x6288
        FNEG_F0          R11, R4, R0, R0   # 0x628c
        FFMA_F0          R13, R11, R6, R2   # 0x6290
        FFMA_ACC_F0      R6, R6, R13   # 0x6294
        FFMA_F0          R13, R11, R6, R2   # 0x6296
        FFMA_ACC_F0      R6, R6, R13   # 0x629a
        FFMA_F0          R13, R11, R6, R2   # 0x629c
        FFMA_ACC_F0      R6, R13, R6   # 0x62a0
        ADDI             R13, R6, -1   # 0x62a2
        FSUB             R14, R6, R13, R0   # 0x62a6
        C_FMUL           R14, R10   # 0x62aa
        FFMA_ACC_F0      R2, R11, R6   # 0x62ac
        FFMA_F0          R4, R4, R14, R2   # 0x62ae
        ANDI             R14, R6, 1   # 0x62b2
        SETP_NE_NPI      P2, R0, R14, 0   # 0x62b6
        SEL              R14, 2, R13, R6, R0   # 0x62ba
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x62be
        SEL              R7, 0, R14, R6, R0   # 0x62c2
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x62c6
        MOV_P            R7, 0, R13, R0, R0   # 0x62ca
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x62ce
        SEL              R4, 0, R7, R6, R0   # 0x62d2
        ADDI             R7, R6, 1   # 0x62d6
        FSUB             R6, R7, R6, R0   # 0x62da
        SEL              R13, 2, R7, R4, R0   # 0x62de
        C_FMUL           R6, R10   # 0x62e2
        FFMA_F0          R6, R11, R6, R2   # 0x62e4
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x62e8
        SEL              R13, 0, R13, R4, R0   # 0x62ec
        MOVI             R14, 0   # 0x62f0
        SETP_LT_F_NP     P0, R0, R14, R6   # 0x62f4
        MOV_P            R13, 0, R7, R0, R0   # 0x62f8
        SETP_LT_F_NP     P0, R0, R14, R2   # 0x62fc
        MOV_P            R4, 0, R13, R0, R0   # 0x6300
        SHRI             R2, R12, 23   # 0x6304
        MOVI             R7, 24   # 0x6308
        MOVI             R3, 0   # 0x630c
        SEL              R6, 1, R7, R3, R0   # 0x6310
        SUB              R2, R6, R2, R0   # 0x6314
        SHRI             R6, R4, 23   # 0x6318
        ADD              R12, R6, R2, R0   # 0x631c
        MOVI48           R2, 4294967170   # 0x6320
        C_SUB            R2, R12   # 0x6326
        SETP_LT_NP       P0, R0, R7, R2   # 0x6328
        ST_PRED_LOCAL    1, 232   # 0x632c
        MOV_P            R2, 0, R7, R0, R0   # 0x6330
        MOVI             R3, 1   # 0x6334
        SHL              R6, R3, R2, R0   # 0x6338
        ADDI             R6, R6, -1   # 0x633c
        MOVI48           R10, 1065353216   # 0x6340
        FFMA_F0          R7, R11, R4, R10   # 0x6346
        MOVI48           R11, 8388607   # 0x634a
        C_AND            R4, R11   # 0x6350
        MOVI48           R11, 8388608   # 0x6352
        C_OR             R11, R4   # 0x6358
        C_AND            R6, R11   # 0x635a
        C_SHR            R11, R2   # 0x635c
        ADDI             R2, R2, -1   # 0x635e
        SHL              R2, R3, R2, R0   # 0x6362
        SETP_LT_U_NP     P0, R0, R2, R6   # 0x6366
        ST_PRED_LOCAL    1, 236   # 0x636a
        MOVI48           R13, 1266679808   # 0x636e
        SETP_EQ_NP       P1, R0, R6, R2   # 0x6374
        SHLI             R2, R12, 23   # 0x6378
        C_OR             R2, R4   # 0x637c
        ANDI             R4, R11, 1   # 0x637e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x6382
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6386
        PAND             P0, 2, 0   # 0x638a
        SETP_LT_F_NP     P2, R0, R14, R7   # 0x638c
        POR              P0, 2, 0   # 0x6390
        PAND             P0, 1, 0   # 0x6392
        LD_PRED_LOCAL    2, 232   # 0x6394
        POR              P0, 1, 0   # 0x6398
        ADDI_P           R11, 0, R11, 1   # 0x639a
        MOVI             R6, 0   # 0x639e
        LD_PRED_LOCAL    1, 232   # 0x63a2
        MOV_P            R11, 0, R6, R0, R0   # 0x63a6
        C_ADD            R2, R10   # 0x63aa
        MOVI48           R3, 4294967169   # 0x63ac
        SETP_LT_NP       P0, R0, R3, R12   # 0x63b2
        MOV_P            R11, 0, R2, R0, R0   # 0x63b6
        MOVI             R2, 127   # 0x63ba
        SETP_LT_NP       P0, R0, R2, R12   # 0x63be
        MOVI48           R4, 2139095040   # 0x63c2
        MOV_P            R11, 0, R4, R0, R0   # 0x63c8
        SETP_EQ_NP       P0, R0, R9, R4   # 0x63cc
        MOV_P            R11, 0, R6, R0, R0   # 0x63d0
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x63d4
        MOV_P            R11, 0, R4, R0, R0   # 0x63d8
        MOVI48           R2, 2147483648   # 0x63dc
        C_AND            R2, R8   # 0x63e2
        C_OR             R2, R11   # 0x63e4
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x63e6
        MOVI48           R12, 2147483647   # 0x63ea
        MOV_P            R2, 0, R12, R0, R0   # 0x63f0
        LD_LOCAL         R3, 24   # 0x63f4
        C_FMUL           R3, R2   # 0x63f8
        LD_LOCAL         R14, 20   # 0x63fa
        C_FMUL           R14, R2   # 0x63fe
        LD_LOCAL         R4, 16   # 0x6400
        C_FMUL           R2, R4   # 0x6404
        LD_LOCAL         R11, 64   # 0x6406
        FMUL             R4, R11, R2, R0   # 0x640a
        LD_LOCAL         R7, 76   # 0x640e
        FMUL             R6, R7, R14, R0   # 0x6412
        FSUB             R4, R6, R4, R0   # 0x6416
        FMUL             R6, R7, R3, R0   # 0x641a
        C_MOV            R9, R7   # 0x641e
        LD_LOCAL         R10, 68   # 0x6420
        FMUL             R7, R10, R2, R0   # 0x6424
        FSUB             R6, R7, R6, R0   # 0x6428
        FMUL             R7, R10, R14, R0   # 0x642c
        FMUL             R8, R11, R3, R0   # 0x6430
        FSUB             R7, R8, R7, R0   # 0x6434
        C_FMUL           R3, R1   # 0x6438
        C_FMUL           R14, R1   # 0x643a
        C_FMUL           R2, R1   # 0x643c
        FFMA_F0          R1, R7, R0, R2   # 0x643e
        FFMA_F0          R2, R6, R0, R14   # 0x6442
        FFMA_F0          R0, R4, R0, R3   # 0x6446
        MOVI48           R3, 953267991   # 0x644a
        LD_LOCAL         R4, 60   # 0x6450
        FFMA_ACC_F0      R4, R10, R3   # 0x6454
        ST_LOCAL         R4, 32   # 0x6456
        LD_LOCAL         R4, 56   # 0x645a
        FFMA_ACC_F0      R4, R11, R3   # 0x645e
        ST_LOCAL         R4, 36   # 0x6460
        LD_LOCAL         R4, 48   # 0x6464
        FFMA_F0          R3, R9, R3, R4   # 0x6468
        ST_LOCAL         R3, 40   # 0x646c
        LD_LOCAL         R3, 72   # 0x6470
        MOVI48           R4, 2139095040   # 0x6474
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x647a
        MOV_P            R5, 0, R12, R0, R0   # 0x647e
        FFMA_F0          R3, R10, R5, R0   # 0x6482
        ST_LOCAL         R3, 24   # 0x6486
        MOVI             R10, 0   # 0x648a
        FFMA_F0          R0, R11, R5, R2   # 0x648e
        FFMA_ACC_F0      R1, R9, R5   # 0x6492
        ST_LOCAL         R1, 16   # 0x6494
        FMUL             R1, R1, R1, R0   # 0x6498
        FFMA_ACC_F0      R1, R0, R0   # 0x649c
        FFMA_F0          R2, R3, R3, R1   # 0x649e
        FMUL             R1, R2, R13, R0   # 0x64a2
        MOVI48           R8, 8388608   # 0x64a6
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x64ac
        SEL              R1, 0, R1, R2, R0   # 0x64b0
        MOVI             R3, 24   # 0x64b4
        SEL              R3, 0, R3, R10, R0   # 0x64b8
        SHRI             R4, R1, 23   # 0x64bc
        SUB              R3, R4, R3, R0   # 0x64c0
        MOVI48           R4, 8388607   # 0x64c4
        C_AND            R1, R4   # 0x64ca
        ADDI             R3, R3, -127   # 0x64cc
        ANDI             R4, R3, 1   # 0x64d0
        SHLI             R4, R4, 23   # 0x64d4
        C_OR             R1, R4   # 0x64d8
        MOVI48           R4, 1065353216   # 0x64da
        C_ADD            R1, R4   # 0x64e0
        RSQRT_F32        R4, R1, R0, R0   # 0x64e2
        FMUL             R5, R1, R4, R0   # 0x64e6
        MOVI48           R7, 1056964608   # 0x64ea
        C_FMUL           R4, R7   # 0x64f0
        FNEG_F0          R6, R5, R0, R0   # 0x64f2
        FFMA_F0          R6, R6, R4, R7   # 0x64f6
        MOVI48           R14, 1056964608   # 0x64fa
        FFMA_ACC_F0      R5, R5, R6   # 0x6500
        FNEG_F0          R7, R5, R0, R0   # 0x6502
        FFMA_ACC_F0      R1, R7, R5   # 0x6506
        FFMA_ACC_F0      R4, R4, R6   # 0x6508
        FFMA_F0          R1, R1, R4, R5   # 0x650a
        ANDI             R3, R3, 1022   # 0x650e
        SHLI             R3, R3, 22   # 0x6512
        C_ADD            R1, R3   # 0x6516
        MOVI48           R6, 2139095040   # 0x6518
        SETP_EQ_NP       P0, R0, R2, R6   # 0x651e
        MOV_P            R1, 0, R2, R0, R0   # 0x6522
        MOVI48           R5, 2147483647   # 0x6526
        AND              R3, R2, R5, R0   # 0x652c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6530
        MOV_P            R1, 0, R2, R0, R0   # 0x6534
        SETP_LT_NPI      P0, R0, R2, 0   # 0x6538
        SEL              R2, 0, R5, R1, R0   # 0x653c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6540
        MOV_P            R1, 0, R2, R0, R0   # 0x6544
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x6548
        MOV_P            R1, 0, R5, R0, R0   # 0x654c
        AND              R4, R1, R5, R0   # 0x6550
        FMUL             R2, R4, R13, R0   # 0x6554
        SETP_LT_U_NP     P1, R0, R4, R8   # 0x6558
        SEL              R3, 1, R2, R4, R0   # 0x655c
        MOVI48           R2, 8388607   # 0x6560
        C_AND            R2, R3   # 0x6566
        MOVI48           R9, 1065353216   # 0x6568
        OR               R5, R2, R9, R0   # 0x656e
        RCP_F32          R6, R5, R0, R0   # 0x6572
        FNEG_F0          R2, R5, R0, R0   # 0x6576
        FFMA_F0          R7, R2, R6, R9   # 0x657a
        FFMA_ACC_F0      R6, R6, R7   # 0x657e
        FFMA_F0          R7, R2, R6, R9   # 0x6580
        FFMA_ACC_F0      R6, R6, R7   # 0x6584
        FFMA_F0          R7, R2, R6, R9   # 0x6586
        FFMA_ACC_F0      R6, R7, R6   # 0x658a
        ADDI             R7, R6, -1   # 0x658c
        FSUB             R8, R6, R7, R0   # 0x6590
        C_FMUL           R8, R14   # 0x6594
        FFMA_ACC_F0      R9, R2, R6   # 0x6596
        MOVI48           R12, 1065353216   # 0x6598
        FFMA_F0          R5, R5, R8, R9   # 0x659e
        ANDI             R8, R6, 1   # 0x65a2
        SETP_NE_NPI      P2, R0, R8, 0   # 0x65a6
        SEL              R8, 2, R7, R6, R0   # 0x65aa
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x65ae
        SEL              R8, 0, R8, R6, R0   # 0x65b2
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x65b6
        MOV_P            R8, 0, R7, R0, R0   # 0x65ba
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x65be
        SEL              R5, 0, R8, R6, R0   # 0x65c2
        ADDI             R7, R6, 1   # 0x65c6
        FSUB             R6, R7, R6, R0   # 0x65ca
        C_FMUL           R6, R14   # 0x65ce
        SEL              R8, 2, R7, R5, R0   # 0x65d0
        FFMA_F0          R6, R2, R6, R9   # 0x65d4
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x65d8
        SEL              R8, 0, R8, R5, R0   # 0x65dc
        MOVI             R11, 0   # 0x65e0
        SETP_LT_F_NP     P0, R0, R11, R6   # 0x65e4
        MOV_P            R8, 0, R7, R0, R0   # 0x65e8
        SETP_LT_F_NP     P0, R0, R11, R9   # 0x65ec
        MOV_P            R5, 0, R8, R0, R0   # 0x65f0
        SHRI             R3, R3, 23   # 0x65f4
        MOVI             R7, 24   # 0x65f8
        SEL              R6, 1, R7, R10, R0   # 0x65fc
        SUB              R3, R6, R3, R0   # 0x6600
        SHRI             R6, R5, 23   # 0x6604
        C_ADD            R3, R6   # 0x6608
        MOVI48           R6, 4294967170   # 0x660a
        C_SUB            R6, R3   # 0x6610
        SETP_LT_NP       P0, R0, R7, R6   # 0x6612
        ST_PRED_LOCAL    1, 232   # 0x6616
        MOVI             R7, 24   # 0x661a
        MOV_P            R6, 0, R7, R0, R0   # 0x661e
        FFMA_F0          R7, R2, R5, R12   # 0x6622
        MOVI48           R2, 8388607   # 0x6626
        C_AND            R5, R2   # 0x662c
        ADDI             R2, R6, -1   # 0x662e
        MOVI             R9, 1   # 0x6632
        SHL              R8, R9, R2, R0   # 0x6636
        C_SHL            R9, R6   # 0x663a
        MOVI48           R2, 8388608   # 0x663c
        OR               R11, R5, R2, R0   # 0x6642
        SHR              R2, R11, R6, R0   # 0x6646
        ADDI             R6, R9, -1   # 0x664a
        C_AND            R6, R11   # 0x664e
        MOVI48           R14, 8388607   # 0x6650
        SETP_LT_U_NP     P0, R0, R8, R6   # 0x6656
        ST_PRED_LOCAL    1, 236   # 0x665a
        MOVI48           R9, 2147483647   # 0x665e
        SETP_EQ_NP       P0, R0, R6, R8   # 0x6664
        ST_PRED_LOCAL    1, 240   # 0x6668
        SHLI             R6, R3, 23   # 0x666c
        C_OR             R5, R6   # 0x6670
        ANDI             R6, R2, 1   # 0x6672
        SETP_NE_NPI      P0, R0, R6, 0   # 0x6676
        MOVI             R6, 0   # 0x667a
        SETP_LT_F_NP     P1, R0, R6, R7   # 0x667e
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6682
        PAND             P0, 2, 0   # 0x6686
        POR              P0, 1, 0   # 0x6688
        LD_PRED_LOCAL    2, 236   # 0x668a
        PAND             P0, 1, 0   # 0x668e
        C_ADD            R5, R12   # 0x6690
        LD_PRED_LOCAL    2, 232   # 0x6692
        POR              P0, 1, 0   # 0x6696
        ADDI_P           R2, 0, R2, 1   # 0x6698
        LD_PRED_LOCAL    1, 232   # 0x669c
        MOV_P            R2, 0, R10, R0, R0   # 0x66a0
        MOVI48           R6, 4294967169   # 0x66a4
        SETP_LT_NP       P0, R0, R6, R3   # 0x66aa
        MOV_P            R2, 0, R5, R0, R0   # 0x66ae
        MOVI             R5, 127   # 0x66b2
        SETP_LT_NP       P0, R0, R5, R3   # 0x66b6
        MOVI48           R5, 2139095040   # 0x66ba
        MOV_P            R2, 0, R5, R0, R0   # 0x66c0
        SETP_EQ_NP       P0, R0, R4, R5   # 0x66c4
        MOV_P            R2, 0, R10, R0, R0   # 0x66c8
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x66cc
        MOV_P            R2, 0, R5, R0, R0   # 0x66d0
        SETP_LT_U_NP     P0, R0, R5, R4   # 0x66d4
        MOVI48           R3, 2147483648   # 0x66d8
        C_AND            R1, R3   # 0x66de
        C_OR             R1, R2   # 0x66e0
        LD_LOCAL         R2, 24   # 0x66e2
        MOV_P            R1, 0, R9, R0, R0   # 0x66e6
        C_FMUL           R2, R1   # 0x66ea
        C_FMUL           R0, R1   # 0x66ec
        ST_LOCAL         R0, 20   # 0x66ee
        LD_LOCAL         R0, 16   # 0x66f2
        C_FMUL           R1, R0   # 0x66f6
        ST_LOCAL         R1, 16   # 0x66f8
        LD_LOCAL         R3, 132   # 0x66fc
        LD_LOCAL         R4, 136   # 0x6700
        LD_LOCAL         R5, 140   # 0x6704
        LD_LOCAL         R0, 96   # 0x6708
        LD_LOCAL         R0, 92   # 0x670c
        LD_LOCAL         R8, 120   # 0x6710
        LD_LOCAL         R0, 44   # 0x6714
        LD_LOCAL         R12, 80   # 0x6718
        BRA              L71b4   # 0x671c
L6720:  MOVI48           R1, 953267991   # 0x6720
        LD_LOCAL         R2, 60   # 0x6726
        LD_LOCAL         R7, 68   # 0x672a
        FFMA_ACC_F0      R2, R7, R1   # 0x672e
        ST_LOCAL         R2, 32   # 0x6730
        LD_LOCAL         R2, 56   # 0x6734
        LD_LOCAL         R7, 64   # 0x6738
        FFMA_ACC_F0      R2, R7, R1   # 0x673c
        ST_LOCAL         R2, 36   # 0x673e
        LD_LOCAL         R2, 48   # 0x6742
        FFMA_F0          R1, R6, R1, R2   # 0x6746
        ST_LOCAL         R1, 40   # 0x674a
        MOVI48           R1, 3221225472   # 0x674e
        C_FMUL           R0, R1   # 0x6754
        LD_LOCAL         R2, 24   # 0x6756
        FFMA_ACC_F0      R2, R5, R0   # 0x675a
        FFMA_ACC_F0      R3, R4, R0   # 0x675c
        ST_LOCAL         R3, 20   # 0x675e
        LD_LOCAL         R1, 16   # 0x6762
        FFMA_ACC_F0      R1, R11, R0   # 0x6766
        ST_LOCAL         R1, 16   # 0x6768
        MOVI             R10, 0   # 0x676c
        LD_LOCAL         R3, 132   # 0x6770
        LD_LOCAL         R4, 136   # 0x6774
        LD_LOCAL         R5, 140   # 0x6778
        LD_LOCAL         R0, 44   # 0x677c
        MOVI48           R9, 2147483647   # 0x6780
        BRA              L71b4   # 0x6786
L678a:  LD_LOCAL         R3, 132   # 0x678a
        LD_LOCAL         R4, 136   # 0x678e
        LD_LOCAL         R5, 140   # 0x6792
        LD_LOCAL         R2, 24   # 0x6796
        LD_LOCAL         R0, 44   # 0x679a
        MOVI48           R9, 2147483647   # 0x679e
        LD_LOCAL         R10, 84   # 0x67a4
        BRA              L71b4   # 0x67a8
L67ac:  SETP_LT_F_NPI    P0, R0, R0, 0   # 0x67ac
        MOVI48           R1, 1055100474   # 0x67b0
        MOVI48           R2, 1074790400   # 0x67b6
        SEL              R1, 0, R1, R2, R0   # 0x67bc
        ST_LOCAL         R1, 36   # 0x67c0
        C_MOV            R2, R0   # 0x67c4
        LD_LOCAL         R0, 16   # 0x67c6
        FMUL             R1, R0, R6, R0   # 0x67ca
        LD_LOCAL         R8, 64   # 0x67ce
        FFMA_ACC_F0      R1, R3, R8   # 0x67d2
        LD_LOCAL         R8, 24   # 0x67d4
        LD_LOCAL         R10, 68   # 0x67d8
        FFMA_F0          R14, R8, R10, R1   # 0x67dc
        MOVI48           R1, 3221225472   # 0x67e0
        ST_LOCAL         R2, 40   # 0x67e6
        FMUL             R1, R2, R1, R0   # 0x67ea
        FFMA_ACC_F0      R8, R5, R1   # 0x67ee
        ST_LOCAL         R8, 72   # 0x67f0
        FFMA_F0          R8, R4, R1, R3   # 0x67f4
        ST_LOCAL         R8, 84   # 0x67f8
        FFMA_F0          R1, R11, R1, R0   # 0x67fc
        ST_LOCAL         R1, 108   # 0x6800
        C_MOV            R1, R4   # 0x6804
        ST_LOCAL         R14, 32   # 0x6806
        FMUL             R4, R14, R14, R0   # 0x680a
        MOVI48           R8, 1065353216   # 0x680e
        FSUB             R4, R8, R4, R0   # 0x6814
        LD_LOCAL         R0, 36   # 0x6818
        C_FMUL           R4, R0   # 0x681c
        FSUB             R8, R8, R4, R0   # 0x681e
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6822
        PXOR             P0, 0, 2   # 0x6826
        C_MOV            R14, R5   # 0x6828
        MOVI             R5, 24   # 0x682a
        BRA_PRED         4, L6e90   # 0x682e
        ST_LOCAL         R6, 76   # 0x6832
        ST_LOCAL         R12, 80   # 0x6836
        C_MOV            R10, R1   # 0x683a
        LD_LOCAL         R1, 120   # 0x683c
        LD_LOCAL         R1, 92   # 0x6840
        ST_LOCAL         R1, 92   # 0x6844
        LD_LOCAL         R1, 96   # 0x6848
        ST_LOCAL         R1, 96   # 0x684c
        FMUL             R3, R8, R13, R0   # 0x6850
        MOVI48           R1, 8388608   # 0x6854
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x685a
        SEL              R3, 0, R3, R8, R0   # 0x685e
        SEL              R4, 0, R5, R7, R0   # 0x6862
        SHRI             R5, R3, 23   # 0x6866
        SUB              R4, R5, R4, R0   # 0x686a
        MOVI48           R0, 8388607   # 0x686e
        C_AND            R3, R0   # 0x6874
        ADDI             R4, R4, -127   # 0x6876
        ANDI             R5, R4, 1   # 0x687a
        SHLI             R5, R5, 23   # 0x687e
        C_OR             R3, R5   # 0x6882
        MOVI48           R12, 1065353216   # 0x6884
        C_ADD            R3, R12   # 0x688a
        RSQRT_F32        R5, R3, R0, R0   # 0x688c
        FMUL             R6, R3, R5, R0   # 0x6890
        MOVI48           R1, 1056964608   # 0x6894
        C_FMUL           R5, R1   # 0x689a
        FNEG_F0          R7, R6, R0, R0   # 0x689c
        FFMA_F0          R7, R7, R5, R1   # 0x68a0
        FFMA_ACC_F0      R6, R6, R7   # 0x68a4
        C_MOV            R2, R8   # 0x68a6
        FNEG_F0          R8, R6, R0, R0   # 0x68a8
        FFMA_ACC_F0      R3, R8, R6   # 0x68ac
        FFMA_ACC_F0      R5, R5, R7   # 0x68ae
        FFMA_F0          R3, R3, R5, R6   # 0x68b0
        ANDI             R4, R4, 1022   # 0x68b4
        SHLI             R4, R4, 22   # 0x68b8
        C_ADD            R3, R4   # 0x68bc
        SETP_EQ_NP       P0, R0, R2, R9   # 0x68be
        MOV_P            R3, 0, R2, R0, R0   # 0x68c2
        MOVI48           R1, 2147483647   # 0x68c6
        AND              R4, R2, R1, R0   # 0x68cc
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x68d0
        MOV_P            R3, 0, R2, R0, R0   # 0x68d4
        ST_LOCAL         R2, 112   # 0x68d8
        SETP_LT_NPI      P0, R0, R2, 0   # 0x68dc
        SEL              R5, 0, R1, R3, R0   # 0x68e0
        SETP_NE_NPI      P0, R0, R4, 0   # 0x68e4
        MOV_P            R3, 0, R5, R0, R0   # 0x68e8
        LD_LOCAL         R0, 40   # 0x68ec
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x68f0
        MOVI48           R0, 1059760811   # 0x68f4
        MOVI48           R5, 1069547520   # 0x68fa
        SEL              R0, 0, R0, R5, R0   # 0x6900
        POR              P1, 0, 0   # 0x6904
        ST_PRED_LOCAL    2, 228   # 0x6906
        SETP_LT_U_NP     P0, R0, R9, R4   # 0x690a
        MOV_P            R3, 0, R1, R0, R0   # 0x690e
        LD_LOCAL         R4, 16   # 0x6912
        C_FMUL           R4, R0   # 0x6916
        LD_LOCAL         R5, 20   # 0x6918
        C_FMUL           R5, R0   # 0x691c
        LD_LOCAL         R6, 24   # 0x691e
        C_FMUL           R6, R0   # 0x6922
        LD_LOCAL         R2, 32   # 0x6924
        C_FMUL           R0, R2   # 0x6928
        C_FADD           R0, R3   # 0x692a
        FNEG_F0          R3, R0, R0, R0   # 0x692c
        MOV_P            R3, 1, R0, R0, R0   # 0x6930
        FMUL             R0, R14, R3, R0   # 0x6934
        FSUB             R2, R6, R0, R0   # 0x6938
        ST_LOCAL         R2, 16   # 0x693c
        FMUL             R0, R10, R3, R0   # 0x6940
        FSUB             R0, R5, R0, R0   # 0x6944
        C_FMUL           R3, R11   # 0x6948
        FSUB             R3, R4, R3, R0   # 0x694a
        ST_LOCAL         R3, 20   # 0x694e
        FMUL             R4, R3, R3, R0   # 0x6952
        FFMA_ACC_F0      R4, R0, R0   # 0x6956
        FFMA_F0          R7, R2, R2, R4   # 0x6958
        FMUL             R4, R7, R13, R0   # 0x695c
        MOVI48           R2, 8388608   # 0x6960
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x6966
        SEL              R4, 0, R4, R7, R0   # 0x696a
        MOVI             R3, 24   # 0x696e
        MOVI             R5, 0   # 0x6972
        SEL              R6, 0, R3, R5, R0   # 0x6976
        SHRI             R8, R4, 23   # 0x697a
        SUB              R6, R8, R6, R0   # 0x697e
        MOVI48           R3, 8388607   # 0x6982
        C_AND            R4, R3   # 0x6988
        ADDI             R6, R6, -127   # 0x698a
        ANDI             R8, R6, 1   # 0x698e
        SHLI             R8, R8, 23   # 0x6992
        C_OR             R4, R8   # 0x6996
        C_ADD            R4, R12   # 0x6998
        RSQRT_F32        R8, R4, R0, R0   # 0x699a
        MOVI48           R5, 2139095040   # 0x699e
        FMUL             R9, R4, R8, R0   # 0x69a4
        MOVI48           R12, 1056964608   # 0x69a8
        C_FMUL           R8, R12   # 0x69ae
        MOVI48           R3, 1065353216   # 0x69b0
        FNEG_F0          R10, R9, R0, R0   # 0x69b6
        FFMA_F0          R10, R10, R8, R12   # 0x69ba
        FFMA_ACC_F0      R9, R9, R10   # 0x69be
        MOVI48           R12, 8388607   # 0x69c0
        FNEG_F0          R11, R9, R0, R0   # 0x69c6
        FFMA_ACC_F0      R4, R11, R9   # 0x69ca
        FFMA_ACC_F0      R8, R8, R10   # 0x69cc
        FFMA_F0          R4, R4, R8, R9   # 0x69ce
        ANDI             R6, R6, 1022   # 0x69d2
        SHLI             R6, R6, 22   # 0x69d6
        C_ADD            R4, R6   # 0x69da
        SETP_EQ_NP       P0, R0, R7, R5   # 0x69dc
        MOV_P            R4, 0, R7, R0, R0   # 0x69e0
        AND              R6, R7, R1, R0   # 0x69e4
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x69e8
        MOV_P            R4, 0, R7, R0, R0   # 0x69ec
        SETP_LT_NPI      P0, R0, R7, 0   # 0x69f0
        SEL              R7, 0, R1, R4, R0   # 0x69f4
        SETP_NE_NPI      P0, R0, R6, 0   # 0x69f8
        MOV_P            R4, 0, R7, R0, R0   # 0x69fc
        SETP_LT_U_NP     P0, R0, R5, R6   # 0x6a00
        MOV_P            R4, 0, R1, R0, R0   # 0x6a04
        AND              R7, R4, R1, R0   # 0x6a08
        FMUL             R6, R7, R13, R0   # 0x6a0c
        SETP_LT_U_NP     P2, R0, R7, R2   # 0x6a10
        SEL              R9, 2, R6, R7, R0   # 0x6a14
        AND              R6, R9, R12, R0   # 0x6a18
        C_OR             R6, R3   # 0x6a1c
        RCP_F32          R10, R6, R0, R0   # 0x6a1e
        FNEG_F0          R8, R6, R0, R0   # 0x6a22
        FFMA_F0          R11, R8, R10, R3   # 0x6a26
        FFMA_ACC_F0      R10, R10, R11   # 0x6a2a
        FFMA_F0          R11, R8, R10, R3   # 0x6a2c
        FFMA_ACC_F0      R10, R10, R11   # 0x6a30
        FFMA_F0          R11, R8, R10, R3   # 0x6a32
        FFMA_F0          R11, R11, R10, R10   # 0x6a36
        ADDI             R10, R11, -1   # 0x6a3a
        FSUB             R12, R11, R10, R0   # 0x6a3e
        MOVI48           R1, 1056964608   # 0x6a42
        C_FMUL           R12, R1   # 0x6a48
        FFMA_F0          R13, R8, R11, R3   # 0x6a4a
        FFMA_F0          R6, R6, R12, R13   # 0x6a4e
        ANDI             R12, R11, 1   # 0x6a52
        SETP_NE_NPI      P1, R0, R12, 0   # 0x6a56
        SEL              R12, 1, R10, R11, R0   # 0x6a5a
        MOVI             R2, 1   # 0x6a5e
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x6a62
        SEL              R12, 0, R12, R11, R0   # 0x6a66
        SETP_LT_F_NPI    P0, R0, R6, 0   # 0x6a6a
        MOV_P            R12, 0, R10, R0, R0   # 0x6a6e
        SETP_LT_F_NPI    P0, R0, R13, 0   # 0x6a72
        SEL              R10, 0, R12, R11, R0   # 0x6a76
        ADDI             R6, R11, 1   # 0x6a7a
        FSUB             R11, R6, R11, R0   # 0x6a7e
        SEL              R12, 1, R6, R10, R0   # 0x6a82
        C_FMUL           R11, R1   # 0x6a86
        FFMA_F0          R11, R8, R11, R13   # 0x6a88
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6a8c
        SEL              R12, 0, R12, R10, R0   # 0x6a90
        MOVI             R1, 0   # 0x6a94
        SETP_LT_F_NP     P0, R0, R1, R11   # 0x6a98
        MOV_P            R12, 0, R6, R0, R0   # 0x6a9c
        SETP_LT_F_NP     P0, R0, R1, R13   # 0x6aa0
        MOV_P            R10, 0, R12, R0, R0   # 0x6aa4
        SHRI             R6, R9, 23   # 0x6aa8
        MOVI             R12, 24   # 0x6aac
        SEL              R9, 2, R12, R1, R0   # 0x6ab0
        MOVI             R5, 0   # 0x6ab4
        SUB              R6, R9, R6, R0   # 0x6ab8
        SHRI             R9, R10, 23   # 0x6abc
        ADD              R11, R9, R6, R0   # 0x6ac0
        MOVI48           R1, 4294967170   # 0x6ac4
        SUB              R6, R1, R11, R0   # 0x6aca
        SETP_LT_NP       P0, R0, R12, R6   # 0x6ace
        ST_PRED_LOCAL    1, 236   # 0x6ad2
        MOVI             R1, 24   # 0x6ad6
        MOV_P            R6, 0, R1, R0, R0   # 0x6ada
        ADDI             R9, R6, -1   # 0x6ade
        SHL              R12, R2, R9, R0   # 0x6ae2
        SHL              R13, R2, R6, R0   # 0x6ae6
        MOVI48           R1, 8388607   # 0x6aea
        AND              R14, R10, R1, R0   # 0x6af0
        MOVI48           R1, 8388608   # 0x6af4
        C_OR             R1, R14   # 0x6afa
        SHR              R9, R1, R6, R0   # 0x6afc
        ADDI             R6, R13, -1   # 0x6b00
        C_AND            R1, R6   # 0x6b04
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x6b06
        ST_PRED_LOCAL    1, 240   # 0x6b0a
        SETP_EQ_NP       P0, R0, R1, R12   # 0x6b0e
        ST_PRED_LOCAL    1, 244   # 0x6b12
        SHLI             R1, R11, 23   # 0x6b16
        C_OR             R1, R14   # 0x6b1a
        FFMA_F0          R6, R8, R10, R3   # 0x6b1c
        LD_LOCAL         R3, 20   # 0x6b20
        MOVI48           R10, 1065353216   # 0x6b24
        ANDI             R8, R9, 1   # 0x6b2a
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6b2e
        SETP_LT_F_NP     P1, R0, R5, R6   # 0x6b32
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6b36
        PAND             P0, 2, 0   # 0x6b3a
        POR              P0, 1, 0   # 0x6b3c
        LD_PRED_LOCAL    2, 240   # 0x6b3e
        PAND             P0, 1, 0   # 0x6b42
        C_ADD            R1, R10   # 0x6b44
        LD_PRED_LOCAL    2, 236   # 0x6b46
        POR              P0, 1, 0   # 0x6b4a
        ADDI_P           R9, 0, R9, 1   # 0x6b4c
        LD_PRED_LOCAL    1, 236   # 0x6b50
        MOV_P            R9, 0, R5, R0, R0   # 0x6b54
        MOVI48           R2, 4294967169   # 0x6b58
        SETP_LT_NP       P0, R0, R2, R11   # 0x6b5e
        MOV_P            R9, 0, R1, R0, R0   # 0x6b62
        MOVI             R1, 127   # 0x6b66
        SETP_LT_NP       P0, R0, R1, R11   # 0x6b6a
        MOVI48           R2, 2139095040   # 0x6b6e
        MOV_P            R9, 0, R2, R0, R0   # 0x6b74
        SETP_EQ_NP       P0, R0, R7, R2   # 0x6b78
        MOV_P            R9, 0, R5, R0, R0   # 0x6b7c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x6b80
        MOV_P            R9, 0, R2, R0, R0   # 0x6b84
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x6b88
        MOVI48           R1, 2147483648   # 0x6b8c
        C_AND            R1, R4   # 0x6b92
        OR               R4, R9, R1, R0   # 0x6b94
        MOVI48           R8, 2147483647   # 0x6b98
        MOV_P            R4, 0, R8, R0, R0   # 0x6b9e
        C_FMUL           R0, R4   # 0x6ba2
        C_FMUL           R3, R4   # 0x6ba4
        LD_LOCAL         R1, 128   # 0x6ba6
        FMUL             R1, R1, R3, R0   # 0x6baa
        ST_LOCAL         R0, 20   # 0x6bae
        LD_LOCAL         R2, 100   # 0x6bb2
        FFMA_ACC_F0      R1, R0, R2   # 0x6bb6
        LD_LOCAL         R0, 16   # 0x6bb8
        C_FMUL           R4, R0   # 0x6bbc
        LD_LOCAL         R0, 104   # 0x6bbe
        FFMA_ACC_F0      R1, R4, R0   # 0x6bc2
        LD_LOCAL         R0, 32   # 0x6bc4
        FNEG_F0          R2, R0, R0, R0   # 0x6bc8
        LD_PRED_LOCAL    1, 232   # 0x6bcc
        MOV_P            R1, 0, R2, R0, R0   # 0x6bd0
        LD_LOCAL         R0, 168   # 0x6bd4
        SHLI             R2, R0, 13   # 0x6bd8
        C_XOR            R2, R0   # 0x6bdc
        SHRI             R5, R2, 17   # 0x6bde
        C_XOR            R2, R5   # 0x6be2
        SHLI             R5, R2, 5   # 0x6be4
        XOR              R0, R5, R2, R0   # 0x6be8
        ST_LOCAL         R0, 168   # 0x6bec
        SHRI             R2, R0, 8   # 0x6bf0
        CVT_F32_U32      R2, R2, R0, R0   # 0x6bf4
        MOVI48           R0, 864026624   # 0x6bf8
        C_FMUL           R2, R0   # 0x6bfe
        MOVI48           R0, 1056964608   # 0x6c00
        FSUB             R1, R10, R1, R0   # 0x6c06
        FMUL             R5, R1, R1, R0   # 0x6c0a
        MOVI48           R6, 1064682127   # 0x6c0e
        FMUL             R6, R5, R6, R0   # 0x6c14
        C_FMUL           R5, R6   # 0x6c18
        C_FMUL           R5, R1   # 0x6c1a
        MOVI48           R1, 1025758986   # 0x6c1c
        C_FADD           R5, R1   # 0x6c22
        FMUL             R7, R5, R0, R0   # 0x6c24
        MOVI48           R1, 1048576000   # 0x6c28
        C_FADD           R7, R1   # 0x6c2e
        SETP_LT_F_NP     P0, R0, R2, R7   # 0x6c30
        LD_PRED_LOCAL    2, 24   # 0x6c34
        PXOR             P0, 0, 1   # 0x6c38
        BRA_PRED         0, L6eee   # 0x6c3a
        MOVI48           R0, 953267991   # 0x6c3e
        LD_LOCAL         R1, 60   # 0x6c44
        LD_LOCAL         R2, 68   # 0x6c48
        FFMA_ACC_F0      R1, R2, R0   # 0x6c4c
        ST_LOCAL         R1, 32   # 0x6c4e
        LD_LOCAL         R1, 56   # 0x6c52
        LD_LOCAL         R2, 64   # 0x6c56
        FFMA_ACC_F0      R1, R2, R0   # 0x6c5a
        ST_LOCAL         R1, 36   # 0x6c5c
        LD_LOCAL         R1, 48   # 0x6c60
        LD_LOCAL         R2, 76   # 0x6c64
        FFMA_F0          R0, R2, R0, R1   # 0x6c68
        ST_LOCAL         R0, 40   # 0x6c6c
        FABS_F0          R1, R7, R0, R0   # 0x6c70
        MOVI48           R9, 1266679808   # 0x6c74
        C_FMUL           R1, R9   # 0x6c7a
        MOVI48           R13, 1056964608   # 0x6c7c
        AND              R0, R7, R8, R0   # 0x6c82
        MOVI48           R2, 8388608   # 0x6c86
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x6c8c
        ST_PRED_LOCAL    1, 232   # 0x6c90
        MOVI48           R12, 8388608   # 0x6c94
        SEL              R4, 0, R1, R0, R0   # 0x6c9a
        MOVI48           R1, 8388607   # 0x6c9e
        C_AND            R1, R4   # 0x6ca4
        MOVI48           R14, 8388607   # 0x6ca6
        C_OR             R1, R10   # 0x6cac
        RCP_F32          R3, R1, R0, R0   # 0x6cae
        FNEG_F0          R2, R1, R0, R0   # 0x6cb2
        FFMA_F0          R6, R2, R3, R10   # 0x6cb6
        FFMA_ACC_F0      R3, R3, R6   # 0x6cba
        FABS_F0          R6, R5, R0, R0   # 0x6cbc
        C_FMUL           R6, R9   # 0x6cc0
        FFMA_F0          R8, R2, R3, R10   # 0x6cc2
        MOVI48           R11, 2147483647   # 0x6cc6
        FFMA_F0          R9, R3, R8, R3   # 0x6ccc
        AND              R3, R5, R11, R0   # 0x6cd0
        SETP_LT_U_NP     P2, R0, R3, R12   # 0x6cd4
        SEL              R8, 2, R6, R3, R0   # 0x6cd8
        AND              R6, R8, R14, R0   # 0x6cdc
        C_OR             R6, R10   # 0x6ce0
        FMUL             R10, R6, R9, R0   # 0x6ce2
        FFMA_F0          R11, R2, R10, R6   # 0x6ce6
        FFMA_F0          R9, R11, R9, R10   # 0x6cea
        ADDI             R10, R9, -1   # 0x6cee
        FSUB             R11, R9, R10, R0   # 0x6cf2
        C_FMUL           R11, R13   # 0x6cf6
        MOVI48           R14, 1056964608   # 0x6cf8
        FFMA_F0          R12, R2, R9, R6   # 0x6cfe
        FFMA_F0          R1, R1, R11, R12   # 0x6d02
        ANDI             R11, R9, 1   # 0x6d06
        SETP_NE_NPI      P1, R0, R11, 0   # 0x6d0a
        SEL              R11, 1, R10, R9, R0   # 0x6d0e
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x6d12
        SEL              R11, 0, R11, R9, R0   # 0x6d16
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6d1a
        MOV_P            R11, 0, R10, R0, R0   # 0x6d1e
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6d22
        SEL              R1, 0, R11, R9, R0   # 0x6d26
        ADDI             R10, R9, 1   # 0x6d2a
        FSUB             R9, R10, R9, R0   # 0x6d2e
        C_FMUL           R9, R14   # 0x6d32
        SEL              R11, 1, R10, R1, R0   # 0x6d34
        FFMA_F0          R9, R2, R9, R12   # 0x6d38
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x6d3c
        SEL              R11, 0, R11, R1, R0   # 0x6d40
        MOVI             R13, 0   # 0x6d44
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x6d48
        MOV_P            R11, 0, R10, R0, R0   # 0x6d4c
        SETP_LT_F_NP     P0, R0, R13, R12   # 0x6d50
        MOV_P            R1, 0, R11, R0, R0   # 0x6d54
        SHRI             R4, R4, 23   # 0x6d58
        MOVI             R10, 24   # 0x6d5c
        LD_PRED_LOCAL    1, 232   # 0x6d60
        SEL              R9, 0, R10, R13, R0   # 0x6d64
        SUB              R4, R9, R4, R0   # 0x6d68
        SHRI             R8, R8, 23   # 0x6d6c
        SEL              R9, 2, R10, R13, R0   # 0x6d70
        C_SUB            R8, R9   # 0x6d74
        C_ADD            R4, R8   # 0x6d76
        SHRI             R8, R1, 23   # 0x6d78
        C_ADD            R4, R8   # 0x6d7c
        MOVI             R11, 1   # 0x6d7e
        SUB              R8, R11, R4, R0   # 0x6d82
        SETP_LT_NP       P0, R0, R10, R8   # 0x6d86
        ST_PRED_LOCAL    1, 232   # 0x6d8a
        MOV_P            R8, 0, R10, R0, R0   # 0x6d8e
        FFMA_ACC_F0      R6, R2, R1   # 0x6d92
        MOVI48           R2, 8388607   # 0x6d94
        C_AND            R1, R2   # 0x6d9a
        ADDI             R2, R8, -1   # 0x6d9c
        SHL              R2, R11, R2, R0   # 0x6da0
        SHL              R9, R11, R8, R0   # 0x6da4
        ADDI             R9, R9, -1   # 0x6da8
        MOVI48           R10, 8388608   # 0x6dac
        C_OR             R10, R1   # 0x6db2
        C_AND            R9, R10   # 0x6db4
        SETP_LT_U_NP     P0, R0, R2, R9   # 0x6db6
        ST_PRED_LOCAL    1, 236   # 0x6dba
        SETP_EQ_NP       P0, R0, R9, R2   # 0x6dbe
        ST_PRED_LOCAL    1, 240   # 0x6dc2
        MOVI48           R9, 2147483647   # 0x6dc6
        SHR              R2, R10, R8, R0   # 0x6dcc
        ANDI             R8, R2, 1   # 0x6dd0
        SETP_NE_NPI      P0, R0, R8, 0   # 0x6dd4
        SETP_LT_F_NP     P1, R0, R13, R6   # 0x6dd8
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6ddc
        PAND             P0, 2, 0   # 0x6de0
        POR              P0, 1, 0   # 0x6de2
        LD_PRED_LOCAL    2, 236   # 0x6de4
        PAND             P0, 1, 0   # 0x6de8
        ADDI             R4, R4, -127   # 0x6dea
        SHLI             R6, R4, 23   # 0x6dee
        C_OR             R1, R6   # 0x6df2
        LD_PRED_LOCAL    2, 232   # 0x6df4
        POR              P0, 1, 0   # 0x6df8
        MOVI48           R6, 1065353216   # 0x6dfa
        C_ADD            R1, R6   # 0x6e00
        ADDI_P           R2, 0, R2, 1   # 0x6e02
        LD_PRED_LOCAL    1, 232   # 0x6e06
        MOV_P            R2, 0, R13, R0, R0   # 0x6e0a
        MOVI48           R6, 4294967169   # 0x6e0e
        SETP_LT_NP       P0, R0, R6, R4   # 0x6e14
        MOV_P            R2, 0, R1, R0, R0   # 0x6e18
        MOVI             R1, 127   # 0x6e1c
        SETP_LT_NP       P0, R0, R1, R4   # 0x6e20
        MOVI48           R6, 2139095040   # 0x6e24
        MOV_P            R2, 0, R6, R0, R0   # 0x6e2a
        SETP_EQ_NP       P1, R0, R0, R6   # 0x6e2e
        MOV_P            R2, 1, R13, R0, R0   # 0x6e32
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6e36
        MOV_P            R2, 0, R13, R0, R0   # 0x6e3a
        XOR              R1, R5, R7, R0   # 0x6e3e
        MOVI48           R4, 2147483648   # 0x6e42
        C_AND            R1, R4   # 0x6e48
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x6e4a
        MOV_P            R2, 0, R6, R0, R0   # 0x6e4e
        SETP_EQ_NP       P0, R0, R3, R6   # 0x6e52
        MOV_P            R2, 0, R6, R0, R0   # 0x6e56
        C_OR             R2, R1   # 0x6e5a
        SEL              R1, 1, R9, R2, R0   # 0x6e5c
        MOV_P            R2, 0, R1, R0, R0   # 0x6e60
        OR               R1, R3, R0, R0   # 0x6e64
        SETP_LT_U_NP     P1, R0, R6, R3   # 0x6e68
        SETP_LT_U_NP     P0, R0, R6, R0   # 0x6e6c
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x6e70
        MOV_P            R2, 2, R9, R0, R0   # 0x6e74
        MOV_P            R2, 0, R9, R0, R0   # 0x6e78
        MOV_P            R2, 1, R9, R0, R0   # 0x6e7c
        LD_LOCAL         R1, 72   # 0x6e80
        LD_LOCAL         R6, 84   # 0x6e84
        LD_LOCAL         R7, 108   # 0x6e88
        BRA              L7148   # 0x6e8c
L6e90:  MOVI48           R0, 953267991   # 0x6e90
        LD_LOCAL         R1, 60   # 0x6e96
        FFMA_ACC_F0      R1, R10, R0   # 0x6e9a
        ST_LOCAL         R1, 32   # 0x6e9c
        LD_LOCAL         R1, 56   # 0x6ea0
        LD_LOCAL         R2, 64   # 0x6ea4
        FFMA_ACC_F0      R1, R2, R0   # 0x6ea8
        ST_LOCAL         R1, 36   # 0x6eaa
        LD_LOCAL         R1, 48   # 0x6eae
        FFMA_F0          R0, R6, R0, R1   # 0x6eb2
        ST_LOCAL         R0, 40   # 0x6eb6
        MOVI             R10, 4   # 0x6eba
        LD_LOCAL         R3, 132   # 0x6ebe
        LD_LOCAL         R4, 136   # 0x6ec2
        LD_LOCAL         R5, 140   # 0x6ec6
        MOVI48           R14, 8388607   # 0x6eca
        MOVI48           R9, 2147483647   # 0x6ed0
        LD_LOCAL         R1, 72   # 0x6ed6
        LD_LOCAL         R6, 84   # 0x6eda
        LD_LOCAL         R7, 108   # 0x6ede
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x6ee2
        BRA_PRED         4, L719e   # 0x6ee6
        BRA              L71a2   # 0x6eea
L6eee:  MOVI48           R1, 3100751639   # 0x6eee
        LD_LOCAL         R2, 60   # 0x6ef4
        LD_LOCAL         R6, 68   # 0x6ef8
        FFMA_ACC_F0      R2, R6, R1   # 0x6efc
        ST_LOCAL         R2, 32   # 0x6efe
        LD_LOCAL         R2, 56   # 0x6f02
        LD_LOCAL         R6, 64   # 0x6f06
        FFMA_ACC_F0      R2, R6, R1   # 0x6f0a
        ST_LOCAL         R2, 36   # 0x6f0c
        LD_LOCAL         R2, 48   # 0x6f10
        LD_LOCAL         R6, 76   # 0x6f14
        FFMA_F0          R1, R6, R1, R2   # 0x6f18
        ST_LOCAL         R1, 40   # 0x6f1c
        FSUB             R1, R10, R7, R0   # 0x6f20
        ST_LOCAL         R1, 16   # 0x6f24
        FABS_F0          R2, R1, R0, R0   # 0x6f28
        MOVI48           R12, 1266679808   # 0x6f2c
        C_FMUL           R2, R12   # 0x6f32
        C_AND            R1, R8   # 0x6f34
        MOVI48           R6, 8388608   # 0x6f36
        SETP_LT_U_NP     P0, R0, R1, R6   # 0x6f3c
        ST_PRED_LOCAL    1, 232   # 0x6f40
        MOVI48           R14, 8388608   # 0x6f44
        SEL              R8, 0, R2, R1, R0   # 0x6f4a
        MOVI48           R2, 8388607   # 0x6f4e
        C_AND            R2, R8   # 0x6f54
        OR               R11, R2, R10, R0   # 0x6f56
        RCP_F32          R7, R11, R0, R0   # 0x6f5a
        FNEG_F0          R2, R11, R0, R0   # 0x6f5e
        MOVI48           R6, 2147483647   # 0x6f62
        FFMA_F0          R9, R2, R7, R10   # 0x6f68
        FFMA_F0          R9, R7, R9, R7   # 0x6f6c
        FSUB             R7, R10, R5, R0   # 0x6f70
        MOVI48           R13, 1065353216   # 0x6f74
        FABS_F0          R10, R7, R0, R0   # 0x6f7a
        C_FMUL           R10, R12   # 0x6f7e
        FFMA_F0          R5, R2, R9, R13   # 0x6f80
        FFMA_F0          R12, R9, R5, R9   # 0x6f84
        AND              R5, R7, R6, R0   # 0x6f88
        SETP_LT_U_NP     P2, R0, R5, R14   # 0x6f8c
        SEL              R10, 2, R10, R5, R0   # 0x6f90
        MOVI48           R6, 8388607   # 0x6f94
        AND              R9, R10, R6, R0   # 0x6f9a
        C_OR             R9, R13   # 0x6f9e
        FMUL             R13, R9, R12, R0   # 0x6fa0
        FFMA_F0          R14, R2, R13, R9   # 0x6fa4
        FFMA_F0          R12, R14, R12, R13   # 0x6fa8
        ADDI             R13, R12, -1   # 0x6fac
        FSUB             R14, R12, R13, R0   # 0x6fb0
        C_FMUL           R14, R0   # 0x6fb4
        FFMA_F0          R0, R2, R12, R9   # 0x6fb6
        FFMA_F0          R11, R11, R14, R0   # 0x6fba
        ANDI             R14, R12, 1   # 0x6fbe
        SETP_NE_NPI      P1, R0, R14, 0   # 0x6fc2
        SEL              R14, 1, R13, R12, R0   # 0x6fc6
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x6fca
        SEL              R6, 0, R14, R12, R0   # 0x6fce
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x6fd2
        MOV_P            R6, 0, R13, R0, R0   # 0x6fd6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x6fda
        SEL              R6, 0, R6, R12, R0   # 0x6fde
        ADDI             R11, R12, 1   # 0x6fe2
        FSUB             R12, R11, R12, R0   # 0x6fe6
        MOVI48           R13, 1056964608   # 0x6fea
        C_FMUL           R12, R13   # 0x6ff0
        SEL              R13, 1, R11, R6, R0   # 0x6ff2
        FFMA_F0          R12, R2, R12, R0   # 0x6ff6
        SETP_EQ_F_NPI    P0, R0, R12, 0   # 0x6ffa
        SEL              R13, 0, R13, R6, R0   # 0x6ffe
        MOVI             R14, 0   # 0x7002
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x7006
        MOV_P            R13, 0, R11, R0, R0   # 0x700a
        SETP_LT_F_NP     P0, R0, R14, R0   # 0x700e
        MOV_P            R6, 0, R13, R0, R0   # 0x7012
        SHRI             R0, R8, 23   # 0x7016
        MOVI             R11, 24   # 0x701a
        LD_PRED_LOCAL    1, 232   # 0x701e
        SEL              R8, 0, R11, R14, R0   # 0x7022
        SUB              R0, R8, R0, R0   # 0x7026
        SHRI             R8, R10, 23   # 0x702a
        SEL              R10, 2, R11, R14, R0   # 0x702e
        C_SUB            R8, R10   # 0x7032
        C_ADD            R0, R8   # 0x7034
        SHRI             R8, R6, 23   # 0x7036
        C_ADD            R0, R8   # 0x703a
        MOVI             R12, 1   # 0x703c
        SUB              R8, R12, R0, R0   # 0x7040
        SETP_LT_NP       P0, R0, R11, R8   # 0x7044
        ST_PRED_LOCAL    1, 232   # 0x7048
        MOV_P            R8, 0, R11, R0, R0   # 0x704c
        FFMA_ACC_F0      R9, R2, R6   # 0x7050
        MOVI48           R2, 8388607   # 0x7052
        C_AND            R6, R2   # 0x7058
        ADDI             R2, R8, -1   # 0x705a
        SHL              R2, R12, R2, R0   # 0x705e
        SHL              R10, R12, R8, R0   # 0x7062
        ADDI             R10, R10, -1   # 0x7066
        MOVI48           R11, 8388608   # 0x706a
        C_OR             R11, R6   # 0x7070
        C_AND            R10, R11   # 0x7072
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x7074
        ST_PRED_LOCAL    1, 236   # 0x7078
        SETP_EQ_NP       P0, R0, R10, R2   # 0x707c
        ST_PRED_LOCAL    1, 240   # 0x7080
        SHR              R2, R11, R8, R0   # 0x7084
        ANDI             R8, R2, 1   # 0x7088
        SETP_NE_NPI      P0, R0, R8, 0   # 0x708c
        SETP_LT_F_NP     P1, R0, R14, R9   # 0x7090
        SETP_EQ_F_NPI    P2, R0, R9, 0   # 0x7094
        MOVI48           R9, 2147483647   # 0x7098
        PAND             P0, 2, 0   # 0x709e
        POR              P0, 1, 0   # 0x70a0
        LD_PRED_LOCAL    2, 236   # 0x70a2
        PAND             P0, 1, 0   # 0x70a6
        ADDI             R0, R0, -127   # 0x70a8
        SHLI             R8, R0, 23   # 0x70ac
        C_OR             R6, R8   # 0x70b0
        LD_PRED_LOCAL    2, 232   # 0x70b2
        POR              P0, 1, 0   # 0x70b6
        MOVI48           R8, 1065353216   # 0x70b8
        C_ADD            R6, R8   # 0x70be
        ADDI_P           R2, 0, R2, 1   # 0x70c0
        LD_PRED_LOCAL    1, 232   # 0x70c4
        MOV_P            R2, 0, R14, R0, R0   # 0x70c8
        MOVI48           R8, 4294967169   # 0x70cc
        SETP_LT_NP       P0, R0, R8, R0   # 0x70d2
        MOV_P            R2, 0, R6, R0, R0   # 0x70d6
        MOVI             R6, 127   # 0x70da
        SETP_LT_NP       P0, R0, R6, R0   # 0x70de
        MOVI48           R8, 2139095040   # 0x70e2
        MOV_P            R2, 0, R8, R0, R0   # 0x70e8
        SETP_EQ_NP       P1, R0, R1, R8   # 0x70ec
        MOV_P            R2, 1, R14, R0, R0   # 0x70f0
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x70f4
        MOV_P            R2, 0, R14, R0, R0   # 0x70f8
        LD_LOCAL         R0, 16   # 0x70fc
        C_XOR            R0, R7   # 0x7100
        MOVI48           R6, 2147483648   # 0x7102
        C_AND            R0, R6   # 0x7108
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x710a
        MOV_P            R2, 0, R8, R0, R0   # 0x710e
        SETP_EQ_NP       P0, R0, R5, R8   # 0x7112
        MOV_P            R2, 0, R8, R0, R0   # 0x7116
        C_OR             R2, R0   # 0x711a
        SEL              R0, 1, R9, R2, R0   # 0x711c
        MOV_P            R2, 0, R0, R0, R0   # 0x7120
        OR               R0, R5, R1, R0   # 0x7124
        SETP_LT_U_NP     P1, R0, R8, R5   # 0x7128
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x712c
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x7130
        MOV_P            R2, 2, R9, R0, R0   # 0x7134
        MOV_P            R2, 0, R9, R0, R0   # 0x7138
        MOV_P            R2, 1, R9, R0, R0   # 0x713c
        C_MOV            R7, R3   # 0x7140
        LD_LOCAL         R6, 20   # 0x7142
        C_MOV            R1, R4   # 0x7146
L7148:  LD_LOCAL         R0, 164   # 0x7148
        C_FMUL           R0, R2   # 0x714c
        ST_LOCAL         R0, 164   # 0x714e
        LD_LOCAL         R0, 160   # 0x7152
        C_FMUL           R0, R2   # 0x7156
        ST_LOCAL         R0, 160   # 0x7158
        LD_LOCAL         R0, 156   # 0x715c
        C_FMUL           R0, R2   # 0x7160
        ST_LOCAL         R0, 156   # 0x7162
        MOVI             R10, 0   # 0x7166
        MOVI48           R13, 1266679808   # 0x716a
        MOVI48           R14, 8388607   # 0x7170
        LD_LOCAL         R3, 132   # 0x7176
        LD_LOCAL         R4, 136   # 0x717a
        LD_LOCAL         R5, 140   # 0x717e
        LD_LOCAL         R0, 96   # 0x7182
        LD_LOCAL         R0, 92   # 0x7186
        LD_LOCAL         R0, 120   # 0x718a
        LD_LOCAL         R12, 80   # 0x718e
        LD_LOCAL         R8, 112   # 0x7192
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x7196
        BRA_PRED         0, L71a2   # 0x719a
L719e:  MOVI             R10, 0   # 0x719e
L71a2:  ST_LOCAL         R7, 16   # 0x71a2
        ST_LOCAL         R6, 20   # 0x71a6
        C_MOV            R2, R1   # 0x71aa
        LD_LOCAL         R0, 44   # 0x71ac
        LD_LOCAL         R8, 120   # 0x71b0
L71b4:  ST_LOCAL         R8, 120   # 0x71b4
        LD_LOCAL         R1, 92   # 0x71b8
        ST_LOCAL         R1, 92   # 0x71bc
        LD_LOCAL         R1, 96   # 0x71c0
        ST_LOCAL         R1, 96   # 0x71c4
        C_FADD           R5, R12   # 0x71c8
        C_FADD           R4, R0   # 0x71ca
        LD_LOCAL         R0, 12   # 0x71cc
        C_FADD           R3, R0   # 0x71d0
        ORI              R0, R10, 4   # 0x71d2
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x71d6
        BRA_PRED         4, L71f0   # 0x71da
        LD_LOCAL         R0, 124   # 0x71de
        C_ADDI           R0, 1   # 0x71e2
        ST_LOCAL         R0, 124   # 0x71e4
        SETP_NE_NPI      P1, R0, R0, 8   # 0x71e8
        BRA_PRED         1, L41f4   # 0x71ec
L71f0:  MOVI             R0, 2   # 0x71f0
        LD_GLOBAL        R0, R0, 36   # 0x71f4
        MOVI             R1, 12   # 0x71f8
        LD_LOCAL         R2, 184   # 0x71fc
        MAD_ACC          R0, R2, R1   # 0x7200
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x7202
        C_FADD           R5, R1   # 0x7206
        ST_GLOBAL_SLOT   R5, 0, R0, 0, 0   # 0x7208
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x720c
        C_FADD           R4, R1   # 0x7210
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 4   # 0x7212
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x7216
        C_FADD           R3, R1   # 0x721a
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 8   # 0x721c
        LD_LOCAL         R0, 200   # 0x7220
        LD_LOCAL         R7, 180   # 0x7224
        C_ADD            R7, R0   # 0x7228
        LD_LOCAL         R0, 188   # 0x722a
        SETP_LT_NP       P0, R0, R7, R0   # 0x722e
        LD_LOCAL         R4, 192   # 0x7232
        BRA_PRED         0, L39e0   # 0x7236
L723a:  LD_LOCAL         R2, 88   # 0x723a
        LD_LOCAL         R0, 52   # 0x723e
        C_ADD            R2, R0   # 0x7242
        LD_LOCAL         R1, 216   # 0x7244
        C_ADDI           R1, 1   # 0x7248
        LD_LOCAL         R0, 224   # 0x724a
        ST_LOCAL         R1, 216   # 0x724e
        SETP_NE_NP       P0, R0, R1, R0   # 0x7252
        BRA_PRED         4, L7262   # 0x7256
        BRA              L39a8   # 0x725a
L725e:  LD_LOCAL         R2, 88   # 0x725e
L7262:  LD_LOCAL         R1, 228   # 0x7262
        C_SHLI           R1, 2   # 0x7266
        MOVI             R0, 2   # 0x7268
        LD_GLOBAL        R0, R0, 44   # 0x726c
        C_ADD            R0, R1   # 0x7270
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x7272
        C_EXIT           0   # 0x7276

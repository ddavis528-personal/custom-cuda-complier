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
        ST_LOCAL         R3, 172   # 0x0024
        LD_GLOBAL        R0, R0, 56   # 0x0028
        ST_LOCAL         R0, 192   # 0x002c
        SETP_LT_NPI      P0, R0, R0, 1   # 0x0030
        ST_LOCAL         R2, 168   # 0x0034
        ST_LOCAL         R4, 180   # 0x0038
        MUL_LO           R2, R4, R2, R0   # 0x003c
        PMOV_IMM         P1, 4294967295   # 0x0040
        ST_PRED_LOCAL    2, 28   # 0x0046
        ST_LOCAL         R1, 188   # 0x004a
        ST_LOCAL         R2, 176   # 0x004e
        BRA_PRED         0, L3aba   # 0x0052
        SETP_LE_NP       P0, R0, R2, R1   # 0x0056
        BRA_PRED         0, L3aba   # 0x005a
        LD_LOCAL         R0, 180   # 0x005e
        CVT_F32_S32      R0, R0, R0, R0   # 0x0062
        ST_LOCAL         R0, 148   # 0x0066
        LD_LOCAL         R1, 168   # 0x006a
        CVT_F32_S32      R0, R1, R0, R0   # 0x006e
        ST_LOCAL         R0, 152   # 0x0072
        SRAI             R0, R1, 31   # 0x0076
        C_XOR            R1, R0   # 0x007a
        SUB              R0, R1, R0, R0   # 0x007c
        ST_LOCAL         R0, 164   # 0x0080
        MOVI             R4, 1   # 0x0084
        MOVI48           R14, 1266679808   # 0x0088
        MOVI48           R5, 1065353216   # 0x008e
        LD_LOCAL         R7, 188   # 0x0094
        MOVI             R0, 0   # 0x0098
        ST_LOCAL         R0, 60   # 0x009c
        C_BRA            L00f4   # 0x00a0
L00a2:  MOVI             R0, 2   # 0x00a2
        LD_GLOBAL        R0, R0, 36   # 0x00a6
        MOVI             R1, 12   # 0x00aa
        LD_LOCAL         R7, 160   # 0x00ae
        MAD_ACC          R0, R7, R1   # 0x00b2
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x00b4
        LD_LOCAL         R2, 100   # 0x00b8
        C_FADD           R2, R1   # 0x00bc
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x00be
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x00c2
        LD_LOCAL         R2, 96   # 0x00c6
        C_FADD           R2, R1   # 0x00ca
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 4   # 0x00cc
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x00d0
        LD_LOCAL         R2, 92   # 0x00d4
        C_FADD           R2, R1   # 0x00d8
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x00da
        LD_LOCAL         R0, 172   # 0x00de
        C_ADD            R7, R0   # 0x00e2
        LD_LOCAL         R2, 176   # 0x00e4
        SETP_LT_NP       P0, R0, R7, R2   # 0x00e8
        MOVI             R4, 1   # 0x00ec
        BRA_PRED         4, L3aba   # 0x00f0
L00f4:  SRAI             R0, R7, 31   # 0x00f4
        XOR              R1, R7, R0, R0   # 0x00f8
        SUB              R0, R1, R0, R0   # 0x00fc
        LD_LOCAL         R3, 164   # 0x0100
        RCP_U32          R1, R3, R0, R0   # 0x0104
        MUL_LO           R2, R1, R3, R0   # 0x0108
        C_NEG            R2, R2   # 0x010c
        MUL_HI_U         R2, R1, R2, R0   # 0x010e
        C_ADD            R1, R2   # 0x0112
        MUL_HI_U         R2, R0, R1, R0   # 0x0114
        MUL_LO           R1, R2, R3, R0   # 0x0118
        C_SUB            R0, R1   # 0x011c
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x011e
        ADDI             R1, R2, 1   # 0x0122
        MOV_P            R2, 0, R1, R0, R0   # 0x0126
        SUB              R1, R0, R3, R0   # 0x012a
        MOV_P            R0, 0, R1, R0, R0   # 0x012e
        SETP_LE_U_NP     P0, R0, R3, R0   # 0x0132
        ADDI             R0, R2, 1   # 0x0136
        MOV_P            R2, 0, R0, R0, R0   # 0x013a
        LD_LOCAL         R0, 168   # 0x013e
        XOR              R0, R7, R0, R0   # 0x0142
        SETP_LT_NPI      P0, R0, R0, 0   # 0x0146
        C_NEG            R0, R2   # 0x014a
        MOV_P            R2, 0, R0, R0, R0   # 0x014c
        MOVI             R0, 9781   # 0x0150
        MUL_LO           R0, R7, R0, R0   # 0x0154
        C_ADDI           R0, 1   # 0x0158
        SHRI             R1, R0, 16   # 0x015a
        C_XOR            R0, R1   # 0x015e
        XORI             R0, R0, 61   # 0x0160
        MULI             R0, R0, 9   # 0x0164
        C_MOV            R1, R0   # 0x0168
        C_SHRI           R1, 4   # 0x016a
        XOR              R0, R1, R0, R0   # 0x016c
        MOVI48           R1, 668265261   # 0x0170
        C_MUL_LO         R0, R1   # 0x0176
        C_MOV            R1, R0   # 0x0178
        C_SHRI           R1, 15   # 0x017a
        XOR              R0, R1, R0, R0   # 0x017c
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x0180
        MOVI             R1, 1   # 0x0184
        MOV_P            R1, 0, R0, R0, R0   # 0x0188
        LD_LOCAL         R4, 148   # 0x018c
        FABS_F0          R0, R4, R0, R0   # 0x0190
        C_FMUL           R0, R14   # 0x0194
        MOVI48           R3, 2147483647   # 0x0196
        C_AND            R4, R3   # 0x019c
        ST_LOCAL         R4, 12   # 0x019e
        MOVI48           R10, 8388608   # 0x01a2
        SETP_LT_U_NP     P0, R0, R4, R10   # 0x01a8
        ST_PRED_LOCAL    1, 196   # 0x01ac
        MOV_P            R4, 0, R0, R0, R0   # 0x01b0
        ST_LOCAL         R4, 36   # 0x01b4
        MOVI48           R0, 8388607   # 0x01b8
        AND              R0, R4, R0, R0   # 0x01be
        MOVI48           R12, 8388607   # 0x01c2
        OR               R3, R0, R5, R0   # 0x01c8
        RCP_F32          R0, R3, R0, R0   # 0x01cc
        FNEG_F0          R6, R3, R0, R0   # 0x01d0
        FFMA_F0          R4, R6, R0, R5   # 0x01d4
        FFMA_ACC_F0      R0, R0, R4   # 0x01d8
        C_MOV            R4, R1   # 0x01da
        C_SHLI           R4, 13   # 0x01dc
        XOR              R1, R4, R1, R0   # 0x01de
        FFMA_F0          R4, R6, R0, R5   # 0x01e2
        FFMA_ACC_F0      R0, R0, R4   # 0x01e6
        SHRI             R4, R1, 17   # 0x01e8
        XOR              R1, R4, R1, R0   # 0x01ec
        C_MOV            R4, R1   # 0x01f0
        C_SHLI           R4, 5   # 0x01f2
        C_XOR            R4, R1   # 0x01f4
        C_MOV            R1, R4   # 0x01f6
        C_SHLI           R1, 13   # 0x01f8
        C_XOR            R1, R4   # 0x01fa
        SHRI             R5, R1, 17   # 0x01fc
        XOR              R1, R5, R1, R0   # 0x0200
        C_MOV            R5, R1   # 0x0204
        C_SHLI           R5, 5   # 0x0206
        XOR              R1, R5, R1, R0   # 0x0208
        ST_LOCAL         R1, 140   # 0x020c
        C_SHRI           R1, 8   # 0x0210
        CVT_F32_U32      R5, R1, R0, R0   # 0x0212
        MOVI48           R1, 864026624   # 0x0216
        C_FMUL           R5, R1   # 0x021c
        CVT_F32_S32      R1, R2, R0, R0   # 0x021e
        C_FADD           R5, R1   # 0x0222
        ST_LOCAL         R5, 24   # 0x0224
        FABS_F0          R1, R5, R0, R0   # 0x0228
        C_FMUL           R1, R14   # 0x022c
        MOVI48           R11, 2147483647   # 0x022e
        AND              R9, R5, R11, R0   # 0x0234
        ST_LOCAL         R9, 20   # 0x0238
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x023c
        ST_PRED_LOCAL    1, 208   # 0x0240
        MOV_P            R9, 0, R1, R0, R0   # 0x0244
        AND              R1, R9, R12, R0   # 0x0248
        MOVI48           R5, 1065353216   # 0x024c
        OR               R13, R1, R5, R0   # 0x0252
        C_MOV            R1, R13   # 0x0256
        C_FMUL           R1, R0   # 0x0258
        FFMA_F0          R8, R6, R1, R13   # 0x025a
        FFMA_ACC_F0      R1, R8, R0   # 0x025e
        LD_LOCAL         R5, 152   # 0x0260
        FABS_F0          R0, R5, R0, R0   # 0x0264
        C_FMUL           R0, R14   # 0x0268
        C_AND            R5, R11   # 0x026a
        ST_LOCAL         R5, 16   # 0x026c
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x0270
        ST_PRED_LOCAL    1, 200   # 0x0274
        MOV_P            R5, 0, R0, R0, R0   # 0x0278
        ST_LOCAL         R5, 40   # 0x027c
        AND              R0, R5, R12, R0   # 0x0280
        MOVI48           R5, 1065353216   # 0x0284
        OR               R5, R0, R5, R0   # 0x028a
        RCP_F32          R11, R5, R0, R0   # 0x028e
        FNEG_F0          R8, R5, R0, R0   # 0x0292
        MOVI48           R0, 1065353216   # 0x0296
        FFMA_F0          R12, R8, R11, R0   # 0x029c
        FFMA_ACC_F0      R11, R11, R12   # 0x02a0
        FFMA_F0          R12, R8, R11, R0   # 0x02a2
        MOVI48           R0, 1266679808   # 0x02a6
        FFMA_F0          R14, R11, R12, R11   # 0x02ac
        C_SHRI           R4, 8   # 0x02b0
        CVT_F32_U32      R4, R4, R0, R0   # 0x02b2
        MOVI48           R11, 864026624   # 0x02b6
        C_FMUL           R4, R11   # 0x02bc
        LD_LOCAL         R11, 168   # 0x02be
        C_MUL_LO         R2, R11   # 0x02c2
        ST_LOCAL         R7, 160   # 0x02c4
        SUB              R2, R7, R2, R0   # 0x02c8
        CVT_F32_S32      R2, R2, R0, R0   # 0x02cc
        C_FADD           R4, R2   # 0x02d0
        FABS_F0          R2, R4, R0, R0   # 0x02d2
        C_FMUL           R2, R0   # 0x02d6
        MOVI48           R0, 2147483647   # 0x02d8
        AND              R12, R4, R0, R0   # 0x02de
        ST_LOCAL         R12, 28   # 0x02e2
        SETP_LT_U_NP     P0, R0, R12, R10   # 0x02e6
        ST_PRED_LOCAL    1, 204   # 0x02ea
        MOV_P            R12, 0, R2, R0, R0   # 0x02ee
        MOVI48           R0, 8388607   # 0x02f2
        AND              R2, R12, R0, R0   # 0x02f8
        MOVI48           R0, 1065353216   # 0x02fc
        OR               R0, R2, R0, R0   # 0x0302
        C_MOV            R2, R0   # 0x0306
        C_FMUL           R2, R14   # 0x0308
        FFMA_F0          R7, R8, R2, R0   # 0x030a
        C_MOV            R10, R0   # 0x030e
        ST_LOCAL         R10, 44   # 0x0310
        FFMA_F0          R14, R7, R14, R2   # 0x0314
        ADDI             R7, R1, -1   # 0x0318
        FSUB             R0, R1, R7, R0   # 0x031c
        MOVI48           R2, 1056964608   # 0x0320
        C_FMUL           R0, R2   # 0x0326
        FFMA_F0          R2, R6, R1, R13   # 0x0328
        FFMA_F0          R0, R3, R0, R2   # 0x032c
        ANDI             R3, R1, 1   # 0x0330
        SETP_NE_NPI      P2, R0, R3, 0   # 0x0334
        C_MOV            R3, R1   # 0x0338
        MOV_P            R3, 2, R7, R0, R0   # 0x033a
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x033e
        C_MOV            R11, R1   # 0x0342
        MOV_P            R11, 1, R3, R0, R0   # 0x0344
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0348
        MOV_P            R11, 1, R7, R0, R0   # 0x034c
        ADDI             R0, R14, -1   # 0x0350
        FSUB             R7, R14, R0, R0   # 0x0354
        MOVI48           R3, 1056964608   # 0x0358
        C_FMUL           R7, R3   # 0x035e
        FFMA_F0          R3, R8, R14, R10   # 0x0360
        FFMA_F0          R5, R5, R7, R3   # 0x0364
        ANDI             R7, R14, 1   # 0x0368
        SETP_NE_NPI      P1, R0, R7, 0   # 0x036c
        C_MOV            R7, R14   # 0x0370
        MOV_P            R7, 1, R0, R0, R0   # 0x0372
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x0376
        C_MOV            R10, R14   # 0x037a
        MOV_P            R10, 0, R7, R0, R0   # 0x037c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x0380
        MOV_P            R10, 0, R0, R0, R0   # 0x0384
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x0388
        C_MOV            R0, R1   # 0x038c
        MOV_P            R0, 0, R11, R0, R0   # 0x038e
        ADDI             R5, R1, 1   # 0x0392
        FSUB             R1, R5, R1, R0   # 0x0396
        C_MOV            R7, R0   # 0x039a
        MOV_P            R7, 2, R5, R0, R0   # 0x039c
        MOVI48           R11, 1056964608   # 0x03a0
        C_FMUL           R1, R11   # 0x03a6
        FFMA_F0          R1, R6, R1, R2   # 0x03a8
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x03ac
        C_MOV            R11, R0   # 0x03b0
        MOV_P            R11, 0, R7, R0, R0   # 0x03b2
        MOVI             R7, 0   # 0x03b6
        SETP_LT_F_NP     P0, R0, R7, R1   # 0x03ba
        MOV_P            R11, 0, R5, R0, R0   # 0x03be
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x03c2
        C_MOV            R1, R14   # 0x03c6
        MOV_P            R1, 0, R10, R0, R0   # 0x03c8
        ADDI             R5, R14, 1   # 0x03cc
        FSUB             R7, R5, R14, R0   # 0x03d0
        C_MOV            R10, R1   # 0x03d4
        MOV_P            R10, 1, R5, R0, R0   # 0x03d6
        MOVI48           R14, 1056964608   # 0x03da
        C_FMUL           R7, R14   # 0x03e0
        FFMA_F0          R7, R8, R7, R3   # 0x03e2
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x03e6
        C_MOV            R14, R1   # 0x03ea
        MOV_P            R14, 0, R10, R0, R0   # 0x03ec
        MOVI             R10, 0   # 0x03f0
        SETP_LT_F_NP     P0, R0, R10, R7   # 0x03f4
        MOV_P            R14, 0, R5, R0, R0   # 0x03f8
        SETP_LT_F_NP     P0, R0, R10, R2   # 0x03fc
        MOV_P            R0, 0, R11, R0, R0   # 0x0400
        SETP_LT_F_NP     P0, R0, R10, R3   # 0x0404
        MOVI             R11, 0   # 0x0408
        MOV_P            R1, 0, R14, R0, R0   # 0x040c
        MOVI48           R14, 1266679808   # 0x0410
        LD_LOCAL         R2, 36   # 0x0416
        SHRI             R2, R2, 23   # 0x041a
        MOVI             R3, 0   # 0x041e
        MOVI             R10, 24   # 0x0422
        LD_PRED_LOCAL    1, 196   # 0x0426
        MOV_P            R3, 0, R10, R0, R0   # 0x042a
        SUB              R2, R3, R2, R0   # 0x042e
        SHRI             R3, R9, 23   # 0x0432
        MOVI             R5, 0   # 0x0436
        LD_PRED_LOCAL    1, 208   # 0x043a
        MOV_P            R5, 0, R10, R0, R0   # 0x043e
        C_SUB            R3, R5   # 0x0442
        ADD              R2, R3, R2, R0   # 0x0444
        SHRI             R3, R0, 23   # 0x0448
        ADD              R2, R3, R2, R0   # 0x044c
        FFMA_F0          R3, R6, R0, R13   # 0x0450
        MOVI             R7, 1   # 0x0454
        SUB              R5, R7, R2, R0   # 0x0458
        SETP_LT_NP       P0, R0, R10, R5   # 0x045c
        ST_PRED_LOCAL    1, 196   # 0x0460
        MOV_P            R5, 0, R10, R0, R0   # 0x0464
        ADDI             R6, R5, -1   # 0x0468
        SHL              R6, R7, R6, R0   # 0x046c
        C_SHL            R7, R5   # 0x0470
        ADDI             R7, R7, -1   # 0x0472
        MOVI48           R13, 8388607   # 0x0476
        C_AND            R0, R13   # 0x047c
        MOVI48           R9, 8388608   # 0x047e
        OR               R9, R0, R9, R0   # 0x0484
        AND              R7, R9, R7, R0   # 0x0488
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x048c
        ST_PRED_LOCAL    1, 208   # 0x0490
        SETP_EQ_NP       P2, R0, R7, R6   # 0x0494
        SHR              R6, R9, R5, R0   # 0x0498
        ANDI             R5, R6, 1   # 0x049c
        SETP_NE_NPI      P0, R0, R5, 0   # 0x04a0
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x04a4
        PAND             P0, 1, 0   # 0x04a8
        SETP_LT_F_NP     P1, R0, R11, R3   # 0x04aa
        POR              P0, 1, 0   # 0x04ae
        PAND             P0, 2, 0   # 0x04b0
        ADDI             R2, R2, -127   # 0x04b2
        SHLI             R3, R2, 23   # 0x04b6
        OR               R0, R3, R0, R0   # 0x04ba
        LD_PRED_LOCAL    2, 204   # 0x04be
        POR              P0, 1, 0   # 0x04c2
        ADDI_P           R6, 0, R6, 1   # 0x04c4
        LD_PRED_LOCAL    1, 196   # 0x04c8
        MOV_P            R6, 0, R11, R0, R0   # 0x04cc
        MOVI48           R3, 1065353216   # 0x04d0
        C_ADD            R0, R3   # 0x04d6
        MOVI48           R3, 4294967169   # 0x04d8
        SETP_LT_NP       P0, R0, R3, R2   # 0x04de
        MOV_P            R6, 0, R0, R0, R0   # 0x04e2
        LD_LOCAL         R0, 40   # 0x04e6
        SHRI             R0, R0, 23   # 0x04ea
        MOVI             R3, 0   # 0x04ee
        MOVI             R9, 24   # 0x04f2
        LD_PRED_LOCAL    1, 200   # 0x04f6
        MOV_P            R3, 0, R9, R0, R0   # 0x04fa
        SUB              R0, R3, R0, R0   # 0x04fe
        SHRI             R3, R12, 23   # 0x0502
        MOVI             R5, 0   # 0x0506
        LD_PRED_LOCAL    1, 204   # 0x050a
        MOV_P            R5, 0, R9, R0, R0   # 0x050e
        C_SUB            R3, R5   # 0x0512
        ADD              R0, R3, R0, R0   # 0x0514
        SHRI             R3, R1, 23   # 0x0518
        C_ADD            R3, R0   # 0x051c
        LD_LOCAL         R0, 44   # 0x051e
        FFMA_F0          R5, R8, R1, R0   # 0x0522
        MOVI             R8, 1   # 0x0526
        SUB              R0, R8, R3, R0   # 0x052a
        SETP_LT_NP       P0, R0, R9, R0   # 0x052e
        ST_PRED_LOCAL    1, 196   # 0x0532
        MOV_P            R0, 0, R9, R0, R0   # 0x0536
        ADDI             R7, R0, -1   # 0x053a
        SHL              R7, R8, R7, R0   # 0x053e
        C_SHL            R8, R0   # 0x0542
        ADDI             R8, R8, -1   # 0x0544
        C_AND            R1, R13   # 0x0548
        MOVI48           R9, 8388608   # 0x054a
        OR               R9, R1, R9, R0   # 0x0550
        AND              R8, R9, R8, R0   # 0x0554
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x0558
        ST_PRED_LOCAL    1, 200   # 0x055c
        MOVI48           R10, 8388608   # 0x0560
        SETP_EQ_NP       P2, R0, R8, R7   # 0x0566
        SHR              R0, R9, R0, R0   # 0x056a
        ANDI             R7, R0, 1   # 0x056e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x0572
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0576
        PAND             P0, 1, 0   # 0x057a
        SETP_LT_F_NP     P1, R0, R11, R5   # 0x057c
        POR              P0, 1, 0   # 0x0580
        PAND             P0, 2, 0   # 0x0582
        ADDI             R3, R3, -127   # 0x0584
        SHLI             R5, R3, 23   # 0x0588
        OR               R1, R5, R1, R0   # 0x058c
        LD_PRED_LOCAL    2, 196   # 0x0590
        POR              P0, 1, 0   # 0x0594
        ADDI_P           R0, 0, R0, 1   # 0x0596
        LD_PRED_LOCAL    1, 196   # 0x059a
        MOV_P            R0, 0, R11, R0, R0   # 0x059e
        MOVI48           R5, 1065353216   # 0x05a2
        C_ADD            R1, R5   # 0x05a8
        MOVI48           R5, 4294967169   # 0x05aa
        SETP_LT_NP       P0, R0, R5, R3   # 0x05b0
        MOV_P            R0, 0, R1, R0, R0   # 0x05b4
        LD_LOCAL         R1, 148   # 0x05b8
        LD_LOCAL         R5, 24   # 0x05bc
        XOR              R1, R5, R1, R0   # 0x05c0
        MOVI             R5, 127   # 0x05c4
        SETP_LT_NP       P0, R0, R5, R2   # 0x05c8
        MOVI             R8, 127   # 0x05cc
        MOVI48           R12, 2139095040   # 0x05d0
        MOV_P            R6, 0, R12, R0, R0   # 0x05d6
        LD_LOCAL         R5, 12   # 0x05da
        SETP_EQ_NP       P0, R0, R5, R12   # 0x05de
        MOV_P            R6, 0, R11, R0, R0   # 0x05e2
        LD_LOCAL         R7, 20   # 0x05e6
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x05ea
        MOV_P            R6, 1, R11, R0, R0   # 0x05ee
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x05f2
        MOV_P            R6, 1, R12, R0, R0   # 0x05f6
        MOVI48           R2, 2147483648   # 0x05fa
        C_AND            R1, R2   # 0x0600
        MOVI48           R9, 2147483648   # 0x0602
        SETP_EQ_NP       P1, R0, R7, R12   # 0x0608
        MOV_P            R6, 1, R12, R0, R0   # 0x060c
        OR               R1, R6, R1, R0   # 0x0610
        C_MOV            R2, R1   # 0x0614
        MOVI48           R6, 2147483647   # 0x0616
        MOV_P            R2, 0, R6, R0, R0   # 0x061c
        MOV_P            R1, 1, R2, R0, R0   # 0x0620
        LD_LOCAL         R2, 152   # 0x0624
        XOR              R2, R4, R2, R0   # 0x0628
        SETP_LT_NP       P0, R0, R8, R3   # 0x062c
        MOV_P            R0, 0, R12, R0, R0   # 0x0630
        LD_LOCAL         R4, 16   # 0x0634
        SETP_EQ_NP       P0, R0, R4, R12   # 0x0638
        MOV_P            R0, 0, R11, R0, R0   # 0x063c
        LD_LOCAL         R6, 28   # 0x0640
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x0644
        MOV_P            R0, 1, R11, R0, R0   # 0x0648
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x064c
        MOV_P            R0, 1, R12, R0, R0   # 0x0650
        C_AND            R2, R9   # 0x0654
        SETP_EQ_NP       P1, R0, R6, R12   # 0x0656
        MOV_P            R0, 1, R12, R0, R0   # 0x065a
        OR               R11, R0, R2, R0   # 0x065e
        C_MOV            R0, R11   # 0x0662
        MOVI48           R2, 2147483647   # 0x0664
        MOV_P            R0, 0, R2, R0, R0   # 0x066a
        MOV_P            R11, 1, R0, R0, R0   # 0x066e
        OR               R0, R7, R5, R0   # 0x0672
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0676
        MOV_P            R1, 0, R2, R0, R0   # 0x067a
        SETP_LT_U_NP     P0, R0, R12, R5   # 0x067e
        MOV_P            R1, 0, R2, R0, R0   # 0x0682
        OR               R0, R6, R4, R0   # 0x0686
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x068a
        MOV_P            R11, 0, R2, R0, R0   # 0x068e
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x0692
        MOV_P            R1, 0, R2, R0, R0   # 0x0696
        SETP_LT_U_NP     P0, R0, R12, R4   # 0x069a
        MOV_P            R11, 0, R2, R0, R0   # 0x069e
        SETP_LT_U_NP     P0, R0, R12, R6   # 0x06a2
        MOV_P            R11, 0, R2, R0, R0   # 0x06a6
        C_FADD           R11, R11   # 0x06aa
        MOVI48           R0, 3212836864   # 0x06ac
        C_FADD           R11, R0   # 0x06b2
        C_FADD           R1, R1   # 0x06b4
        MOVI48           R0, 1065353216   # 0x06b6
        FSUB             R1, R0, R1, R0   # 0x06bc
        MOVI48           R0, 1056964608   # 0x06c0
        C_FMUL           R1, R0   # 0x06c6
        ST_LOCAL         R1, 28   # 0x06c8
        C_FMUL           R11, R0   # 0x06cc
        MOVI48           R13, 1056964608   # 0x06ce
        C_MOV            R0, R11   # 0x06d4
        C_FMUL           R0, R0   # 0x06d6
        FFMA_F0          R1, R1, R1, R0   # 0x06d8
        MOVI48           R0, 1065353216   # 0x06dc
        C_FADD           R1, R0   # 0x06e2
        C_MOV            R0, R1   # 0x06e4
        C_FMUL           R0, R14   # 0x06e6
        SETP_LT_U_NP     P0, R0, R1, R10   # 0x06e8
        C_MOV            R2, R1   # 0x06ec
        MOV_P            R2, 0, R0, R0, R0   # 0x06ee
        MOVI             R0, 0   # 0x06f2
        MOVI             R3, 24   # 0x06f6
        MOV_P            R0, 0, R3, R0, R0   # 0x06fa
        SHRI             R3, R2, 23   # 0x06fe
        SUB              R0, R3, R0, R0   # 0x0702
        MOVI48           R7, 8388607   # 0x0706
        C_AND            R2, R7   # 0x070c
        ADDI             R0, R0, -127   # 0x070e
        ANDI             R3, R0, 1   # 0x0712
        SHLI             R3, R3, 23   # 0x0716
        OR               R2, R3, R2, R0   # 0x071a
        MOVI48           R3, 1065353216   # 0x071e
        C_ADD            R2, R3   # 0x0724
        RSQRT_F32        R3, R2, R0, R0   # 0x0726
        C_MOV            R4, R2   # 0x072a
        C_FMUL           R4, R3   # 0x072c
        C_FMUL           R3, R13   # 0x072e
        FNEG_F0          R5, R4, R0, R0   # 0x0730
        FFMA_F0          R5, R5, R3, R13   # 0x0734
        FFMA_ACC_F0      R4, R4, R5   # 0x0738
        FNEG_F0          R6, R4, R0, R0   # 0x073a
        FFMA_ACC_F0      R2, R6, R4   # 0x073e
        FFMA_ACC_F0      R3, R3, R5   # 0x0740
        FFMA_F0          R2, R2, R3, R4   # 0x0742
        ANDI             R0, R0, 1022   # 0x0746
        SHLI             R0, R0, 22   # 0x074a
        ADD              R0, R2, R0, R0   # 0x074e
        SETP_EQ_NP       P0, R0, R1, R12   # 0x0752
        MOV_P            R0, 0, R1, R0, R0   # 0x0756
        MOVI48           R4, 2147483647   # 0x075a
        AND              R2, R1, R4, R0   # 0x0760
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x0764
        MOV_P            R0, 0, R1, R0, R0   # 0x0768
        SETP_LT_NPI      P0, R0, R1, 0   # 0x076c
        C_MOV            R1, R0   # 0x0770
        MOV_P            R1, 0, R4, R0, R0   # 0x0772
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0776
        MOV_P            R0, 0, R1, R0, R0   # 0x077a
        SETP_LT_U_NP     P0, R0, R12, R2   # 0x077e
        MOV_P            R0, 0, R4, R0, R0   # 0x0782
        AND              R1, R0, R4, R0   # 0x0786
        C_MOV            R2, R1   # 0x078a
        C_FMUL           R2, R14   # 0x078c
        SETP_LT_U_NP     P1, R0, R1, R10   # 0x078e
        C_MOV            R3, R1   # 0x0792
        MOV_P            R3, 1, R2, R0, R0   # 0x0794
        AND              R2, R3, R7, R0   # 0x0798
        MOVI48           R4, 1065353216   # 0x079c
        OR               R4, R2, R4, R0   # 0x07a2
        RCP_F32          R5, R4, R0, R0   # 0x07a6
        FNEG_F0          R2, R4, R0, R0   # 0x07aa
        MOVI48           R6, 1065353216   # 0x07ae
        FFMA_ACC_F0      R6, R2, R5   # 0x07b4
        FFMA_ACC_F0      R5, R5, R6   # 0x07b6
        MOVI48           R6, 1065353216   # 0x07b8
        FFMA_ACC_F0      R6, R2, R5   # 0x07be
        FFMA_ACC_F0      R5, R5, R6   # 0x07c0
        MOVI48           R6, 1065353216   # 0x07c2
        FFMA_ACC_F0      R6, R2, R5   # 0x07c8
        FFMA_ACC_F0      R5, R6, R5   # 0x07ca
        ADDI             R6, R5, -1   # 0x07cc
        FSUB             R7, R5, R6, R0   # 0x07d0
        C_FMUL           R7, R13   # 0x07d4
        MOVI48           R8, 1065353216   # 0x07d6
        FFMA_ACC_F0      R8, R2, R5   # 0x07dc
        FFMA_F0          R4, R4, R7, R8   # 0x07de
        ANDI             R7, R5, 1   # 0x07e2
        SETP_NE_NPI      P0, R0, R7, 0   # 0x07e6
        C_MOV            R7, R5   # 0x07ea
        MOV_P            R7, 0, R6, R0, R0   # 0x07ec
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x07f0
        C_MOV            R9, R5   # 0x07f4
        MOV_P            R9, 2, R7, R0, R0   # 0x07f6
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x07fa
        MOV_P            R9, 2, R6, R0, R0   # 0x07fe
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x0802
        C_MOV            R4, R5   # 0x0806
        MOV_P            R4, 2, R9, R0, R0   # 0x0808
        ADDI             R6, R5, 1   # 0x080c
        FSUB             R5, R6, R5, R0   # 0x0810
        C_FMUL           R5, R13   # 0x0814
        C_MOV            R7, R4   # 0x0816
        MOV_P            R7, 0, R6, R0, R0   # 0x0818
        FFMA_F0          R5, R2, R5, R8   # 0x081c
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x0820
        C_MOV            R9, R4   # 0x0824
        MOV_P            R9, 0, R7, R0, R0   # 0x0826
        MOVI             R7, 0   # 0x082a
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x082e
        MOV_P            R9, 0, R6, R0, R0   # 0x0832
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x0836
        MOVI             R13, 0   # 0x083a
        MOV_P            R4, 0, R9, R0, R0   # 0x083e
        SHRI             R3, R3, 23   # 0x0842
        MOVI             R5, 0   # 0x0846
        MOVI             R6, 24   # 0x084a
        MOV_P            R5, 1, R6, R0, R0   # 0x084e
        SUB              R3, R5, R3, R0   # 0x0852
        SHRI             R5, R4, 23   # 0x0856
        C_ADD            R5, R3   # 0x085a
        MOVI48           R3, 4294967170   # 0x085c
        C_SUB            R3, R5   # 0x0862
        SETP_LT_NP       P0, R0, R6, R3   # 0x0864
        ST_PRED_LOCAL    1, 196   # 0x0868
        MOVI             R6, 24   # 0x086c
        MOV_P            R3, 0, R6, R0, R0   # 0x0870
        ADDI             R6, R3, -1   # 0x0874
        MOVI             R7, 1   # 0x0878
        SHL              R6, R7, R6, R0   # 0x087c
        C_SHL            R7, R3   # 0x0880
        MOVI48           R8, 8388607   # 0x0882
        AND              R8, R4, R8, R0   # 0x0888
        OR               R9, R8, R10, R0   # 0x088c
        SHR              R3, R9, R3, R0   # 0x0890
        ADDI             R7, R7, -1   # 0x0894
        AND              R7, R9, R7, R0   # 0x0898
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x089c
        ST_PRED_LOCAL    1, 200   # 0x08a0
        SETP_EQ_NP       P2, R0, R7, R6   # 0x08a4
        SHLI             R6, R5, 23   # 0x08a8
        C_OR             R6, R8   # 0x08ac
        MOVI48           R7, 1065353216   # 0x08ae
        FFMA_F0          R2, R2, R4, R7   # 0x08b4
        ANDI             R4, R3, 1   # 0x08b8
        SETP_NE_NPI      P0, R0, R4, 0   # 0x08bc
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x08c0
        PAND             P0, 1, 0   # 0x08c4
        SETP_LT_F_NP     P1, R0, R13, R2   # 0x08c6
        POR              P0, 1, 0   # 0x08ca
        PAND             P0, 2, 0   # 0x08cc
        MOVI48           R2, 1065353216   # 0x08ce
        ADD              R2, R6, R2, R0   # 0x08d4
        LD_PRED_LOCAL    2, 196   # 0x08d8
        POR              P0, 1, 0   # 0x08dc
        ADDI_P           R3, 0, R3, 1   # 0x08de
        LD_PRED_LOCAL    1, 196   # 0x08e2
        MOV_P            R3, 0, R13, R0, R0   # 0x08e6
        MOVI48           R4, 4294967169   # 0x08ea
        SETP_LT_NP       P0, R0, R4, R5   # 0x08f0
        MOV_P            R3, 0, R2, R0, R0   # 0x08f4
        MOVI             R2, 127   # 0x08f8
        SETP_LT_NP       P0, R0, R2, R5   # 0x08fc
        MOVI48           R5, 1065353216   # 0x0900
        MOV_P            R3, 0, R12, R0, R0   # 0x0906
        SETP_EQ_NP       P0, R0, R1, R12   # 0x090a
        MOV_P            R3, 0, R13, R0, R0   # 0x090e
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x0912
        MOV_P            R3, 0, R12, R0, R0   # 0x0916
        SETP_LT_U_NP     P0, R0, R12, R1   # 0x091a
        MOVI48           R1, 2147483648   # 0x091e
        C_AND            R0, R1   # 0x0924
        OR               R0, R3, R0, R0   # 0x0926
        LD_LOCAL         R3, 28   # 0x092a
        MOVI48           R1, 2147483647   # 0x092e
        MOV_P            R0, 0, R1, R0, R0   # 0x0934
        MOVI48           R1, 1080452710   # 0x0938
        ST_LOCAL         R1, 12   # 0x093e
        C_FMUL           R3, R0   # 0x0942
        C_FMUL           R11, R0   # 0x0944
        ST_LOCAL         R11, 36   # 0x0946
        FNEG_F0          R0, R0, R0, R0   # 0x094a
        ST_LOCAL         R0, 24   # 0x094e
        MOVI             R0, 0   # 0x0952
        ST_LOCAL         R0, 92   # 0x0956
        ST_LOCAL         R0, 96   # 0x095a
        ST_LOCAL         R0, 100   # 0x095e
        ST_LOCAL         R0, 16   # 0x0962
        ST_LOCAL         R0, 20   # 0x0966
        MOVI48           R0, 1065353216   # 0x096a
        ST_LOCAL         R0, 128   # 0x0970
        ST_LOCAL         R0, 132   # 0x0974
        ST_LOCAL         R0, 136   # 0x0978
        MOVI             R0, 0   # 0x097c
        ST_LOCAL         R0, 88   # 0x0980
L0984:  ST_LOCAL         R3, 28   # 0x0984
        FABS_F0          R1, R3, R0, R0   # 0x0988
        C_FMUL           R1, R14   # 0x098c
        MOVI48           R10, 2147483647   # 0x098e
        AND              R4, R3, R10, R0   # 0x0994
        ST_LOCAL         R4, 64   # 0x0998
        MOVI48           R2, 8388608   # 0x099c
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x09a2
        ST_PRED_LOCAL    1, 200   # 0x09a6
        ST_LOCAL         R1, 108   # 0x09aa
        MOV_P            R4, 0, R1, R0, R0   # 0x09ae
        ST_LOCAL         R4, 44   # 0x09b2
        MOVI48           R0, 8388607   # 0x09b6
        AND              R0, R4, R0, R0   # 0x09bc
        MOVI48           R9, 8388607   # 0x09c0
        C_OR             R0, R5   # 0x09c6
        RCP_F32          R1, R0, R0, R0   # 0x09c8
        FNEG_F0          R3, R0, R0, R0   # 0x09cc
        FFMA_F0          R4, R3, R1, R5   # 0x09d0
        FFMA_ACC_F0      R1, R1, R4   # 0x09d4
        FFMA_F0          R4, R3, R1, R5   # 0x09d6
        FFMA_ACC_F0      R1, R1, R4   # 0x09da
        FFMA_F0          R4, R3, R1, R5   # 0x09dc
        FFMA_ACC_F0      R1, R4, R1   # 0x09e0
        ADDI             R4, R1, -1   # 0x09e2
        FSUB             R6, R1, R4, R0   # 0x09e6
        MOVI48           R13, 1056964608   # 0x09ea
        C_FMUL           R6, R13   # 0x09f0
        FFMA_F0          R11, R3, R1, R5   # 0x09f2
        ST_LOCAL         R3, 48   # 0x09f6
        FFMA_F0          R0, R0, R6, R11   # 0x09fa
        ANDI             R6, R1, 1   # 0x09fe
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0a02
        C_MOV            R6, R1   # 0x0a06
        MOV_P            R6, 0, R4, R0, R0   # 0x0a08
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x0a0c
        C_MOV            R8, R1   # 0x0a10
        MOV_P            R8, 1, R6, R0, R0   # 0x0a12
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x0a16
        MOV_P            R8, 1, R4, R0, R0   # 0x0a1a
        SETP_LT_F_NPI    P1, R0, R11, 0   # 0x0a1e
        C_MOV            R7, R1   # 0x0a22
        MOV_P            R7, 1, R8, R0, R0   # 0x0a24
        ADDI             R0, R1, 1   # 0x0a28
        FSUB             R1, R0, R1, R0   # 0x0a2c
        C_MOV            R6, R7   # 0x0a30
        MOV_P            R6, 0, R0, R0, R0   # 0x0a32
        C_FMUL           R1, R13   # 0x0a36
        FFMA_F0          R1, R3, R1, R11   # 0x0a38
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x0a3c
        MOVI48           R3, 1065353216   # 0x0a40
        C_MOV            R5, R7   # 0x0a46
        MOV_P            R5, 0, R6, R0, R0   # 0x0a48
        MOVI             R4, 0   # 0x0a4c
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x0a50
        MOV_P            R5, 0, R0, R0, R0   # 0x0a54
        LD_LOCAL         R0, 36   # 0x0a58
        ST_LOCAL         R0, 36   # 0x0a5c
        FABS_F0          R1, R0, R0, R0   # 0x0a60
        C_FMUL           R1, R14   # 0x0a64
        AND              R4, R0, R10, R0   # 0x0a66
        ST_LOCAL         R4, 68   # 0x0a6a
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x0a6e
        ST_PRED_LOCAL    1, 196   # 0x0a72
        ST_LOCAL         R1, 112   # 0x0a76
        MOV_P            R4, 0, R1, R0, R0   # 0x0a7a
        ST_LOCAL         R4, 40   # 0x0a7e
        AND              R0, R4, R9, R0   # 0x0a82
        MOVI48           R2, 1266679808   # 0x0a86
        MOVI48           R14, 8388608   # 0x0a8c
        C_OR             R0, R3   # 0x0a92
        RCP_F32          R1, R0, R0, R0   # 0x0a94
        FNEG_F0          R4, R0, R0, R0   # 0x0a98
        FFMA_F0          R6, R4, R1, R3   # 0x0a9c
        FFMA_ACC_F0      R1, R1, R6   # 0x0aa0
        FFMA_F0          R6, R4, R1, R3   # 0x0aa2
        FFMA_ACC_F0      R1, R1, R6   # 0x0aa6
        FFMA_F0          R6, R4, R1, R3   # 0x0aa8
        FFMA_F0          R6, R6, R1, R1   # 0x0aac
        ADDI             R1, R6, -1   # 0x0ab0
        FSUB             R8, R6, R1, R0   # 0x0ab4
        C_FMUL           R8, R13   # 0x0ab8
        FFMA_F0          R12, R4, R6, R3   # 0x0aba
        C_MOV            R3, R4   # 0x0abe
        ST_LOCAL         R3, 52   # 0x0ac0
        FFMA_F0          R8, R0, R8, R12   # 0x0ac4
        ANDI             R0, R6, 1   # 0x0ac8
        SETP_NE_NPI      P2, R0, R0, 0   # 0x0acc
        C_MOV            R9, R6   # 0x0ad0
        MOV_P            R9, 2, R1, R0, R0   # 0x0ad2
        SETP_EQ_F_NPI    P0, R0, R8, 0   # 0x0ad6
        C_MOV            R4, R6   # 0x0ada
        MOV_P            R4, 0, R9, R0, R0   # 0x0adc
        SETP_LT_F_NPI    P0, R0, R8, 0   # 0x0ae0
        MOV_P            R4, 0, R1, R0, R0   # 0x0ae4
        LD_LOCAL         R1, 24   # 0x0ae8
        ST_LOCAL         R1, 24   # 0x0aec
        FABS_F0          R0, R1, R0, R0   # 0x0af0
        C_FMUL           R0, R2   # 0x0af4
        AND              R2, R1, R10, R0   # 0x0af6
        ST_LOCAL         R2, 56   # 0x0afa
        SETP_LT_U_NP     P0, R0, R2, R14   # 0x0afe
        ST_PRED_LOCAL    1, 204   # 0x0b02
        ST_LOCAL         R0, 104   # 0x0b06
        MOV_P            R2, 0, R0, R0, R0   # 0x0b0a
        ST_LOCAL         R2, 116   # 0x0b0e
        MOVI48           R0, 8388607   # 0x0b12
        AND              R1, R2, R0, R0   # 0x0b18
        MOVI48           R0, 1065353216   # 0x0b1c
        OR               R10, R1, R0, R0   # 0x0b22
        RCP_F32          R1, R10, R0, R0   # 0x0b26
        FNEG_F0          R9, R10, R0, R0   # 0x0b2a
        FFMA_F0          R8, R9, R1, R0   # 0x0b2e
        FFMA_ACC_F0      R1, R1, R8   # 0x0b32
        FFMA_F0          R8, R9, R1, R0   # 0x0b34
        FFMA_ACC_F0      R1, R1, R8   # 0x0b38
        FFMA_F0          R8, R9, R1, R0   # 0x0b3a
        MOVI48           R14, 1065353216   # 0x0b3e
        FFMA_F0          R8, R8, R1, R1   # 0x0b44
        ADDI             R0, R8, -1   # 0x0b48
        FSUB             R2, R8, R0, R0   # 0x0b4c
        C_FMUL           R2, R13   # 0x0b50
        FFMA_F0          R1, R9, R8, R14   # 0x0b52
        FFMA_F0          R2, R10, R2, R1   # 0x0b56
        ANDI             R10, R8, 1   # 0x0b5a
        SETP_NE_NPI      P1, R0, R10, 0   # 0x0b5e
        C_MOV            R10, R8   # 0x0b62
        MOV_P            R10, 1, R0, R0, R0   # 0x0b64
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x0b68
        C_MOV            R14, R8   # 0x0b6c
        MOV_P            R14, 0, R10, R0, R0   # 0x0b6e
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x0b72
        MOV_P            R14, 0, R0, R0, R0   # 0x0b76
        MOVI             R10, 0   # 0x0b7a
        SETP_LT_F_NP     P0, R0, R10, R11   # 0x0b7e
        MOV_P            R7, 0, R5, R0, R0   # 0x0b82
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x0b86
        C_MOV            R11, R6   # 0x0b8a
        MOV_P            R11, 0, R4, R0, R0   # 0x0b8c
        ADDI             R0, R6, 1   # 0x0b90
        FSUB             R2, R0, R6, R0   # 0x0b94
        C_MOV            R4, R11   # 0x0b98
        MOV_P            R4, 2, R0, R0, R0   # 0x0b9a
        C_FMUL           R2, R13   # 0x0b9e
        FFMA_F0          R2, R3, R2, R12   # 0x0ba0
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x0ba4
        C_MOV            R5, R11   # 0x0ba8
        MOV_P            R5, 0, R4, R0, R0   # 0x0baa
        SETP_LT_F_NP     P0, R0, R10, R2   # 0x0bae
        MOV_P            R5, 0, R0, R0, R0   # 0x0bb2
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x0bb6
        C_MOV            R0, R8   # 0x0bba
        MOV_P            R0, 0, R14, R0, R0   # 0x0bbc
        ADDI             R2, R8, 1   # 0x0bc0
        FSUB             R4, R2, R8, R0   # 0x0bc4
        C_FMUL           R4, R13   # 0x0bc8
        C_MOV            R6, R0   # 0x0bca
        MOV_P            R6, 1, R2, R0, R0   # 0x0bcc
        FFMA_F0          R4, R9, R4, R1   # 0x0bd0
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x0bd4
        C_MOV            R8, R0   # 0x0bd8
        MOV_P            R8, 0, R6, R0, R0   # 0x0bda
        MOVI             R6, 0   # 0x0bde
        SETP_LT_F_NP     P0, R0, R6, R4   # 0x0be2
        MOV_P            R8, 0, R2, R0, R0   # 0x0be6
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x0bea
        MOV_P            R0, 0, R8, R0, R0   # 0x0bee
        SETP_LT_F_NP     P0, R0, R6, R12   # 0x0bf2
        MOVI             R14, 0   # 0x0bf6
        MOV_P            R11, 0, R5, R0, R0   # 0x0bfa
        LD_LOCAL         R1, 44   # 0x0bfe
        SHRI             R1, R1, 23   # 0x0c02
        MOVI             R12, 0   # 0x0c06
        MOVI             R2, 0   # 0x0c0a
        MOVI             R13, 24   # 0x0c0e
        LD_PRED_LOCAL    1, 200   # 0x0c12
        MOV_P            R2, 0, R13, R0, R0   # 0x0c16
        SUB              R1, R2, R1, R0   # 0x0c1a
        SHRI             R2, R7, 23   # 0x0c1e
        ADD              R1, R2, R1, R0   # 0x0c22
        MOVI48           R2, 4294967170   # 0x0c26
        C_SUB            R2, R1   # 0x0c2c
        SETP_LT_NP       P0, R0, R13, R2   # 0x0c2e
        ST_PRED_LOCAL    1, 200   # 0x0c32
        MOV_P            R2, 0, R13, R0, R0   # 0x0c36
        MOVI             R10, 1   # 0x0c3a
        SHL              R4, R10, R2, R0   # 0x0c3e
        ADDI             R4, R4, -1   # 0x0c42
        LD_LOCAL         R3, 48   # 0x0c46
        MOVI48           R5, 1065353216   # 0x0c4a
        FFMA_ACC_F0      R5, R3, R7   # 0x0c50
        MOVI48           R3, 8388607   # 0x0c52
        AND              R6, R7, R3, R0   # 0x0c58
        MOVI48           R3, 8388608   # 0x0c5c
        OR               R7, R6, R3, R0   # 0x0c62
        AND              R8, R7, R4, R0   # 0x0c66
        SHR              R4, R7, R2, R0   # 0x0c6a
        ADDI             R2, R2, -1   # 0x0c6e
        SHL              R2, R10, R2, R0   # 0x0c72
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x0c76
        ST_PRED_LOCAL    1, 208   # 0x0c7a
        SETP_EQ_NP       P2, R0, R8, R2   # 0x0c7e
        SHLI             R2, R1, 23   # 0x0c82
        C_OR             R2, R6   # 0x0c86
        ANDI             R6, R4, 1   # 0x0c88
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0c8c
        SETP_EQ_F_NPI    P1, R0, R5, 0   # 0x0c90
        PAND             P0, 1, 0   # 0x0c94
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x0c96
        POR              P0, 1, 0   # 0x0c9a
        PAND             P0, 2, 0   # 0x0c9c
        LD_PRED_LOCAL    2, 204   # 0x0c9e
        POR              P0, 1, 0   # 0x0ca2
        ADDI_P           R4, 0, R4, 1   # 0x0ca4
        LD_PRED_LOCAL    1, 200   # 0x0ca8
        MOV_P            R4, 0, R12, R0, R0   # 0x0cac
        MOVI48           R6, 1065353216   # 0x0cb0
        C_ADD            R2, R6   # 0x0cb6
        MOVI48           R5, 4294967169   # 0x0cb8
        SETP_LT_NP       P0, R0, R5, R1   # 0x0cbe
        MOV_P            R4, 0, R2, R0, R0   # 0x0cc2
        LD_LOCAL         R2, 116   # 0x0cc6
        SHRI             R2, R2, 23   # 0x0cca
        MOVI             R5, 0   # 0x0cce
        LD_PRED_LOCAL    1, 204   # 0x0cd2
        MOV_P            R5, 0, R13, R0, R0   # 0x0cd6
        SUB              R2, R5, R2, R0   # 0x0cda
        SHRI             R5, R0, 23   # 0x0cde
        ADD              R14, R5, R2, R0   # 0x0ce2
        MOVI48           R2, 4294967170   # 0x0ce6
        C_SUB            R2, R14   # 0x0cec
        SETP_LT_NP       P0, R0, R13, R2   # 0x0cee
        ST_PRED_LOCAL    1, 200   # 0x0cf2
        MOV_P            R2, 0, R13, R0, R0   # 0x0cf6
        SHL              R5, R10, R2, R0   # 0x0cfa
        ADDI             R5, R5, -1   # 0x0cfe
        FFMA_ACC_F0      R6, R9, R0   # 0x0d02
        MOVI48           R9, 8388607   # 0x0d04
        C_AND            R0, R9   # 0x0d0a
        OR               R7, R0, R3, R0   # 0x0d0c
        AND              R5, R7, R5, R0   # 0x0d10
        C_SHR            R7, R2   # 0x0d14
        ADDI             R2, R2, -1   # 0x0d16
        SHL              R2, R10, R2, R0   # 0x0d1a
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0d1e
        ST_PRED_LOCAL    1, 204   # 0x0d22
        SETP_EQ_NP       P2, R0, R5, R2   # 0x0d26
        SHLI             R2, R14, 23   # 0x0d2a
        OR               R0, R2, R0, R0   # 0x0d2e
        ANDI             R2, R7, 1   # 0x0d32
        SETP_NE_NPI      P0, R0, R2, 0   # 0x0d36
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x0d3a
        PAND             P0, 1, 0   # 0x0d3e
        MOVI             R2, 0   # 0x0d40
        SETP_LT_F_NP     P1, R0, R2, R6   # 0x0d44
        POR              P0, 1, 0   # 0x0d48
        PAND             P0, 2, 0   # 0x0d4a
        LD_PRED_LOCAL    2, 200   # 0x0d4c
        POR              P0, 1, 0   # 0x0d50
        ADDI_P           R7, 0, R7, 1   # 0x0d52
        LD_PRED_LOCAL    1, 200   # 0x0d56
        MOV_P            R7, 0, R12, R0, R0   # 0x0d5a
        MOVI48           R6, 1065353216   # 0x0d5e
        C_ADD            R0, R6   # 0x0d64
        MOVI48           R2, 4294967169   # 0x0d66
        SETP_LT_NP       P0, R0, R2, R14   # 0x0d6c
        MOV_P            R7, 0, R0, R0, R0   # 0x0d70
        LD_LOCAL         R0, 40   # 0x0d74
        SHRI             R0, R0, 23   # 0x0d78
        MOVI             R2, 0   # 0x0d7c
        LD_PRED_LOCAL    1, 196   # 0x0d80
        MOV_P            R2, 0, R13, R0, R0   # 0x0d84
        SUB              R0, R2, R0, R0   # 0x0d88
        SHRI             R2, R11, 23   # 0x0d8c
        ADD              R5, R2, R0, R0   # 0x0d90
        MOVI48           R0, 4294967170   # 0x0d94
        C_SUB            R0, R5   # 0x0d9a
        SETP_LT_NP       P0, R0, R13, R0   # 0x0d9c
        ST_PRED_LOCAL    1, 196   # 0x0da0
        MOV_P            R0, 0, R13, R0, R0   # 0x0da4
        LD_LOCAL         R2, 52   # 0x0da8
        FFMA_F0          R2, R2, R11, R6   # 0x0dac
        MOVI48           R3, 1065353216   # 0x0db0
        AND              R6, R11, R9, R0   # 0x0db6
        ADDI             R8, R0, -1   # 0x0dba
        SHL              R8, R10, R8, R0   # 0x0dbe
        SHL              R9, R10, R0, R0   # 0x0dc2
        MOVI48           R10, 8388608   # 0x0dc6
        OR               R10, R6, R10, R0   # 0x0dcc
        SHR              R0, R10, R0, R0   # 0x0dd0
        ADDI             R9, R9, -1   # 0x0dd4
        AND              R9, R10, R9, R0   # 0x0dd8
        SETP_LT_U_NP     P0, R0, R8, R9   # 0x0ddc
        ST_PRED_LOCAL    1, 200   # 0x0de0
        SETP_EQ_NP       P0, R0, R9, R8   # 0x0de4
        ST_PRED_LOCAL    1, 204   # 0x0de8
        SHLI             R8, R5, 23   # 0x0dec
        OR               R6, R8, R6, R0   # 0x0df0
        ANDI             R8, R0, 1   # 0x0df4
        SETP_NE_NPI      P0, R0, R8, 0   # 0x0df8
        MOVI             R8, 0   # 0x0dfc
        SETP_LT_F_NP     P1, R0, R8, R2   # 0x0e00
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x0e04
        PAND             P0, 2, 0   # 0x0e08
        POR              P0, 1, 0   # 0x0e0a
        LD_PRED_LOCAL    2, 200   # 0x0e0c
        PAND             P0, 1, 0   # 0x0e10
        ADD              R2, R6, R3, R0   # 0x0e12
        LD_PRED_LOCAL    2, 196   # 0x0e16
        POR              P0, 1, 0   # 0x0e1a
        ADDI_P           R0, 0, R0, 1   # 0x0e1c
        LD_PRED_LOCAL    1, 196   # 0x0e20
        MOV_P            R0, 0, R12, R0, R0   # 0x0e24
        MOVI48           R3, 4294967169   # 0x0e28
        SETP_LT_NP       P0, R0, R3, R5   # 0x0e2e
        MOV_P            R0, 0, R2, R0, R0   # 0x0e32
        MOVI             R2, 127   # 0x0e36
        SETP_LT_NP       P0, R0, R2, R1   # 0x0e3a
        SETP_LT_NP       P1, R0, R2, R14   # 0x0e3e
        LD_LOCAL         R14, 36   # 0x0e42
        SETP_LT_NP       P2, R0, R2, R5   # 0x0e46
        MOVI48           R2, 2139095040   # 0x0e4a
        MOV_P            R0, 2, R2, R0, R0   # 0x0e50
        MOV_P            R7, 1, R2, R0, R0   # 0x0e54
        LD_LOCAL         R6, 56   # 0x0e58
        SETP_EQ_NP       P1, R0, R6, R2   # 0x0e5c
        MOV_P            R7, 1, R12, R0, R0   # 0x0e60
        LD_LOCAL         R5, 68   # 0x0e64
        SETP_EQ_NP       P1, R0, R5, R2   # 0x0e68
        MOV_P            R0, 1, R12, R0, R0   # 0x0e6c
        MOV_P            R4, 0, R2, R0, R0   # 0x0e70
        LD_LOCAL         R3, 64   # 0x0e74
        SETP_EQ_NP       P0, R0, R3, R2   # 0x0e78
        MOV_P            R4, 0, R12, R0, R0   # 0x0e7c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0e80
        MOV_P            R4, 0, R2, R0, R0   # 0x0e84
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x0e88
        MOV_P            R0, 0, R2, R0, R0   # 0x0e8c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x0e90
        MOV_P            R7, 0, R2, R0, R0   # 0x0e94
        SETP_LT_U_NP     P0, R0, R2, R5   # 0x0e98
        SETP_LT_U_NP     P1, R0, R2, R3   # 0x0e9c
        C_MOV            R1, R6   # 0x0ea0
        SETP_LT_U_NP     P2, R0, R2, R1   # 0x0ea2
        MOVI48           R3, 2147483648   # 0x0ea6
        LD_LOCAL         R1, 28   # 0x0eac
        C_AND            R1, R3   # 0x0eb0
        AND              R2, R14, R3, R0   # 0x0eb2
        LD_LOCAL         R5, 24   # 0x0eb6
        C_AND            R5, R3   # 0x0eba
        OR               R3, R7, R5, R0   # 0x0ebc
        MOVI             R5, 0   # 0x0ec0
        MOVI48           R6, 2147483647   # 0x0ec4
        MOV_P            R3, 2, R6, R0, R0   # 0x0eca
        ST_LOCAL         R3, 48   # 0x0ece
        C_OR             R0, R2   # 0x0ed2
        OR               R1, R4, R1, R0   # 0x0ed4
        MOV_P            R1, 1, R6, R0, R0   # 0x0ed8
        MOVI48           R2, 2147483647   # 0x0edc
        MOV_P            R0, 0, R2, R0, R0   # 0x0ee2
        ST_LOCAL         R0, 52   # 0x0ee6
        MOVI48           R0, 4294967295   # 0x0eea
        ST_LOCAL         R0, 44   # 0x0ef0
        MOVI48           R0, 1900671690   # 0x0ef4
        ST_LOCAL         R0, 40   # 0x0efa
        MOVI             R11, 0   # 0x0efe
        MOVI             R7, 2   # 0x0f02
L0f06:  LD_GLOBAL        R6, R7, 28   # 0x0f06
        MULI             R8, R12, 24   # 0x0f0a
        ADDI             R0, R8, 2816   # 0x0f0e
        LD_GLOBAL_IDX    R0, R6, R0, 0, 0   # 0x0f12
        LD_LOCAL         R3, 20   # 0x0f16
        FSUB             R0, R0, R3, R0   # 0x0f1a
        ADDI             R2, R8, 2828   # 0x0f1e
        LD_GLOBAL_IDX    R2, R6, R2, 0, 0   # 0x0f22
        FSUB             R2, R2, R3, R0   # 0x0f26
        LD_LOCAL         R3, 52   # 0x0f2a
        C_MOV            R4, R3   # 0x0f2e
        C_FMUL           R4, R2   # 0x0f30
        C_MOV            R2, R3   # 0x0f32
        C_FMUL           R2, R0   # 0x0f34
        SETP_LT_F_NP     P1, R0, R2, R4   # 0x0f36
        C_MOV            R9, R2   # 0x0f3a
        MOV_P            R9, 1, R4, R0, R0   # 0x0f3c
        LD_LOCAL         R3, 40   # 0x0f40
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x0f44
        C_MOV            R0, R3   # 0x0f48
        MOV_P            R0, 0, R9, R0, R0   # 0x0f4a
        ADDI             R9, R8, 2820   # 0x0f4e
        LD_GLOBAL_IDX    R9, R6, R9, 0, 0   # 0x0f52
        LD_LOCAL         R3, 16   # 0x0f56
        FSUB             R10, R9, R3, R0   # 0x0f5a
        ADDI             R9, R8, 2832   # 0x0f5e
        LD_GLOBAL_IDX    R9, R6, R9, 0, 0   # 0x0f62
        FSUB             R13, R9, R3, R0   # 0x0f66
        C_MOV            R9, R1   # 0x0f6a
        C_FMUL           R9, R13   # 0x0f6c
        C_MOV            R13, R1   # 0x0f6e
        C_FMUL           R13, R10   # 0x0f70
        SETP_LT_F_NP     P0, R0, R13, R9   # 0x0f72
        C_MOV            R10, R13   # 0x0f76
        MOV_P            R10, 0, R9, R0, R0   # 0x0f78
        SETP_LT_F_NP     P2, R0, R10, R0   # 0x0f7c
        MOV_P            R0, 2, R10, R0, R0   # 0x0f80
        MOV_P            R4, 1, R2, R0, R0   # 0x0f84
        ADDI             R2, R8, 2836   # 0x0f88
        LD_GLOBAL_IDX    R2, R6, R2, 0, 0   # 0x0f8c
        ADDI             R3, R8, 2824   # 0x0f90
        LD_GLOBAL_IDX    R3, R6, R3, 0, 0   # 0x0f94
        LD_LOCAL         R6, 12   # 0x0f98
        FSUB             R3, R3, R6, R0   # 0x0f9c
        FSUB             R2, R2, R6, R0   # 0x0fa0
        LD_LOCAL         R8, 48   # 0x0fa4
        C_MOV            R6, R8   # 0x0fa8
        C_FMUL           R6, R2   # 0x0faa
        C_MOV            R2, R8   # 0x0fac
        C_FMUL           R2, R3   # 0x0fae
        SETP_LT_F_NP     P1, R0, R2, R6   # 0x0fb0
        C_MOV            R3, R2   # 0x0fb4
        MOV_P            R3, 1, R6, R0, R0   # 0x0fb6
        SETP_LT_F_NP     P2, R0, R3, R0   # 0x0fba
        MOV_P            R0, 2, R3, R0, R0   # 0x0fbe
        SETP_LT_F_NP     P2, R0, R5, R4   # 0x0fc2
        MOVI             R3, 0   # 0x0fc6
        MOV_P            R3, 2, R4, R0, R0   # 0x0fca
        MOV_P            R9, 0, R13, R0, R0   # 0x0fce
        SETP_LT_F_NP     P0, R0, R3, R9   # 0x0fd2
        MOV_P            R3, 0, R9, R0, R0   # 0x0fd6
        MOV_P            R6, 1, R2, R0, R0   # 0x0fda
        SETP_LT_F_NP     P0, R0, R3, R6   # 0x0fde
        MOV_P            R3, 0, R6, R0, R0   # 0x0fe2
        SETP_LE_F_NP     P0, R0, R3, R0   # 0x0fe6
        LD_PRED_LOCAL    2, 28   # 0x0fea
        PXOR             P0, 0, 1   # 0x0fee
        LD_LOCAL         R0, 60   # 0x0ff0
        C_ADDI           R0, 1   # 0x0ff4
        ST_LOCAL         R0, 60   # 0x0ff6
        BRA_PRED         0, L12ee   # 0x0ffa
        MOVI             R0, 32   # 0x0ffe
        SUB              R6, R0, R12, R0   # 0x1002
        MOVI48           R3, 321332815   # 0x1006
        SHL              R0, R3, R6, R0   # 0x100c
        MOVI48           R4, 642665631   # 0x1010
        SHR              R2, R4, R12, R0   # 0x1016
        OR               R0, R2, R0, R0   # 0x101a
        ADDI             R8, R12, -32   # 0x101e
        SHR              R2, R3, R8, R0   # 0x1022
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x1026
        MOV_P            R2, 0, R0, R0, R0   # 0x102a
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x102e
        MOV_P            R2, 0, R4, R0, R0   # 0x1032
        LD_GLOBAL        R0, R7, 28   # 0x1036
        C_MOV            R9, R12   # 0x103a
        C_SHLI           R9, 3   # 0x103c
        ADDI48           R3, R9, 4328   # 0x103e
        LD_GLOBAL_IDX    R4, R0, R3, 0, 0   # 0x1044
        ANDI             R0, R2, 1   # 0x1048
        SETP_NE_NPI      P0, R0, R0, 0   # 0x104c
        BRA_PRED         0, L1220   # 0x1050
        MOVI48           R10, 1826150832   # 0x1054
        SHL              R2, R10, R6, R0   # 0x105a
        MOVI48           R13, 3652301664   # 0x105e
        SHR              R3, R13, R12, R0   # 0x1064
        OR               R2, R3, R2, R0   # 0x1068
        SHR              R3, R10, R8, R0   # 0x106c
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x1070
        MOV_P            R3, 0, R2, R0, R0   # 0x1074
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x1078
        MOV_P            R3, 0, R13, R0, R0   # 0x107c
        LD_GLOBAL        R2, R7, 28   # 0x1080
        ADDI48           R6, R9, 4332   # 0x1084
        LD_GLOBAL_IDX    R6, R2, R6, 0, 0   # 0x108a
        ANDI             R2, R3, 1   # 0x108e
        SETP_NE_NPI      P0, R0, R2, 0   # 0x1092
        BRA_PRED         4, L12e6   # 0x1096
        ADD              R9, R6, R4, R0   # 0x109a
        C_BRA            L10b6   # 0x109e
L10a0:  MOVI             R5, 0   # 0x10a0
        MOVI             R7, 2   # 0x10a4
L10a8:  LD_LOCAL         R14, 36   # 0x10a8
L10ac:  C_ADDI           R4, 1   # 0x10ac
        SETP_LT_NP       P0, R0, R4, R9   # 0x10ae
        BRA_PRED         4, L12e6   # 0x10b2
L10b6:  MULI             R2, R4, 40   # 0x10b6
        LD_GLOBAL        R3, R7, 28   # 0x10ba
        LD_GLOBAL_IDX    R6, R3, R2, 0, 4   # 0x10be
        LD_LOCAL         R8, 16   # 0x10c2
        FSUB             R8, R8, R6, R0   # 0x10c6
        LD_GLOBAL_IDX    R6, R3, R2, 0, 0   # 0x10ca
        LD_LOCAL         R10, 20   # 0x10ce
        FSUB             R10, R10, R6, R0   # 0x10d2
        C_MOV            R6, R14   # 0x10d6
        C_FMUL           R6, R10   # 0x10d8
        LD_LOCAL         R13, 28   # 0x10da
        FFMA_ACC_F0      R6, R8, R13   # 0x10de
        LD_GLOBAL_IDX    R13, R3, R2, 0, 8   # 0x10e0
        LD_LOCAL         R14, 12   # 0x10e4
        FSUB             R13, R14, R13, R0   # 0x10e8
        LD_LOCAL         R14, 24   # 0x10ec
        FFMA_ACC_F0      R6, R13, R14   # 0x10f0
        C_FMUL           R10, R10   # 0x10f2
        FFMA_F0          R8, R8, R8, R10   # 0x10f4
        FFMA_ACC_F0      R8, R13, R13   # 0x10f8
        LD_GLOBAL_IDX    R2, R3, R2, 0, 12   # 0x10fa
        FNEG_F0          R3, R2, R0, R0   # 0x10fe
        FFMA_F0          R2, R2, R3, R8   # 0x1102
        FNEG_F0          R2, R2, R0, R0   # 0x1106
        FFMA_F0          R8, R6, R6, R2   # 0x110a
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x110e
        PXOR             P0, 0, 1   # 0x1112
        BRA_PRED         0, L10a8   # 0x1114
        MOVI48           R2, 8388608   # 0x1118
        SETP_LT_U_NP     P0, R0, R8, R2   # 0x111e
        MOVI             R2, 0   # 0x1122
        MOVI             R3, 24   # 0x1126
        MOV_P            R2, 0, R3, R0, R0   # 0x112a
        C_MOV            R3, R8   # 0x112e
        MOVI48           R5, 1266679808   # 0x1130
        C_FMUL           R3, R5   # 0x1136
        C_MOV            R10, R8   # 0x1138
        MOV_P            R10, 0, R3, R0, R0   # 0x113a
        MOVI48           R3, 8388607   # 0x113e
        AND              R3, R10, R3, R0   # 0x1144
        SHRI             R10, R10, 23   # 0x1148
        SUB              R2, R10, R2, R0   # 0x114c
        ADDI             R2, R2, -127   # 0x1150
        ANDI             R10, R2, 1   # 0x1154
        SHLI             R10, R10, 23   # 0x1158
        OR               R3, R10, R3, R0   # 0x115c
        MOVI48           R5, 1065353216   # 0x1160
        C_ADD            R3, R5   # 0x1166
        RSQRT_F32        R10, R3, R0, R0   # 0x1168
        C_MOV            R13, R3   # 0x116c
        C_FMUL           R13, R10   # 0x116e
        MOVI48           R5, 1056964608   # 0x1170
        C_FMUL           R10, R5   # 0x1176
        FNEG_F0          R7, R13, R0, R0   # 0x1178
        FFMA_F0          R7, R7, R10, R5   # 0x117c
        FFMA_ACC_F0      R13, R13, R7   # 0x1180
        FNEG_F0          R5, R13, R0, R0   # 0x1182
        FFMA_ACC_F0      R3, R5, R13   # 0x1186
        FFMA_F0          R5, R10, R7, R10   # 0x1188
        FFMA_F0          R3, R3, R5, R13   # 0x118c
        ANDI             R2, R2, 1022   # 0x1190
        SHLI             R2, R2, 22   # 0x1194
        ADD              R2, R3, R2, R0   # 0x1198
        MOVI48           R13, 2139095040   # 0x119c
        SETP_EQ_NP       P0, R0, R8, R13   # 0x11a2
        MOV_P            R2, 0, R8, R0, R0   # 0x11a6
        MOVI48           R10, 2147483647   # 0x11aa
        AND              R3, R8, R10, R0   # 0x11b0
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x11b4
        MOV_P            R2, 0, R8, R0, R0   # 0x11b8
        SETP_LT_NPI      P0, R0, R8, 0   # 0x11bc
        C_MOV            R5, R2   # 0x11c0
        MOV_P            R5, 0, R10, R0, R0   # 0x11c2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x11c6
        MOV_P            R2, 0, R5, R0, R0   # 0x11ca
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x11ce
        MOV_P            R2, 0, R10, R0, R0   # 0x11d2
        FNEG_F0          R3, R6, R0, R0   # 0x11d6
        FSUB             R5, R2, R6, R0   # 0x11da
        FSUB             R6, R3, R2, R0   # 0x11de
        MOVI48           R3, 953267991   # 0x11e2
        SETP_LE_F_NP     P0, R0, R6, R3   # 0x11e8
        MOV_P            R6, 0, R5, R0, R0   # 0x11ec
        SETP_LT_F_NP     P0, R0, R3, R6   # 0x11f0
        PXOR             P0, 0, 1   # 0x11f4
        BRA_PRED         0, L10a0   # 0x11f6
        LD_LOCAL         R2, 40   # 0x11fa
        SETP_LT_F_NP     P0, R0, R6, R2   # 0x11fe
        PXOR             P0, 0, 1   # 0x1202
        MOVI             R5, 0   # 0x1204
        MOVI             R7, 2   # 0x1208
        LD_LOCAL         R14, 36   # 0x120c
        BRA_PRED         0, L10ac   # 0x1210
        ST_LOCAL         R6, 40   # 0x1214
        ST_LOCAL         R4, 44   # 0x1218
        BRA              L10ac   # 0x121c
L1220:  LD_GLOBAL        R9, R7, 28   # 0x1220
        MULI             R8, R4, 24   # 0x1224
        ADDI             R2, R8, 2832   # 0x1228
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x122c
        ADDI             R3, R8, 2820   # 0x1230
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1234
        C_FADD           R3, R2   # 0x1238
        ADDI             R6, R12, 1   # 0x123a
        MULI             R12, R6, 24   # 0x123e
        ADDI             R2, R12, 2832   # 0x1242
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x1246
        ADDI             R5, R12, 2820   # 0x124a
        LD_GLOBAL_IDX    R5, R9, R5, 0, 0   # 0x124e
        C_FADD           R5, R2   # 0x1252
        ADDI             R2, R12, 2828   # 0x1254
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x1258
        ADDI             R7, R12, 2816   # 0x125c
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x1260
        C_FADD           R7, R2   # 0x1264
        ADDI             R2, R8, 2828   # 0x1266
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x126a
        ADDI             R10, R8, 2816   # 0x126e
        LD_GLOBAL_IDX    R10, R9, R10, 0, 0   # 0x1272
        C_FADD           R10, R2   # 0x1276
        C_MOV            R2, R14   # 0x1278
        C_FMUL           R2, R10   # 0x127a
        C_MOV            R10, R14   # 0x127c
        C_FMUL           R10, R7   # 0x127e
        LD_LOCAL         R7, 28   # 0x1280
        FFMA_F0          R5, R7, R5, R10   # 0x1284
        FFMA_ACC_F0      R2, R7, R3   # 0x1288
        ADDI             R3, R8, 2836   # 0x128a
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x128e
        ADDI             R7, R8, 2824   # 0x1292
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x1296
        C_FADD           R7, R3   # 0x129a
        LD_LOCAL         R10, 24   # 0x129c
        FFMA_F0          R8, R10, R7, R2   # 0x12a0
        ADDI             R2, R12, 2836   # 0x12a4
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x12a8
        ADDI             R3, R12, 2824   # 0x12ac
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x12b0
        C_FADD           R3, R2   # 0x12b4
        FFMA_F0          R9, R10, R3, R5   # 0x12b6
        MOVI             R2, 23   # 0x12ba
        SETP_LT_NP       P0, R0, R2, R11   # 0x12be
        SETP_LT_F_NP     P1, R0, R8, R9   # 0x12c2
        C_MOV            R12, R6   # 0x12c6
        MOV_P            R12, 1, R4, R0, R0   # 0x12c8
        BRA_PRED         0, L12de   # 0x12cc
        SETP_LT_F_NP     P0, R0, R8, R9   # 0x12d0
        MOV_P            R4, 0, R6, R0, R0   # 0x12d4
        ST_GLOBAL_IDX    R4, R15, R11, 1, 0   # 0x12d8
        C_ADDI           R11, 1   # 0x12dc
L12de:  MOVI             R5, 0   # 0x12de
        MOVI             R7, 2   # 0x12e2
L12e6:  SETP_NE_NPI      P0, R0, R0, 0   # 0x12e6
        BRA_PRED         0, L0f06   # 0x12ea
L12ee:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x12ee
        BRA_PRED         0, L1302   # 0x12f2
        ADDI             R11, R11, -1   # 0x12f6
        LD_GLOBAL_IDX    R12, R15, R11, 1, 0   # 0x12fa
        BRA              L0f06   # 0x12fe
L1302:  SETP_LT_F_NPI    P0, R0, R14, 0   # 0x1302
        LD_PRED_LOCAL    2, 28   # 0x1306
        PXOR             P0, 0, 1   # 0x130a
        BRA_PRED         0, L1576   # 0x130c
        MOVI48           R0, 3212836864   # 0x1310
        LD_LOCAL         R1, 20   # 0x1316
        FSUB             R13, R0, R1, R0   # 0x131a
        MOVI48           R0, 8388608   # 0x131e
        LD_LOCAL         R12, 68   # 0x1324
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x1328
        ST_PRED_LOCAL    1, 196   # 0x132c
        MOVI48           R4, 8388608   # 0x1330
        C_MOV            R0, R12   # 0x1336
        LD_LOCAL         R1, 112   # 0x1338
        MOV_P            R0, 0, R1, R0, R0   # 0x133c
        MOVI48           R1, 8388607   # 0x1340
        AND              R1, R0, R1, R0   # 0x1346
        MOVI48           R8, 8388607   # 0x134a
        MOVI48           R14, 1065353216   # 0x1350
        OR               R2, R1, R14, R0   # 0x1356
        RCP_F32          R1, R2, R0, R0   # 0x135a
        FNEG_F0          R5, R2, R0, R0   # 0x135e
        FFMA_F0          R3, R5, R1, R14   # 0x1362
        FFMA_ACC_F0      R1, R1, R3   # 0x1366
        FABS_F0          R3, R13, R0, R0   # 0x1368
        MOVI48           R6, 1266679808   # 0x136c
        C_FMUL           R3, R6   # 0x1372
        FFMA_F0          R6, R5, R1, R14   # 0x1374
        FFMA_F0          R7, R1, R6, R1   # 0x1378
        MOVI48           R1, 2147483647   # 0x137c
        AND              R1, R13, R1, R0   # 0x1382
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x1386
        C_MOV            R9, R1   # 0x138a
        MOV_P            R9, 2, R3, R0, R0   # 0x138c
        AND              R3, R9, R8, R0   # 0x1390
        OR               R6, R3, R14, R0   # 0x1394
        C_MOV            R3, R6   # 0x1398
        C_FMUL           R3, R7   # 0x139a
        FFMA_F0          R8, R5, R3, R6   # 0x139c
        FFMA_ACC_F0      R3, R8, R7   # 0x13a0
        ADDI             R7, R3, -1   # 0x13a2
        FSUB             R8, R3, R7, R0   # 0x13a6
        MOVI48           R4, 1056964608   # 0x13aa
        C_FMUL           R8, R4   # 0x13b0
        FFMA_F0          R10, R5, R3, R6   # 0x13b2
        FFMA_F0          R2, R2, R8, R10   # 0x13b6
        ANDI             R8, R3, 1   # 0x13ba
        SETP_NE_NPI      P1, R0, R8, 0   # 0x13be
        C_MOV            R8, R3   # 0x13c2
        MOV_P            R8, 1, R7, R0, R0   # 0x13c4
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x13c8
        C_MOV            R11, R3   # 0x13cc
        MOV_P            R11, 0, R8, R0, R0   # 0x13ce
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x13d2
        MOV_P            R11, 0, R7, R0, R0   # 0x13d6
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x13da
        C_MOV            R8, R3   # 0x13de
        MOV_P            R8, 0, R11, R0, R0   # 0x13e0
        ADDI             R2, R3, 1   # 0x13e4
        FSUB             R3, R2, R3, R0   # 0x13e8
        C_FMUL           R3, R4   # 0x13ec
        C_MOV            R7, R8   # 0x13ee
        MOV_P            R7, 1, R2, R0, R0   # 0x13f0
        FFMA_F0          R3, R5, R3, R10   # 0x13f4
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x13f8
        C_MOV            R11, R8   # 0x13fc
        MOV_P            R11, 0, R7, R0, R0   # 0x13fe
        MOVI             R4, 0   # 0x1402
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x1406
        MOV_P            R11, 0, R2, R0, R0   # 0x140a
        SETP_LT_F_NP     P0, R0, R4, R10   # 0x140e
        MOV_P            R8, 0, R11, R0, R0   # 0x1412
        SHRI             R2, R0, 23   # 0x1416
        MOVI             R0, 0   # 0x141a
        MOVI             R3, 0   # 0x141e
        MOVI             R10, 24   # 0x1422
        LD_PRED_LOCAL    1, 196   # 0x1426
        MOV_P            R3, 0, R10, R0, R0   # 0x142a
        SUB              R2, R3, R2, R0   # 0x142e
        SHRI             R3, R9, 23   # 0x1432
        MOVI             R7, 0   # 0x1436
        MOV_P            R7, 2, R10, R0, R0   # 0x143a
        C_SUB            R3, R7   # 0x143e
        ADD              R2, R3, R2, R0   # 0x1440
        SHRI             R3, R8, 23   # 0x1444
        ADD              R2, R3, R2, R0   # 0x1448
        MOVI             R9, 1   # 0x144c
        SUB              R3, R9, R2, R0   # 0x1450
        SETP_LT_NP       P0, R0, R10, R3   # 0x1454
        ST_PRED_LOCAL    1, 196   # 0x1458
        MOV_P            R3, 0, R10, R0, R0   # 0x145c
        FFMA_ACC_F0      R6, R5, R8   # 0x1460
        MOVI48           R5, 8388607   # 0x1462
        AND              R7, R8, R5, R0   # 0x1468
        ADDI             R5, R3, -1   # 0x146c
        SHL              R5, R9, R5, R0   # 0x1470
        SHL              R8, R9, R3, R0   # 0x1474
        ADDI             R8, R8, -1   # 0x1478
        MOVI48           R9, 8388608   # 0x147c
        OR               R9, R7, R9, R0   # 0x1482
        AND              R8, R9, R8, R0   # 0x1486
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x148a
        ST_PRED_LOCAL    1, 200   # 0x148e
        SETP_EQ_NP       P0, R0, R8, R5   # 0x1492
        ST_PRED_LOCAL    1, 204   # 0x1496
        SHR              R5, R9, R3, R0   # 0x149a
        ANDI             R3, R5, 1   # 0x149e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x14a2
        SETP_LT_F_NP     P1, R0, R4, R6   # 0x14a6
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x14aa
        PAND             P0, 2, 0   # 0x14ae
        POR              P0, 1, 0   # 0x14b0
        LD_PRED_LOCAL    2, 200   # 0x14b2
        PAND             P0, 1, 0   # 0x14b6
        ADDI             R2, R2, -127   # 0x14b8
        SHLI             R3, R2, 23   # 0x14bc
        C_OR             R3, R7   # 0x14c0
        LD_PRED_LOCAL    2, 196   # 0x14c2
        POR              P0, 1, 0   # 0x14c6
        C_ADD            R3, R14   # 0x14c8
        ADDI_P           R5, 0, R5, 1   # 0x14ca
        LD_PRED_LOCAL    1, 196   # 0x14ce
        MOV_P            R5, 0, R0, R0, R0   # 0x14d2
        MOVI48           R6, 4294967169   # 0x14d6
        SETP_LT_NP       P0, R0, R6, R2   # 0x14dc
        MOV_P            R5, 0, R3, R0, R0   # 0x14e0
        LD_LOCAL         R3, 36   # 0x14e4
        XOR              R3, R13, R3, R0   # 0x14e8
        MOVI48           R4, 2147483648   # 0x14ec
        C_AND            R3, R4   # 0x14f2
        MOVI             R4, 127   # 0x14f4
        SETP_LT_NP       P0, R0, R4, R2   # 0x14f8
        MOVI48           R6, 2139095040   # 0x14fc
        MOV_P            R5, 0, R6, R0, R0   # 0x1502
        SETP_EQ_NP       P0, R0, R12, R6   # 0x1506
        MOV_P            R5, 0, R0, R0, R0   # 0x150a
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x150e
        MOV_P            R5, 1, R0, R0, R0   # 0x1512
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x1516
        MOV_P            R5, 1, R6, R0, R0   # 0x151a
        SETP_EQ_NP       P1, R0, R1, R6   # 0x151e
        MOV_P            R5, 1, R6, R0, R0   # 0x1522
        OR               R4, R5, R3, R0   # 0x1526
        C_MOV            R2, R4   # 0x152a
        MOVI48           R3, 2147483647   # 0x152c
        MOV_P            R2, 0, R3, R0, R0   # 0x1532
        MOV_P            R4, 1, R2, R0, R0   # 0x1536
        OR               R2, R1, R12, R0   # 0x153a
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x153e
        SETP_LT_U_NP     P1, R0, R6, R12   # 0x1542
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1546
        MOVI48           R1, 2147483647   # 0x154a
        MOV_P            R4, 2, R1, R0, R0   # 0x1550
        MOV_P            R4, 1, R1, R0, R0   # 0x1554
        MOV_P            R4, 0, R1, R0, R0   # 0x1558
        MOVI48           R2, 4294967295   # 0x155c
        LD_LOCAL         R1, 40   # 0x1562
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1566
        LD_PRED_LOCAL    2, 28   # 0x156a
        BRA_PRED         0, L17ce   # 0x156e
        BRA              L17d4   # 0x1572
L1576:  MOVI48           R0, 8388608   # 0x1576
        LD_LOCAL         R12, 68   # 0x157c
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x1580
        ST_PRED_LOCAL    1, 196   # 0x1584
        MOVI48           R4, 8388608   # 0x1588
        C_MOV            R0, R12   # 0x158e
        LD_LOCAL         R1, 112   # 0x1590
        MOV_P            R0, 0, R1, R0, R0   # 0x1594
        MOVI48           R1, 8388607   # 0x1598
        AND              R1, R0, R1, R0   # 0x159e
        MOVI48           R8, 8388607   # 0x15a2
        MOVI48           R14, 1065353216   # 0x15a8
        OR               R2, R1, R14, R0   # 0x15ae
        RCP_F32          R1, R2, R0, R0   # 0x15b2
        FNEG_F0          R5, R2, R0, R0   # 0x15b6
        FFMA_F0          R3, R5, R1, R14   # 0x15ba
        FFMA_ACC_F0      R1, R1, R3   # 0x15be
        LD_LOCAL         R3, 20   # 0x15c0
        FSUB             R13, R14, R3, R0   # 0x15c4
        FABS_F0          R3, R13, R0, R0   # 0x15c8
        MOVI48           R6, 1266679808   # 0x15cc
        C_FMUL           R3, R6   # 0x15d2
        FFMA_F0          R6, R5, R1, R14   # 0x15d4
        FFMA_F0          R7, R1, R6, R1   # 0x15d8
        MOVI48           R1, 2147483647   # 0x15dc
        AND              R1, R13, R1, R0   # 0x15e2
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x15e6
        C_MOV            R9, R1   # 0x15ea
        MOV_P            R9, 2, R3, R0, R0   # 0x15ec
        AND              R3, R9, R8, R0   # 0x15f0
        OR               R6, R3, R14, R0   # 0x15f4
        C_MOV            R3, R6   # 0x15f8
        C_FMUL           R3, R7   # 0x15fa
        FFMA_F0          R8, R5, R3, R6   # 0x15fc
        FFMA_ACC_F0      R3, R8, R7   # 0x1600
        ADDI             R7, R3, -1   # 0x1602
        FSUB             R8, R3, R7, R0   # 0x1606
        MOVI48           R4, 1056964608   # 0x160a
        C_FMUL           R8, R4   # 0x1610
        FFMA_F0          R10, R5, R3, R6   # 0x1612
        FFMA_F0          R2, R2, R8, R10   # 0x1616
        ANDI             R8, R3, 1   # 0x161a
        SETP_NE_NPI      P1, R0, R8, 0   # 0x161e
        C_MOV            R8, R3   # 0x1622
        MOV_P            R8, 1, R7, R0, R0   # 0x1624
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1628
        C_MOV            R11, R3   # 0x162c
        MOV_P            R11, 0, R8, R0, R0   # 0x162e
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1632
        MOV_P            R11, 0, R7, R0, R0   # 0x1636
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x163a
        C_MOV            R8, R3   # 0x163e
        MOV_P            R8, 0, R11, R0, R0   # 0x1640
        ADDI             R2, R3, 1   # 0x1644
        FSUB             R3, R2, R3, R0   # 0x1648
        C_FMUL           R3, R4   # 0x164c
        C_MOV            R7, R8   # 0x164e
        MOV_P            R7, 1, R2, R0, R0   # 0x1650
        FFMA_F0          R3, R5, R3, R10   # 0x1654
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1658
        C_MOV            R11, R8   # 0x165c
        MOV_P            R11, 0, R7, R0, R0   # 0x165e
        MOVI             R4, 0   # 0x1662
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x1666
        MOV_P            R11, 0, R2, R0, R0   # 0x166a
        SETP_LT_F_NP     P0, R0, R4, R10   # 0x166e
        MOV_P            R8, 0, R11, R0, R0   # 0x1672
        SHRI             R0, R0, 23   # 0x1676
        MOVI             R2, 0   # 0x167a
        MOVI             R10, 24   # 0x167e
        LD_PRED_LOCAL    1, 196   # 0x1682
        MOV_P            R2, 0, R10, R0, R0   # 0x1686
        SUB              R0, R2, R0, R0   # 0x168a
        SHRI             R2, R9, 23   # 0x168e
        MOVI             R3, 0   # 0x1692
        MOV_P            R3, 2, R10, R0, R0   # 0x1696
        C_SUB            R2, R3   # 0x169a
        ADD              R0, R2, R0, R0   # 0x169c
        SHRI             R2, R8, 23   # 0x16a0
        C_ADD            R2, R0   # 0x16a4
        MOVI             R0, 1   # 0x16a6
        SUB              R3, R0, R2, R0   # 0x16aa
        SETP_LT_NP       P0, R0, R10, R3   # 0x16ae
        ST_PRED_LOCAL    1, 196   # 0x16b2
        MOV_P            R3, 0, R10, R0, R0   # 0x16b6
        FFMA_ACC_F0      R6, R5, R8   # 0x16ba
        MOVI48           R5, 8388607   # 0x16bc
        AND              R7, R8, R5, R0   # 0x16c2
        ADDI             R5, R3, -1   # 0x16c6
        SHL              R5, R0, R5, R0   # 0x16ca
        SHL              R8, R0, R3, R0   # 0x16ce
        ADDI             R8, R8, -1   # 0x16d2
        MOVI48           R9, 8388608   # 0x16d6
        OR               R9, R7, R9, R0   # 0x16dc
        AND              R8, R9, R8, R0   # 0x16e0
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x16e4
        ST_PRED_LOCAL    1, 200   # 0x16e8
        SETP_EQ_NP       P0, R0, R8, R5   # 0x16ec
        ST_PRED_LOCAL    1, 204   # 0x16f0
        SHR              R5, R9, R3, R0   # 0x16f4
        ANDI             R3, R5, 1   # 0x16f8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x16fc
        SETP_LT_F_NP     P1, R0, R4, R6   # 0x1700
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x1704
        PAND             P0, 2, 0   # 0x1708
        POR              P0, 1, 0   # 0x170a
        LD_PRED_LOCAL    2, 200   # 0x170c
        PAND             P0, 1, 0   # 0x1710
        ADDI             R2, R2, -127   # 0x1712
        SHLI             R3, R2, 23   # 0x1716
        C_OR             R3, R7   # 0x171a
        LD_PRED_LOCAL    2, 196   # 0x171c
        POR              P0, 1, 0   # 0x1720
        C_ADD            R3, R14   # 0x1722
        ADDI_P           R5, 0, R5, 1   # 0x1724
        LD_PRED_LOCAL    1, 196   # 0x1728
        MOV_P            R5, 0, R4, R0, R0   # 0x172c
        MOVI48           R6, 4294967169   # 0x1730
        SETP_LT_NP       P0, R0, R6, R2   # 0x1736
        MOV_P            R5, 0, R3, R0, R0   # 0x173a
        MOVI             R3, 127   # 0x173e
        SETP_LT_NP       P0, R0, R3, R2   # 0x1742
        MOVI48           R6, 2139095040   # 0x1746
        MOV_P            R5, 0, R6, R0, R0   # 0x174c
        SETP_EQ_NP       P0, R0, R12, R6   # 0x1750
        MOV_P            R5, 0, R4, R0, R0   # 0x1754
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1758
        MOV_P            R5, 1, R4, R0, R0   # 0x175c
        LD_LOCAL         R2, 36   # 0x1760
        XOR              R2, R13, R2, R0   # 0x1764
        MOVI48           R3, 2147483648   # 0x1768
        C_AND            R2, R3   # 0x176e
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x1770
        MOV_P            R5, 1, R6, R0, R0   # 0x1774
        SETP_EQ_NP       P1, R0, R1, R6   # 0x1778
        MOV_P            R5, 1, R6, R0, R0   # 0x177c
        OR               R4, R5, R2, R0   # 0x1780
        C_MOV            R2, R4   # 0x1784
        MOVI48           R3, 2147483647   # 0x1786
        MOV_P            R2, 0, R3, R0, R0   # 0x178c
        MOV_P            R4, 1, R2, R0, R0   # 0x1790
        OR               R2, R1, R12, R0   # 0x1794
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x1798
        SETP_LT_U_NP     P1, R0, R6, R12   # 0x179c
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x17a0
        MOVI48           R1, 2147483647   # 0x17a4
        MOV_P            R4, 2, R1, R0, R0   # 0x17aa
        MOV_P            R4, 1, R1, R0, R0   # 0x17ae
        MOV_P            R4, 0, R1, R0, R0   # 0x17b2
        LD_LOCAL         R1, 40   # 0x17b6
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x17ba
        LD_PRED_LOCAL    2, 28   # 0x17be
        PXOR             P0, 0, 1   # 0x17c2
        MOVI48           R2, 4294967295   # 0x17c4
        BRA_PRED         0, L17d4   # 0x17ca
L17ce:  ST_LOCAL         R4, 40   # 0x17ce
        C_MOV            R2, R0   # 0x17d2
L17d4:  ST_LOCAL         R2, 48   # 0x17d4
        LD_LOCAL         R0, 28   # 0x17d8
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x17dc
        PXOR             P0, 0, 1   # 0x17e0
        BRA_PRED         0, L1a3c   # 0x17e2
        MOVI48           R0, 3212836864   # 0x17e6
        LD_LOCAL         R1, 16   # 0x17ec
        FSUB             R0, R0, R1, R0   # 0x17f0
        MOVI48           R8, 8388608   # 0x17f4
        LD_LOCAL         R13, 64   # 0x17fa
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x17fe
        ST_PRED_LOCAL    1, 196   # 0x1802
        C_MOV            R5, R13   # 0x1806
        LD_LOCAL         R1, 108   # 0x1808
        MOV_P            R5, 0, R1, R0, R0   # 0x180c
        MOVI48           R1, 8388607   # 0x1810
        AND              R1, R5, R1, R0   # 0x1816
        MOVI48           R10, 8388607   # 0x181a
        OR               R2, R1, R14, R0   # 0x1820
        RCP_F32          R1, R2, R0, R0   # 0x1824
        FNEG_F0          R4, R2, R0, R0   # 0x1828
        FFMA_F0          R3, R4, R1, R14   # 0x182c
        FFMA_ACC_F0      R1, R1, R3   # 0x1830
        FABS_F0          R3, R0, R0, R0   # 0x1832
        MOVI48           R6, 1266679808   # 0x1836
        C_FMUL           R3, R6   # 0x183c
        FFMA_F0          R6, R4, R1, R14   # 0x183e
        FFMA_F0          R7, R1, R6, R1   # 0x1842
        MOVI48           R1, 2147483647   # 0x1846
        AND              R1, R0, R1, R0   # 0x184c
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x1850
        C_MOV            R9, R1   # 0x1854
        MOV_P            R9, 2, R3, R0, R0   # 0x1856
        AND              R3, R9, R10, R0   # 0x185a
        OR               R6, R3, R14, R0   # 0x185e
        C_MOV            R3, R6   # 0x1862
        C_FMUL           R3, R7   # 0x1864
        FFMA_F0          R8, R4, R3, R6   # 0x1866
        FFMA_ACC_F0      R3, R8, R7   # 0x186a
        ADDI             R7, R3, -1   # 0x186c
        FSUB             R8, R3, R7, R0   # 0x1870
        MOVI48           R12, 1056964608   # 0x1874
        C_FMUL           R8, R12   # 0x187a
        FFMA_F0          R10, R4, R3, R6   # 0x187c
        FFMA_F0          R2, R2, R8, R10   # 0x1880
        ANDI             R8, R3, 1   # 0x1884
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1888
        C_MOV            R8, R3   # 0x188c
        MOV_P            R8, 1, R7, R0, R0   # 0x188e
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1892
        C_MOV            R11, R3   # 0x1896
        MOV_P            R11, 0, R8, R0, R0   # 0x1898
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x189c
        MOV_P            R11, 0, R7, R0, R0   # 0x18a0
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x18a4
        C_MOV            R8, R3   # 0x18a8
        MOV_P            R8, 0, R11, R0, R0   # 0x18aa
        ADDI             R2, R3, 1   # 0x18ae
        FSUB             R3, R2, R3, R0   # 0x18b2
        C_FMUL           R3, R12   # 0x18b6
        C_MOV            R7, R8   # 0x18b8
        MOV_P            R7, 1, R2, R0, R0   # 0x18ba
        FFMA_F0          R3, R4, R3, R10   # 0x18be
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x18c2
        C_MOV            R11, R8   # 0x18c6
        MOV_P            R11, 0, R7, R0, R0   # 0x18c8
        MOVI             R12, 0   # 0x18cc
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x18d0
        MOV_P            R11, 0, R2, R0, R0   # 0x18d4
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x18d8
        MOVI48           R10, 8388608   # 0x18dc
        MOV_P            R8, 0, R11, R0, R0   # 0x18e2
        SHRI             R2, R5, 23   # 0x18e6
        MOVI             R3, 0   # 0x18ea
        MOVI             R7, 24   # 0x18ee
        LD_PRED_LOCAL    1, 196   # 0x18f2
        MOV_P            R3, 0, R7, R0, R0   # 0x18f6
        SUB              R2, R3, R2, R0   # 0x18fa
        SHRI             R3, R9, 23   # 0x18fe
        MOVI             R5, 0   # 0x1902
        MOV_P            R5, 2, R7, R0, R0   # 0x1906
        C_SUB            R3, R5   # 0x190a
        ADD              R2, R3, R2, R0   # 0x190c
        SHRI             R3, R8, 23   # 0x1910
        ADD              R2, R3, R2, R0   # 0x1914
        MOVI             R9, 1   # 0x1918
        SUB              R3, R9, R2, R0   # 0x191c
        SETP_LT_NP       P0, R0, R7, R3   # 0x1920
        ST_PRED_LOCAL    1, 196   # 0x1924
        MOV_P            R3, 0, R7, R0, R0   # 0x1928
        FFMA_F0          R5, R4, R8, R6   # 0x192c
        MOVI48           R4, 8388607   # 0x1930
        AND              R6, R8, R4, R0   # 0x1936
        ADDI             R4, R3, -1   # 0x193a
        SHL              R4, R9, R4, R0   # 0x193e
        SHL              R7, R9, R3, R0   # 0x1942
        ADDI             R7, R7, -1   # 0x1946
        OR               R8, R6, R10, R0   # 0x194a
        AND              R7, R8, R7, R0   # 0x194e
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1952
        ST_PRED_LOCAL    1, 200   # 0x1956
        SETP_EQ_NP       P0, R0, R7, R4   # 0x195a
        ST_PRED_LOCAL    1, 204   # 0x195e
        SHR              R4, R8, R3, R0   # 0x1962
        ANDI             R3, R4, 1   # 0x1966
        SETP_NE_NPI      P0, R0, R3, 0   # 0x196a
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x196e
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1972
        PAND             P0, 2, 0   # 0x1976
        POR              P0, 1, 0   # 0x1978
        LD_PRED_LOCAL    2, 200   # 0x197a
        PAND             P0, 1, 0   # 0x197e
        ADDI             R2, R2, -127   # 0x1980
        SHLI             R3, R2, 23   # 0x1984
        C_OR             R3, R6   # 0x1988
        LD_PRED_LOCAL    2, 196   # 0x198a
        POR              P0, 1, 0   # 0x198e
        C_ADD            R3, R14   # 0x1990
        ADDI_P           R4, 0, R4, 1   # 0x1992
        LD_PRED_LOCAL    1, 196   # 0x1996
        MOV_P            R4, 0, R12, R0, R0   # 0x199a
        MOVI48           R5, 4294967169   # 0x199e
        SETP_LT_NP       P0, R0, R5, R2   # 0x19a4
        MOVI             R5, 0   # 0x19a8
        MOV_P            R4, 0, R3, R0, R0   # 0x19ac
        MOVI             R3, 127   # 0x19b0
        SETP_LT_NP       P0, R0, R3, R2   # 0x19b4
        MOVI48           R3, 2139095040   # 0x19b8
        MOV_P            R4, 0, R3, R0, R0   # 0x19be
        SETP_EQ_NP       P0, R0, R13, R3   # 0x19c2
        MOV_P            R4, 0, R5, R0, R0   # 0x19c6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x19ca
        MOV_P            R4, 1, R5, R0, R0   # 0x19ce
        LD_LOCAL         R2, 28   # 0x19d2
        C_XOR            R0, R2   # 0x19d6
        MOVI48           R2, 2147483648   # 0x19d8
        C_AND            R0, R2   # 0x19de
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x19e0
        MOV_P            R4, 1, R3, R0, R0   # 0x19e4
        SETP_EQ_NP       P1, R0, R1, R3   # 0x19e8
        MOV_P            R4, 1, R3, R0, R0   # 0x19ec
        C_OR             R4, R0   # 0x19f0
        C_MOV            R0, R4   # 0x19f2
        MOVI48           R2, 2147483647   # 0x19f4
        MOV_P            R0, 0, R2, R0, R0   # 0x19fa
        MOV_P            R4, 1, R0, R0, R0   # 0x19fe
        OR               R0, R1, R13, R0   # 0x1a02
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1a06
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1a0a
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x1a0e
        MOVI48           R0, 2147483647   # 0x1a12
        MOV_P            R4, 2, R0, R0, R0   # 0x1a18
        MOV_P            R4, 1, R0, R0, R0   # 0x1a1c
        MOV_P            R4, 0, R0, R0, R0   # 0x1a20
        MOVI             R0, 2   # 0x1a24
        LD_LOCAL         R1, 40   # 0x1a28
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1a2c
        LD_PRED_LOCAL    2, 28   # 0x1a30
        BRA_PRED         0, L1c8a   # 0x1a34
        BRA              L1c92   # 0x1a38
L1a3c:  MOVI48           R8, 8388608   # 0x1a3c
        LD_LOCAL         R13, 64   # 0x1a42
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x1a46
        ST_PRED_LOCAL    1, 196   # 0x1a4a
        C_MOV            R5, R13   # 0x1a4e
        LD_LOCAL         R0, 108   # 0x1a50
        MOV_P            R5, 0, R0, R0, R0   # 0x1a54
        MOVI48           R0, 8388607   # 0x1a58
        AND              R0, R5, R0, R0   # 0x1a5e
        MOVI48           R10, 8388607   # 0x1a62
        OR               R2, R0, R14, R0   # 0x1a68
        RCP_F32          R0, R2, R0, R0   # 0x1a6c
        FNEG_F0          R4, R2, R0, R0   # 0x1a70
        FFMA_F0          R1, R4, R0, R14   # 0x1a74
        FFMA_ACC_F0      R0, R0, R1   # 0x1a78
        LD_LOCAL         R1, 16   # 0x1a7a
        FSUB             R1, R14, R1, R0   # 0x1a7e
        FABS_F0          R3, R1, R0, R0   # 0x1a82
        MOVI48           R6, 1266679808   # 0x1a86
        C_FMUL           R3, R6   # 0x1a8c
        FFMA_F0          R6, R4, R0, R14   # 0x1a8e
        FFMA_F0          R7, R0, R6, R0   # 0x1a92
        MOVI48           R0, 2147483647   # 0x1a96
        AND              R0, R1, R0, R0   # 0x1a9c
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x1aa0
        C_MOV            R9, R0   # 0x1aa4
        MOV_P            R9, 2, R3, R0, R0   # 0x1aa6
        AND              R3, R9, R10, R0   # 0x1aaa
        OR               R6, R3, R14, R0   # 0x1aae
        C_MOV            R3, R6   # 0x1ab2
        C_FMUL           R3, R7   # 0x1ab4
        FFMA_F0          R8, R4, R3, R6   # 0x1ab6
        FFMA_ACC_F0      R3, R8, R7   # 0x1aba
        ADDI             R7, R3, -1   # 0x1abc
        FSUB             R8, R3, R7, R0   # 0x1ac0
        MOVI48           R12, 1056964608   # 0x1ac4
        C_FMUL           R8, R12   # 0x1aca
        FFMA_F0          R10, R4, R3, R6   # 0x1acc
        FFMA_F0          R2, R2, R8, R10   # 0x1ad0
        ANDI             R8, R3, 1   # 0x1ad4
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1ad8
        C_MOV            R8, R3   # 0x1adc
        MOV_P            R8, 1, R7, R0, R0   # 0x1ade
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1ae2
        C_MOV            R11, R3   # 0x1ae6
        MOV_P            R11, 0, R8, R0, R0   # 0x1ae8
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1aec
        MOV_P            R11, 0, R7, R0, R0   # 0x1af0
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1af4
        C_MOV            R8, R3   # 0x1af8
        MOV_P            R8, 0, R11, R0, R0   # 0x1afa
        ADDI             R2, R3, 1   # 0x1afe
        FSUB             R3, R2, R3, R0   # 0x1b02
        C_FMUL           R3, R12   # 0x1b06
        C_MOV            R7, R8   # 0x1b08
        MOV_P            R7, 1, R2, R0, R0   # 0x1b0a
        FFMA_F0          R3, R4, R3, R10   # 0x1b0e
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1b12
        C_MOV            R11, R8   # 0x1b16
        MOV_P            R11, 0, R7, R0, R0   # 0x1b18
        MOVI             R12, 0   # 0x1b1c
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1b20
        MOV_P            R11, 0, R2, R0, R0   # 0x1b24
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1b28
        MOVI48           R10, 8388608   # 0x1b2c
        MOV_P            R8, 0, R11, R0, R0   # 0x1b32
        SHRI             R2, R5, 23   # 0x1b36
        MOVI             R3, 0   # 0x1b3a
        MOVI             R7, 24   # 0x1b3e
        LD_PRED_LOCAL    1, 196   # 0x1b42
        MOV_P            R3, 0, R7, R0, R0   # 0x1b46
        SUB              R2, R3, R2, R0   # 0x1b4a
        SHRI             R3, R9, 23   # 0x1b4e
        MOVI             R5, 0   # 0x1b52
        MOV_P            R5, 2, R7, R0, R0   # 0x1b56
        C_SUB            R3, R5   # 0x1b5a
        ADD              R2, R3, R2, R0   # 0x1b5c
        SHRI             R3, R8, 23   # 0x1b60
        ADD              R2, R3, R2, R0   # 0x1b64
        MOVI             R9, 1   # 0x1b68
        SUB              R3, R9, R2, R0   # 0x1b6c
        SETP_LT_NP       P0, R0, R7, R3   # 0x1b70
        ST_PRED_LOCAL    1, 196   # 0x1b74
        MOV_P            R3, 0, R7, R0, R0   # 0x1b78
        FFMA_F0          R5, R4, R8, R6   # 0x1b7c
        MOVI48           R4, 8388607   # 0x1b80
        AND              R6, R8, R4, R0   # 0x1b86
        ADDI             R4, R3, -1   # 0x1b8a
        SHL              R4, R9, R4, R0   # 0x1b8e
        SHL              R7, R9, R3, R0   # 0x1b92
        ADDI             R7, R7, -1   # 0x1b96
        OR               R8, R6, R10, R0   # 0x1b9a
        AND              R7, R8, R7, R0   # 0x1b9e
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1ba2
        ST_PRED_LOCAL    1, 200   # 0x1ba6
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1baa
        ST_PRED_LOCAL    1, 204   # 0x1bae
        SHR              R4, R8, R3, R0   # 0x1bb2
        ANDI             R3, R4, 1   # 0x1bb6
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1bba
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1bbe
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1bc2
        PAND             P0, 2, 0   # 0x1bc6
        POR              P0, 1, 0   # 0x1bc8
        LD_PRED_LOCAL    2, 200   # 0x1bca
        PAND             P0, 1, 0   # 0x1bce
        ADDI             R2, R2, -127   # 0x1bd0
        SHLI             R3, R2, 23   # 0x1bd4
        C_OR             R3, R6   # 0x1bd8
        LD_PRED_LOCAL    2, 196   # 0x1bda
        POR              P0, 1, 0   # 0x1bde
        C_ADD            R3, R14   # 0x1be0
        ADDI_P           R4, 0, R4, 1   # 0x1be2
        LD_PRED_LOCAL    1, 196   # 0x1be6
        MOV_P            R4, 0, R12, R0, R0   # 0x1bea
        MOVI48           R5, 4294967169   # 0x1bee
        SETP_LT_NP       P0, R0, R5, R2   # 0x1bf4
        MOVI             R5, 0   # 0x1bf8
        MOV_P            R4, 0, R3, R0, R0   # 0x1bfc
        MOVI             R3, 127   # 0x1c00
        SETP_LT_NP       P0, R0, R3, R2   # 0x1c04
        MOVI48           R3, 2139095040   # 0x1c08
        MOV_P            R4, 0, R3, R0, R0   # 0x1c0e
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1c12
        MOV_P            R4, 0, R5, R0, R0   # 0x1c16
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1c1a
        MOV_P            R4, 1, R5, R0, R0   # 0x1c1e
        LD_LOCAL         R2, 28   # 0x1c22
        C_XOR            R1, R2   # 0x1c26
        MOVI48           R2, 2147483648   # 0x1c28
        C_AND            R1, R2   # 0x1c2e
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1c30
        MOV_P            R4, 1, R3, R0, R0   # 0x1c34
        SETP_EQ_NP       P1, R0, R0, R3   # 0x1c38
        MOV_P            R4, 1, R3, R0, R0   # 0x1c3c
        C_OR             R4, R1   # 0x1c40
        C_MOV            R1, R4   # 0x1c42
        MOVI48           R2, 2147483647   # 0x1c44
        MOV_P            R1, 0, R2, R0, R0   # 0x1c4a
        MOV_P            R4, 1, R1, R0, R0   # 0x1c4e
        OR               R1, R0, R13, R0   # 0x1c52
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x1c56
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1c5a
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1c5e
        MOVI48           R0, 2147483647   # 0x1c62
        MOV_P            R4, 2, R0, R0, R0   # 0x1c68
        MOV_P            R4, 1, R0, R0, R0   # 0x1c6c
        MOV_P            R4, 0, R0, R0, R0   # 0x1c70
        LD_LOCAL         R0, 40   # 0x1c74
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x1c78
        LD_PRED_LOCAL    2, 28   # 0x1c7c
        PXOR             P0, 0, 1   # 0x1c80
        MOVI             R0, 3   # 0x1c82
        BRA_PRED         0, L1c92   # 0x1c86
L1c8a:  ST_LOCAL         R4, 40   # 0x1c8a
        ST_LOCAL         R0, 48   # 0x1c8e
L1c92:  LD_LOCAL         R0, 24   # 0x1c92
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1c96
        PXOR             P0, 0, 1   # 0x1c9a
        BRA_PRED         0, L1ef6   # 0x1c9c
        MOVI48           R0, 3212836864   # 0x1ca0
        LD_LOCAL         R1, 12   # 0x1ca6
        FSUB             R0, R0, R1, R0   # 0x1caa
        LD_LOCAL         R13, 56   # 0x1cae
        SETP_LT_U_NP     P0, R0, R13, R10   # 0x1cb2
        ST_PRED_LOCAL    1, 196   # 0x1cb6
        C_MOV            R5, R13   # 0x1cba
        LD_LOCAL         R1, 104   # 0x1cbc
        MOV_P            R5, 0, R1, R0, R0   # 0x1cc0
        MOVI48           R1, 8388607   # 0x1cc4
        AND              R1, R5, R1, R0   # 0x1cca
        MOVI48           R8, 8388607   # 0x1cce
        OR               R2, R1, R14, R0   # 0x1cd4
        RCP_F32          R1, R2, R0, R0   # 0x1cd8
        FNEG_F0          R4, R2, R0, R0   # 0x1cdc
        FFMA_F0          R3, R4, R1, R14   # 0x1ce0
        FFMA_ACC_F0      R1, R1, R3   # 0x1ce4
        FABS_F0          R3, R0, R0, R0   # 0x1ce6
        MOVI48           R6, 1266679808   # 0x1cea
        C_FMUL           R3, R6   # 0x1cf0
        FFMA_F0          R6, R4, R1, R14   # 0x1cf2
        FFMA_F0          R7, R1, R6, R1   # 0x1cf6
        MOVI48           R1, 2147483647   # 0x1cfa
        AND              R1, R0, R1, R0   # 0x1d00
        SETP_LT_U_NP     P2, R0, R1, R10   # 0x1d04
        C_MOV            R9, R1   # 0x1d08
        MOV_P            R9, 2, R3, R0, R0   # 0x1d0a
        AND              R3, R9, R8, R0   # 0x1d0e
        OR               R6, R3, R14, R0   # 0x1d12
        C_MOV            R3, R6   # 0x1d16
        C_FMUL           R3, R7   # 0x1d18
        FFMA_F0          R8, R4, R3, R6   # 0x1d1a
        FFMA_ACC_F0      R3, R8, R7   # 0x1d1e
        ADDI             R7, R3, -1   # 0x1d20
        FSUB             R8, R3, R7, R0   # 0x1d24
        MOVI48           R12, 1056964608   # 0x1d28
        C_FMUL           R8, R12   # 0x1d2e
        FFMA_F0          R10, R4, R3, R6   # 0x1d30
        FFMA_F0          R2, R2, R8, R10   # 0x1d34
        ANDI             R8, R3, 1   # 0x1d38
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1d3c
        C_MOV            R8, R3   # 0x1d40
        MOV_P            R8, 1, R7, R0, R0   # 0x1d42
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1d46
        C_MOV            R11, R3   # 0x1d4a
        MOV_P            R11, 0, R8, R0, R0   # 0x1d4c
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1d50
        MOV_P            R11, 0, R7, R0, R0   # 0x1d54
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1d58
        C_MOV            R8, R3   # 0x1d5c
        MOV_P            R8, 0, R11, R0, R0   # 0x1d5e
        ADDI             R2, R3, 1   # 0x1d62
        FSUB             R3, R2, R3, R0   # 0x1d66
        C_FMUL           R3, R12   # 0x1d6a
        C_MOV            R7, R8   # 0x1d6c
        MOV_P            R7, 1, R2, R0, R0   # 0x1d6e
        FFMA_F0          R3, R4, R3, R10   # 0x1d72
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1d76
        C_MOV            R11, R8   # 0x1d7a
        MOV_P            R11, 0, R7, R0, R0   # 0x1d7c
        MOVI             R12, 0   # 0x1d80
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1d84
        MOV_P            R11, 0, R2, R0, R0   # 0x1d88
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1d8c
        MOVI48           R10, 8388608   # 0x1d90
        MOV_P            R8, 0, R11, R0, R0   # 0x1d96
        SHRI             R2, R5, 23   # 0x1d9a
        MOVI             R3, 0   # 0x1d9e
        MOVI             R11, 24   # 0x1da2
        LD_PRED_LOCAL    1, 196   # 0x1da6
        MOV_P            R3, 0, R11, R0, R0   # 0x1daa
        SUB              R2, R3, R2, R0   # 0x1dae
        SHRI             R3, R9, 23   # 0x1db2
        MOVI             R5, 0   # 0x1db6
        MOV_P            R5, 2, R11, R0, R0   # 0x1dba
        C_SUB            R3, R5   # 0x1dbe
        ADD              R2, R3, R2, R0   # 0x1dc0
        SHRI             R3, R8, 23   # 0x1dc4
        ADD              R2, R3, R2, R0   # 0x1dc8
        MOVI             R7, 1   # 0x1dcc
        SUB              R3, R7, R2, R0   # 0x1dd0
        SETP_LT_NP       P0, R0, R11, R3   # 0x1dd4
        ST_PRED_LOCAL    1, 196   # 0x1dd8
        MOV_P            R3, 0, R11, R0, R0   # 0x1ddc
        FFMA_F0          R5, R4, R8, R6   # 0x1de0
        MOVI48           R4, 8388607   # 0x1de4
        AND              R6, R8, R4, R0   # 0x1dea
        ADDI             R4, R3, -1   # 0x1dee
        SHL              R4, R7, R4, R0   # 0x1df2
        C_SHL            R7, R3   # 0x1df6
        ADDI             R7, R7, -1   # 0x1df8
        OR               R8, R6, R10, R0   # 0x1dfc
        AND              R7, R8, R7, R0   # 0x1e00
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1e04
        ST_PRED_LOCAL    1, 200   # 0x1e08
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1e0c
        ST_PRED_LOCAL    1, 204   # 0x1e10
        SHR              R4, R8, R3, R0   # 0x1e14
        ANDI             R3, R4, 1   # 0x1e18
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1e1c
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1e20
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1e24
        PAND             P0, 2, 0   # 0x1e28
        POR              P0, 1, 0   # 0x1e2a
        LD_PRED_LOCAL    2, 200   # 0x1e2c
        PAND             P0, 1, 0   # 0x1e30
        ADDI             R2, R2, -127   # 0x1e32
        SHLI             R3, R2, 23   # 0x1e36
        C_OR             R3, R6   # 0x1e3a
        LD_PRED_LOCAL    2, 196   # 0x1e3c
        POR              P0, 1, 0   # 0x1e40
        C_ADD            R3, R14   # 0x1e42
        ADDI_P           R4, 0, R4, 1   # 0x1e44
        LD_PRED_LOCAL    1, 196   # 0x1e48
        MOV_P            R4, 0, R12, R0, R0   # 0x1e4c
        MOVI48           R5, 4294967169   # 0x1e50
        SETP_LT_NP       P0, R0, R5, R2   # 0x1e56
        MOVI             R5, 0   # 0x1e5a
        MOV_P            R4, 0, R3, R0, R0   # 0x1e5e
        MOVI             R3, 127   # 0x1e62
        SETP_LT_NP       P0, R0, R3, R2   # 0x1e66
        MOVI48           R3, 2139095040   # 0x1e6a
        MOV_P            R4, 0, R3, R0, R0   # 0x1e70
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1e74
        MOV_P            R4, 0, R5, R0, R0   # 0x1e78
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e7c
        MOV_P            R4, 1, R5, R0, R0   # 0x1e80
        LD_LOCAL         R5, 24   # 0x1e84
        C_XOR            R0, R5   # 0x1e88
        MOVI48           R2, 2147483648   # 0x1e8a
        C_AND            R0, R2   # 0x1e90
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1e92
        MOV_P            R4, 1, R3, R0, R0   # 0x1e96
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1e9a
        MOV_P            R4, 1, R3, R0, R0   # 0x1e9e
        OR               R0, R4, R0, R0   # 0x1ea2
        C_MOV            R2, R0   # 0x1ea6
        MOVI48           R4, 2147483647   # 0x1ea8
        MOV_P            R2, 0, R4, R0, R0   # 0x1eae
        MOV_P            R0, 1, R2, R0, R0   # 0x1eb2
        OR               R2, R1, R13, R0   # 0x1eb6
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1eba
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1ebe
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1ec2
        MOVI48           R1, 2147483647   # 0x1ec6
        MOV_P            R0, 2, R1, R0, R0   # 0x1ecc
        MOV_P            R0, 1, R1, R0, R0   # 0x1ed0
        MOV_P            R0, 0, R1, R0, R0   # 0x1ed4
        MOVI             R1, 4   # 0x1ed8
        LD_LOCAL         R2, 40   # 0x1edc
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1ee0
        LD_PRED_LOCAL    2, 28   # 0x1ee4
        C_MOV            R2, R5   # 0x1ee8
        LD_LOCAL         R7, 48   # 0x1eea
        BRA_PRED         0, L214a   # 0x1eee
        BRA              L2150   # 0x1ef2
L1ef6:  MOVI48           R0, 1082130432   # 0x1ef6
        LD_LOCAL         R1, 12   # 0x1efc
        FSUB             R0, R0, R1, R0   # 0x1f00
        LD_LOCAL         R13, 56   # 0x1f04
        SETP_LT_U_NP     P0, R0, R13, R10   # 0x1f08
        ST_PRED_LOCAL    1, 196   # 0x1f0c
        C_MOV            R5, R13   # 0x1f10
        LD_LOCAL         R1, 104   # 0x1f12
        MOV_P            R5, 0, R1, R0, R0   # 0x1f16
        MOVI48           R1, 8388607   # 0x1f1a
        AND              R1, R5, R1, R0   # 0x1f20
        MOVI48           R8, 8388607   # 0x1f24
        OR               R2, R1, R14, R0   # 0x1f2a
        RCP_F32          R1, R2, R0, R0   # 0x1f2e
        FNEG_F0          R4, R2, R0, R0   # 0x1f32
        FFMA_F0          R3, R4, R1, R14   # 0x1f36
        FFMA_ACC_F0      R1, R1, R3   # 0x1f3a
        FABS_F0          R3, R0, R0, R0   # 0x1f3c
        MOVI48           R6, 1266679808   # 0x1f40
        C_FMUL           R3, R6   # 0x1f46
        FFMA_F0          R6, R4, R1, R14   # 0x1f48
        FFMA_F0          R7, R1, R6, R1   # 0x1f4c
        MOVI48           R1, 2147483647   # 0x1f50
        AND              R1, R0, R1, R0   # 0x1f56
        SETP_LT_U_NP     P2, R0, R1, R10   # 0x1f5a
        C_MOV            R9, R1   # 0x1f5e
        MOV_P            R9, 2, R3, R0, R0   # 0x1f60
        AND              R3, R9, R8, R0   # 0x1f64
        OR               R6, R3, R14, R0   # 0x1f68
        C_MOV            R3, R6   # 0x1f6c
        C_FMUL           R3, R7   # 0x1f6e
        FFMA_F0          R8, R4, R3, R6   # 0x1f70
        FFMA_ACC_F0      R3, R8, R7   # 0x1f74
        ADDI             R7, R3, -1   # 0x1f76
        FSUB             R8, R3, R7, R0   # 0x1f7a
        MOVI48           R12, 1056964608   # 0x1f7e
        C_FMUL           R8, R12   # 0x1f84
        FFMA_F0          R10, R4, R3, R6   # 0x1f86
        FFMA_F0          R2, R2, R8, R10   # 0x1f8a
        ANDI             R8, R3, 1   # 0x1f8e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1f92
        C_MOV            R8, R3   # 0x1f96
        MOV_P            R8, 1, R7, R0, R0   # 0x1f98
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1f9c
        C_MOV            R11, R3   # 0x1fa0
        MOV_P            R11, 0, R8, R0, R0   # 0x1fa2
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1fa6
        MOV_P            R11, 0, R7, R0, R0   # 0x1faa
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1fae
        C_MOV            R8, R3   # 0x1fb2
        MOV_P            R8, 0, R11, R0, R0   # 0x1fb4
        ADDI             R2, R3, 1   # 0x1fb8
        FSUB             R3, R2, R3, R0   # 0x1fbc
        C_FMUL           R3, R12   # 0x1fc0
        C_MOV            R7, R8   # 0x1fc2
        MOV_P            R7, 1, R2, R0, R0   # 0x1fc4
        FFMA_F0          R3, R4, R3, R10   # 0x1fc8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1fcc
        C_MOV            R11, R8   # 0x1fd0
        MOV_P            R11, 0, R7, R0, R0   # 0x1fd2
        MOVI             R12, 0   # 0x1fd6
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1fda
        MOV_P            R11, 0, R2, R0, R0   # 0x1fde
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1fe2
        MOVI48           R10, 8388608   # 0x1fe6
        MOV_P            R8, 0, R11, R0, R0   # 0x1fec
        SHRI             R2, R5, 23   # 0x1ff0
        MOVI             R3, 0   # 0x1ff4
        MOVI             R11, 24   # 0x1ff8
        LD_PRED_LOCAL    1, 196   # 0x1ffc
        MOV_P            R3, 0, R11, R0, R0   # 0x2000
        SUB              R2, R3, R2, R0   # 0x2004
        SHRI             R3, R9, 23   # 0x2008
        MOVI             R5, 0   # 0x200c
        MOV_P            R5, 2, R11, R0, R0   # 0x2010
        C_SUB            R3, R5   # 0x2014
        ADD              R2, R3, R2, R0   # 0x2016
        SHRI             R3, R8, 23   # 0x201a
        ADD              R2, R3, R2, R0   # 0x201e
        MOVI             R7, 1   # 0x2022
        SUB              R3, R7, R2, R0   # 0x2026
        SETP_LT_NP       P0, R0, R11, R3   # 0x202a
        ST_PRED_LOCAL    1, 196   # 0x202e
        MOV_P            R3, 0, R11, R0, R0   # 0x2032
        FFMA_F0          R5, R4, R8, R6   # 0x2036
        MOVI48           R4, 8388607   # 0x203a
        AND              R6, R8, R4, R0   # 0x2040
        ADDI             R4, R3, -1   # 0x2044
        SHL              R4, R7, R4, R0   # 0x2048
        C_SHL            R7, R3   # 0x204c
        ADDI             R7, R7, -1   # 0x204e
        OR               R8, R6, R10, R0   # 0x2052
        AND              R7, R8, R7, R0   # 0x2056
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x205a
        ST_PRED_LOCAL    1, 200   # 0x205e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x2062
        ST_PRED_LOCAL    1, 204   # 0x2066
        SHR              R4, R8, R3, R0   # 0x206a
        ANDI             R3, R4, 1   # 0x206e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2072
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x2076
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x207a
        PAND             P0, 2, 0   # 0x207e
        POR              P0, 1, 0   # 0x2080
        LD_PRED_LOCAL    2, 200   # 0x2082
        PAND             P0, 1, 0   # 0x2086
        ADDI             R2, R2, -127   # 0x2088
        SHLI             R3, R2, 23   # 0x208c
        C_OR             R3, R6   # 0x2090
        LD_PRED_LOCAL    2, 196   # 0x2092
        POR              P0, 1, 0   # 0x2096
        C_ADD            R3, R14   # 0x2098
        ADDI_P           R4, 0, R4, 1   # 0x209a
        LD_PRED_LOCAL    1, 196   # 0x209e
        MOV_P            R4, 0, R12, R0, R0   # 0x20a2
        MOVI48           R5, 4294967169   # 0x20a6
        SETP_LT_NP       P0, R0, R5, R2   # 0x20ac
        MOVI             R5, 0   # 0x20b0
        MOV_P            R4, 0, R3, R0, R0   # 0x20b4
        MOVI             R3, 127   # 0x20b8
        SETP_LT_NP       P0, R0, R3, R2   # 0x20bc
        MOVI48           R3, 2139095040   # 0x20c0
        MOV_P            R4, 0, R3, R0, R0   # 0x20c6
        SETP_EQ_NP       P0, R0, R13, R3   # 0x20ca
        MOV_P            R4, 0, R5, R0, R0   # 0x20ce
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x20d2
        MOV_P            R4, 1, R5, R0, R0   # 0x20d6
        LD_LOCAL         R5, 24   # 0x20da
        C_XOR            R0, R5   # 0x20de
        MOVI48           R2, 2147483648   # 0x20e0
        C_AND            R0, R2   # 0x20e6
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x20e8
        MOV_P            R4, 1, R3, R0, R0   # 0x20ec
        SETP_EQ_NP       P1, R0, R1, R3   # 0x20f0
        MOV_P            R4, 1, R3, R0, R0   # 0x20f4
        OR               R0, R4, R0, R0   # 0x20f8
        C_MOV            R2, R0   # 0x20fc
        MOVI48           R4, 2147483647   # 0x20fe
        MOV_P            R2, 0, R4, R0, R0   # 0x2104
        MOV_P            R0, 1, R2, R0, R0   # 0x2108
        OR               R2, R1, R13, R0   # 0x210c
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x2110
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x2114
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x2118
        MOVI48           R1, 2147483647   # 0x211c
        MOV_P            R0, 2, R1, R0, R0   # 0x2122
        MOV_P            R0, 1, R1, R0, R0   # 0x2126
        MOV_P            R0, 0, R1, R0, R0   # 0x212a
        LD_LOCAL         R1, 40   # 0x212e
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x2132
        LD_PRED_LOCAL    2, 28   # 0x2136
        PXOR             P0, 0, 1   # 0x213a
        MOVI             R1, 5   # 0x213c
        C_MOV            R2, R5   # 0x2140
        LD_LOCAL         R7, 48   # 0x2142
        BRA_PRED         0, L2150   # 0x2146
L214a:  ST_LOCAL         R0, 40   # 0x214a
        C_MOV            R7, R1   # 0x214e
L2150:  MOVI             R1, 2   # 0x2150
        SETP_LT_NP       P0, R0, R1, R7   # 0x2154
        LD_LOCAL         R13, 72   # 0x2158
        LD_LOCAL         R14, 76   # 0x215c
        LD_LOCAL         R8, 80   # 0x2160
        LD_LOCAL         R9, 84   # 0x2164
        LD_LOCAL         R3, 28   # 0x2168
        BRA_PRED         0, L2190   # 0x216c
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2170
        BRA_PRED         0, L21c8   # 0x2174
        SETP_EQ_NPI      P0, R0, R7, 1   # 0x2178
        BRA_PRED         0, L2200   # 0x217c
        SETP_EQ_NPI      P0, R0, R7, 2   # 0x2180
        BRA_PRED         4, L2228   # 0x2184
        MOVI48           R14, 1065353216   # 0x2188
        C_BRA            L21ea   # 0x218e
L2190:  SETP_EQ_NPI      P0, R0, R7, 3   # 0x2190
        BRA_PRED         0, L21e4   # 0x2194
        SETP_EQ_NPI      P0, R0, R7, 4   # 0x2198
        BRA_PRED         0, L2fbc   # 0x219c
        SETP_EQ_NPI      P0, R0, R7, 5   # 0x21a0
        BRA_PRED         4, L2228   # 0x21a4
        MOVI48           R8, 3212836864   # 0x21a8
        MOVI             R9, 0   # 0x21ae
        MOVI             R0, 0   # 0x21b2
        ST_LOCAL         R0, 120   # 0x21b6
        ST_LOCAL         R0, 124   # 0x21ba
        MOVI             R13, 0   # 0x21be
        MOVI             R14, 0   # 0x21c2
        C_BRA            L2228   # 0x21c6
L21c8:  MOVI             R14, 0   # 0x21c8
        MOVI48           R13, 1065353216   # 0x21cc
        MOVI48           R0, 1048576000   # 0x21d2
        ST_LOCAL         R0, 120   # 0x21d8
        MOVI48           R9, 1061158912   # 0x21dc
        C_BRA            L2220   # 0x21e2
L21e4:  MOVI48           R14, 3212836864   # 0x21e4
L21ea:  MOVI             R13, 0   # 0x21ea
        MOVI48           R9, 1061158912   # 0x21ee
        MOVI48           R0, 1061158912   # 0x21f4
        ST_LOCAL         R0, 120   # 0x21fa
        C_BRA            L2220   # 0x21fe
L2200:  MOVI             R14, 0   # 0x2200
        MOVI48           R13, 3212836864   # 0x2204
        MOVI48           R0, 1061158912   # 0x220a
        ST_LOCAL         R0, 120   # 0x2210
        MOVI48           R9, 1048576000   # 0x2214
        MOVI48           R0, 1048576000   # 0x221a
L2220:  ST_LOCAL         R0, 124   # 0x2220
        MOVI             R8, 0   # 0x2224
L2228:  LD_LOCAL         R0, 12   # 0x2228
        LD_LOCAL         R4, 40   # 0x222c
        FFMA_F0          R6, R2, R4, R0   # 0x2230
        LD_LOCAL         R0, 16   # 0x2234
        FFMA_F0          R5, R3, R4, R0   # 0x2238
        LD_LOCAL         R0, 20   # 0x223c
        LD_LOCAL         R2, 36   # 0x2240
        FFMA_F0          R4, R2, R4, R0   # 0x2244
        MOVI48           R0, 4294967295   # 0x2248
        SETP_LT_NP       P0, R0, R0, R7   # 0x224e
        ST_LOCAL         R4, 48   # 0x2252
        ST_LOCAL         R5, 52   # 0x2256
        ST_LOCAL         R6, 56   # 0x225a
        BRA_PRED         4, L227a   # 0x225e
        MOVI             R0, 0   # 0x2262
        ST_LOCAL         R0, 40   # 0x2266
        MOVI             R4, 0   # 0x226a
        MOVI             R7, 0   # 0x226e
        MOVI             R6, 0   # 0x2272
        BRA              L2542   # 0x2276
L227a:  LD_GLOBAL        R0, R1, 28   # 0x227a
        LD_LOCAL         R1, 44   # 0x227e
        ST_LOCAL         R1, 44   # 0x2282
        MULI             R1, R1, 40   # 0x2286
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x228a
        FSUB             R3, R6, R2, R0   # 0x228e
        ST_LOCAL         R3, 80   # 0x2292
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x2296
        FSUB             R5, R5, R2, R0   # 0x229a
        ST_LOCAL         R5, 76   # 0x229e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x22a2
        FSUB             R2, R4, R2, R0   # 0x22a6
        ST_LOCAL         R2, 72   # 0x22aa
        C_FMUL           R2, R2   # 0x22ae
        FFMA_ACC_F0      R2, R5, R5   # 0x22b0
        FFMA_F0          R5, R3, R3, R2   # 0x22b2
        C_MOV            R2, R5   # 0x22b6
        MOVI48           R9, 1266679808   # 0x22b8
        C_FMUL           R2, R9   # 0x22be
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x22c0
        C_MOV            R3, R5   # 0x22c4
        MOV_P            R3, 0, R2, R0, R0   # 0x22c6
        MOVI             R2, 0   # 0x22ca
        MOV_P            R2, 0, R11, R0, R0   # 0x22ce
        SHRI             R4, R3, 23   # 0x22d2
        SUB              R2, R4, R2, R0   # 0x22d6
        MOVI48           R13, 8388607   # 0x22da
        C_AND            R3, R13   # 0x22e0
        ADDI             R2, R2, -127   # 0x22e2
        ANDI             R4, R2, 1   # 0x22e6
        SHLI             R4, R4, 23   # 0x22ea
        OR               R3, R4, R3, R0   # 0x22ee
        MOVI48           R11, 2139095040   # 0x22f2
        MOVI48           R14, 1065353216   # 0x22f8
        C_ADD            R3, R14   # 0x22fe
        RSQRT_F32        R4, R3, R0, R0   # 0x2300
        C_MOV            R6, R3   # 0x2304
        C_FMUL           R6, R4   # 0x2306
        MOVI48           R12, 1056964608   # 0x2308
        C_FMUL           R4, R12   # 0x230e
        FNEG_F0          R7, R6, R0, R0   # 0x2310
        FFMA_F0          R7, R7, R4, R12   # 0x2314
        FFMA_ACC_F0      R6, R6, R7   # 0x2318
        FNEG_F0          R8, R6, R0, R0   # 0x231a
        FFMA_ACC_F0      R3, R8, R6   # 0x231e
        FFMA_ACC_F0      R4, R4, R7   # 0x2320
        FFMA_F0          R3, R3, R4, R6   # 0x2322
        ANDI             R2, R2, 1022   # 0x2326
        SHLI             R2, R2, 22   # 0x232a
        ADD              R4, R3, R2, R0   # 0x232e
        SETP_EQ_NP       P0, R0, R5, R11   # 0x2332
        MOV_P            R4, 0, R5, R0, R0   # 0x2336
        MOVI48           R6, 2147483647   # 0x233a
        AND              R2, R5, R6, R0   # 0x2340
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2344
        MOV_P            R4, 0, R5, R0, R0   # 0x2348
        SETP_LT_NPI      P0, R0, R5, 0   # 0x234c
        C_MOV            R3, R4   # 0x2350
        MOV_P            R3, 0, R6, R0, R0   # 0x2352
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2356
        MOV_P            R4, 0, R3, R0, R0   # 0x235a
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x235e
        MOV_P            R4, 0, R6, R0, R0   # 0x2362
        AND              R5, R4, R6, R0   # 0x2366
        C_MOV            R2, R5   # 0x236a
        C_FMUL           R2, R9   # 0x236c
        SETP_LT_U_NP     P1, R0, R5, R10   # 0x236e
        C_MOV            R7, R5   # 0x2372
        MOV_P            R7, 1, R2, R0, R0   # 0x2374
        AND              R2, R7, R13, R0   # 0x2378
        C_OR             R2, R14   # 0x237c
        RCP_F32          R3, R2, R0, R0   # 0x237e
        FNEG_F0          R6, R2, R0, R0   # 0x2382
        FFMA_F0          R8, R6, R3, R14   # 0x2386
        FFMA_ACC_F0      R3, R3, R8   # 0x238a
        FFMA_F0          R8, R6, R3, R14   # 0x238c
        FFMA_ACC_F0      R3, R3, R8   # 0x2390
        FFMA_F0          R8, R6, R3, R14   # 0x2392
        FFMA_ACC_F0      R3, R8, R3   # 0x2396
        ADDI             R8, R3, -1   # 0x2398
        FSUB             R9, R3, R8, R0   # 0x239c
        C_FMUL           R9, R12   # 0x23a0
        FFMA_F0          R10, R6, R3, R14   # 0x23a2
        FFMA_F0          R2, R2, R9, R10   # 0x23a6
        ANDI             R9, R3, 1   # 0x23aa
        SETP_NE_NPI      P0, R0, R9, 0   # 0x23ae
        C_MOV            R9, R3   # 0x23b2
        MOV_P            R9, 0, R8, R0, R0   # 0x23b4
        MOVI             R13, 24   # 0x23b8
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x23bc
        C_MOV            R11, R3   # 0x23c0
        MOV_P            R11, 2, R9, R0, R0   # 0x23c2
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x23c6
        MOV_P            R11, 2, R8, R0, R0   # 0x23ca
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x23ce
        C_MOV            R2, R3   # 0x23d2
        MOV_P            R2, 2, R11, R0, R0   # 0x23d4
        ADDI             R8, R3, 1   # 0x23d8
        FSUB             R3, R8, R3, R0   # 0x23dc
        C_FMUL           R3, R12   # 0x23e0
        C_MOV            R9, R2   # 0x23e2
        MOV_P            R9, 0, R8, R0, R0   # 0x23e4
        FFMA_F0          R3, R6, R3, R10   # 0x23e8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x23ec
        C_MOV            R11, R2   # 0x23f0
        MOV_P            R11, 0, R9, R0, R0   # 0x23f2
        MOVI             R12, 0   # 0x23f6
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x23fa
        MOV_P            R11, 0, R8, R0, R0   # 0x23fe
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x2402
        MOV_P            R2, 0, R11, R0, R0   # 0x2406
        SHRI             R3, R7, 23   # 0x240a
        MOVI             R7, 0   # 0x240e
        MOV_P            R7, 1, R13, R0, R0   # 0x2412
        SUB              R3, R7, R3, R0   # 0x2416
        SHRI             R7, R2, 23   # 0x241a
        C_ADD            R7, R3   # 0x241e
        MOVI48           R3, 4294967170   # 0x2420
        C_SUB            R3, R7   # 0x2426
        SETP_LT_NP       P0, R0, R13, R3   # 0x2428
        ST_PRED_LOCAL    1, 196   # 0x242c
        MOV_P            R3, 0, R13, R0, R0   # 0x2430
        FFMA_F0          R8, R6, R2, R14   # 0x2434
        MOVI48           R6, 8388607   # 0x2438
        C_AND            R2, R6   # 0x243e
        ADDI             R6, R3, -1   # 0x2440
        MOVI             R10, 1   # 0x2444
        SHL              R9, R10, R6, R0   # 0x2448
        C_SHL            R10, R3   # 0x244c
        MOVI48           R6, 8388608   # 0x244e
        OR               R11, R2, R6, R0   # 0x2454
        SHR              R6, R11, R3, R0   # 0x2458
        ADDI             R3, R10, -1   # 0x245c
        AND              R3, R11, R3, R0   # 0x2460
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x2464
        ST_PRED_LOCAL    1, 200   # 0x2468
        SETP_EQ_NP       P0, R0, R3, R9   # 0x246c
        ST_PRED_LOCAL    1, 204   # 0x2470
        SHLI             R3, R7, 23   # 0x2474
        OR               R2, R3, R2, R0   # 0x2478
        ANDI             R3, R6, 1   # 0x247c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2480
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x2484
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x2488
        PAND             P0, 2, 0   # 0x248c
        POR              P0, 1, 0   # 0x248e
        LD_PRED_LOCAL    2, 28   # 0x2490
        LD_PRED_LOCAL    4, 196   # 0x2494
        PAND             P0, 2, 0   # 0x2498
        C_ADD            R2, R14   # 0x249a
        LD_LOCAL         R14, 76   # 0x249c
        LD_LOCAL         R13, 72   # 0x24a0
        MOVI48           R9, 2139095040   # 0x24a4
        MOVI             R8, 127   # 0x24aa
        MOVI48           R3, 4294967169   # 0x24ae
        LD_PRED_LOCAL    4, 192   # 0x24b4
        POR              P0, 2, 0   # 0x24b8
        ADDI_P           R6, 0, R6, 1   # 0x24ba
        LD_PRED_LOCAL    1, 196   # 0x24be
        MOV_P            R6, 0, R12, R0, R0   # 0x24c2
        SETP_LT_NP       P0, R0, R3, R7   # 0x24c6
        MOV_P            R6, 0, R2, R0, R0   # 0x24ca
        SETP_LT_NP       P0, R0, R8, R7   # 0x24ce
        LD_LOCAL         R8, 80   # 0x24d2
        MOV_P            R6, 0, R9, R0, R0   # 0x24d6
        SETP_EQ_NP       P0, R0, R5, R9   # 0x24da
        MOV_P            R6, 0, R12, R0, R0   # 0x24de
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x24e2
        MOV_P            R6, 0, R9, R0, R0   # 0x24e6
        SETP_LT_U_NP     P0, R0, R9, R5   # 0x24ea
        MOVI48           R2, 2147483648   # 0x24ee
        AND              R2, R4, R2, R0   # 0x24f4
        OR               R2, R6, R2, R0   # 0x24f8
        MOVI48           R3, 2147483647   # 0x24fc
        MOV_P            R2, 0, R3, R0, R0   # 0x2502
        LD_LOCAL         R3, 44   # 0x2506
        C_SHLI           R3, 2   # 0x250a
        ADDI             R3, R3, 2560   # 0x250c
        LD_GLOBAL_IDX    R6, R0, R1, 0, 36   # 0x2510
        LD_GLOBAL_IDX    R7, R0, R1, 0, 32   # 0x2514
        LD_GLOBAL_IDX    R4, R0, R1, 0, 28   # 0x2518
        LD_GLOBAL_IDX    R5, R0, R1, 0, 24   # 0x251c
        ST_LOCAL         R5, 124   # 0x2520
        LD_GLOBAL_IDX    R5, R0, R1, 0, 20   # 0x2524
        ST_LOCAL         R5, 120   # 0x2528
        LD_GLOBAL_IDX    R9, R0, R1, 0, 16   # 0x252c
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x2530
        ST_LOCAL         R0, 40   # 0x2534
        LD_LOCAL         R3, 28   # 0x2538
        C_FMUL           R8, R2   # 0x253c
        C_FMUL           R14, R2   # 0x253e
        C_FMUL           R13, R2   # 0x2540
L2542:  LD_LOCAL         R1, 132   # 0x2542
        C_FMUL           R1, R7   # 0x2546
        LD_LOCAL         R7, 136   # 0x2548
        C_FMUL           R7, R4   # 0x254c
        LD_LOCAL         R2, 128   # 0x254e
        C_FMUL           R2, R6   # 0x2552
        SETP_LT_F_NP     P0, R0, R12, R4   # 0x2554
        MOVI             R11, 2   # 0x2558
        ST_LOCAL         R8, 80   # 0x255c
        ST_LOCAL         R13, 72   # 0x2560
        ST_LOCAL         R14, 76   # 0x2564
        BRA_PRED         4, L257c   # 0x2568
        MOVI48           R14, 1266679808   # 0x256c
        MOVI48           R5, 1065353216   # 0x2572
        BRA              L3a76   # 0x2578
L257c:  ST_LOCAL         R7, 104   # 0x257c
        LD_LOCAL         R0, 36   # 0x2580
        C_FMUL           R0, R13   # 0x2584
        FFMA_ACC_F0      R0, R14, R3   # 0x2586
        LD_LOCAL         R7, 24   # 0x2588
        FFMA_F0          R5, R8, R7, R0   # 0x258c
        SETP_LT_F_NPI    P0, R0, R5, 0   # 0x2590
        FNEG_F0          R4, R8, R0, R0   # 0x2594
        MOV_P            R4, 0, R8, R0, R0   # 0x2598
        FNEG_F0          R12, R14, R0, R0   # 0x259c
        MOV_P            R12, 0, R14, R0, R0   # 0x25a0
        FNEG_F0          R6, R13, R0, R0   # 0x25a4
        MOV_P            R6, 0, R13, R0, R0   # 0x25a8
        LD_LOCAL         R0, 88   # 0x25ac
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x25b0
        ST_LOCAL         R1, 64   # 0x25b4
        ST_LOCAL         R2, 68   # 0x25b8
        BRA_PRED         0, L282c   # 0x25bc
        ST_LOCAL         R5, 116   # 0x25c0
        ST_LOCAL         R4, 44   # 0x25c4
        LD_LOCAL         R5, 120   # 0x25c8
        LD_LOCAL         R1, 124   # 0x25cc
        SETP_LT_F_NP     P0, R0, R1, R5   # 0x25d0
        C_MOV            R0, R1   # 0x25d4
        MOV_P            R0, 0, R5, R0, R0   # 0x25d6
        SETP_LT_F_NP     P0, R0, R1, R9   # 0x25da
        C_MOV            R2, R0   # 0x25de
        MOV_P            R2, 0, R9, R0, R0   # 0x25e0
        SETP_LT_F_NP     P0, R0, R5, R9   # 0x25e4
        MOV_P            R0, 0, R2, R0, R0   # 0x25e8
        LD_LOCAL         R3, 140   # 0x25ec
        C_MOV            R2, R3   # 0x25f0
        C_SHLI           R2, 13   # 0x25f2
        C_XOR            R2, R3   # 0x25f4
        SHRI             R3, R2, 17   # 0x25f6
        XOR              R2, R3, R2, R0   # 0x25fa
        C_MOV            R3, R2   # 0x25fe
        C_SHLI           R3, 5   # 0x2600
        XOR              R2, R3, R2, R0   # 0x2602
        ST_LOCAL         R2, 140   # 0x2606
        C_SHRI           R2, 8   # 0x260a
        CVT_F32_U32      R4, R2, R0, R0   # 0x260c
        MOVI48           R2, 864026624   # 0x2610
        C_FMUL           R4, R2   # 0x2616
        SETP_LE_F_NP     P0, R0, R0, R4   # 0x2618
        BRA_PRED         0, L2818   # 0x261c
        FABS_F0          R2, R0, R0, R0   # 0x2620
        MOVI48           R3, 1266679808   # 0x2624
        C_FMUL           R2, R3   # 0x262a
        MOVI48           R3, 2147483647   # 0x262c
        ST_LOCAL         R9, 84   # 0x2632
        AND              R9, R0, R3, R0   # 0x2636
        MOVI48           R3, 8388608   # 0x263a
        SETP_LT_U_NP     P1, R0, R9, R3   # 0x2640
        C_MOV            R11, R9   # 0x2644
        MOV_P            R11, 1, R2, R0, R0   # 0x2646
        MOVI48           R2, 8388607   # 0x264a
        AND              R2, R11, R2, R0   # 0x2650
        MOVI48           R7, 1065353216   # 0x2654
        C_OR             R2, R7   # 0x265a
        RCP_F32          R3, R2, R0, R0   # 0x265c
        ST_LOCAL         R6, 112   # 0x2660
        FNEG_F0          R6, R2, R0, R0   # 0x2664
        FFMA_F0          R8, R6, R3, R7   # 0x2668
        FFMA_ACC_F0      R3, R3, R8   # 0x266c
        FFMA_F0          R8, R6, R3, R7   # 0x266e
        FFMA_ACC_F0      R3, R3, R8   # 0x2672
        FFMA_F0          R8, R6, R3, R7   # 0x2674
        FFMA_ACC_F0      R3, R8, R3   # 0x2678
        ADDI             R8, R3, -1   # 0x267a
        FSUB             R10, R3, R8, R0   # 0x267e
        MOVI48           R14, 1056964608   # 0x2682
        C_FMUL           R10, R14   # 0x2688
        ST_LOCAL         R12, 108   # 0x268a
        FFMA_F0          R12, R6, R3, R7   # 0x268e
        FFMA_F0          R2, R2, R10, R12   # 0x2692
        ANDI             R10, R3, 1   # 0x2696
        SETP_NE_NPI      P0, R0, R10, 0   # 0x269a
        C_MOV            R10, R3   # 0x269e
        MOV_P            R10, 0, R8, R0, R0   # 0x26a0
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x26a4
        C_MOV            R13, R3   # 0x26a8
        MOV_P            R13, 2, R10, R0, R0   # 0x26aa
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x26ae
        MOV_P            R13, 2, R8, R0, R0   # 0x26b2
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x26b6
        C_MOV            R2, R3   # 0x26ba
        MOV_P            R2, 2, R13, R0, R0   # 0x26bc
        ADDI             R8, R3, 1   # 0x26c0
        FSUB             R3, R8, R3, R0   # 0x26c4
        C_FMUL           R3, R14   # 0x26c8
        C_MOV            R10, R2   # 0x26ca
        MOV_P            R10, 0, R8, R0, R0   # 0x26cc
        FFMA_F0          R3, R6, R3, R12   # 0x26d0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x26d4
        C_MOV            R13, R2   # 0x26d8
        MOV_P            R13, 0, R10, R0, R0   # 0x26da
        MOVI             R10, 0   # 0x26de
        SETP_LT_F_NP     P0, R0, R10, R3   # 0x26e2
        MOV_P            R13, 0, R8, R0, R0   # 0x26e6
        SETP_LT_F_NP     P0, R0, R10, R12   # 0x26ea
        MOV_P            R2, 0, R13, R0, R0   # 0x26ee
        SHRI             R3, R11, 23   # 0x26f2
        MOVI             R11, 0   # 0x26f6
        MOVI             R8, 0   # 0x26fa
        MOVI             R12, 24   # 0x26fe
        MOV_P            R8, 1, R12, R0, R0   # 0x2702
        SUB              R3, R8, R3, R0   # 0x2706
        SHRI             R8, R2, 23   # 0x270a
        C_ADD            R8, R3   # 0x270e
        MOVI48           R3, 4294967170   # 0x2710
        C_SUB            R3, R8   # 0x2716
        SETP_LT_NP       P0, R0, R12, R3   # 0x2718
        ST_PRED_LOCAL    1, 196   # 0x271c
        MOV_P            R3, 0, R12, R0, R0   # 0x2720
        FFMA_F0          R10, R6, R2, R7   # 0x2724
        MOVI48           R6, 8388607   # 0x2728
        C_AND            R2, R6   # 0x272e
        ADDI             R6, R3, -1   # 0x2730
        MOVI             R13, 1   # 0x2734
        SHL              R12, R13, R6, R0   # 0x2738
        C_SHL            R13, R3   # 0x273c
        MOVI48           R6, 8388608   # 0x273e
        OR               R14, R2, R6, R0   # 0x2744
        SHR              R6, R14, R3, R0   # 0x2748
        ADDI             R3, R13, -1   # 0x274c
        AND              R3, R14, R3, R0   # 0x2750
        MOVI48           R14, 4294967169   # 0x2754
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x275a
        ST_PRED_LOCAL    1, 200   # 0x275e
        SETP_EQ_NP       P0, R0, R3, R12   # 0x2762
        ST_PRED_LOCAL    1, 204   # 0x2766
        LD_LOCAL         R12, 108   # 0x276a
        SHLI             R3, R8, 23   # 0x276e
        OR               R2, R3, R2, R0   # 0x2772
        ANDI             R3, R6, 1   # 0x2776
        SETP_NE_NPI      P0, R0, R3, 0   # 0x277a
        MOVI             R3, 0   # 0x277e
        SETP_LT_F_NP     P1, R0, R3, R10   # 0x2782
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x2786
        PAND             P0, 2, 0   # 0x278a
        POR              P0, 1, 0   # 0x278c
        LD_PRED_LOCAL    2, 28   # 0x278e
        LD_PRED_LOCAL    4, 196   # 0x2792
        PAND             P0, 2, 0   # 0x2796
        C_ADD            R2, R7   # 0x2798
        LD_PRED_LOCAL    4, 192   # 0x279a
        POR              P0, 2, 0   # 0x279e
        ADDI_P           R6, 0, R6, 1   # 0x27a0
        LD_PRED_LOCAL    1, 196   # 0x27a4
        MOV_P            R6, 0, R11, R0, R0   # 0x27a8
        SETP_LT_NP       P0, R0, R14, R8   # 0x27ac
        LD_LOCAL         R14, 76   # 0x27b0
        LD_LOCAL         R13, 72   # 0x27b4
        MOVI48           R7, 2139095040   # 0x27b8
        MOVI             R3, 127   # 0x27be
        MOV_P            R6, 0, R2, R0, R0   # 0x27c2
        SETP_LT_NP       P0, R0, R3, R8   # 0x27c6
        LD_LOCAL         R8, 80   # 0x27ca
        MOV_P            R6, 0, R7, R0, R0   # 0x27ce
        SETP_EQ_NP       P0, R0, R9, R7   # 0x27d2
        MOV_P            R6, 0, R11, R0, R0   # 0x27d6
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x27da
        MOV_P            R6, 0, R7, R0, R0   # 0x27de
        SETP_LT_U_NP     P0, R0, R7, R9   # 0x27e2
        LD_LOCAL         R7, 24   # 0x27e6
        LD_LOCAL         R9, 84   # 0x27ea
        MOVI48           R2, 2147483648   # 0x27ee
        AND              R2, R0, R2, R0   # 0x27f4
        OR               R2, R6, R2, R0   # 0x27f8
        LD_LOCAL         R6, 112   # 0x27fc
        MOVI48           R3, 2147483647   # 0x2800
        MOV_P            R2, 0, R3, R0, R0   # 0x2806
        C_FMUL           R9, R2   # 0x280a
        C_FMUL           R5, R2   # 0x280c
        ST_LOCAL         R5, 120   # 0x280e
        C_FMUL           R1, R2   # 0x2812
        ST_LOCAL         R1, 124   # 0x2814
L2818:  SETP_LE_F_NP     P0, R0, R0, R4   # 0x2818
        LD_LOCAL         R3, 28   # 0x281c
        LD_LOCAL         R4, 44   # 0x2820
        LD_LOCAL         R5, 116   # 0x2824
        BRA_PRED         0, L3026   # 0x2828
L282c:  LD_LOCAL         R0, 128   # 0x282c
        LD_LOCAL         R1, 124   # 0x2830
        C_FMUL           R0, R1   # 0x2834
        ST_LOCAL         R0, 128   # 0x2836
        LD_LOCAL         R0, 132   # 0x283a
        LD_LOCAL         R2, 120   # 0x283e
        C_FMUL           R0, R2   # 0x2842
        ST_LOCAL         R0, 132   # 0x2844
        LD_LOCAL         R0, 136   # 0x2848
        C_FMUL           R0, R9   # 0x284c
        ST_LOCAL         R0, 136   # 0x284e
        LD_LOCAL         R1, 40   # 0x2852
        SETP_EQ_NPI      P0, R0, R1, 1   # 0x2856
        BRA_PRED         0, L2fe2   # 0x285a
        ST_LOCAL         R12, 108   # 0x285e
        SETP_NE_NPI      P0, R0, R1, 0   # 0x2862
        BRA_PRED         0, L3042   # 0x2866
        ST_LOCAL         R4, 44   # 0x286a
        C_MOV            R12, R6   # 0x286e
        ST_LOCAL         R9, 84   # 0x2870
        MOVI48           R4, 1065353216   # 0x2874
        MOVI48           R5, 864026624   # 0x287a
        MOVI48           R6, 3212836864   # 0x2880
        LD_LOCAL         R7, 140   # 0x2886
L288a:  C_MOV            R0, R7   # 0x288a
        C_SHLI           R0, 13   # 0x288c
        C_XOR            R0, R7   # 0x288e
        SHRI             R1, R0, 17   # 0x2890
        XOR              R0, R1, R0, R0   # 0x2894
        C_MOV            R1, R0   # 0x2898
        C_SHLI           R1, 5   # 0x289a
        XOR              R0, R1, R0, R0   # 0x289c
        C_MOV            R1, R0   # 0x28a0
        C_SHLI           R1, 13   # 0x28a2
        C_XOR            R1, R0   # 0x28a4
        SHRI             R2, R1, 17   # 0x28a6
        XOR              R1, R2, R1, R0   # 0x28aa
        C_MOV            R2, R1   # 0x28ae
        C_SHLI           R2, 5   # 0x28b0
        XOR              R7, R2, R1, R0   # 0x28b2
        C_SHRI           R0, 8   # 0x28b6
        C_MOV            R1, R7   # 0x28b8
        C_SHRI           R1, 8   # 0x28ba
        CVT_F32_U32      R1, R1, R0, R0   # 0x28bc
        CVT_F32_U32      R2, R0, R0, R0   # 0x28c0
        C_FMUL           R1, R5   # 0x28c4
        C_FMUL           R2, R5   # 0x28c6
        C_FADD           R1, R1   # 0x28c8
        C_FADD           R2, R2   # 0x28ca
        C_FADD           R1, R6   # 0x28cc
        C_FADD           R2, R6   # 0x28ce
        C_MOV            R0, R1   # 0x28d0
        C_FMUL           R0, R0   # 0x28d2
        FFMA_ACC_F0      R0, R2, R2   # 0x28d4
        SETP_LE_F_NP     P0, R0, R4, R0   # 0x28d6
        BRA_PRED         0, L288a   # 0x28da
        ST_LOCAL         R7, 140   # 0x28de
        FSUB             R8, R4, R0, R0   # 0x28e2
        C_MOV            R0, R8   # 0x28e6
        MOVI48           R3, 1266679808   # 0x28e8
        C_FMUL           R0, R3   # 0x28ee
        MOVI48           R3, 8388608   # 0x28f0
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x28f6
        C_MOV            R3, R8   # 0x28fa
        MOV_P            R3, 0, R0, R0, R0   # 0x28fc
        MOVI             R11, 0   # 0x2900
        MOVI             R0, 0   # 0x2904
        MOVI             R14, 24   # 0x2908
        MOV_P            R0, 0, R14, R0, R0   # 0x290c
        SHRI             R4, R3, 23   # 0x2910
        SUB              R0, R4, R0, R0   # 0x2914
        MOVI48           R7, 8388607   # 0x2918
        C_AND            R3, R7   # 0x291e
        ADDI             R5, R0, -127   # 0x2920
        ANDI             R0, R5, 1   # 0x2924
        SHLI             R0, R0, 23   # 0x2928
        C_OR             R0, R3   # 0x292c
        MOVI48           R3, 1065353216   # 0x292e
        C_ADD            R0, R3   # 0x2934
        RSQRT_F32        R3, R0, R0, R0   # 0x2936
        C_MOV            R4, R0   # 0x293a
        C_FMUL           R4, R3   # 0x293c
        MOVI48           R9, 1056964608   # 0x293e
        C_FMUL           R3, R9   # 0x2944
        FNEG_F0          R6, R4, R0, R0   # 0x2946
        FFMA_F0          R6, R6, R3, R9   # 0x294a
        FFMA_ACC_F0      R4, R4, R6   # 0x294e
        FNEG_F0          R9, R4, R0, R0   # 0x2950
        FFMA_ACC_F0      R0, R9, R4   # 0x2954
        FFMA_ACC_F0      R3, R3, R6   # 0x2956
        FFMA_F0          R0, R0, R3, R4   # 0x2958
        ST_LOCAL         R0, 20   # 0x295c
        FABS_F0          R0, R13, R0, R0   # 0x2960
        MOVI48           R3, 1036831949   # 0x2964
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x296a
        MOVI48           R3, 1065353216   # 0x296e
        MOVI             R13, 0   # 0x2974
        MOV_P            R3, 0, R13, R0, R0   # 0x2978
        MOVI             R4, 0   # 0x297c
        MOVI48           R0, 1065353216   # 0x2980
        MOV_P            R4, 0, R0, R0, R0   # 0x2986
        C_MOV            R0, R4   # 0x298a
        ST_LOCAL         R12, 112   # 0x298c
        C_FMUL           R0, R12   # 0x2990
        C_MOV            R9, R3   # 0x2992
        LD_LOCAL         R6, 108   # 0x2994
        C_FMUL           R9, R6   # 0x2998
        FSUB             R10, R9, R0, R0   # 0x299a
        ST_LOCAL         R10, 16   # 0x299e
        LD_LOCAL         R0, 44   # 0x29a2
        C_FMUL           R3, R0   # 0x29a6
        C_MOV            R9, R12   # 0x29a8
        C_FMUL           R9, R13   # 0x29aa
        FSUB             R3, R9, R3, R0   # 0x29ac
        ST_LOCAL         R3, 12   # 0x29b0
        C_FMUL           R4, R0   # 0x29b4
        C_MOV            R9, R6   # 0x29b6
        C_FMUL           R9, R13   # 0x29b8
        FSUB             R4, R4, R9, R0   # 0x29ba
        C_MOV            R9, R4   # 0x29be
        C_FMUL           R9, R9   # 0x29c0
        FFMA_ACC_F0      R9, R3, R3   # 0x29c2
        FFMA_ACC_F0      R9, R10, R10   # 0x29c4
        C_MOV            R10, R9   # 0x29c6
        MOVI48           R0, 1266679808   # 0x29c8
        C_FMUL           R10, R0   # 0x29ce
        MOVI48           R0, 8388608   # 0x29d0
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x29d6
        C_MOV            R12, R9   # 0x29da
        MOV_P            R12, 0, R10, R0, R0   # 0x29dc
        MOVI             R10, 0   # 0x29e0
        MOV_P            R10, 0, R14, R0, R0   # 0x29e4
        SHRI             R13, R12, 23   # 0x29e8
        SUB              R10, R13, R10, R0   # 0x29ec
        C_AND            R12, R7   # 0x29f0
        ADDI             R10, R10, -127   # 0x29f2
        ANDI             R13, R10, 1   # 0x29f6
        SHLI             R13, R13, 23   # 0x29fa
        OR               R12, R13, R12, R0   # 0x29fe
        MOVI48           R0, 1065353216   # 0x2a02
        C_ADD            R12, R0   # 0x2a08
        RSQRT_F32        R13, R12, R0, R0   # 0x2a0a
        C_MOV            R14, R12   # 0x2a0e
        C_FMUL           R14, R13   # 0x2a10
        MOVI48           R0, 1056964608   # 0x2a12
        C_FMUL           R13, R0   # 0x2a18
        FNEG_F0          R6, R14, R0, R0   # 0x2a1a
        FFMA_F0          R6, R6, R13, R0   # 0x2a1e
        FFMA_ACC_F0      R14, R14, R6   # 0x2a22
        FNEG_F0          R7, R14, R0, R0   # 0x2a24
        FFMA_F0          R7, R7, R14, R12   # 0x2a28
        FFMA_F0          R6, R13, R6, R13   # 0x2a2c
        FFMA_F0          R7, R7, R6, R14   # 0x2a30
        ANDI             R5, R5, 1022   # 0x2a34
        SHLI             R5, R5, 22   # 0x2a38
        LD_LOCAL         R0, 20   # 0x2a3c
        ADD              R5, R0, R5, R0   # 0x2a40
        MOVI48           R3, 2139095040   # 0x2a44
        SETP_EQ_NP       P0, R0, R8, R3   # 0x2a4a
        MOV_P            R5, 0, R8, R0, R0   # 0x2a4e
        MOVI48           R0, 2147483647   # 0x2a52
        AND              R6, R8, R0, R0   # 0x2a58
        ST_LOCAL         R6, 24   # 0x2a5c
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2a60
        MOV_P            R5, 0, R8, R0, R0   # 0x2a64
        SETP_LT_NPI      P0, R0, R8, 0   # 0x2a68
        C_MOV            R8, R5   # 0x2a6c
        MOV_P            R8, 0, R0, R0, R0   # 0x2a6e
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2a72
        MOV_P            R5, 0, R8, R0, R0   # 0x2a76
        ANDI             R8, R10, 1022   # 0x2a7a
        SHLI             R8, R8, 22   # 0x2a7e
        ADD              R8, R7, R8, R0   # 0x2a82
        SETP_EQ_NP       P0, R0, R9, R3   # 0x2a86
        MOV_P            R8, 0, R9, R0, R0   # 0x2a8a
        AND              R7, R9, R0, R0   # 0x2a8e
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2a92
        MOV_P            R8, 0, R9, R0, R0   # 0x2a96
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2a9a
        C_MOV            R9, R8   # 0x2a9e
        MOV_P            R9, 0, R0, R0, R0   # 0x2aa0
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2aa4
        MOV_P            R8, 0, R9, R0, R0   # 0x2aa8
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x2aac
        MOV_P            R8, 0, R0, R0, R0   # 0x2ab0
        AND              R9, R8, R0, R0   # 0x2ab4
        C_MOV            R7, R9   # 0x2ab8
        MOVI48           R0, 1266679808   # 0x2aba
        C_FMUL           R7, R0   # 0x2ac0
        MOVI48           R0, 8388608   # 0x2ac2
        SETP_LT_U_NP     P1, R0, R9, R0   # 0x2ac8
        C_MOV            R12, R9   # 0x2acc
        MOV_P            R12, 1, R7, R0, R0   # 0x2ace
        MOVI48           R0, 8388607   # 0x2ad2
        AND              R7, R12, R0, R0   # 0x2ad8
        MOVI48           R0, 1065353216   # 0x2adc
        C_OR             R7, R0   # 0x2ae2
        RCP_F32          R13, R7, R0, R0   # 0x2ae4
        FNEG_F0          R10, R7, R0, R0   # 0x2ae8
        FFMA_F0          R14, R10, R13, R0   # 0x2aec
        FFMA_ACC_F0      R13, R13, R14   # 0x2af0
        FFMA_F0          R14, R10, R13, R0   # 0x2af2
        FFMA_ACC_F0      R13, R13, R14   # 0x2af6
        FFMA_F0          R14, R10, R13, R0   # 0x2af8
        FFMA_F0          R14, R14, R13, R13   # 0x2afc
        ADDI             R13, R14, -1   # 0x2b00
        FSUB             R0, R14, R13, R0   # 0x2b04
        MOVI48           R3, 1056964608   # 0x2b08
        C_FMUL           R0, R3   # 0x2b0e
        MOVI48           R3, 1065353216   # 0x2b10
        FFMA_ACC_F0      R3, R10, R14   # 0x2b16
        FFMA_F0          R0, R7, R0, R3   # 0x2b18
        ANDI             R7, R14, 1   # 0x2b1c
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2b20
        C_MOV            R7, R14   # 0x2b24
        MOV_P            R7, 0, R13, R0, R0   # 0x2b26
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x2b2a
        C_MOV            R6, R14   # 0x2b2e
        MOV_P            R6, 2, R7, R0, R0   # 0x2b30
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x2b34
        MOV_P            R6, 2, R13, R0, R0   # 0x2b38
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x2b3c
        C_MOV            R13, R14   # 0x2b40
        MOV_P            R13, 2, R6, R0, R0   # 0x2b42
        ADDI             R0, R14, 1   # 0x2b46
        FSUB             R6, R0, R14, R0   # 0x2b4a
        C_MOV            R7, R13   # 0x2b4e
        MOV_P            R7, 0, R0, R0, R0   # 0x2b50
        MOVI48           R14, 1056964608   # 0x2b54
        C_FMUL           R6, R14   # 0x2b5a
        FFMA_F0          R6, R10, R6, R3   # 0x2b5c
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x2b60
        C_MOV            R14, R13   # 0x2b64
        MOV_P            R14, 0, R7, R0, R0   # 0x2b66
        MOVI             R7, 0   # 0x2b6a
        SETP_LT_F_NP     P0, R0, R7, R6   # 0x2b6e
        MOV_P            R14, 0, R0, R0, R0   # 0x2b72
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x2b76
        MOV_P            R13, 0, R14, R0, R0   # 0x2b7a
        SHRI             R0, R12, 23   # 0x2b7e
        MOVI             R3, 0   # 0x2b82
        MOVI             R6, 24   # 0x2b86
        MOV_P            R3, 1, R6, R0, R0   # 0x2b8a
        SUB              R0, R3, R0, R0   # 0x2b8e
        SHRI             R3, R13, 23   # 0x2b92
        ADD              R12, R3, R0, R0   # 0x2b96
        MOVI48           R0, 4294967170   # 0x2b9a
        C_SUB            R0, R12   # 0x2ba0
        SETP_LT_NP       P0, R0, R6, R0   # 0x2ba2
        ST_PRED_LOCAL    1, 196   # 0x2ba6
        MOV_P            R0, 0, R6, R0, R0   # 0x2baa
        MOVI             R14, 1   # 0x2bae
        SHL              R3, R14, R0, R0   # 0x2bb2
        ADDI             R3, R3, -1   # 0x2bb6
        MOVI48           R6, 1065353216   # 0x2bba
        FFMA_ACC_F0      R6, R10, R13   # 0x2bc0
        MOVI48           R7, 8388607   # 0x2bc2
        AND              R7, R13, R7, R0   # 0x2bc8
        MOVI48           R10, 8388608   # 0x2bcc
        OR               R10, R7, R10, R0   # 0x2bd2
        AND              R3, R10, R3, R0   # 0x2bd6
        C_SHR            R10, R0   # 0x2bda
        ADDI             R0, R0, -1   # 0x2bdc
        SHL              R0, R14, R0, R0   # 0x2be0
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x2be4
        ST_PRED_LOCAL    1, 200   # 0x2be8
        SETP_EQ_NP       P2, R0, R3, R0   # 0x2bec
        SHLI             R0, R12, 23   # 0x2bf0
        C_OR             R0, R7   # 0x2bf4
        ANDI             R3, R10, 1   # 0x2bf6
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2bfa
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2bfe
        PAND             P0, 1, 0   # 0x2c02
        MOVI             R3, 0   # 0x2c04
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x2c08
        POR              P0, 1, 0   # 0x2c0c
        PAND             P0, 2, 0   # 0x2c0e
        LD_PRED_LOCAL    2, 196   # 0x2c10
        POR              P0, 1, 0   # 0x2c14
        ADDI_P           R10, 0, R10, 1   # 0x2c16
        LD_PRED_LOCAL    1, 196   # 0x2c1a
        MOV_P            R10, 0, R11, R0, R0   # 0x2c1e
        MOVI48           R3, 1065353216   # 0x2c22
        C_ADD            R0, R3   # 0x2c28
        MOVI48           R3, 4294967169   # 0x2c2a
        SETP_LT_NP       P0, R0, R3, R12   # 0x2c30
        MOV_P            R10, 0, R0, R0, R0   # 0x2c34
        MOVI             R0, 127   # 0x2c38
        SETP_LT_NP       P0, R0, R0, R12   # 0x2c3c
        MOVI48           R3, 2139095040   # 0x2c40
        MOV_P            R10, 0, R3, R0, R0   # 0x2c46
        SETP_EQ_NP       P0, R0, R9, R3   # 0x2c4a
        MOV_P            R10, 0, R11, R0, R0   # 0x2c4e
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2c52
        MOV_P            R10, 0, R3, R0, R0   # 0x2c56
        MOVI48           R0, 2147483648   # 0x2c5a
        AND              R0, R8, R0, R0   # 0x2c60
        OR               R0, R10, R0, R0   # 0x2c64
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x2c68
        MOVI48           R10, 2139095040   # 0x2c6c
        MOVI48           R3, 2147483647   # 0x2c72
        MOV_P            R0, 0, R3, R0, R0   # 0x2c78
        LD_LOCAL         R12, 16   # 0x2c7c
        C_FMUL           R12, R0   # 0x2c80
        LD_LOCAL         R14, 12   # 0x2c82
        C_FMUL           R14, R0   # 0x2c86
        C_FMUL           R4, R0   # 0x2c88
        LD_LOCAL         R13, 108   # 0x2c8a
        C_MOV            R0, R13   # 0x2c8e
        C_FMUL           R0, R4   # 0x2c90
        LD_LOCAL         R6, 112   # 0x2c92
        C_MOV            R3, R6   # 0x2c96
        C_FMUL           R3, R14   # 0x2c98
        FSUB             R0, R3, R0, R0   # 0x2c9a
        C_MOV            R3, R6   # 0x2c9e
        C_MOV            R8, R6   # 0x2ca0
        C_FMUL           R3, R12   # 0x2ca2
        LD_LOCAL         R7, 44   # 0x2ca4
        C_MOV            R6, R7   # 0x2ca8
        C_FMUL           R6, R4   # 0x2caa
        FSUB             R3, R6, R3, R0   # 0x2cac
        C_MOV            R6, R7   # 0x2cb0
        C_MOV            R9, R7   # 0x2cb2
        C_FMUL           R6, R14   # 0x2cb4
        C_MOV            R7, R13   # 0x2cb6
        C_FMUL           R7, R12   # 0x2cb8
        FSUB             R6, R7, R6, R0   # 0x2cba
        C_FMUL           R12, R2   # 0x2cbe
        C_FMUL           R14, R2   # 0x2cc0
        C_FMUL           R4, R2   # 0x2cc2
        FFMA_F0          R2, R6, R1, R4   # 0x2cc4
        FFMA_F0          R3, R3, R1, R14   # 0x2cc8
        FFMA_F0          R0, R0, R1, R12   # 0x2ccc
        MOVI48           R1, 953267991   # 0x2cd0
        LD_LOCAL         R4, 56   # 0x2cd6
        FFMA_ACC_F0      R4, R9, R1   # 0x2cda
        ST_LOCAL         R4, 12   # 0x2cdc
        LD_LOCAL         R4, 52   # 0x2ce0
        FFMA_ACC_F0      R4, R13, R1   # 0x2ce4
        ST_LOCAL         R4, 16   # 0x2ce6
        LD_LOCAL         R4, 48   # 0x2cea
        FFMA_F0          R1, R8, R1, R4   # 0x2cee
        ST_LOCAL         R1, 20   # 0x2cf2
        LD_LOCAL         R1, 24   # 0x2cf6
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x2cfa
        MOVI48           R1, 2147483647   # 0x2cfe
        MOV_P            R5, 0, R1, R0, R0   # 0x2d04
        FFMA_F0          R12, R9, R5, R0   # 0x2d08
        FFMA_F0          R1, R13, R5, R3   # 0x2d0c
        ST_LOCAL         R1, 28   # 0x2d10
        FFMA_F0          R13, R8, R5, R2   # 0x2d14
        C_MOV            R0, R13   # 0x2d18
        C_FMUL           R0, R0   # 0x2d1a
        FFMA_ACC_F0      R0, R1, R1   # 0x2d1c
        FFMA_F0          R1, R12, R12, R0   # 0x2d1e
        C_MOV            R0, R1   # 0x2d22
        MOVI48           R7, 1266679808   # 0x2d24
        C_FMUL           R0, R7   # 0x2d2a
        MOVI48           R9, 8388608   # 0x2d2c
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x2d32
        C_MOV            R2, R1   # 0x2d36
        MOV_P            R2, 0, R0, R0, R0   # 0x2d38
        MOVI             R0, 0   # 0x2d3c
        MOVI             R3, 24   # 0x2d40
        MOV_P            R0, 0, R3, R0, R0   # 0x2d44
        SHRI             R3, R2, 23   # 0x2d48
        SUB              R0, R3, R0, R0   # 0x2d4c
        MOVI48           R8, 8388607   # 0x2d50
        C_AND            R2, R8   # 0x2d56
        ADDI             R0, R0, -127   # 0x2d58
        ANDI             R3, R0, 1   # 0x2d5c
        SHLI             R3, R3, 23   # 0x2d60
        OR               R2, R3, R2, R0   # 0x2d64
        MOVI48           R3, 1065353216   # 0x2d68
        C_ADD            R2, R3   # 0x2d6e
        RSQRT_F32        R3, R2, R0, R0   # 0x2d70
        C_MOV            R4, R2   # 0x2d74
        C_FMUL           R4, R3   # 0x2d76
        MOVI48           R6, 1056964608   # 0x2d78
        C_FMUL           R3, R6   # 0x2d7e
        FNEG_F0          R5, R4, R0, R0   # 0x2d80
        FFMA_F0          R5, R5, R3, R6   # 0x2d84
        MOVI48           R14, 1056964608   # 0x2d88
        FFMA_ACC_F0      R4, R4, R5   # 0x2d8e
        FNEG_F0          R6, R4, R0, R0   # 0x2d90
        FFMA_ACC_F0      R2, R6, R4   # 0x2d94
        FFMA_ACC_F0      R3, R3, R5   # 0x2d96
        FFMA_F0          R2, R2, R3, R4   # 0x2d98
        ANDI             R0, R0, 1022   # 0x2d9c
        SHLI             R0, R0, 22   # 0x2da0
        ADD              R0, R2, R0, R0   # 0x2da4
        MOVI48           R5, 2139095040   # 0x2da8
        SETP_EQ_NP       P0, R0, R1, R5   # 0x2dae
        MOV_P            R0, 0, R1, R0, R0   # 0x2db2
        MOVI48           R4, 2147483647   # 0x2db6
        AND              R2, R1, R4, R0   # 0x2dbc
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2dc0
        MOV_P            R0, 0, R1, R0, R0   # 0x2dc4
        SETP_LT_NPI      P0, R0, R1, 0   # 0x2dc8
        C_MOV            R1, R0   # 0x2dcc
        MOV_P            R1, 0, R4, R0, R0   # 0x2dce
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2dd2
        MOV_P            R0, 0, R1, R0, R0   # 0x2dd6
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x2dda
        MOV_P            R0, 0, R4, R0, R0   # 0x2dde
        AND              R1, R0, R4, R0   # 0x2de2
        C_MOV            R2, R1   # 0x2de6
        C_FMUL           R2, R7   # 0x2de8
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x2dea
        MOVI48           R10, 8388608   # 0x2dee
        C_MOV            R5, R1   # 0x2df4
        MOV_P            R5, 1, R2, R0, R0   # 0x2df6
        AND              R2, R5, R8, R0   # 0x2dfa
        MOVI48           R3, 1065353216   # 0x2dfe
        C_OR             R2, R3   # 0x2e04
        RCP_F32          R3, R2, R0, R0   # 0x2e06
        FNEG_F0          R4, R2, R0, R0   # 0x2e0a
        MOVI48           R6, 1065353216   # 0x2e0e
        FFMA_ACC_F0      R6, R4, R3   # 0x2e14
        FFMA_ACC_F0      R3, R3, R6   # 0x2e16
        MOVI48           R6, 1065353216   # 0x2e18
        FFMA_ACC_F0      R6, R4, R3   # 0x2e1e
        FFMA_ACC_F0      R3, R3, R6   # 0x2e20
        MOVI48           R6, 1065353216   # 0x2e22
        FFMA_ACC_F0      R6, R4, R3   # 0x2e28
        FFMA_ACC_F0      R3, R6, R3   # 0x2e2a
        ADDI             R6, R3, -1   # 0x2e2c
        FSUB             R7, R3, R6, R0   # 0x2e30
        C_FMUL           R7, R14   # 0x2e34
        MOVI48           R8, 1065353216   # 0x2e36
        FFMA_ACC_F0      R8, R4, R3   # 0x2e3c
        FFMA_F0          R2, R2, R7, R8   # 0x2e3e
        ANDI             R7, R3, 1   # 0x2e42
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2e46
        C_MOV            R7, R3   # 0x2e4a
        MOV_P            R7, 0, R6, R0, R0   # 0x2e4c
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2e50
        C_MOV            R9, R3   # 0x2e54
        MOV_P            R9, 2, R7, R0, R0   # 0x2e56
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2e5a
        MOV_P            R9, 2, R6, R0, R0   # 0x2e5e
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x2e62
        C_MOV            R2, R3   # 0x2e66
        MOV_P            R2, 2, R9, R0, R0   # 0x2e68
        ADDI             R6, R3, 1   # 0x2e6c
        FSUB             R3, R6, R3, R0   # 0x2e70
        C_FMUL           R3, R14   # 0x2e74
        C_MOV            R7, R2   # 0x2e76
        MOV_P            R7, 0, R6, R0, R0   # 0x2e78
        FFMA_F0          R3, R4, R3, R8   # 0x2e7c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x2e80
        C_MOV            R9, R2   # 0x2e84
        MOV_P            R9, 0, R7, R0, R0   # 0x2e86
        MOVI             R7, 0   # 0x2e8a
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x2e8e
        MOV_P            R9, 0, R6, R0, R0   # 0x2e92
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x2e96
        MOV_P            R2, 0, R9, R0, R0   # 0x2e9a
        SHRI             R3, R5, 23   # 0x2e9e
        MOVI             R5, 0   # 0x2ea2
        MOVI             R6, 24   # 0x2ea6
        MOV_P            R5, 1, R6, R0, R0   # 0x2eaa
        SUB              R3, R5, R3, R0   # 0x2eae
        SHRI             R5, R2, 23   # 0x2eb2
        C_ADD            R5, R3   # 0x2eb6
        MOVI48           R3, 4294967170   # 0x2eb8
        C_SUB            R3, R5   # 0x2ebe
        SETP_LT_NP       P0, R0, R6, R3   # 0x2ec0
        ST_PRED_LOCAL    1, 196   # 0x2ec4
        MOVI             R6, 24   # 0x2ec8
        MOV_P            R3, 0, R6, R0, R0   # 0x2ecc
        MOVI48           R6, 1065353216   # 0x2ed0
        FFMA_ACC_F0      R6, R4, R2   # 0x2ed6
        MOVI48           R4, 8388607   # 0x2ed8
        C_AND            R2, R4   # 0x2ede
        ADDI             R4, R3, -1   # 0x2ee0
        MOVI             R8, 1   # 0x2ee4
        SHL              R7, R8, R4, R0   # 0x2ee8
        C_SHL            R8, R3   # 0x2eec
        MOVI48           R14, 1266679808   # 0x2eee
        OR               R9, R2, R10, R0   # 0x2ef4
        SHR              R4, R9, R3, R0   # 0x2ef8
        ADDI             R3, R8, -1   # 0x2efc
        AND              R3, R9, R3, R0   # 0x2f00
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x2f04
        ST_PRED_LOCAL    1, 200   # 0x2f08
        SETP_EQ_NP       P0, R0, R3, R7   # 0x2f0c
        ST_PRED_LOCAL    1, 204   # 0x2f10
        SHLI             R3, R5, 23   # 0x2f14
        OR               R2, R3, R2, R0   # 0x2f18
        ANDI             R3, R4, 1   # 0x2f1c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2f20
        MOVI             R3, 0   # 0x2f24
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x2f28
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x2f2c
        PAND             P0, 2, 0   # 0x2f30
        POR              P0, 1, 0   # 0x2f32
        LD_PRED_LOCAL    2, 200   # 0x2f34
        PAND             P0, 1, 0   # 0x2f38
        MOVI48           R3, 1065353216   # 0x2f3a
        C_ADD            R2, R3   # 0x2f40
        LD_PRED_LOCAL    2, 196   # 0x2f42
        POR              P0, 1, 0   # 0x2f46
        ADDI_P           R4, 0, R4, 1   # 0x2f48
        LD_PRED_LOCAL    1, 196   # 0x2f4c
        MOV_P            R4, 0, R11, R0, R0   # 0x2f50
        MOVI48           R3, 4294967169   # 0x2f54
        SETP_LT_NP       P0, R0, R3, R5   # 0x2f5a
        LD_LOCAL         R3, 28   # 0x2f5e
        MOV_P            R4, 0, R2, R0, R0   # 0x2f62
        MOVI             R2, 127   # 0x2f66
        SETP_LT_NP       P0, R0, R2, R5   # 0x2f6a
        MOVI48           R5, 1065353216   # 0x2f6e
        MOVI48           R6, 2139095040   # 0x2f74
        MOV_P            R4, 0, R6, R0, R0   # 0x2f7a
        SETP_EQ_NP       P0, R0, R1, R6   # 0x2f7e
        MOV_P            R4, 0, R11, R0, R0   # 0x2f82
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2f86
        MOV_P            R4, 0, R6, R0, R0   # 0x2f8a
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x2f8e
        MOVI48           R1, 2147483648   # 0x2f92
        C_AND            R0, R1   # 0x2f98
        OR               R0, R4, R0, R0   # 0x2f9a
        MOVI48           R1, 2147483647   # 0x2f9e
        MOV_P            R0, 0, R1, R0, R0   # 0x2fa4
        C_FMUL           R12, R0   # 0x2fa8
        ST_LOCAL         R12, 24   # 0x2faa
        C_FMUL           R3, R0   # 0x2fae
        C_FMUL           R13, R0   # 0x2fb0
        ST_LOCAL         R13, 36   # 0x2fb2
        LD_LOCAL         R9, 84   # 0x2fb6
        C_BRA            L3032   # 0x2fba
L2fbc:  MOVI48           R8, 1065353216   # 0x2fbc
        MOVI             R13, 0   # 0x2fc2
        MOVI48           R9, 1061158912   # 0x2fc6
        MOVI48           R0, 1061158912   # 0x2fcc
        ST_LOCAL         R0, 120   # 0x2fd2
        ST_LOCAL         R0, 124   # 0x2fd6
        MOVI             R14, 0   # 0x2fda
        BRA              L2228   # 0x2fde
L2fe2:  MOVI48           R0, 953267991   # 0x2fe2
        LD_LOCAL         R1, 56   # 0x2fe8
        FFMA_ACC_F0      R1, R4, R0   # 0x2fec
        ST_LOCAL         R1, 12   # 0x2fee
        LD_LOCAL         R1, 52   # 0x2ff2
        FFMA_ACC_F0      R1, R12, R0   # 0x2ff6
        ST_LOCAL         R1, 16   # 0x2ff8
        LD_LOCAL         R1, 48   # 0x2ffc
        FFMA_F0          R0, R6, R0, R1   # 0x3000
        ST_LOCAL         R0, 20   # 0x3004
        MOVI48           R0, 3221225472   # 0x3008
        C_FMUL           R5, R0   # 0x300e
        FFMA_ACC_F0      R7, R8, R5   # 0x3010
        ST_LOCAL         R7, 24   # 0x3012
        FFMA_ACC_F0      R3, R14, R5   # 0x3016
        LD_LOCAL         R0, 36   # 0x3018
        FFMA_ACC_F0      R0, R13, R5   # 0x301c
        ST_LOCAL         R0, 36   # 0x301e
        MOVI             R11, 0   # 0x3022
L3026:  MOVI48           R14, 1266679808   # 0x3026
        MOVI48           R5, 1065353216   # 0x302c
L3032:  LD_LOCAL         R1, 64   # 0x3032
        LD_LOCAL         R2, 68   # 0x3036
        LD_LOCAL         R7, 104   # 0x303a
        BRA              L3a76   # 0x303e
L3042:  SETP_LT_F_NPI    P0, R0, R5, 0   # 0x3042
        MOVI48           R0, 1074790400   # 0x3046
        MOVI48           R2, 1055100474   # 0x304c
        MOV_P            R0, 0, R2, R0, R0   # 0x3052
        LD_LOCAL         R12, 36   # 0x3056
        C_MOV            R2, R12   # 0x305a
        C_FMUL           R2, R6   # 0x305c
        LD_LOCAL         R11, 108   # 0x305e
        FFMA_ACC_F0      R2, R3, R11   # 0x3062
        FFMA_F0          R10, R7, R4, R2   # 0x3064
        C_MOV            R1, R3   # 0x3068
        C_MOV            R3, R5   # 0x306a
        C_MOV            R2, R4   # 0x306c
        MOVI48           R4, 3221225472   # 0x306e
        C_FMUL           R3, R4   # 0x3074
        FFMA_F0          R4, R8, R3, R7   # 0x3076
        FFMA_ACC_F0      R1, R14, R3   # 0x307a
        ST_LOCAL         R1, 40   # 0x307c
        FFMA_F0          R1, R13, R3, R12   # 0x3080
        ST_LOCAL         R1, 116   # 0x3084
        ST_LOCAL         R10, 12   # 0x3088
        C_FMUL           R10, R10   # 0x308c
        C_MOV            R1, R5   # 0x308e
        MOVI48           R5, 1065353216   # 0x3090
        FSUB             R3, R5, R10, R0   # 0x3096
        C_FMUL           R0, R3   # 0x309a
        FSUB             R3, R5, R0, R0   # 0x309c
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x30a0
        PXOR             P0, 0, 1   # 0x30a4
        BRA_PRED         4, L375a   # 0x30a6
        ST_LOCAL         R4, 156   # 0x30aa
        ST_LOCAL         R2, 44   # 0x30ae
        ST_LOCAL         R6, 112   # 0x30b2
        ST_LOCAL         R9, 84   # 0x30b6
        C_MOV            R0, R3   # 0x30ba
        C_MOV            R10, R1   # 0x30bc
        MOVI48           R1, 1266679808   # 0x30be
        C_FMUL           R0, R1   # 0x30c4
        C_MOV            R1, R3   # 0x30c6
        MOVI48           R2, 8388608   # 0x30c8
        SETP_LT_U_NP     P0, R0, R1, R2   # 0x30ce
        C_MOV            R3, R1   # 0x30d2
        MOV_P            R3, 0, R0, R0, R0   # 0x30d4
        MOVI             R0, 0   # 0x30d8
        MOVI             R2, 24   # 0x30dc
        MOV_P            R0, 0, R2, R0, R0   # 0x30e0
        SHRI             R4, R3, 23   # 0x30e4
        SUB              R0, R4, R0, R0   # 0x30e8
        MOVI48           R2, 8388607   # 0x30ec
        C_AND            R3, R2   # 0x30f2
        ADDI             R0, R0, -127   # 0x30f4
        ANDI             R4, R0, 1   # 0x30f8
        SHLI             R4, R4, 23   # 0x30fc
        OR               R3, R4, R3, R0   # 0x3100
        C_ADD            R3, R5   # 0x3104
        RSQRT_F32        R4, R3, R0, R0   # 0x3106
        C_MOV            R5, R3   # 0x310a
        C_FMUL           R5, R4   # 0x310c
        MOVI48           R2, 1056964608   # 0x310e
        C_FMUL           R4, R2   # 0x3114
        FNEG_F0          R6, R5, R0, R0   # 0x3116
        FFMA_F0          R6, R6, R4, R2   # 0x311a
        FFMA_ACC_F0      R5, R5, R6   # 0x311e
        C_MOV            R9, R7   # 0x3120
        FNEG_F0          R7, R5, R0, R0   # 0x3122
        FFMA_ACC_F0      R3, R7, R5   # 0x3126
        FFMA_ACC_F0      R4, R4, R6   # 0x3128
        FFMA_F0          R3, R3, R4, R5   # 0x312a
        ANDI             R0, R0, 1022   # 0x312e
        SHLI             R0, R0, 22   # 0x3132
        ADD              R0, R3, R0, R0   # 0x3136
        MOVI48           R2, 2139095040   # 0x313a
        SETP_EQ_NP       P0, R0, R1, R2   # 0x3140
        MOV_P            R0, 0, R1, R0, R0   # 0x3144
        MOVI48           R11, 2147483647   # 0x3148
        AND              R3, R1, R11, R0   # 0x314e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x3152
        MOV_P            R0, 0, R1, R0, R0   # 0x3156
        ST_LOCAL         R1, 144   # 0x315a
        SETP_LT_NPI      P0, R0, R1, 0   # 0x315e
        C_MOV            R4, R0   # 0x3162
        MOV_P            R4, 0, R11, R0, R0   # 0x3164
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3168
        MOV_P            R0, 0, R4, R0, R0   # 0x316c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x3170
        MOVI48           R1, 1069547520   # 0x3174
        MOVI48           R4, 1059760811   # 0x317a
        MOV_P            R1, 0, R4, R0, R0   # 0x3180
        POR              P2, 0, 0   # 0x3184
        ST_PRED_LOCAL    4, 188   # 0x3186
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x318a
        MOV_P            R0, 0, R11, R0, R0   # 0x318e
        C_FMUL           R12, R1   # 0x3192
        LD_LOCAL         R4, 28   # 0x3194
        C_FMUL           R4, R1   # 0x3198
        C_FMUL           R9, R1   # 0x319a
        LD_LOCAL         R3, 12   # 0x319c
        C_FMUL           R1, R3   # 0x31a0
        C_FADD           R1, R0   # 0x31a2
        FNEG_F0          R0, R1, R0, R0   # 0x31a4
        MOV_P            R0, 2, R1, R0, R0   # 0x31a8
        C_MOV            R1, R8   # 0x31ac
        C_FMUL           R1, R0   # 0x31ae
        FSUB             R1, R9, R1, R0   # 0x31b0
        ST_LOCAL         R1, 24   # 0x31b4
        C_FMUL           R14, R0   # 0x31b8
        FSUB             R6, R4, R14, R0   # 0x31ba
        C_FMUL           R13, R0   # 0x31be
        FSUB             R5, R12, R13, R0   # 0x31c0
        C_MOV            R0, R5   # 0x31c4
        C_FMUL           R0, R0   # 0x31c6
        FFMA_ACC_F0      R0, R6, R6   # 0x31c8
        FFMA_F0          R3, R1, R1, R0   # 0x31ca
        C_MOV            R0, R3   # 0x31ce
        MOVI48           R12, 1266679808   # 0x31d0
        C_FMUL           R0, R12   # 0x31d6
        MOVI48           R1, 8388608   # 0x31d8
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x31de
        C_MOV            R4, R3   # 0x31e2
        MOV_P            R4, 0, R0, R0, R0   # 0x31e4
        MOVI             R0, 0   # 0x31e8
        MOVI             R1, 24   # 0x31ec
        MOV_P            R0, 0, R1, R0, R0   # 0x31f0
        SHRI             R7, R4, 23   # 0x31f4
        SUB              R0, R7, R0, R0   # 0x31f8
        MOVI48           R1, 8388607   # 0x31fc
        C_AND            R4, R1   # 0x3202
        ADDI             R0, R0, -127   # 0x3204
        ANDI             R7, R0, 1   # 0x3208
        SHLI             R7, R7, 23   # 0x320c
        OR               R4, R7, R4, R0   # 0x3210
        MOVI48           R7, 1065353216   # 0x3214
        C_ADD            R4, R7   # 0x321a
        RSQRT_F32        R7, R4, R0, R0   # 0x321c
        C_MOV            R8, R4   # 0x3220
        C_FMUL           R8, R7   # 0x3222
        MOVI48           R10, 1056964608   # 0x3224
        C_FMUL           R7, R10   # 0x322a
        FNEG_F0          R9, R8, R0, R0   # 0x322c
        FFMA_F0          R9, R9, R7, R10   # 0x3230
        MOVI48           R14, 1056964608   # 0x3234
        FFMA_ACC_F0      R8, R8, R9   # 0x323a
        MOVI48           R13, 8388608   # 0x323c
        FNEG_F0          R10, R8, R0, R0   # 0x3242
        FFMA_ACC_F0      R4, R10, R8   # 0x3246
        FFMA_ACC_F0      R7, R7, R9   # 0x3248
        FFMA_F0          R4, R4, R7, R8   # 0x324a
        ANDI             R0, R0, 1022   # 0x324e
        SHLI             R0, R0, 22   # 0x3252
        ADD              R0, R4, R0, R0   # 0x3256
        SETP_EQ_NP       P0, R0, R3, R2   # 0x325a
        MOV_P            R0, 0, R3, R0, R0   # 0x325e
        AND              R4, R3, R11, R0   # 0x3262
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x3266
        MOV_P            R0, 0, R3, R0, R0   # 0x326a
        SETP_LT_NPI      P0, R0, R3, 0   # 0x326e
        C_MOV            R3, R0   # 0x3272
        MOV_P            R3, 0, R11, R0, R0   # 0x3274
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3278
        MOV_P            R0, 0, R3, R0, R0   # 0x327c
        SETP_LT_U_NP     P0, R0, R2, R4   # 0x3280
        MOV_P            R0, 0, R11, R0, R0   # 0x3284
        AND              R3, R0, R11, R0   # 0x3288
        C_MOV            R4, R3   # 0x328c
        C_FMUL           R4, R12   # 0x328e
        SETP_LT_U_NP     P2, R0, R3, R13   # 0x3290
        C_MOV            R8, R3   # 0x3294
        MOV_P            R8, 2, R4, R0, R0   # 0x3296
        AND              R4, R8, R1, R0   # 0x329a
        MOVI48           R1, 1065353216   # 0x329e
        OR               R7, R4, R1, R0   # 0x32a4
        RCP_F32          R9, R7, R0, R0   # 0x32a8
        FNEG_F0          R4, R7, R0, R0   # 0x32ac
        FFMA_F0          R10, R4, R9, R1   # 0x32b0
        FFMA_ACC_F0      R9, R9, R10   # 0x32b4
        FFMA_F0          R10, R4, R9, R1   # 0x32b6
        FFMA_ACC_F0      R9, R9, R10   # 0x32ba
        FFMA_F0          R10, R4, R9, R1   # 0x32bc
        FFMA_F0          R10, R10, R9, R9   # 0x32c0
        ADDI             R9, R10, -1   # 0x32c4
        FSUB             R11, R10, R9, R0   # 0x32c8
        C_FMUL           R11, R14   # 0x32cc
        FFMA_F0          R12, R4, R10, R1   # 0x32ce
        FFMA_F0          R7, R7, R11, R12   # 0x32d2
        ANDI             R11, R10, 1   # 0x32d6
        SETP_NE_NPI      P0, R0, R11, 0   # 0x32da
        C_MOV            R11, R10   # 0x32de
        MOV_P            R11, 0, R9, R0, R0   # 0x32e0
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x32e4
        C_MOV            R13, R10   # 0x32e8
        MOV_P            R13, 1, R11, R0, R0   # 0x32ea
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x32ee
        MOV_P            R13, 1, R9, R0, R0   # 0x32f2
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x32f6
        C_MOV            R9, R10   # 0x32fa
        MOV_P            R9, 1, R13, R0, R0   # 0x32fc
        ADDI             R7, R10, 1   # 0x3300
        FSUB             R10, R7, R10, R0   # 0x3304
        C_MOV            R11, R9   # 0x3308
        MOV_P            R11, 0, R7, R0, R0   # 0x330a
        C_FMUL           R10, R14   # 0x330e
        FFMA_F0          R10, R4, R10, R12   # 0x3310
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x3314
        C_MOV            R13, R9   # 0x3318
        MOV_P            R13, 0, R11, R0, R0   # 0x331a
        MOVI             R2, 0   # 0x331e
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x3322
        MOV_P            R13, 0, R7, R0, R0   # 0x3326
        SETP_LT_F_NP     P0, R0, R2, R12   # 0x332a
        MOV_P            R9, 0, R13, R0, R0   # 0x332e
        SHRI             R7, R8, 23   # 0x3332
        MOVI             R8, 0   # 0x3336
        MOVI             R11, 24   # 0x333a
        MOV_P            R8, 2, R11, R0, R0   # 0x333e
        SUB              R7, R8, R7, R0   # 0x3342
        SHRI             R8, R9, 23   # 0x3346
        ADD              R10, R8, R7, R0   # 0x334a
        MOVI48           R1, 4294967170   # 0x334e
        SUB              R7, R1, R10, R0   # 0x3354
        SETP_LT_NP       P0, R0, R11, R7   # 0x3358
        ST_PRED_LOCAL    1, 200   # 0x335c
        MOVI             R1, 24   # 0x3360
        MOV_P            R7, 0, R1, R0, R0   # 0x3364
        ADDI             R8, R7, -1   # 0x3368
        MOVI             R1, 1   # 0x336c
        SHL              R11, R1, R8, R0   # 0x3370
        SHL              R12, R1, R7, R0   # 0x3374
        MOVI48           R1, 8388607   # 0x3378
        AND              R13, R9, R1, R0   # 0x337e
        MOVI48           R1, 8388608   # 0x3382
        OR               R14, R13, R1, R0   # 0x3388
        SHR              R8, R14, R7, R0   # 0x338c
        ADDI             R7, R12, -1   # 0x3390
        AND              R7, R14, R7, R0   # 0x3394
        MOVI48           R14, 2147483647   # 0x3398
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x339e
        ST_PRED_LOCAL    1, 204   # 0x33a2
        SETP_EQ_NP       P0, R0, R7, R11   # 0x33a6
        ST_PRED_LOCAL    1, 208   # 0x33aa
        SHLI             R7, R10, 23   # 0x33ae
        C_OR             R7, R13   # 0x33b2
        MOVI48           R1, 1065353216   # 0x33b4
        FFMA_F0          R4, R4, R9, R1   # 0x33ba
        ANDI             R9, R8, 1   # 0x33be
        SETP_NE_NPI      P0, R0, R9, 0   # 0x33c2
        SETP_LT_F_NP     P1, R0, R2, R4   # 0x33c6
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x33ca
        PAND             P0, 2, 0   # 0x33ce
        POR              P0, 1, 0   # 0x33d0
        LD_PRED_LOCAL    2, 204   # 0x33d2
        PAND             P0, 1, 0   # 0x33d6
        ADD              R4, R7, R1, R0   # 0x33d8
        MOVI48           R9, 1065353216   # 0x33dc
        LD_PRED_LOCAL    2, 200   # 0x33e2
        POR              P0, 1, 0   # 0x33e6
        ADDI_P           R8, 0, R8, 1   # 0x33e8
        LD_PRED_LOCAL    1, 200   # 0x33ec
        MOV_P            R8, 0, R2, R0, R0   # 0x33f0
        MOVI48           R1, 4294967169   # 0x33f4
        SETP_LT_NP       P0, R0, R1, R10   # 0x33fa
        MOV_P            R8, 0, R4, R0, R0   # 0x33fe
        MOVI             R1, 127   # 0x3402
        SETP_LT_NP       P0, R0, R1, R10   # 0x3406
        MOVI48           R1, 2139095040   # 0x340a
        MOV_P            R8, 0, R1, R0, R0   # 0x3410
        SETP_EQ_NP       P0, R0, R3, R1   # 0x3414
        MOV_P            R8, 0, R2, R0, R0   # 0x3418
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x341c
        MOV_P            R8, 0, R1, R0, R0   # 0x3420
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3424
        MOVI48           R1, 2147483648   # 0x3428
        C_AND            R0, R1   # 0x342e
        OR               R0, R8, R0, R0   # 0x3430
        MOV_P            R0, 0, R14, R0, R0   # 0x3434
        C_FMUL           R6, R0   # 0x3438
        C_FMUL           R5, R0   # 0x343a
        LD_LOCAL         R3, 72   # 0x343c
        ST_LOCAL         R5, 36   # 0x3440
        C_FMUL           R3, R5   # 0x3444
        LD_LOCAL         R1, 76   # 0x3446
        ST_LOCAL         R6, 28   # 0x344a
        FFMA_ACC_F0      R3, R6, R1   # 0x344e
        LD_LOCAL         R1, 24   # 0x3450
        C_FMUL           R1, R0   # 0x3454
        C_MOV            R5, R1   # 0x3456
        LD_LOCAL         R0, 80   # 0x3458
        FFMA_F0          R0, R1, R0, R3   # 0x345c
        LD_LOCAL         R1, 12   # 0x3460
        FNEG_F0          R2, R1, R0, R0   # 0x3464
        LD_PRED_LOCAL    1, 196   # 0x3468
        MOV_P            R0, 0, R2, R0, R0   # 0x346c
        LD_LOCAL         R1, 140   # 0x3470
        C_MOV            R2, R1   # 0x3474
        C_SHLI           R2, 13   # 0x3476
        C_XOR            R2, R1   # 0x3478
        SHRI             R3, R2, 17   # 0x347a
        XOR              R2, R3, R2, R0   # 0x347e
        C_MOV            R3, R2   # 0x3482
        C_SHLI           R3, 5   # 0x3484
        XOR              R2, R3, R2, R0   # 0x3486
        ST_LOCAL         R2, 140   # 0x348a
        C_SHRI           R2, 8   # 0x348e
        CVT_F32_U32      R2, R2, R0, R0   # 0x3490
        MOVI48           R1, 864026624   # 0x3494
        C_FMUL           R2, R1   # 0x349a
        MOVI48           R1, 1056964608   # 0x349c
        FSUB             R0, R9, R0, R0   # 0x34a2
        C_MOV            R3, R0   # 0x34a6
        C_FMUL           R3, R3   # 0x34a8
        C_MOV            R4, R3   # 0x34aa
        MOVI48           R7, 1064682127   # 0x34ac
        C_FMUL           R4, R7   # 0x34b2
        C_FMUL           R3, R4   # 0x34b4
        C_FMUL           R0, R3   # 0x34b6
        MOVI48           R3, 1025758986   # 0x34b8
        C_FADD           R0, R3   # 0x34be
        C_MOV            R4, R0   # 0x34c0
        C_FMUL           R4, R1   # 0x34c2
        MOVI48           R3, 1048576000   # 0x34c4
        C_FADD           R4, R3   # 0x34ca
        SETP_LT_F_NP     P0, R0, R2, R4   # 0x34cc
        LD_PRED_LOCAL    2, 28   # 0x34d0
        PXOR             P0, 0, 1   # 0x34d4
        BRA_PRED         0, L379e   # 0x34d6
        MOVI48           R1, 953267991   # 0x34da
        LD_LOCAL         R2, 56   # 0x34e0
        LD_LOCAL         R3, 44   # 0x34e4
        FFMA_ACC_F0      R2, R3, R1   # 0x34e8
        ST_LOCAL         R2, 12   # 0x34ea
        LD_LOCAL         R2, 52   # 0x34ee
        LD_LOCAL         R3, 108   # 0x34f2
        FFMA_ACC_F0      R2, R3, R1   # 0x34f6
        ST_LOCAL         R2, 16   # 0x34f8
        LD_LOCAL         R2, 48   # 0x34fc
        LD_LOCAL         R3, 112   # 0x3500
        FFMA_F0          R1, R3, R1, R2   # 0x3504
        ST_LOCAL         R1, 20   # 0x3508
        FABS_F0          R2, R4, R0, R0   # 0x350c
        MOVI48           R9, 1266679808   # 0x3510
        C_FMUL           R2, R9   # 0x3516
        MOVI48           R13, 1056964608   # 0x3518
        AND              R1, R4, R14, R0   # 0x351e
        MOVI48           R3, 8388608   # 0x3522
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x3528
        ST_PRED_LOCAL    1, 196   # 0x352c
        MOVI48           R11, 8388608   # 0x3530
        C_MOV            R7, R1   # 0x3536
        MOV_P            R7, 0, R2, R0, R0   # 0x3538
        MOVI48           R2, 8388607   # 0x353c
        AND              R2, R7, R2, R0   # 0x3542
        MOVI48           R12, 8388607   # 0x3546
        MOVI48           R10, 1065353216   # 0x354c
        C_OR             R2, R10   # 0x3552
        RCP_F32          R3, R2, R0, R0   # 0x3554
        FNEG_F0          R6, R2, R0, R0   # 0x3558
        FFMA_F0          R5, R6, R3, R10   # 0x355c
        FFMA_ACC_F0      R3, R3, R5   # 0x3560
        FABS_F0          R8, R0, R0, R0   # 0x3562
        C_FMUL           R8, R9   # 0x3566
        FFMA_F0          R5, R6, R3, R10   # 0x3568
        FFMA_ACC_F0      R3, R3, R5   # 0x356c
        AND              R5, R0, R14, R0   # 0x356e
        SETP_LT_U_NP     P2, R0, R5, R11   # 0x3572
        C_MOV            R9, R5   # 0x3576
        MOV_P            R9, 2, R8, R0, R0   # 0x3578
        AND              R8, R9, R12, R0   # 0x357c
        C_OR             R8, R10   # 0x3580
        C_MOV            R10, R8   # 0x3582
        C_FMUL           R10, R3   # 0x3584
        FFMA_F0          R11, R6, R10, R8   # 0x3586
        FFMA_F0          R3, R11, R3, R10   # 0x358a
        ADDI             R10, R3, -1   # 0x358e
        FSUB             R11, R3, R10, R0   # 0x3592
        C_FMUL           R11, R13   # 0x3596
        MOVI48           R14, 1056964608   # 0x3598
        FFMA_F0          R12, R6, R3, R8   # 0x359e
        FFMA_F0          R2, R2, R11, R12   # 0x35a2
        ANDI             R11, R3, 1   # 0x35a6
        SETP_NE_NPI      P1, R0, R11, 0   # 0x35aa
        C_MOV            R11, R3   # 0x35ae
        MOV_P            R11, 1, R10, R0, R0   # 0x35b0
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x35b4
        C_MOV            R13, R3   # 0x35b8
        MOV_P            R13, 0, R11, R0, R0   # 0x35ba
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x35be
        MOV_P            R13, 0, R10, R0, R0   # 0x35c2
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x35c6
        C_MOV            R10, R3   # 0x35ca
        MOV_P            R10, 0, R13, R0, R0   # 0x35cc
        ADDI             R2, R3, 1   # 0x35d0
        FSUB             R3, R2, R3, R0   # 0x35d4
        C_FMUL           R3, R14   # 0x35d8
        C_MOV            R11, R10   # 0x35da
        MOV_P            R11, 1, R2, R0, R0   # 0x35dc
        FFMA_F0          R3, R6, R3, R12   # 0x35e0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x35e4
        C_MOV            R13, R10   # 0x35e8
        MOV_P            R13, 0, R11, R0, R0   # 0x35ea
        MOVI             R14, 0   # 0x35ee
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x35f2
        MOV_P            R13, 0, R2, R0, R0   # 0x35f6
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x35fa
        MOV_P            R10, 0, R13, R0, R0   # 0x35fe
        SHRI             R2, R7, 23   # 0x3602
        MOVI             R3, 0   # 0x3606
        MOVI             R11, 24   # 0x360a
        LD_PRED_LOCAL    1, 196   # 0x360e
        MOV_P            R3, 0, R11, R0, R0   # 0x3612
        SUB              R2, R3, R2, R0   # 0x3616
        SHRI             R3, R9, 23   # 0x361a
        MOVI             R7, 0   # 0x361e
        MOV_P            R7, 2, R11, R0, R0   # 0x3622
        C_SUB            R3, R7   # 0x3626
        ADD              R2, R3, R2, R0   # 0x3628
        SHRI             R3, R10, 23   # 0x362c
        ADD              R2, R3, R2, R0   # 0x3630
        MOVI             R9, 1   # 0x3634
        SUB              R3, R9, R2, R0   # 0x3638
        SETP_LT_NP       P0, R0, R11, R3   # 0x363c
        ST_PRED_LOCAL    1, 196   # 0x3640
        MOV_P            R3, 0, R11, R0, R0   # 0x3644
        FFMA_F0          R7, R6, R10, R8   # 0x3648
        MOVI48           R6, 8388607   # 0x364c
        AND              R8, R10, R6, R0   # 0x3652
        ADDI             R6, R3, -1   # 0x3656
        SHL              R6, R9, R6, R0   # 0x365a
        C_SHL            R9, R3   # 0x365e
        ADDI             R9, R9, -1   # 0x3660
        MOVI48           R10, 8388608   # 0x3664
        OR               R10, R8, R10, R0   # 0x366a
        AND              R9, R10, R9, R0   # 0x366e
        SETP_LT_U_NP     P0, R0, R6, R9   # 0x3672
        ST_PRED_LOCAL    1, 200   # 0x3676
        SETP_EQ_NP       P0, R0, R9, R6   # 0x367a
        ST_PRED_LOCAL    1, 204   # 0x367e
        SHR              R6, R10, R3, R0   # 0x3682
        ANDI             R3, R6, 1   # 0x3686
        SETP_NE_NPI      P0, R0, R3, 0   # 0x368a
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x368e
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x3692
        PAND             P0, 2, 0   # 0x3696
        POR              P0, 1, 0   # 0x3698
        LD_PRED_LOCAL    2, 200   # 0x369a
        PAND             P0, 1, 0   # 0x369e
        ADDI             R2, R2, -127   # 0x36a0
        SHLI             R3, R2, 23   # 0x36a4
        C_OR             R3, R8   # 0x36a8
        LD_PRED_LOCAL    2, 196   # 0x36aa
        POR              P0, 1, 0   # 0x36ae
        MOVI48           R7, 1065353216   # 0x36b0
        C_ADD            R3, R7   # 0x36b6
        ADDI_P           R6, 0, R6, 1   # 0x36b8
        LD_PRED_LOCAL    1, 196   # 0x36bc
        MOV_P            R6, 0, R14, R0, R0   # 0x36c0
        MOVI48           R7, 4294967169   # 0x36c4
        SETP_LT_NP       P0, R0, R7, R2   # 0x36ca
        MOV_P            R6, 0, R3, R0, R0   # 0x36ce
        MOVI             R3, 127   # 0x36d2
        SETP_LT_NP       P0, R0, R3, R2   # 0x36d6
        MOVI48           R3, 2139095040   # 0x36da
        MOV_P            R6, 0, R3, R0, R0   # 0x36e0
        SETP_EQ_NP       P0, R0, R1, R3   # 0x36e4
        MOV_P            R6, 0, R14, R0, R0   # 0x36e8
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x36ec
        MOV_P            R6, 1, R14, R0, R0   # 0x36f0
        C_XOR            R0, R4   # 0x36f4
        MOVI48           R2, 2147483648   # 0x36f6
        C_AND            R0, R2   # 0x36fc
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x36fe
        MOV_P            R6, 1, R3, R0, R0   # 0x3702
        SETP_EQ_NP       P1, R0, R5, R3   # 0x3706
        MOV_P            R6, 1, R3, R0, R0   # 0x370a
        OR               R7, R6, R0, R0   # 0x370e
        C_MOV            R0, R7   # 0x3712
        MOVI48           R2, 2147483647   # 0x3714
        MOV_P            R0, 0, R2, R0, R0   # 0x371a
        MOV_P            R7, 1, R0, R0, R0   # 0x371e
        OR               R0, R5, R1, R0   # 0x3722
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x3726
        SETP_LT_U_NP     P1, R0, R3, R1   # 0x372a
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x372e
        MOVI48           R0, 2147483647   # 0x3732
        MOV_P            R7, 2, R0, R0, R0   # 0x3738
        MOV_P            R7, 1, R0, R0, R0   # 0x373c
        MOV_P            R7, 0, R0, R0, R0   # 0x3740
        MOVI48           R14, 1266679808   # 0x3744
        LD_LOCAL         R4, 156   # 0x374a
        LD_LOCAL         R6, 40   # 0x374e
        LD_LOCAL         R8, 116   # 0x3752
        BRA              L3a24   # 0x3756
L375a:  MOVI48           R0, 953267991   # 0x375a
        LD_LOCAL         R1, 56   # 0x3760
        FFMA_ACC_F0      R1, R2, R0   # 0x3764
        ST_LOCAL         R1, 12   # 0x3766
        LD_LOCAL         R1, 52   # 0x376a
        FFMA_ACC_F0      R1, R11, R0   # 0x376e
        ST_LOCAL         R1, 16   # 0x3770
        LD_LOCAL         R1, 48   # 0x3774
        FFMA_F0          R0, R6, R0, R1   # 0x3778
        ST_LOCAL         R0, 20   # 0x377c
        MOVI             R11, 4   # 0x3780
        MOVI48           R14, 1266679808   # 0x3784
        LD_LOCAL         R1, 64   # 0x378a
        LD_LOCAL         R2, 68   # 0x378e
        LD_LOCAL         R6, 40   # 0x3792
        LD_LOCAL         R8, 116   # 0x3796
        BRA              L3a5c   # 0x379a
L379e:  MOVI48           R2, 3100751639   # 0x379e
        LD_LOCAL         R3, 56   # 0x37a4
        LD_LOCAL         R7, 44   # 0x37a8
        FFMA_ACC_F0      R3, R7, R2   # 0x37ac
        ST_LOCAL         R3, 12   # 0x37ae
        LD_LOCAL         R3, 52   # 0x37b2
        LD_LOCAL         R7, 108   # 0x37b6
        FFMA_ACC_F0      R3, R7, R2   # 0x37ba
        ST_LOCAL         R3, 16   # 0x37bc
        LD_LOCAL         R3, 48   # 0x37c0
        LD_LOCAL         R7, 112   # 0x37c4
        FFMA_F0          R2, R7, R2, R3   # 0x37c8
        ST_LOCAL         R2, 20   # 0x37cc
        ST_LOCAL         R5, 24   # 0x37d0
        MOVI48           R5, 1065353216   # 0x37d4
        FSUB             R3, R5, R4, R0   # 0x37da
        ST_LOCAL         R3, 40   # 0x37de
        FABS_F0          R2, R3, R0, R0   # 0x37e2
        MOVI48           R6, 1266679808   # 0x37e6
        C_FMUL           R2, R6   # 0x37ec
        AND              R4, R3, R14, R0   # 0x37ee
        MOVI48           R3, 8388608   # 0x37f2
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x37f8
        ST_PRED_LOCAL    1, 196   # 0x37fc
        MOVI48           R7, 8388608   # 0x3800
        C_MOV            R10, R4   # 0x3806
        MOV_P            R10, 0, R2, R0, R0   # 0x3808
        MOVI48           R2, 8388607   # 0x380c
        AND              R2, R10, R2, R0   # 0x3812
        MOVI48           R13, 8388607   # 0x3816
        C_OR             R2, R5   # 0x381c
        RCP_F32          R3, R2, R0, R0   # 0x381e
        FNEG_F0          R9, R2, R0, R0   # 0x3822
        FFMA_F0          R8, R9, R3, R5   # 0x3826
        FFMA_ACC_F0      R3, R3, R8   # 0x382a
        FSUB             R8, R5, R0, R0   # 0x382c
        FABS_F0          R11, R8, R0, R0   # 0x3830
        C_FMUL           R11, R6   # 0x3834
        FFMA_F0          R0, R9, R3, R5   # 0x3836
        FFMA_ACC_F0      R3, R3, R0   # 0x383a
        AND              R0, R8, R14, R0   # 0x383c
        SETP_LT_U_NP     P2, R0, R0, R7   # 0x3840
        C_MOV            R12, R0   # 0x3844
        MOV_P            R12, 2, R11, R0, R0   # 0x3846
        AND              R11, R12, R13, R0   # 0x384a
        C_OR             R11, R5   # 0x384e
        C_MOV            R13, R11   # 0x3850
        C_FMUL           R13, R3   # 0x3852
        FFMA_F0          R14, R9, R13, R11   # 0x3854
        FFMA_F0          R3, R14, R3, R13   # 0x3858
        ADDI             R13, R3, -1   # 0x385c
        FSUB             R14, R3, R13, R0   # 0x3860
        C_FMUL           R14, R1   # 0x3864
        MOVI48           R6, 1056964608   # 0x3866
        FFMA_F0          R1, R9, R3, R11   # 0x386c
        FFMA_F0          R2, R2, R14, R1   # 0x3870
        ANDI             R14, R3, 1   # 0x3874
        SETP_NE_NPI      P1, R0, R14, 0   # 0x3878
        C_MOV            R14, R3   # 0x387c
        MOV_P            R14, 1, R13, R0, R0   # 0x387e
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x3882
        C_MOV            R7, R3   # 0x3886
        MOV_P            R7, 0, R14, R0, R0   # 0x3888
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x388c
        MOV_P            R7, 0, R13, R0, R0   # 0x3890
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3894
        C_MOV            R14, R3   # 0x3898
        MOV_P            R14, 0, R7, R0, R0   # 0x389a
        ADDI             R2, R3, 1   # 0x389e
        FSUB             R3, R2, R3, R0   # 0x38a2
        C_FMUL           R3, R6   # 0x38a6
        C_MOV            R7, R14   # 0x38a8
        MOV_P            R7, 1, R2, R0, R0   # 0x38aa
        FFMA_F0          R3, R9, R3, R1   # 0x38ae
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x38b2
        C_MOV            R13, R14   # 0x38b6
        MOV_P            R13, 0, R7, R0, R0   # 0x38b8
        MOVI             R6, 0   # 0x38bc
        SETP_LT_F_NP     P0, R0, R6, R3   # 0x38c0
        MOV_P            R13, 0, R2, R0, R0   # 0x38c4
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x38c8
        MOV_P            R14, 0, R13, R0, R0   # 0x38cc
        SHRI             R1, R10, 23   # 0x38d0
        MOVI             R2, 0   # 0x38d4
        MOVI             R7, 24   # 0x38d8
        LD_PRED_LOCAL    1, 196   # 0x38dc
        MOV_P            R2, 0, R7, R0, R0   # 0x38e0
        SUB              R1, R2, R1, R0   # 0x38e4
        SHRI             R2, R12, 23   # 0x38e8
        MOVI             R3, 0   # 0x38ec
        MOV_P            R3, 2, R7, R0, R0   # 0x38f0
        C_SUB            R2, R3   # 0x38f4
        ADD              R1, R2, R1, R0   # 0x38f6
        SHRI             R2, R14, 23   # 0x38fa
        ADD              R1, R2, R1, R0   # 0x38fe
        MOVI             R10, 1   # 0x3902
        SUB              R2, R10, R1, R0   # 0x3906
        SETP_LT_NP       P0, R0, R7, R2   # 0x390a
        ST_PRED_LOCAL    1, 196   # 0x390e
        MOV_P            R2, 0, R7, R0, R0   # 0x3912
        FFMA_F0          R3, R9, R14, R11   # 0x3916
        MOVI48           R7, 8388607   # 0x391a
        AND              R7, R14, R7, R0   # 0x3920
        ADDI             R9, R2, -1   # 0x3924
        SHL              R9, R10, R9, R0   # 0x3928
        C_SHL            R10, R2   # 0x392c
        ADDI             R10, R10, -1   # 0x392e
        MOVI48           R11, 8388608   # 0x3932
        OR               R11, R7, R11, R0   # 0x3938
        AND              R10, R11, R10, R0   # 0x393c
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x3940
        ST_PRED_LOCAL    1, 200   # 0x3944
        SETP_EQ_NP       P0, R0, R10, R9   # 0x3948
        ST_PRED_LOCAL    1, 204   # 0x394c
        SHR              R9, R11, R2, R0   # 0x3950
        ANDI             R2, R9, 1   # 0x3954
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3958
        SETP_LT_F_NP     P1, R0, R6, R3   # 0x395c
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x3960
        PAND             P0, 2, 0   # 0x3964
        POR              P0, 1, 0   # 0x3966
        LD_PRED_LOCAL    2, 200   # 0x3968
        PAND             P0, 1, 0   # 0x396c
        ADDI             R1, R1, -127   # 0x396e
        SHLI             R2, R1, 23   # 0x3972
        C_OR             R2, R7   # 0x3976
        LD_PRED_LOCAL    2, 196   # 0x3978
        POR              P0, 1, 0   # 0x397c
        C_ADD            R2, R5   # 0x397e
        ADDI_P           R9, 0, R9, 1   # 0x3980
        LD_PRED_LOCAL    1, 196   # 0x3984
        MOV_P            R9, 0, R6, R0, R0   # 0x3988
        MOVI48           R3, 4294967169   # 0x398c
        SETP_LT_NP       P0, R0, R3, R1   # 0x3992
        MOV_P            R9, 0, R2, R0, R0   # 0x3996
        MOVI             R2, 127   # 0x399a
        SETP_LT_NP       P0, R0, R2, R1   # 0x399e
        MOVI48           R3, 2139095040   # 0x39a2
        MOV_P            R9, 0, R3, R0, R0   # 0x39a8
        SETP_EQ_NP       P0, R0, R4, R3   # 0x39ac
        MOV_P            R9, 0, R6, R0, R0   # 0x39b0
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x39b4
        MOV_P            R9, 1, R6, R0, R0   # 0x39b8
        LD_LOCAL         R1, 40   # 0x39bc
        XOR              R1, R8, R1, R0   # 0x39c0
        MOVI48           R2, 2147483648   # 0x39c4
        C_AND            R1, R2   # 0x39ca
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x39cc
        MOV_P            R9, 1, R3, R0, R0   # 0x39d0
        SETP_EQ_NP       P1, R0, R0, R3   # 0x39d4
        MOV_P            R9, 1, R3, R0, R0   # 0x39d8
        OR               R7, R9, R1, R0   # 0x39dc
        C_MOV            R1, R7   # 0x39e0
        MOVI48           R2, 2147483647   # 0x39e2
        MOV_P            R1, 0, R2, R0, R0   # 0x39e8
        MOV_P            R7, 1, R1, R0, R0   # 0x39ec
        OR               R1, R0, R4, R0   # 0x39f0
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x39f4
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x39f8
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x39fc
        MOVI48           R0, 2147483647   # 0x3a00
        MOV_P            R7, 2, R0, R0, R0   # 0x3a06
        MOV_P            R7, 1, R0, R0, R0   # 0x3a0a
        MOV_P            R7, 0, R0, R0, R0   # 0x3a0e
        LD_LOCAL         R8, 36   # 0x3a12
        LD_LOCAL         R6, 28   # 0x3a16
        LD_LOCAL         R4, 24   # 0x3a1a
        MOVI48           R14, 1266679808   # 0x3a1e
L3a24:  LD_LOCAL         R0, 136   # 0x3a24
        C_FMUL           R0, R7   # 0x3a28
        ST_LOCAL         R0, 136   # 0x3a2a
        LD_LOCAL         R0, 132   # 0x3a2e
        C_FMUL           R0, R7   # 0x3a32
        ST_LOCAL         R0, 132   # 0x3a34
        LD_LOCAL         R0, 128   # 0x3a38
        C_FMUL           R0, R7   # 0x3a3c
        ST_LOCAL         R0, 128   # 0x3a3e
        MOVI             R11, 0   # 0x3a42
        MOVI48           R5, 1065353216   # 0x3a46
        LD_LOCAL         R9, 84   # 0x3a4c
        LD_LOCAL         R1, 64   # 0x3a50
        LD_LOCAL         R2, 68   # 0x3a54
        LD_LOCAL         R3, 144   # 0x3a58
L3a5c:  SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3a5c
        LD_LOCAL         R7, 104   # 0x3a60
        BRA_PRED         0, L3a6c   # 0x3a64
        MOVI             R11, 0   # 0x3a68
L3a6c:  ST_LOCAL         R8, 36   # 0x3a6c
        C_MOV            R3, R6   # 0x3a70
        ST_LOCAL         R4, 24   # 0x3a72
L3a76:  ST_LOCAL         R9, 84   # 0x3a76
        LD_LOCAL         R0, 100   # 0x3a7a
        C_FADD           R0, R7   # 0x3a7e
        ST_LOCAL         R0, 100   # 0x3a80
        LD_LOCAL         R0, 96   # 0x3a84
        C_FADD           R0, R1   # 0x3a88
        ST_LOCAL         R0, 96   # 0x3a8a
        LD_LOCAL         R0, 92   # 0x3a8e
        C_FADD           R0, R2   # 0x3a92
        ST_LOCAL         R0, 92   # 0x3a94
        ORI              R0, R11, 4   # 0x3a98
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x3a9c
        BRA_PRED         4, L00a2   # 0x3aa0
        LD_LOCAL         R0, 88   # 0x3aa4
        C_ADDI           R0, 1   # 0x3aa8
        ST_LOCAL         R0, 88   # 0x3aaa
        SETP_NE_NPI      P0, R0, R0, 8   # 0x3aae
        BRA_PRED         0, L0984   # 0x3ab2
        BRA              L00a2   # 0x3ab6
L3aba:  LD_LOCAL         R0, 192   # 0x3aba
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3abe
        BRA_PRED         0, L75e6   # 0x3ac2
        MOVI             R5, 1   # 0x3ac6
        LD_LOCAL         R0, 180   # 0x3aca
        CVT_F32_S32      R0, R0, R0, R0   # 0x3ace
        ST_LOCAL         R0, 156   # 0x3ad2
        LD_LOCAL         R0, 168   # 0x3ad6
        CVT_F32_S32      R0, R0, R0, R0   # 0x3ada
        ST_LOCAL         R0, 160   # 0x3ade
        MOVI48           R13, 8388608   # 0x3ae2
        MOVI48           R12, 8388607   # 0x3ae8
        MOVI48           R8, 1065353216   # 0x3aee
        MOVI             R0, 1   # 0x3af4
        ST_LOCAL         R0, 184   # 0x3af8
        LD_LOCAL         R1, 188   # 0x3afc
        C_BRA            L3b2c   # 0x3b00
L3b02:  LD_LOCAL         R0, 60   # 0x3b02
        LD_LOCAL         R1, 44   # 0x3b06
        ADD              R0, R1, R0, R0   # 0x3b0a
        ST_LOCAL         R0, 60   # 0x3b0e
        LD_LOCAL         R1, 184   # 0x3b12
        C_ADDI           R1, 1   # 0x3b16
        LD_LOCAL         R0, 192   # 0x3b18
        ST_LOCAL         R1, 184   # 0x3b1c
        SETP_NE_NP       P0, R0, R1, R0   # 0x3b20
        LD_LOCAL         R1, 188   # 0x3b24
        BRA_PRED         4, L75ea   # 0x3b28
L3b2c:  SETP_LE_NP       P0, R0, R2, R1   # 0x3b2c
        MOVI             R0, 0   # 0x3b30
        ST_LOCAL         R0, 44   # 0x3b34
        BRA_PRED         0, L3b02   # 0x3b38
        MOVI             R0, 6271   # 0x3b3c
        LD_LOCAL         R1, 184   # 0x3b40
        MUL_LO           R0, R1, R0, R0   # 0x3b44
        C_ADDI           R0, 1   # 0x3b48
        ST_LOCAL         R0, 180   # 0x3b4a
        LD_LOCAL         R9, 188   # 0x3b4e
        MOVI             R0, 0   # 0x3b52
        ST_LOCAL         R0, 44   # 0x3b56
        C_BRA            L3ba2   # 0x3b5a
L3b5c:  MOVI             R0, 2   # 0x3b5c
        LD_GLOBAL        R0, R0, 36   # 0x3b60
        MOVI             R1, 12   # 0x3b64
        LD_LOCAL         R9, 164   # 0x3b68
        MAD_ACC          R0, R9, R1   # 0x3b6c
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3b6e
        C_FADD           R4, R1   # 0x3b72
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x3b74
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3b78
        C_FADD           R3, R1   # 0x3b7c
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x3b7e
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3b82
        C_FADD           R2, R1   # 0x3b86
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3b88
        LD_LOCAL         R0, 172   # 0x3b8c
        C_ADD            R9, R0   # 0x3b90
        LD_LOCAL         R2, 176   # 0x3b92
        SETP_LT_NP       P0, R0, R9, R2   # 0x3b96
        MOVI             R5, 1   # 0x3b9a
        BRA_PRED         4, L3b02   # 0x3b9e
L3ba2:  LD_LOCAL         R11, 168   # 0x3ba2
        SRAI             R0, R11, 31   # 0x3ba6
        XOR              R1, R11, R0, R0   # 0x3baa
        SUB              R0, R1, R0, R0   # 0x3bae
        SRAI             R1, R9, 31   # 0x3bb2
        XOR              R2, R9, R1, R0   # 0x3bb6
        SUB              R1, R2, R1, R0   # 0x3bba
        RCP_U32          R2, R0, R0, R0   # 0x3bbe
        MUL_LO           R3, R2, R0, R0   # 0x3bc2
        C_NEG            R3, R3   # 0x3bc6
        MUL_HI_U         R3, R2, R3, R0   # 0x3bc8
        C_ADD            R2, R3   # 0x3bcc
        MUL_HI_U         R4, R1, R2, R0   # 0x3bce
        MUL_LO           R2, R4, R0, R0   # 0x3bd2
        C_SUB            R1, R2   # 0x3bd6
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3bd8
        ADDI             R2, R4, 1   # 0x3bdc
        MOV_P            R4, 0, R2, R0, R0   # 0x3be0
        SUB              R2, R1, R0, R0   # 0x3be4
        MOV_P            R1, 0, R2, R0, R0   # 0x3be8
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3bec
        ADDI             R0, R4, 1   # 0x3bf0
        MOV_P            R4, 0, R0, R0, R0   # 0x3bf4
        XOR              R0, R9, R11, R0   # 0x3bf8
        SETP_LT_NPI      P0, R0, R0, 0   # 0x3bfc
        C_NEG            R0, R4   # 0x3c00
        MOV_P            R4, 0, R0, R0, R0   # 0x3c02
        MOVI             R0, 9781   # 0x3c06
        LD_LOCAL         R1, 180   # 0x3c0a
        MADLO            R0, R9, R0, R1   # 0x3c0e
        SHRI             R1, R0, 16   # 0x3c12
        C_XOR            R0, R1   # 0x3c16
        XORI             R0, R0, 61   # 0x3c18
        MULI             R0, R0, 9   # 0x3c1c
        C_MOV            R1, R0   # 0x3c20
        C_SHRI           R1, 4   # 0x3c22
        XOR              R0, R1, R0, R0   # 0x3c24
        MOVI48           R1, 668265261   # 0x3c28
        C_MUL_LO         R0, R1   # 0x3c2e
        C_MOV            R1, R0   # 0x3c30
        C_SHRI           R1, 15   # 0x3c32
        XOR              R0, R1, R0, R0   # 0x3c34
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x3c38
        MOVI             R1, 1   # 0x3c3c
        MOV_P            R1, 0, R0, R0, R0   # 0x3c40
        LD_LOCAL         R3, 156   # 0x3c44
        FABS_F0          R0, R3, R0, R0   # 0x3c48
        MOVI48           R6, 1266679808   # 0x3c4c
        C_FMUL           R0, R6   # 0x3c52
        MOVI48           R2, 2147483647   # 0x3c54
        C_AND            R3, R2   # 0x3c5a
        ST_LOCAL         R3, 12   # 0x3c5c
        SETP_LT_U_NP     P0, R0, R3, R13   # 0x3c60
        ST_PRED_LOCAL    1, 196   # 0x3c64
        MOV_P            R3, 0, R0, R0, R0   # 0x3c68
        ST_LOCAL         R3, 36   # 0x3c6c
        AND              R0, R3, R12, R0   # 0x3c70
        OR               R3, R0, R8, R0   # 0x3c74
        RCP_F32          R0, R3, R0, R0   # 0x3c78
        FNEG_F0          R7, R3, R0, R0   # 0x3c7c
        MOVI48           R5, 1065353216   # 0x3c80
        FFMA_F0          R2, R7, R0, R5   # 0x3c86
        FFMA_ACC_F0      R0, R0, R2   # 0x3c8a
        C_MOV            R2, R1   # 0x3c8c
        C_SHLI           R2, 13   # 0x3c8e
        XOR              R1, R2, R1, R0   # 0x3c90
        FFMA_F0          R2, R7, R0, R5   # 0x3c94
        FFMA_ACC_F0      R0, R0, R2   # 0x3c98
        SHRI             R2, R1, 17   # 0x3c9a
        XOR              R1, R2, R1, R0   # 0x3c9e
        C_MOV            R2, R1   # 0x3ca2
        C_SHLI           R2, 5   # 0x3ca4
        C_XOR            R2, R1   # 0x3ca6
        C_MOV            R1, R2   # 0x3ca8
        C_SHLI           R1, 13   # 0x3caa
        C_XOR            R1, R2   # 0x3cac
        SHRI             R5, R1, 17   # 0x3cae
        XOR              R1, R5, R1, R0   # 0x3cb2
        C_MOV            R5, R1   # 0x3cb6
        C_SHLI           R5, 5   # 0x3cb8
        XOR              R1, R5, R1, R0   # 0x3cba
        ST_LOCAL         R1, 140   # 0x3cbe
        C_SHRI           R1, 8   # 0x3cc2
        CVT_F32_U32      R5, R1, R0, R0   # 0x3cc4
        MOVI48           R1, 864026624   # 0x3cc8
        C_FMUL           R5, R1   # 0x3cce
        CVT_F32_S32      R1, R4, R0, R0   # 0x3cd0
        C_FADD           R5, R1   # 0x3cd4
        ST_LOCAL         R5, 24   # 0x3cd6
        FABS_F0          R1, R5, R0, R0   # 0x3cda
        C_FMUL           R1, R6   # 0x3cde
        MOVI48           R10, 2147483647   # 0x3ce0
        AND              R12, R5, R10, R0   # 0x3ce6
        ST_LOCAL         R12, 20   # 0x3cea
        SETP_LT_U_NP     P0, R0, R12, R13   # 0x3cee
        ST_PRED_LOCAL    1, 208   # 0x3cf2
        C_MOV            R13, R12   # 0x3cf6
        MOV_P            R13, 0, R1, R0, R0   # 0x3cf8
        MOVI48           R1, 8388607   # 0x3cfc
        AND              R1, R13, R1, R0   # 0x3d02
        OR               R12, R1, R8, R0   # 0x3d06
        C_MOV            R1, R12   # 0x3d0a
        C_FMUL           R1, R0   # 0x3d0c
        FFMA_F0          R5, R7, R1, R12   # 0x3d0e
        FFMA_ACC_F0      R1, R5, R0   # 0x3d12
        LD_LOCAL         R5, 160   # 0x3d14
        FABS_F0          R0, R5, R0, R0   # 0x3d18
        C_FMUL           R0, R6   # 0x3d1c
        AND              R6, R5, R10, R0   # 0x3d1e
        ST_LOCAL         R6, 16   # 0x3d22
        MOVI48           R5, 8388608   # 0x3d26
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x3d2c
        ST_PRED_LOCAL    1, 200   # 0x3d30
        MOV_P            R6, 0, R0, R0, R0   # 0x3d34
        ST_LOCAL         R6, 40   # 0x3d38
        MOVI48           R0, 8388607   # 0x3d3c
        AND              R0, R6, R0, R0   # 0x3d42
        OR               R6, R0, R8, R0   # 0x3d46
        RCP_F32          R5, R6, R0, R0   # 0x3d4a
        FNEG_F0          R8, R6, R0, R0   # 0x3d4e
        MOVI48           R0, 1065353216   # 0x3d52
        FFMA_F0          R10, R8, R5, R0   # 0x3d58
        FFMA_ACC_F0      R5, R5, R10   # 0x3d5c
        FFMA_F0          R10, R8, R5, R0   # 0x3d5e
        MOVI48           R0, 1266679808   # 0x3d62
        FFMA_F0          R14, R5, R10, R5   # 0x3d68
        C_SHRI           R2, 8   # 0x3d6c
        CVT_F32_U32      R5, R2, R0, R0   # 0x3d6e
        MOVI48           R2, 864026624   # 0x3d72
        C_FMUL           R5, R2   # 0x3d78
        MUL_LO           R2, R4, R11, R0   # 0x3d7a
        ST_LOCAL         R9, 164   # 0x3d7e
        SUB              R2, R9, R2, R0   # 0x3d82
        CVT_F32_S32      R2, R2, R0, R0   # 0x3d86
        C_FADD           R5, R2   # 0x3d8a
        FABS_F0          R2, R5, R0, R0   # 0x3d8c
        C_FMUL           R2, R0   # 0x3d90
        MOVI48           R0, 2147483647   # 0x3d92
        AND              R11, R5, R0, R0   # 0x3d98
        ST_LOCAL         R11, 28   # 0x3d9c
        MOVI48           R0, 8388608   # 0x3da0
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x3da6
        ST_PRED_LOCAL    1, 204   # 0x3daa
        MOV_P            R11, 0, R2, R0, R0   # 0x3dae
        MOVI48           R0, 8388607   # 0x3db2
        AND              R2, R11, R0, R0   # 0x3db8
        MOVI48           R0, 1065353216   # 0x3dbc
        OR               R0, R2, R0, R0   # 0x3dc2
        C_MOV            R2, R0   # 0x3dc6
        C_FMUL           R2, R14   # 0x3dc8
        FFMA_F0          R4, R8, R2, R0   # 0x3dca
        C_MOV            R9, R0   # 0x3dce
        ST_LOCAL         R9, 48   # 0x3dd0
        FFMA_F0          R14, R4, R14, R2   # 0x3dd4
        ADDI             R4, R1, -1   # 0x3dd8
        FSUB             R0, R1, R4, R0   # 0x3ddc
        MOVI48           R2, 1056964608   # 0x3de0
        C_FMUL           R0, R2   # 0x3de6
        FFMA_F0          R2, R7, R1, R12   # 0x3de8
        FFMA_F0          R0, R3, R0, R2   # 0x3dec
        ANDI             R3, R1, 1   # 0x3df0
        SETP_NE_NPI      P2, R0, R3, 0   # 0x3df4
        C_MOV            R3, R1   # 0x3df8
        MOV_P            R3, 2, R4, R0, R0   # 0x3dfa
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x3dfe
        C_MOV            R10, R1   # 0x3e02
        MOV_P            R10, 1, R3, R0, R0   # 0x3e04
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3e08
        MOV_P            R10, 1, R4, R0, R0   # 0x3e0c
        ADDI             R0, R14, -1   # 0x3e10
        FSUB             R4, R14, R0, R0   # 0x3e14
        MOVI48           R3, 1056964608   # 0x3e18
        C_FMUL           R4, R3   # 0x3e1e
        FFMA_F0          R3, R8, R14, R9   # 0x3e20
        FFMA_F0          R4, R6, R4, R3   # 0x3e24
        ANDI             R6, R14, 1   # 0x3e28
        SETP_NE_NPI      P1, R0, R6, 0   # 0x3e2c
        C_MOV            R6, R14   # 0x3e30
        MOV_P            R6, 1, R0, R0, R0   # 0x3e32
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x3e36
        C_MOV            R9, R14   # 0x3e3a
        MOV_P            R9, 0, R6, R0, R0   # 0x3e3c
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x3e40
        MOV_P            R9, 0, R0, R0, R0   # 0x3e44
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3e48
        C_MOV            R0, R1   # 0x3e4c
        MOV_P            R0, 0, R10, R0, R0   # 0x3e4e
        ADDI             R4, R1, 1   # 0x3e52
        FSUB             R1, R4, R1, R0   # 0x3e56
        C_MOV            R6, R0   # 0x3e5a
        MOV_P            R6, 2, R4, R0, R0   # 0x3e5c
        MOVI48           R10, 1056964608   # 0x3e60
        C_FMUL           R1, R10   # 0x3e66
        FFMA_F0          R1, R7, R1, R2   # 0x3e68
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3e6c
        C_MOV            R10, R0   # 0x3e70
        MOV_P            R10, 0, R6, R0, R0   # 0x3e72
        MOVI             R6, 0   # 0x3e76
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x3e7a
        MOV_P            R10, 0, R4, R0, R0   # 0x3e7e
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3e82
        C_MOV            R1, R14   # 0x3e86
        MOV_P            R1, 0, R9, R0, R0   # 0x3e88
        ADDI             R4, R14, 1   # 0x3e8c
        FSUB             R6, R4, R14, R0   # 0x3e90
        C_MOV            R9, R1   # 0x3e94
        MOV_P            R9, 1, R4, R0, R0   # 0x3e96
        MOVI48           R14, 1056964608   # 0x3e9a
        C_FMUL           R6, R14   # 0x3ea0
        FFMA_F0          R6, R8, R6, R3   # 0x3ea2
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x3ea6
        C_MOV            R14, R1   # 0x3eaa
        MOV_P            R14, 0, R9, R0, R0   # 0x3eac
        MOVI             R9, 0   # 0x3eb0
        SETP_LT_F_NP     P0, R0, R9, R6   # 0x3eb4
        MOV_P            R14, 0, R4, R0, R0   # 0x3eb8
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x3ebc
        MOV_P            R0, 0, R10, R0, R0   # 0x3ec0
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x3ec4
        MOV_P            R1, 0, R14, R0, R0   # 0x3ec8
        LD_LOCAL         R2, 36   # 0x3ecc
        SHRI             R2, R2, 23   # 0x3ed0
        MOVI             R3, 0   # 0x3ed4
        MOVI             R10, 24   # 0x3ed8
        LD_PRED_LOCAL    1, 196   # 0x3edc
        MOV_P            R3, 0, R10, R0, R0   # 0x3ee0
        SUB              R2, R3, R2, R0   # 0x3ee4
        SHRI             R3, R13, 23   # 0x3ee8
        MOVI48           R9, 8388607   # 0x3eec
        MOVI             R4, 0   # 0x3ef2
        LD_PRED_LOCAL    1, 208   # 0x3ef6
        MOV_P            R4, 0, R10, R0, R0   # 0x3efa
        C_SUB            R3, R4   # 0x3efe
        ADD              R2, R3, R2, R0   # 0x3f00
        SHRI             R3, R0, 23   # 0x3f04
        ADD              R2, R3, R2, R0   # 0x3f08
        FFMA_F0          R3, R7, R0, R12   # 0x3f0c
        MOVI48           R13, 8388608   # 0x3f10
        MOVI             R7, 1   # 0x3f16
        SUB              R4, R7, R2, R0   # 0x3f1a
        SETP_LT_NP       P0, R0, R10, R4   # 0x3f1e
        ST_PRED_LOCAL    1, 196   # 0x3f22
        MOV_P            R4, 0, R10, R0, R0   # 0x3f26
        ADDI             R6, R4, -1   # 0x3f2a
        SHL              R6, R7, R6, R0   # 0x3f2e
        C_SHL            R7, R4   # 0x3f32
        ADDI             R7, R7, -1   # 0x3f34
        C_AND            R0, R9   # 0x3f38
        MOVI48           R14, 8388607   # 0x3f3a
        OR               R9, R0, R13, R0   # 0x3f40
        AND              R7, R9, R7, R0   # 0x3f44
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x3f48
        ST_PRED_LOCAL    1, 208   # 0x3f4c
        SETP_EQ_NP       P2, R0, R7, R6   # 0x3f50
        SHR              R6, R9, R4, R0   # 0x3f54
        ANDI             R4, R6, 1   # 0x3f58
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3f5c
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x3f60
        PAND             P0, 1, 0   # 0x3f64
        MOVI             R4, 0   # 0x3f66
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x3f6a
        POR              P0, 1, 0   # 0x3f6e
        PAND             P0, 2, 0   # 0x3f70
        ADDI             R2, R2, -127   # 0x3f72
        SHLI             R3, R2, 23   # 0x3f76
        OR               R0, R3, R0, R0   # 0x3f7a
        LD_PRED_LOCAL    2, 204   # 0x3f7e
        POR              P0, 1, 0   # 0x3f82
        ADDI_P           R6, 0, R6, 1   # 0x3f84
        LD_PRED_LOCAL    1, 196   # 0x3f88
        MOV_P            R6, 0, R4, R0, R0   # 0x3f8c
        MOVI48           R3, 1065353216   # 0x3f90
        C_ADD            R0, R3   # 0x3f96
        MOVI48           R3, 4294967169   # 0x3f98
        SETP_LT_NP       P0, R0, R3, R2   # 0x3f9e
        MOVI48           R12, 4294967169   # 0x3fa2
        MOV_P            R6, 0, R0, R0, R0   # 0x3fa8
        LD_LOCAL         R0, 40   # 0x3fac
        SHRI             R0, R0, 23   # 0x3fb0
        MOVI             R3, 0   # 0x3fb4
        MOVI             R9, 24   # 0x3fb8
        LD_PRED_LOCAL    1, 200   # 0x3fbc
        MOV_P            R3, 0, R9, R0, R0   # 0x3fc0
        SUB              R0, R3, R0, R0   # 0x3fc4
        SHRI             R3, R11, 23   # 0x3fc8
        LD_PRED_LOCAL    1, 204   # 0x3fcc
        MOV_P            R4, 0, R9, R0, R0   # 0x3fd0
        C_SUB            R3, R4   # 0x3fd4
        ADD              R0, R3, R0, R0   # 0x3fd6
        SHRI             R3, R1, 23   # 0x3fda
        C_ADD            R3, R0   # 0x3fde
        LD_LOCAL         R0, 48   # 0x3fe0
        FFMA_F0          R4, R8, R1, R0   # 0x3fe4
        MOVI             R8, 1   # 0x3fe8
        SUB              R0, R8, R3, R0   # 0x3fec
        SETP_LT_NP       P0, R0, R9, R0   # 0x3ff0
        ST_PRED_LOCAL    1, 196   # 0x3ff4
        MOV_P            R0, 0, R9, R0, R0   # 0x3ff8
        ADDI             R7, R0, -1   # 0x3ffc
        SHL              R7, R8, R7, R0   # 0x4000
        C_SHL            R8, R0   # 0x4004
        ADDI             R8, R8, -1   # 0x4006
        C_AND            R1, R14   # 0x400a
        OR               R9, R1, R13, R0   # 0x400c
        AND              R8, R9, R8, R0   # 0x4010
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x4014
        ST_PRED_LOCAL    1, 200   # 0x4018
        SETP_EQ_NP       P2, R0, R8, R7   # 0x401c
        SHR              R0, R9, R0, R0   # 0x4020
        ANDI             R7, R0, 1   # 0x4024
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4028
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x402c
        PAND             P0, 1, 0   # 0x4030
        MOVI             R9, 0   # 0x4032
        SETP_LT_F_NP     P1, R0, R9, R4   # 0x4036
        POR              P0, 1, 0   # 0x403a
        PAND             P0, 2, 0   # 0x403c
        ADDI             R3, R3, -127   # 0x403e
        SHLI             R4, R3, 23   # 0x4042
        OR               R1, R4, R1, R0   # 0x4046
        LD_PRED_LOCAL    2, 196   # 0x404a
        POR              P0, 1, 0   # 0x404e
        ADDI_P           R0, 0, R0, 1   # 0x4050
        LD_PRED_LOCAL    1, 196   # 0x4054
        MOV_P            R0, 0, R9, R0, R0   # 0x4058
        MOVI48           R4, 1065353216   # 0x405c
        C_ADD            R1, R4   # 0x4062
        SETP_LT_NP       P0, R0, R12, R3   # 0x4064
        MOV_P            R0, 0, R1, R0, R0   # 0x4068
        LD_LOCAL         R1, 156   # 0x406c
        LD_LOCAL         R4, 24   # 0x4070
        XOR              R1, R4, R1, R0   # 0x4074
        MOVI             R4, 127   # 0x4078
        SETP_LT_NP       P0, R0, R4, R2   # 0x407c
        MOVI             R8, 127   # 0x4080
        MOVI48           R11, 2139095040   # 0x4084
        MOV_P            R6, 0, R11, R0, R0   # 0x408a
        LD_LOCAL         R4, 12   # 0x408e
        SETP_EQ_NP       P0, R0, R4, R11   # 0x4092
        MOV_P            R6, 0, R9, R0, R0   # 0x4096
        LD_LOCAL         R7, 20   # 0x409a
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x409e
        MOV_P            R6, 1, R9, R0, R0   # 0x40a2
        MOVI             R10, 0   # 0x40a6
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x40aa
        MOV_P            R6, 1, R11, R0, R0   # 0x40ae
        MOVI48           R2, 2147483648   # 0x40b2
        C_AND            R1, R2   # 0x40b8
        MOVI48           R9, 2147483648   # 0x40ba
        SETP_EQ_NP       P1, R0, R7, R11   # 0x40c0
        MOV_P            R6, 1, R11, R0, R0   # 0x40c4
        OR               R1, R6, R1, R0   # 0x40c8
        C_MOV            R2, R1   # 0x40cc
        MOVI48           R6, 2147483647   # 0x40ce
        MOV_P            R2, 0, R6, R0, R0   # 0x40d4
        MOV_P            R1, 1, R2, R0, R0   # 0x40d8
        LD_LOCAL         R2, 160   # 0x40dc
        XOR              R2, R5, R2, R0   # 0x40e0
        SETP_LT_NP       P0, R0, R8, R3   # 0x40e4
        MOV_P            R0, 0, R11, R0, R0   # 0x40e8
        LD_LOCAL         R5, 16   # 0x40ec
        SETP_EQ_NP       P0, R0, R5, R11   # 0x40f0
        MOV_P            R0, 0, R10, R0, R0   # 0x40f4
        LD_LOCAL         R6, 28   # 0x40f8
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x40fc
        MOV_P            R0, 1, R10, R0, R0   # 0x4100
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x4104
        MOV_P            R0, 1, R11, R0, R0   # 0x4108
        C_AND            R2, R9   # 0x410c
        SETP_EQ_NP       P1, R0, R6, R11   # 0x410e
        MOV_P            R0, 1, R11, R0, R0   # 0x4112
        OR               R12, R0, R2, R0   # 0x4116
        C_MOV            R0, R12   # 0x411a
        MOVI48           R2, 2147483647   # 0x411c
        MOV_P            R0, 0, R2, R0, R0   # 0x4122
        MOV_P            R12, 1, R0, R0, R0   # 0x4126
        OR               R0, R7, R4, R0   # 0x412a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x412e
        MOV_P            R1, 0, R2, R0, R0   # 0x4132
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x4136
        MOV_P            R1, 0, R2, R0, R0   # 0x413a
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x413e
        MOV_P            R1, 0, R2, R0, R0   # 0x4142
        OR               R0, R6, R5, R0   # 0x4146
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x414a
        MOV_P            R12, 0, R2, R0, R0   # 0x414e
        SETP_LT_U_NP     P0, R0, R11, R5   # 0x4152
        MOV_P            R12, 0, R2, R0, R0   # 0x4156
        SETP_LT_U_NP     P0, R0, R11, R6   # 0x415a
        MOV_P            R12, 0, R2, R0, R0   # 0x415e
        C_FADD           R12, R12   # 0x4162
        MOVI48           R0, 3212836864   # 0x4164
        C_FADD           R12, R0   # 0x416a
        C_FADD           R1, R1   # 0x416c
        MOVI48           R2, 1065353216   # 0x416e
        FSUB             R10, R2, R1, R0   # 0x4174
        MOVI48           R0, 1056964608   # 0x4178
        C_FMUL           R10, R0   # 0x417e
        C_FMUL           R12, R0   # 0x4180
        MOVI48           R14, 1056964608   # 0x4182
        C_MOV            R0, R12   # 0x4188
        C_FMUL           R0, R0   # 0x418a
        FFMA_F0          R1, R10, R10, R0   # 0x418c
        C_FADD           R1, R2   # 0x4190
        C_MOV            R0, R1   # 0x4192
        MOVI48           R8, 1266679808   # 0x4194
        C_FMUL           R0, R8   # 0x419a
        SETP_LT_U_NP     P0, R0, R1, R13   # 0x419c
        C_MOV            R2, R1   # 0x41a0
        MOV_P            R2, 0, R0, R0, R0   # 0x41a2
        MOVI             R0, 0   # 0x41a6
        MOVI             R3, 24   # 0x41aa
        MOV_P            R0, 0, R3, R0, R0   # 0x41ae
        SHRI             R3, R2, 23   # 0x41b2
        SUB              R0, R3, R0, R0   # 0x41b6
        MOVI48           R7, 8388607   # 0x41ba
        C_AND            R2, R7   # 0x41c0
        ADDI             R0, R0, -127   # 0x41c2
        ANDI             R3, R0, 1   # 0x41c6
        SHLI             R3, R3, 23   # 0x41ca
        OR               R2, R3, R2, R0   # 0x41ce
        MOVI48           R3, 1065353216   # 0x41d2
        C_ADD            R2, R3   # 0x41d8
        RSQRT_F32        R3, R2, R0, R0   # 0x41da
        C_MOV            R4, R2   # 0x41de
        C_FMUL           R4, R3   # 0x41e0
        C_FMUL           R3, R14   # 0x41e2
        FNEG_F0          R5, R4, R0, R0   # 0x41e4
        FFMA_F0          R5, R5, R3, R14   # 0x41e8
        FFMA_ACC_F0      R4, R4, R5   # 0x41ec
        FNEG_F0          R6, R4, R0, R0   # 0x41ee
        FFMA_ACC_F0      R2, R6, R4   # 0x41f2
        FFMA_ACC_F0      R3, R3, R5   # 0x41f4
        FFMA_F0          R2, R2, R3, R4   # 0x41f6
        ANDI             R0, R0, 1022   # 0x41fa
        SHLI             R0, R0, 22   # 0x41fe
        ADD              R0, R2, R0, R0   # 0x4202
        SETP_EQ_NP       P0, R0, R1, R11   # 0x4206
        MOV_P            R0, 0, R1, R0, R0   # 0x420a
        MOVI48           R4, 2147483647   # 0x420e
        AND              R2, R1, R4, R0   # 0x4214
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x4218
        MOV_P            R0, 0, R1, R0, R0   # 0x421c
        SETP_LT_NPI      P0, R0, R1, 0   # 0x4220
        C_MOV            R1, R0   # 0x4224
        MOV_P            R1, 0, R4, R0, R0   # 0x4226
        SETP_NE_NPI      P0, R0, R2, 0   # 0x422a
        MOV_P            R0, 0, R1, R0, R0   # 0x422e
        SETP_LT_U_NP     P0, R0, R11, R2   # 0x4232
        MOV_P            R0, 0, R4, R0, R0   # 0x4236
        AND              R1, R0, R4, R0   # 0x423a
        C_MOV            R2, R1   # 0x423e
        C_FMUL           R2, R8   # 0x4240
        SETP_LT_U_NP     P1, R0, R1, R13   # 0x4242
        C_MOV            R3, R1   # 0x4246
        MOV_P            R3, 1, R2, R0, R0   # 0x4248
        AND              R2, R3, R7, R0   # 0x424c
        MOVI48           R4, 1065353216   # 0x4250
        OR               R4, R2, R4, R0   # 0x4256
        RCP_F32          R5, R4, R0, R0   # 0x425a
        FNEG_F0          R2, R4, R0, R0   # 0x425e
        MOVI48           R8, 1065353216   # 0x4262
        FFMA_F0          R6, R2, R5, R8   # 0x4268
        FFMA_ACC_F0      R5, R5, R6   # 0x426c
        FFMA_F0          R6, R2, R5, R8   # 0x426e
        FFMA_ACC_F0      R5, R5, R6   # 0x4272
        FFMA_F0          R6, R2, R5, R8   # 0x4274
        FFMA_ACC_F0      R5, R6, R5   # 0x4278
        ADDI             R6, R5, -1   # 0x427a
        FSUB             R7, R5, R6, R0   # 0x427e
        C_FMUL           R7, R14   # 0x4282
        FFMA_ACC_F0      R8, R2, R5   # 0x4284
        FFMA_F0          R4, R4, R7, R8   # 0x4286
        ANDI             R7, R5, 1   # 0x428a
        SETP_NE_NPI      P0, R0, R7, 0   # 0x428e
        C_MOV            R7, R5   # 0x4292
        MOV_P            R7, 0, R6, R0, R0   # 0x4294
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x4298
        C_MOV            R9, R5   # 0x429c
        MOV_P            R9, 2, R7, R0, R0   # 0x429e
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x42a2
        MOV_P            R9, 2, R6, R0, R0   # 0x42a6
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x42aa
        C_MOV            R4, R5   # 0x42ae
        MOV_P            R4, 2, R9, R0, R0   # 0x42b0
        ADDI             R6, R5, 1   # 0x42b4
        FSUB             R5, R6, R5, R0   # 0x42b8
        C_FMUL           R5, R14   # 0x42bc
        C_MOV            R7, R4   # 0x42be
        MOV_P            R7, 0, R6, R0, R0   # 0x42c0
        FFMA_F0          R5, R2, R5, R8   # 0x42c4
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x42c8
        C_MOV            R9, R4   # 0x42cc
        MOV_P            R9, 0, R7, R0, R0   # 0x42ce
        MOVI             R7, 0   # 0x42d2
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x42d6
        MOV_P            R9, 0, R6, R0, R0   # 0x42da
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x42de
        MOVI             R14, 0   # 0x42e2
        MOV_P            R4, 0, R9, R0, R0   # 0x42e6
        SHRI             R3, R3, 23   # 0x42ea
        MOVI             R5, 0   # 0x42ee
        MOVI             R6, 24   # 0x42f2
        MOV_P            R5, 1, R6, R0, R0   # 0x42f6
        SUB              R3, R5, R3, R0   # 0x42fa
        SHRI             R5, R4, 23   # 0x42fe
        C_ADD            R5, R3   # 0x4302
        MOVI48           R3, 4294967170   # 0x4304
        C_SUB            R3, R5   # 0x430a
        SETP_LT_NP       P0, R0, R6, R3   # 0x430c
        ST_PRED_LOCAL    1, 196   # 0x4310
        MOVI             R6, 24   # 0x4314
        MOV_P            R3, 0, R6, R0, R0   # 0x4318
        ADDI             R6, R3, -1   # 0x431c
        MOVI             R7, 1   # 0x4320
        SHL              R6, R7, R6, R0   # 0x4324
        C_SHL            R7, R3   # 0x4328
        MOVI48           R8, 8388607   # 0x432a
        AND              R8, R4, R8, R0   # 0x4330
        OR               R9, R8, R13, R0   # 0x4334
        SHR              R3, R9, R3, R0   # 0x4338
        ADDI             R7, R7, -1   # 0x433c
        AND              R7, R9, R7, R0   # 0x4340
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x4344
        ST_PRED_LOCAL    1, 200   # 0x4348
        SETP_EQ_NP       P2, R0, R7, R6   # 0x434c
        SHLI             R6, R5, 23   # 0x4350
        C_OR             R6, R8   # 0x4354
        MOVI48           R8, 1065353216   # 0x4356
        MOVI48           R7, 1065353216   # 0x435c
        ST_LOCAL         R7, 128   # 0x4362
        FFMA_F0          R2, R2, R4, R7   # 0x4366
        ANDI             R4, R3, 1   # 0x436a
        SETP_NE_NPI      P0, R0, R4, 0   # 0x436e
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4372
        PAND             P0, 1, 0   # 0x4376
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x4378
        POR              P0, 1, 0   # 0x437c
        PAND             P0, 2, 0   # 0x437e
        ADD              R2, R6, R8, R0   # 0x4380
        C_MOV            R6, R10   # 0x4384
        LD_PRED_LOCAL    2, 196   # 0x4386
        POR              P0, 1, 0   # 0x438a
        ADDI_P           R3, 0, R3, 1   # 0x438c
        LD_PRED_LOCAL    1, 196   # 0x4390
        MOV_P            R3, 0, R14, R0, R0   # 0x4394
        MOVI48           R4, 4294967169   # 0x4398
        SETP_LT_NP       P0, R0, R4, R5   # 0x439e
        MOV_P            R3, 0, R2, R0, R0   # 0x43a2
        MOVI             R2, 127   # 0x43a6
        SETP_LT_NP       P0, R0, R2, R5   # 0x43aa
        MOV_P            R3, 0, R11, R0, R0   # 0x43ae
        SETP_EQ_NP       P0, R0, R1, R11   # 0x43b2
        MOV_P            R3, 0, R14, R0, R0   # 0x43b6
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x43ba
        MOV_P            R3, 0, R11, R0, R0   # 0x43be
        SETP_LT_U_NP     P0, R0, R11, R1   # 0x43c2
        MOVI48           R1, 2147483648   # 0x43c6
        C_AND            R0, R1   # 0x43cc
        OR               R1, R3, R0, R0   # 0x43ce
        MOVI48           R0, 2147483647   # 0x43d2
        MOV_P            R1, 0, R0, R0, R0   # 0x43d8
        MOVI48           R0, 1080452710   # 0x43dc
        ST_LOCAL         R0, 12   # 0x43e2
        C_FMUL           R6, R1   # 0x43e6
        C_FMUL           R12, R1   # 0x43e8
        ST_LOCAL         R12, 36   # 0x43ea
        MOVI48           R12, 8388607   # 0x43ee
        FNEG_F0          R0, R1, R0, R0   # 0x43f4
        ST_LOCAL         R0, 24   # 0x43f8
        MOVI48           R1, 2147483647   # 0x43fc
        MOVI             R2, 0   # 0x4402
        MOVI             R3, 0   # 0x4406
        MOVI             R4, 0   # 0x440a
        MOVI             R0, 0   # 0x440e
        ST_LOCAL         R0, 16   # 0x4412
        ST_LOCAL         R0, 20   # 0x4416
        MOVI48           R0, 1065353216   # 0x441a
        ST_LOCAL         R0, 132   # 0x4420
        ST_LOCAL         R0, 136   # 0x4424
        MOVI             R0, 0   # 0x4428
        ST_LOCAL         R0, 96   # 0x442c
L4430:  ST_LOCAL         R6, 28   # 0x4430
        ST_LOCAL         R4, 112   # 0x4434
        ST_LOCAL         R3, 108   # 0x4438
        ST_LOCAL         R2, 104   # 0x443c
        FABS_F0          R2, R6, R0, R0   # 0x4440
        MOVI48           R0, 1266679808   # 0x4444
        C_FMUL           R2, R0   # 0x444a
        AND              R3, R6, R1, R0   # 0x444c
        ST_LOCAL         R3, 80   # 0x4450
        MOVI48           R11, 2147483647   # 0x4454
        SETP_LT_U_NP     P0, R0, R3, R13   # 0x445a
        ST_PRED_LOCAL    1, 200   # 0x445e
        ST_LOCAL         R2, 120   # 0x4462
        MOV_P            R3, 0, R2, R0, R0   # 0x4466
        ST_LOCAL         R3, 52   # 0x446a
        AND              R1, R3, R12, R0   # 0x446e
        C_OR             R1, R8   # 0x4472
        RCP_F32          R2, R1, R0, R0   # 0x4474
        MOVI48           R14, 8388607   # 0x4478
        FNEG_F0          R13, R1, R0, R0   # 0x447e
        FFMA_F0          R3, R13, R2, R8   # 0x4482
        FFMA_ACC_F0      R2, R2, R3   # 0x4486
        FFMA_F0          R3, R13, R2, R8   # 0x4488
        FFMA_ACC_F0      R2, R2, R3   # 0x448c
        FFMA_F0          R3, R13, R2, R8   # 0x448e
        FFMA_ACC_F0      R2, R3, R2   # 0x4492
        ADDI             R3, R2, -1   # 0x4494
        FSUB             R5, R2, R3, R0   # 0x4498
        MOVI48           R4, 1056964608   # 0x449c
        C_FMUL           R5, R4   # 0x44a2
        FFMA_F0          R10, R13, R2, R8   # 0x44a4
        FFMA_F0          R1, R1, R5, R10   # 0x44a8
        ANDI             R5, R2, 1   # 0x44ac
        SETP_NE_NPI      P0, R0, R5, 0   # 0x44b0
        C_MOV            R5, R2   # 0x44b4
        MOV_P            R5, 0, R3, R0, R0   # 0x44b6
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x44ba
        C_MOV            R6, R2   # 0x44be
        MOV_P            R6, 1, R5, R0, R0   # 0x44c0
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x44c4
        MOV_P            R6, 1, R3, R0, R0   # 0x44c8
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x44cc
        C_MOV            R7, R2   # 0x44d0
        MOV_P            R7, 1, R6, R0, R0   # 0x44d2
        ADDI             R1, R2, 1   # 0x44d6
        FSUB             R2, R1, R2, R0   # 0x44da
        C_MOV            R3, R7   # 0x44de
        MOV_P            R3, 0, R1, R0, R0   # 0x44e0
        C_FMUL           R2, R4   # 0x44e4
        MOVI48           R8, 1056964608   # 0x44e6
        FFMA_F0          R2, R13, R2, R10   # 0x44ec
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x44f0
        MOVI48           R4, 8388608   # 0x44f4
        C_MOV            R12, R7   # 0x44fa
        MOV_P            R12, 0, R3, R0, R0   # 0x44fc
        MOVI             R3, 0   # 0x4500
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x4504
        MOV_P            R12, 0, R1, R0, R0   # 0x4508
        LD_LOCAL         R1, 36   # 0x450c
        ST_LOCAL         R1, 36   # 0x4510
        FABS_F0          R2, R1, R0, R0   # 0x4514
        C_FMUL           R2, R0   # 0x4518
        AND              R0, R1, R11, R0   # 0x451a
        ST_LOCAL         R0, 84   # 0x451e
        SETP_LT_U_NP     P0, R0, R0, R4   # 0x4522
        ST_PRED_LOCAL    1, 196   # 0x4526
        MOVI48           R5, 1065353216   # 0x452a
        ST_LOCAL         R2, 124   # 0x4530
        MOV_P            R0, 0, R2, R0, R0   # 0x4534
        ST_LOCAL         R0, 48   # 0x4538
        AND              R1, R0, R14, R0   # 0x453c
        MOVI48           R9, 8388607   # 0x4540
        C_OR             R1, R5   # 0x4546
        RCP_F32          R2, R1, R0, R0   # 0x4548
        FNEG_F0          R0, R1, R0, R0   # 0x454c
        ST_LOCAL         R0, 40   # 0x4550
        FFMA_F0          R3, R0, R2, R5   # 0x4554
        FFMA_ACC_F0      R2, R2, R3   # 0x4558
        FFMA_F0          R3, R0, R2, R5   # 0x455a
        FFMA_ACC_F0      R2, R2, R3   # 0x455e
        FFMA_F0          R3, R0, R2, R5   # 0x4560
        FFMA_F0          R6, R3, R2, R2   # 0x4564
        ADDI             R2, R6, -1   # 0x4568
        FSUB             R11, R6, R2, R0   # 0x456c
        C_FMUL           R11, R8   # 0x4570
        FFMA_F0          R3, R0, R6, R5   # 0x4572
        FFMA_F0          R11, R1, R11, R3   # 0x4576
        ANDI             R1, R6, 1   # 0x457a
        SETP_NE_NPI      P1, R0, R1, 0   # 0x457e
        MOVI48           R0, 1266679808   # 0x4582
        C_MOV            R14, R6   # 0x4588
        MOV_P            R14, 1, R2, R0, R0   # 0x458a
        SETP_EQ_F_NPI    P0, R0, R11, 0   # 0x458e
        C_MOV            R1, R6   # 0x4592
        MOV_P            R1, 0, R14, R0, R0   # 0x4594
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x4598
        MOV_P            R1, 0, R2, R0, R0   # 0x459c
        LD_LOCAL         R2, 24   # 0x45a0
        ST_LOCAL         R2, 24   # 0x45a4
        FABS_F0          R4, R2, R0, R0   # 0x45a8
        C_FMUL           R4, R0   # 0x45ac
        MOVI48           R0, 2147483647   # 0x45ae
        AND              R0, R2, R0, R0   # 0x45b4
        ST_LOCAL         R0, 76   # 0x45b8
        MOVI48           R2, 8388608   # 0x45bc
        SETP_LT_U_NP     P0, R0, R0, R2   # 0x45c2
        ST_PRED_LOCAL    1, 204   # 0x45c6
        ST_LOCAL         R4, 116   # 0x45ca
        MOV_P            R0, 0, R4, R0, R0   # 0x45ce
        ST_LOCAL         R0, 56   # 0x45d2
        AND              R2, R0, R9, R0   # 0x45d6
        OR               R9, R2, R5, R0   # 0x45da
        RCP_F32          R2, R9, R0, R0   # 0x45de
        FNEG_F0          R11, R9, R0, R0   # 0x45e2
        FFMA_F0          R14, R11, R2, R5   # 0x45e6
        FFMA_ACC_F0      R2, R2, R14   # 0x45ea
        FFMA_F0          R14, R11, R2, R5   # 0x45ec
        FFMA_ACC_F0      R2, R2, R14   # 0x45f0
        FFMA_F0          R14, R11, R2, R5   # 0x45f2
        FFMA_F0          R14, R14, R2, R2   # 0x45f6
        ADDI             R0, R14, -1   # 0x45fa
        MOVI48           R2, 1065353216   # 0x45fe
        FSUB             R8, R14, R0, R0   # 0x4604
        MOVI48           R4, 1056964608   # 0x4608
        C_FMUL           R8, R4   # 0x460e
        FFMA_ACC_F0      R2, R11, R14   # 0x4610
        FFMA_F0          R8, R9, R8, R2   # 0x4612
        ANDI             R9, R14, 1   # 0x4616
        SETP_NE_NPI      P0, R0, R9, 0   # 0x461a
        C_MOV            R9, R14   # 0x461e
        MOV_P            R9, 0, R0, R0, R0   # 0x4620
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x4624
        C_MOV            R4, R14   # 0x4628
        MOV_P            R4, 2, R9, R0, R0   # 0x462a
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x462e
        MOV_P            R4, 2, R0, R0, R0   # 0x4632
        MOVI             R0, 0   # 0x4636
        SETP_LT_F_NP     P2, R0, R0, R10   # 0x463a
        MOV_P            R7, 2, R12, R0, R0   # 0x463e
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x4642
        C_MOV            R10, R6   # 0x4646
        MOV_P            R10, 2, R1, R0, R0   # 0x4648
        ADDI             R0, R6, 1   # 0x464c
        FSUB             R1, R0, R6, R0   # 0x4650
        C_MOV            R6, R10   # 0x4654
        MOV_P            R6, 1, R0, R0, R0   # 0x4656
        MOVI48           R9, 1056964608   # 0x465a
        C_FMUL           R1, R9   # 0x4660
        LD_LOCAL         R5, 40   # 0x4662
        FFMA_F0          R1, R5, R1, R3   # 0x4666
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x466a
        C_MOV            R8, R10   # 0x466e
        MOV_P            R8, 1, R6, R0, R0   # 0x4670
        MOVI             R5, 0   # 0x4674
        SETP_LT_F_NP     P1, R0, R5, R1   # 0x4678
        MOV_P            R8, 1, R0, R0, R0   # 0x467c
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x4680
        C_MOV            R12, R14   # 0x4684
        MOV_P            R12, 1, R4, R0, R0   # 0x4686
        ADDI             R0, R14, 1   # 0x468a
        FSUB             R1, R0, R14, R0   # 0x468e
        C_FMUL           R1, R9   # 0x4692
        C_MOV            R4, R12   # 0x4694
        MOV_P            R4, 0, R0, R0, R0   # 0x4696
        FFMA_F0          R1, R11, R1, R2   # 0x469a
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x469e
        C_MOV            R6, R12   # 0x46a2
        MOV_P            R6, 0, R4, R0, R0   # 0x46a4
        MOVI             R4, 0   # 0x46a8
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x46ac
        MOV_P            R6, 0, R0, R0, R0   # 0x46b0
        SETP_LT_F_NP     P0, R0, R4, R2   # 0x46b4
        MOV_P            R12, 0, R6, R0, R0   # 0x46b8
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x46bc
        MOV_P            R10, 0, R8, R0, R0   # 0x46c0
        LD_LOCAL         R0, 52   # 0x46c4
        SHRI             R0, R0, 23   # 0x46c8
        MOVI             R1, 0   # 0x46cc
        MOVI             R14, 24   # 0x46d0
        LD_PRED_LOCAL    1, 200   # 0x46d4
        MOV_P            R1, 0, R14, R0, R0   # 0x46d8
        SUB              R0, R1, R0, R0   # 0x46dc
        SHRI             R1, R7, 23   # 0x46e0
        ADD              R2, R1, R0, R0   # 0x46e4
        MOVI48           R0, 4294967170   # 0x46e8
        C_SUB            R0, R2   # 0x46ee
        SETP_LT_NP       P0, R0, R14, R0   # 0x46f0
        ST_PRED_LOCAL    1, 200   # 0x46f4
        MOV_P            R0, 0, R14, R0, R0   # 0x46f8
        MOVI             R8, 1   # 0x46fc
        SHL              R1, R8, R0, R0   # 0x4700
        ADDI             R1, R1, -1   # 0x4704
        MOVI48           R3, 1065353216   # 0x4708
        FFMA_F0          R6, R13, R7, R3   # 0x470e
        MOVI48           R9, 8388607   # 0x4712
        AND              R5, R7, R9, R0   # 0x4718
        MOVI48           R3, 8388608   # 0x471c
        OR               R3, R5, R3, R0   # 0x4722
        AND              R1, R3, R1, R0   # 0x4726
        C_SHR            R3, R0   # 0x472a
        ADDI             R0, R0, -1   # 0x472c
        SHL              R0, R8, R0, R0   # 0x4730
        MOVI             R7, 1   # 0x4734
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x4738
        ST_PRED_LOCAL    1, 208   # 0x473c
        SETP_EQ_NP       P1, R0, R1, R0   # 0x4740
        SHLI             R0, R2, 23   # 0x4744
        C_OR             R0, R5   # 0x4748
        ANDI             R1, R3, 1   # 0x474a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x474e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4752
        PAND             P0, 2, 0   # 0x4756
        MOVI             R1, 0   # 0x4758
        SETP_LT_F_NP     P2, R0, R1, R6   # 0x475c
        POR              P0, 2, 0   # 0x4760
        PAND             P0, 1, 0   # 0x4762
        LD_PRED_LOCAL    2, 204   # 0x4764
        POR              P0, 1, 0   # 0x4768
        ADDI_P           R3, 0, R3, 1   # 0x476a
        LD_PRED_LOCAL    1, 200   # 0x476e
        MOV_P            R3, 0, R4, R0, R0   # 0x4772
        MOVI48           R5, 1065353216   # 0x4776
        C_ADD            R0, R5   # 0x477c
        MOVI48           R1, 4294967169   # 0x477e
        SETP_LT_NP       P0, R0, R1, R2   # 0x4784
        MOV_P            R3, 0, R0, R0, R0   # 0x4788
        LD_LOCAL         R0, 56   # 0x478c
        SHRI             R0, R0, 23   # 0x4790
        MOVI             R1, 0   # 0x4794
        LD_PRED_LOCAL    1, 204   # 0x4798
        MOV_P            R1, 0, R14, R0, R0   # 0x479c
        SUB              R0, R1, R0, R0   # 0x47a0
        SHRI             R1, R12, 23   # 0x47a4
        ADD              R13, R1, R0, R0   # 0x47a8
        MOVI48           R0, 4294967170   # 0x47ac
        C_SUB            R0, R13   # 0x47b2
        SETP_LT_NP       P0, R0, R14, R0   # 0x47b4
        ST_PRED_LOCAL    1, 200   # 0x47b8
        MOV_P            R0, 0, R14, R0, R0   # 0x47bc
        SHL              R1, R7, R0, R0   # 0x47c0
        ADDI             R1, R1, -1   # 0x47c4
        FFMA_F0          R6, R11, R12, R5   # 0x47c8
        AND              R8, R12, R9, R0   # 0x47cc
        MOVI48           R11, 8388607   # 0x47d0
        MOVI48           R12, 8388608   # 0x47d6
        OR               R5, R8, R12, R0   # 0x47dc
        AND              R1, R5, R1, R0   # 0x47e0
        C_SHR            R5, R0   # 0x47e4
        ADDI             R0, R0, -1   # 0x47e6
        SHL              R0, R7, R0, R0   # 0x47ea
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x47ee
        ST_PRED_LOCAL    1, 204   # 0x47f2
        SETP_EQ_NP       P2, R0, R1, R0   # 0x47f6
        SHLI             R0, R13, 23   # 0x47fa
        C_OR             R0, R8   # 0x47fe
        ANDI             R1, R5, 1   # 0x4800
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4804
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x4808
        PAND             P0, 1, 0   # 0x480c
        MOVI             R1, 0   # 0x480e
        SETP_LT_F_NP     P1, R0, R1, R6   # 0x4812
        POR              P0, 1, 0   # 0x4816
        PAND             P0, 2, 0   # 0x4818
        LD_PRED_LOCAL    2, 200   # 0x481a
        POR              P0, 1, 0   # 0x481e
        ADDI_P           R5, 0, R5, 1   # 0x4820
        LD_PRED_LOCAL    1, 200   # 0x4824
        MOV_P            R5, 0, R4, R0, R0   # 0x4828
        MOVI48           R8, 1065353216   # 0x482c
        C_ADD            R0, R8   # 0x4832
        MOVI48           R1, 4294967169   # 0x4834
        SETP_LT_NP       P0, R0, R1, R13   # 0x483a
        MOV_P            R5, 0, R0, R0, R0   # 0x483e
        LD_LOCAL         R0, 48   # 0x4842
        SHRI             R0, R0, 23   # 0x4846
        MOVI             R1, 0   # 0x484a
        LD_PRED_LOCAL    1, 196   # 0x484e
        MOV_P            R1, 0, R14, R0, R0   # 0x4852
        SUB              R0, R1, R0, R0   # 0x4856
        SHRI             R1, R10, 23   # 0x485a
        ADD              R6, R1, R0, R0   # 0x485e
        MOVI48           R0, 4294967170   # 0x4862
        C_SUB            R0, R6   # 0x4868
        SETP_LT_NP       P0, R0, R14, R0   # 0x486a
        ST_PRED_LOCAL    1, 196   # 0x486e
        MOV_P            R0, 0, R14, R0, R0   # 0x4872
        LD_LOCAL         R1, 40   # 0x4876
        FFMA_ACC_F0      R8, R1, R10   # 0x487a
        MOVI48           R14, 1065353216   # 0x487c
        AND              R9, R10, R11, R0   # 0x4882
        ADDI             R1, R0, -1   # 0x4886
        SHL              R10, R7, R1, R0   # 0x488a
        SHL              R11, R7, R0, R0   # 0x488e
        OR               R12, R9, R12, R0   # 0x4892
        SHR              R1, R12, R0, R0   # 0x4896
        ADDI             R0, R11, -1   # 0x489a
        AND              R0, R12, R0, R0   # 0x489e
        SETP_LT_U_NP     P0, R0, R10, R0   # 0x48a2
        ST_PRED_LOCAL    1, 200   # 0x48a6
        SETP_EQ_NP       P0, R0, R0, R10   # 0x48aa
        ST_PRED_LOCAL    1, 204   # 0x48ae
        LD_LOCAL         R10, 36   # 0x48b2
        SHLI             R0, R6, 23   # 0x48b6
        C_OR             R0, R9   # 0x48ba
        ANDI             R9, R1, 1   # 0x48bc
        SETP_NE_NPI      P0, R0, R9, 0   # 0x48c0
        MOVI             R7, 0   # 0x48c4
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x48c8
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x48cc
        PAND             P0, 2, 0   # 0x48d0
        POR              P0, 1, 0   # 0x48d2
        LD_PRED_LOCAL    2, 200   # 0x48d4
        PAND             P0, 1, 0   # 0x48d8
        C_ADD            R0, R14   # 0x48da
        LD_PRED_LOCAL    2, 196   # 0x48dc
        POR              P0, 1, 0   # 0x48e0
        ADDI_P           R1, 0, R1, 1   # 0x48e2
        LD_PRED_LOCAL    1, 196   # 0x48e6
        MOV_P            R1, 0, R4, R0, R0   # 0x48ea
        MOVI48           R7, 4294967169   # 0x48ee
        SETP_LT_NP       P0, R0, R7, R6   # 0x48f4
        MOV_P            R1, 0, R0, R0, R0   # 0x48f8
        MOVI             R7, 127   # 0x48fc
        SETP_LT_NP       P0, R0, R7, R2   # 0x4900
        SETP_LT_NP       P1, R0, R7, R13   # 0x4904
        SETP_LT_NP       P2, R0, R7, R6   # 0x4908
        MOVI48           R2, 2139095040   # 0x490c
        MOV_P            R1, 2, R2, R0, R0   # 0x4912
        MOV_P            R5, 1, R2, R0, R0   # 0x4916
        LD_LOCAL         R8, 76   # 0x491a
        SETP_EQ_NP       P1, R0, R8, R2   # 0x491e
        MOV_P            R5, 1, R4, R0, R0   # 0x4922
        LD_LOCAL         R7, 84   # 0x4926
        SETP_EQ_NP       P1, R0, R7, R2   # 0x492a
        MOV_P            R1, 1, R4, R0, R0   # 0x492e
        MOV_P            R3, 0, R2, R0, R0   # 0x4932
        LD_LOCAL         R6, 80   # 0x4936
        SETP_EQ_NP       P0, R0, R6, R2   # 0x493a
        MOV_P            R3, 0, R4, R0, R0   # 0x493e
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4942
        MOV_P            R3, 0, R2, R0, R0   # 0x4946
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x494a
        MOV_P            R1, 0, R2, R0, R0   # 0x494e
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x4952
        MOV_P            R5, 0, R2, R0, R0   # 0x4956
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x495a
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x495e
        C_MOV            R0, R8   # 0x4962
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x4964
        MOVI48           R6, 2147483648   # 0x4968
        LD_LOCAL         R0, 28   # 0x496e
        C_AND            R0, R6   # 0x4972
        AND              R2, R10, R6, R0   # 0x4974
        LD_LOCAL         R7, 24   # 0x4978
        AND              R6, R7, R6, R0   # 0x497c
        C_OR             R5, R6   # 0x4980
        MOVI48           R6, 2147483647   # 0x4982
        MOV_P            R5, 2, R6, R0, R0   # 0x4988
        ST_LOCAL         R5, 52   # 0x498c
        OR               R2, R1, R2, R0   # 0x4990
        OR               R1, R3, R0, R0   # 0x4994
        MOVI             R3, 0   # 0x4998
        MOV_P            R1, 1, R6, R0, R0   # 0x499c
        MOVI48           R0, 2147483647   # 0x49a0
        MOV_P            R2, 0, R0, R0, R0   # 0x49a6
        ST_LOCAL         R2, 56   # 0x49aa
        MOVI48           R0, 4294967295   # 0x49ae
        ST_LOCAL         R0, 48   # 0x49b4
        MOVI48           R0, 1900671690   # 0x49b8
        ST_LOCAL         R0, 40   # 0x49be
        MOVI             R11, 0   # 0x49c2
        MOVI             R6, 2   # 0x49c6
L49ca:  LD_GLOBAL        R12, R6, 28   # 0x49ca
        MULI             R13, R4, 24   # 0x49ce
        ADDI             R0, R13, 2816   # 0x49d2
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x49d6
        LD_LOCAL         R5, 20   # 0x49da
        FSUB             R0, R0, R5, R0   # 0x49de
        ADDI             R2, R13, 2828   # 0x49e2
        LD_GLOBAL_IDX    R2, R12, R2, 0, 0   # 0x49e6
        FSUB             R2, R2, R5, R0   # 0x49ea
        LD_LOCAL         R8, 56   # 0x49ee
        C_MOV            R5, R8   # 0x49f2
        C_FMUL           R5, R2   # 0x49f4
        C_FMUL           R8, R0   # 0x49f6
        SETP_LT_F_NP     P1, R0, R8, R5   # 0x49f8
        C_MOV            R0, R8   # 0x49fc
        MOV_P            R0, 1, R5, R0, R0   # 0x49fe
        LD_LOCAL         R7, 40   # 0x4a02
        SETP_LT_F_NP     P0, R0, R0, R7   # 0x4a06
        C_MOV            R2, R7   # 0x4a0a
        MOV_P            R2, 0, R0, R0, R0   # 0x4a0c
        ADDI             R0, R13, 2820   # 0x4a10
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4a14
        LD_LOCAL         R7, 16   # 0x4a18
        FSUB             R0, R0, R7, R0   # 0x4a1c
        ADDI             R9, R13, 2832   # 0x4a20
        LD_GLOBAL_IDX    R9, R12, R9, 0, 0   # 0x4a24
        FSUB             R9, R9, R7, R0   # 0x4a28
        C_MOV            R14, R1   # 0x4a2c
        C_FMUL           R14, R9   # 0x4a2e
        C_MOV            R9, R1   # 0x4a30
        C_FMUL           R9, R0   # 0x4a32
        SETP_LT_F_NP     P0, R0, R9, R14   # 0x4a34
        C_MOV            R0, R9   # 0x4a38
        MOV_P            R0, 0, R14, R0, R0   # 0x4a3a
        SETP_LT_F_NP     P2, R0, R0, R2   # 0x4a3e
        MOV_P            R2, 2, R0, R0, R0   # 0x4a42
        MOV_P            R5, 1, R8, R0, R0   # 0x4a46
        ADDI             R0, R13, 2836   # 0x4a4a
        LD_GLOBAL_IDX    R0, R12, R0, 0, 0   # 0x4a4e
        ADDI             R7, R13, 2824   # 0x4a52
        LD_GLOBAL_IDX    R7, R12, R7, 0, 0   # 0x4a56
        LD_LOCAL         R8, 12   # 0x4a5a
        FSUB             R7, R7, R8, R0   # 0x4a5e
        FSUB             R0, R0, R8, R0   # 0x4a62
        LD_LOCAL         R12, 52   # 0x4a66
        C_MOV            R8, R12   # 0x4a6a
        C_FMUL           R8, R0   # 0x4a6c
        C_MOV            R0, R12   # 0x4a6e
        C_FMUL           R0, R7   # 0x4a70
        SETP_LT_F_NP     P1, R0, R0, R8   # 0x4a72
        C_MOV            R7, R0   # 0x4a76
        MOV_P            R7, 1, R8, R0, R0   # 0x4a78
        SETP_LT_F_NP     P2, R0, R7, R2   # 0x4a7c
        MOV_P            R2, 2, R7, R0, R0   # 0x4a80
        SETP_LT_F_NP     P2, R0, R3, R5   # 0x4a84
        MOVI             R7, 0   # 0x4a88
        MOV_P            R7, 2, R5, R0, R0   # 0x4a8c
        MOV_P            R14, 0, R9, R0, R0   # 0x4a90
        SETP_LT_F_NP     P0, R0, R7, R14   # 0x4a94
        MOV_P            R7, 0, R14, R0, R0   # 0x4a98
        MOV_P            R8, 1, R0, R0, R0   # 0x4a9c
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x4aa0
        MOV_P            R7, 0, R8, R0, R0   # 0x4aa4
        SETP_LE_F_NP     P0, R0, R7, R2   # 0x4aa8
        LD_PRED_LOCAL    2, 28   # 0x4aac
        PXOR             P0, 0, 1   # 0x4ab0
        LD_LOCAL         R0, 44   # 0x4ab2
        C_ADDI           R0, 1   # 0x4ab6
        ST_LOCAL         R0, 44   # 0x4ab8
        BRA_PRED         0, L4da8   # 0x4abc
        MOVI             R0, 32   # 0x4ac0
        SUB              R12, R0, R4, R0   # 0x4ac4
        MOVI48           R5, 321332815   # 0x4ac8
        SHL              R0, R5, R12, R0   # 0x4ace
        MOVI48           R7, 642665631   # 0x4ad2
        SHR              R2, R7, R4, R0   # 0x4ad8
        OR               R0, R2, R0, R0   # 0x4adc
        ADDI             R13, R4, -32   # 0x4ae0
        C_SHR            R5, R13   # 0x4ae4
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4ae6
        MOV_P            R5, 0, R0, R0, R0   # 0x4aea
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4aee
        MOV_P            R5, 0, R7, R0, R0   # 0x4af2
        LD_GLOBAL        R0, R6, 28   # 0x4af6
        C_MOV            R14, R4   # 0x4afa
        C_SHLI           R14, 3   # 0x4afc
        ADDI48           R2, R14, 4328   # 0x4afe
        LD_GLOBAL_IDX    R2, R0, R2, 0, 0   # 0x4b04
        C_ANDI           R5, 1   # 0x4b08
        SETP_NE_NPI      P0, R0, R5, 0   # 0x4b0a
        BRA_PRED         0, L4cda   # 0x4b0e
        MOVI48           R8, 1826150832   # 0x4b12
        SHL              R0, R8, R12, R0   # 0x4b18
        MOVI48           R9, 3652301664   # 0x4b1c
        SHR              R7, R9, R4, R0   # 0x4b22
        OR               R0, R7, R0, R0   # 0x4b26
        SHR              R7, R8, R13, R0   # 0x4b2a
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4b2e
        MOV_P            R7, 0, R0, R0, R0   # 0x4b32
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4b36
        MOV_P            R7, 0, R9, R0, R0   # 0x4b3a
        LD_GLOBAL        R0, R6, 28   # 0x4b3e
        ADDI48           R8, R14, 4332   # 0x4b42
        LD_GLOBAL_IDX    R12, R0, R8, 0, 0   # 0x4b48
        ANDI             R0, R7, 1   # 0x4b4c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x4b50
        BRA_PRED         4, L4da0   # 0x4b54
        ADD              R13, R12, R2, R0   # 0x4b58
        C_BRA            L4b70   # 0x4b5c
L4b5e:  MOVI             R3, 0   # 0x4b5e
        MOVI             R6, 2   # 0x4b62
L4b66:  C_ADDI           R2, 1   # 0x4b66
        SETP_LT_NP       P0, R0, R2, R13   # 0x4b68
        BRA_PRED         4, L4dbc   # 0x4b6c
L4b70:  MULI             R0, R2, 40   # 0x4b70
        LD_GLOBAL        R7, R6, 28   # 0x4b74
        LD_GLOBAL_IDX    R8, R7, R0, 0, 4   # 0x4b78
        LD_LOCAL         R9, 16   # 0x4b7c
        FSUB             R8, R9, R8, R0   # 0x4b80
        LD_GLOBAL_IDX    R9, R7, R0, 0, 0   # 0x4b84
        LD_LOCAL         R10, 20   # 0x4b88
        FSUB             R9, R10, R9, R0   # 0x4b8c
        LD_LOCAL         R12, 36   # 0x4b90
        C_FMUL           R12, R9   # 0x4b94
        LD_LOCAL         R10, 28   # 0x4b96
        FFMA_ACC_F0      R12, R8, R10   # 0x4b9a
        LD_GLOBAL_IDX    R14, R7, R0, 0, 8   # 0x4b9c
        LD_LOCAL         R10, 12   # 0x4ba0
        FSUB             R14, R10, R14, R0   # 0x4ba4
        LD_LOCAL         R10, 24   # 0x4ba8
        FFMA_ACC_F0      R12, R14, R10   # 0x4bac
        C_FMUL           R9, R9   # 0x4bae
        FFMA_F0          R8, R8, R8, R9   # 0x4bb0
        FFMA_ACC_F0      R8, R14, R14   # 0x4bb4
        LD_GLOBAL_IDX    R0, R7, R0, 0, 12   # 0x4bb6
        FNEG_F0          R7, R0, R0, R0   # 0x4bba
        FFMA_F0          R0, R0, R7, R8   # 0x4bbe
        FNEG_F0          R0, R0, R0, R0   # 0x4bc2
        FFMA_F0          R14, R12, R12, R0   # 0x4bc6
        SETP_LT_F_NP     P0, R0, R3, R14   # 0x4bca
        PXOR             P0, 0, 1   # 0x4bce
        BRA_PRED         0, L4b66   # 0x4bd0
        MOVI48           R0, 8388608   # 0x4bd4
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4bda
        MOVI             R0, 0   # 0x4bde
        MOVI             R3, 24   # 0x4be2
        MOV_P            R0, 0, R3, R0, R0   # 0x4be6
        C_MOV            R7, R14   # 0x4bea
        MOVI48           R3, 1266679808   # 0x4bec
        C_FMUL           R7, R3   # 0x4bf2
        C_MOV            R8, R14   # 0x4bf4
        MOV_P            R8, 0, R7, R0, R0   # 0x4bf6
        MOVI48           R3, 8388607   # 0x4bfa
        AND              R7, R8, R3, R0   # 0x4c00
        SHRI             R8, R8, 23   # 0x4c04
        SUB              R0, R8, R0, R0   # 0x4c08
        ADDI             R0, R0, -127   # 0x4c0c
        ANDI             R8, R0, 1   # 0x4c10
        SHLI             R8, R8, 23   # 0x4c14
        OR               R7, R8, R7, R0   # 0x4c18
        MOVI48           R3, 1065353216   # 0x4c1c
        C_ADD            R7, R3   # 0x4c22
        RSQRT_F32        R8, R7, R0, R0   # 0x4c24
        C_MOV            R9, R7   # 0x4c28
        C_FMUL           R9, R8   # 0x4c2a
        MOVI48           R6, 1056964608   # 0x4c2c
        C_FMUL           R8, R6   # 0x4c32
        FNEG_F0          R3, R9, R0, R0   # 0x4c34
        FFMA_F0          R3, R3, R8, R6   # 0x4c38
        FFMA_ACC_F0      R9, R9, R3   # 0x4c3c
        FNEG_F0          R6, R9, R0, R0   # 0x4c3e
        FFMA_F0          R6, R6, R9, R7   # 0x4c42
        FFMA_F0          R3, R8, R3, R8   # 0x4c46
        FFMA_F0          R3, R6, R3, R9   # 0x4c4a
        ANDI             R0, R0, 1022   # 0x4c4e
        SHLI             R0, R0, 22   # 0x4c52
        ADD              R0, R3, R0, R0   # 0x4c56
        MOVI48           R9, 2139095040   # 0x4c5a
        SETP_EQ_NP       P0, R0, R14, R9   # 0x4c60
        MOV_P            R0, 0, R14, R0, R0   # 0x4c64
        MOVI48           R8, 2147483647   # 0x4c68
        AND              R3, R14, R8, R0   # 0x4c6e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x4c72
        MOV_P            R0, 0, R14, R0, R0   # 0x4c76
        SETP_LT_NPI      P0, R0, R14, 0   # 0x4c7a
        C_MOV            R6, R0   # 0x4c7e
        MOV_P            R6, 0, R8, R0, R0   # 0x4c80
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4c84
        MOV_P            R0, 0, R6, R0, R0   # 0x4c88
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x4c8c
        MOV_P            R0, 0, R8, R0, R0   # 0x4c90
        FNEG_F0          R3, R12, R0, R0   # 0x4c94
        FSUB             R6, R0, R12, R0   # 0x4c98
        FSUB             R12, R3, R0, R0   # 0x4c9c
        MOVI48           R3, 953267991   # 0x4ca0
        SETP_LE_F_NP     P0, R0, R12, R3   # 0x4ca6
        MOV_P            R12, 0, R6, R0, R0   # 0x4caa
        SETP_LT_F_NP     P0, R0, R3, R12   # 0x4cae
        PXOR             P0, 0, 1   # 0x4cb2
        BRA_PRED         0, L4b5e   # 0x4cb4
        LD_LOCAL         R0, 40   # 0x4cb8
        SETP_LT_F_NP     P0, R0, R12, R0   # 0x4cbc
        PXOR             P0, 0, 1   # 0x4cc0
        MOVI             R3, 0   # 0x4cc2
        MOVI             R6, 2   # 0x4cc6
        BRA_PRED         0, L4b66   # 0x4cca
        ST_LOCAL         R12, 40   # 0x4cce
        ST_LOCAL         R2, 48   # 0x4cd2
        BRA              L4b66   # 0x4cd6
L4cda:  LD_GLOBAL        R13, R6, 28   # 0x4cda
        MULI             R14, R2, 24   # 0x4cde
        ADDI             R0, R14, 2832   # 0x4ce2
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4ce6
        ADDI             R3, R14, 2820   # 0x4cea
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4cee
        C_FADD           R3, R0   # 0x4cf2
        ADDI             R12, R4, 1   # 0x4cf4
        MULI             R4, R12, 24   # 0x4cf8
        ADDI             R0, R4, 2832   # 0x4cfc
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d00
        ADDI             R6, R4, 2820   # 0x4d04
        LD_GLOBAL_IDX    R6, R13, R6, 0, 0   # 0x4d08
        C_FADD           R6, R0   # 0x4d0c
        ADDI             R0, R4, 2828   # 0x4d0e
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d12
        ADDI             R7, R4, 2816   # 0x4d16
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x4d1a
        C_FADD           R7, R0   # 0x4d1e
        ADDI             R0, R14, 2828   # 0x4d20
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d24
        ADDI             R8, R14, 2816   # 0x4d28
        LD_GLOBAL_IDX    R8, R13, R8, 0, 0   # 0x4d2c
        C_FADD           R8, R0   # 0x4d30
        C_MOV            R0, R10   # 0x4d32
        C_FMUL           R0, R8   # 0x4d34
        C_MOV            R8, R10   # 0x4d36
        C_FMUL           R8, R7   # 0x4d38
        LD_LOCAL         R7, 28   # 0x4d3a
        FFMA_F0          R6, R7, R6, R8   # 0x4d3e
        FFMA_ACC_F0      R0, R7, R3   # 0x4d42
        ADDI             R3, R14, 2836   # 0x4d44
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4d48
        ADDI             R7, R14, 2824   # 0x4d4c
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x4d50
        C_FADD           R7, R3   # 0x4d54
        LD_LOCAL         R8, 24   # 0x4d56
        FFMA_F0          R14, R8, R7, R0   # 0x4d5a
        ADDI             R0, R4, 2836   # 0x4d5e
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d62
        ADDI             R3, R4, 2824   # 0x4d66
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4d6a
        C_FADD           R3, R0   # 0x4d6e
        FFMA_F0          R13, R8, R3, R6   # 0x4d70
        MOVI             R0, 23   # 0x4d74
        SETP_LT_NP       P0, R0, R0, R11   # 0x4d78
        SETP_LT_F_NP     P1, R0, R14, R13   # 0x4d7c
        C_MOV            R4, R12   # 0x4d80
        MOV_P            R4, 1, R2, R0, R0   # 0x4d82
        BRA_PRED         0, L4d98   # 0x4d86
        SETP_LT_F_NP     P0, R0, R14, R13   # 0x4d8a
        MOV_P            R2, 0, R12, R0, R0   # 0x4d8e
        ST_GLOBAL_IDX    R2, R15, R11, 1, 96   # 0x4d92
        C_ADDI           R11, 1   # 0x4d96
L4d98:  MOVI             R3, 0   # 0x4d98
        MOVI             R6, 2   # 0x4d9c
L4da0:  SETP_NE_NPI      P0, R0, R5, 0   # 0x4da0
        BRA_PRED         0, L49ca   # 0x4da4
L4da8:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x4da8
        BRA_PRED         0, L4dca   # 0x4dac
        ADDI             R11, R11, -1   # 0x4db0
        LD_GLOBAL_IDX    R4, R15, R11, 1, 96   # 0x4db4
        BRA              L49ca   # 0x4db8
L4dbc:  LD_LOCAL         R10, 36   # 0x4dbc
        SETP_NE_NPI      P0, R0, R5, 0   # 0x4dc0
        BRA_PRED         0, L49ca   # 0x4dc4
        C_BRA            L4da8   # 0x4dc8
L4dca:  SETP_LT_F_NPI    P0, R0, R10, 0   # 0x4dca
        LD_PRED_LOCAL    2, 28   # 0x4dce
        PXOR             P0, 0, 1   # 0x4dd2
        BRA_PRED         0, L503a   # 0x4dd4
        MOVI48           R0, 3212836864   # 0x4dd8
        LD_LOCAL         R1, 20   # 0x4dde
        FSUB             R13, R0, R1, R0   # 0x4de2
        MOVI48           R8, 8388608   # 0x4de6
        LD_LOCAL         R14, 84   # 0x4dec
        SETP_LT_U_NP     P0, R0, R14, R8   # 0x4df0
        ST_PRED_LOCAL    1, 196   # 0x4df4
        C_MOV            R1, R14   # 0x4df8
        LD_LOCAL         R0, 124   # 0x4dfa
        MOV_P            R1, 0, R0, R0, R0   # 0x4dfe
        MOVI48           R0, 8388607   # 0x4e02
        AND              R0, R1, R0, R0   # 0x4e08
        MOVI48           R11, 8388607   # 0x4e0c
        MOVI48           R9, 1065353216   # 0x4e12
        C_OR             R0, R9   # 0x4e18
        RCP_F32          R2, R0, R0, R0   # 0x4e1a
        FNEG_F0          R5, R0, R0, R0   # 0x4e1e
        FFMA_F0          R3, R5, R2, R9   # 0x4e22
        FFMA_ACC_F0      R2, R2, R3   # 0x4e26
        FABS_F0          R3, R13, R0, R0   # 0x4e28
        MOVI48           R4, 1266679808   # 0x4e2c
        C_FMUL           R3, R4   # 0x4e32
        FFMA_F0          R6, R5, R2, R9   # 0x4e34
        FFMA_F0          R7, R2, R6, R2   # 0x4e38
        MOVI48           R2, 2147483647   # 0x4e3c
        AND              R2, R13, R2, R0   # 0x4e42
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x4e46
        C_MOV            R10, R2   # 0x4e4a
        MOV_P            R10, 2, R3, R0, R0   # 0x4e4c
        AND              R3, R10, R11, R0   # 0x4e50
        OR               R6, R3, R9, R0   # 0x4e54
        C_MOV            R3, R6   # 0x4e58
        C_FMUL           R3, R7   # 0x4e5a
        FFMA_F0          R8, R5, R3, R6   # 0x4e5c
        FFMA_ACC_F0      R3, R8, R7   # 0x4e60
        ADDI             R7, R3, -1   # 0x4e62
        FSUB             R8, R3, R7, R0   # 0x4e66
        MOVI48           R4, 1056964608   # 0x4e6a
        C_FMUL           R8, R4   # 0x4e70
        FFMA_F0          R9, R5, R3, R6   # 0x4e72
        FFMA_F0          R0, R0, R8, R9   # 0x4e76
        ANDI             R8, R3, 1   # 0x4e7a
        SETP_NE_NPI      P1, R0, R8, 0   # 0x4e7e
        C_MOV            R8, R3   # 0x4e82
        MOV_P            R8, 1, R7, R0, R0   # 0x4e84
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4e88
        C_MOV            R12, R3   # 0x4e8c
        MOV_P            R12, 0, R8, R0, R0   # 0x4e8e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4e92
        MOV_P            R12, 0, R7, R0, R0   # 0x4e96
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4e9a
        C_MOV            R11, R3   # 0x4e9e
        MOV_P            R11, 0, R12, R0, R0   # 0x4ea0
        ADDI             R0, R3, 1   # 0x4ea4
        FSUB             R3, R0, R3, R0   # 0x4ea8
        C_FMUL           R3, R4   # 0x4eac
        C_MOV            R7, R11   # 0x4eae
        MOV_P            R7, 1, R0, R0, R0   # 0x4eb0
        FFMA_F0          R3, R5, R3, R9   # 0x4eb4
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4eb8
        C_MOV            R8, R11   # 0x4ebc
        MOV_P            R8, 0, R7, R0, R0   # 0x4ebe
        MOVI             R12, 0   # 0x4ec2
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x4ec6
        MOV_P            R8, 0, R0, R0, R0   # 0x4eca
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x4ece
        MOV_P            R11, 0, R8, R0, R0   # 0x4ed2
        SHRI             R0, R1, 23   # 0x4ed6
        MOVI             R1, 0   # 0x4eda
        MOVI             R3, 0   # 0x4ede
        MOVI             R4, 24   # 0x4ee2
        LD_PRED_LOCAL    1, 196   # 0x4ee6
        MOV_P            R3, 0, R4, R0, R0   # 0x4eea
        SUB              R0, R3, R0, R0   # 0x4eee
        SHRI             R3, R10, 23   # 0x4ef2
        MOVI             R7, 0   # 0x4ef6
        MOV_P            R7, 2, R4, R0, R0   # 0x4efa
        C_SUB            R3, R7   # 0x4efe
        ADD              R0, R3, R0, R0   # 0x4f00
        SHRI             R3, R11, 23   # 0x4f04
        ADD              R0, R3, R0, R0   # 0x4f08
        MOVI             R8, 1   # 0x4f0c
        SUB              R3, R8, R0, R0   # 0x4f10
        SETP_LT_NP       P0, R0, R4, R3   # 0x4f14
        ST_PRED_LOCAL    1, 196   # 0x4f18
        MOV_P            R3, 0, R4, R0, R0   # 0x4f1c
        FFMA_ACC_F0      R6, R5, R11   # 0x4f20
        MOVI48           R4, 8388607   # 0x4f22
        AND              R7, R11, R4, R0   # 0x4f28
        MOVI48           R11, 8388608   # 0x4f2c
        ADDI             R5, R3, -1   # 0x4f32
        SHL              R5, R8, R5, R0   # 0x4f36
        C_SHL            R8, R3   # 0x4f3a
        ADDI             R8, R8, -1   # 0x4f3c
        OR               R9, R7, R11, R0   # 0x4f40
        AND              R8, R9, R8, R0   # 0x4f44
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4f48
        ST_PRED_LOCAL    1, 200   # 0x4f4c
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4f50
        ST_PRED_LOCAL    1, 204   # 0x4f54
        MOVI48           R8, 1065353216   # 0x4f58
        SHR              R5, R9, R3, R0   # 0x4f5e
        ANDI             R3, R5, 1   # 0x4f62
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4f66
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x4f6a
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4f6e
        PAND             P0, 2, 0   # 0x4f72
        POR              P0, 1, 0   # 0x4f74
        LD_PRED_LOCAL    2, 200   # 0x4f76
        PAND             P0, 1, 0   # 0x4f7a
        ADDI             R0, R0, -127   # 0x4f7c
        SHLI             R3, R0, 23   # 0x4f80
        C_OR             R3, R7   # 0x4f84
        LD_PRED_LOCAL    2, 196   # 0x4f86
        POR              P0, 1, 0   # 0x4f8a
        C_ADD            R3, R8   # 0x4f8c
        ADDI_P           R5, 0, R5, 1   # 0x4f8e
        LD_PRED_LOCAL    1, 196   # 0x4f92
        MOV_P            R5, 0, R1, R0, R0   # 0x4f96
        MOVI48           R4, 4294967169   # 0x4f9a
        SETP_LT_NP       P0, R0, R4, R0   # 0x4fa0
        MOV_P            R5, 0, R3, R0, R0   # 0x4fa4
        LD_LOCAL         R3, 36   # 0x4fa8
        XOR              R3, R13, R3, R0   # 0x4fac
        MOVI48           R4, 2147483648   # 0x4fb0
        C_AND            R3, R4   # 0x4fb6
        MOVI             R4, 127   # 0x4fb8
        SETP_LT_NP       P0, R0, R4, R0   # 0x4fbc
        MOVI48           R6, 2139095040   # 0x4fc0
        MOV_P            R5, 0, R6, R0, R0   # 0x4fc6
        SETP_EQ_NP       P0, R0, R14, R6   # 0x4fca
        MOV_P            R5, 0, R1, R0, R0   # 0x4fce
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4fd2
        MOV_P            R5, 1, R1, R0, R0   # 0x4fd6
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x4fda
        MOV_P            R5, 1, R6, R0, R0   # 0x4fde
        SETP_EQ_NP       P1, R0, R2, R6   # 0x4fe2
        MOV_P            R5, 1, R6, R0, R0   # 0x4fe6
        OR               R4, R5, R3, R0   # 0x4fea
        C_MOV            R0, R4   # 0x4fee
        MOVI48           R3, 2147483647   # 0x4ff0
        MOV_P            R0, 0, R3, R0, R0   # 0x4ff6
        MOV_P            R4, 1, R0, R0, R0   # 0x4ffa
        OR               R0, R2, R14, R0   # 0x4ffe
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x5002
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x5006
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x500a
        MOVI48           R0, 2147483647   # 0x500e
        MOV_P            R4, 2, R0, R0, R0   # 0x5014
        MOV_P            R4, 1, R0, R0, R0   # 0x5018
        MOV_P            R4, 0, R0, R0, R0   # 0x501c
        MOVI48           R2, 4294967295   # 0x5020
        LD_LOCAL         R0, 40   # 0x5026
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x502a
        LD_PRED_LOCAL    2, 28   # 0x502e
        BRA_PRED         0, L5292   # 0x5032
        BRA              L5298   # 0x5036
L503a:  MOVI48           R8, 8388608   # 0x503a
        LD_LOCAL         R14, 84   # 0x5040
        SETP_LT_U_NP     P0, R0, R14, R8   # 0x5044
        ST_PRED_LOCAL    1, 196   # 0x5048
        C_MOV            R1, R14   # 0x504c
        LD_LOCAL         R0, 124   # 0x504e
        MOV_P            R1, 0, R0, R0, R0   # 0x5052
        MOVI48           R0, 8388607   # 0x5056
        AND              R0, R1, R0, R0   # 0x505c
        MOVI48           R11, 8388607   # 0x5060
        MOVI48           R9, 1065353216   # 0x5066
        C_OR             R0, R9   # 0x506c
        RCP_F32          R2, R0, R0, R0   # 0x506e
        FNEG_F0          R5, R0, R0, R0   # 0x5072
        FFMA_F0          R3, R5, R2, R9   # 0x5076
        FFMA_ACC_F0      R2, R2, R3   # 0x507a
        LD_LOCAL         R3, 20   # 0x507c
        FSUB             R13, R9, R3, R0   # 0x5080
        FABS_F0          R3, R13, R0, R0   # 0x5084
        MOVI48           R4, 1266679808   # 0x5088
        C_FMUL           R3, R4   # 0x508e
        FFMA_F0          R6, R5, R2, R9   # 0x5090
        FFMA_F0          R7, R2, R6, R2   # 0x5094
        MOVI48           R2, 2147483647   # 0x5098
        AND              R2, R13, R2, R0   # 0x509e
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x50a2
        C_MOV            R10, R2   # 0x50a6
        MOV_P            R10, 2, R3, R0, R0   # 0x50a8
        AND              R3, R10, R11, R0   # 0x50ac
        OR               R6, R3, R9, R0   # 0x50b0
        C_MOV            R3, R6   # 0x50b4
        C_FMUL           R3, R7   # 0x50b6
        FFMA_F0          R8, R5, R3, R6   # 0x50b8
        FFMA_ACC_F0      R3, R8, R7   # 0x50bc
        ADDI             R7, R3, -1   # 0x50be
        FSUB             R8, R3, R7, R0   # 0x50c2
        MOVI48           R4, 1056964608   # 0x50c6
        C_FMUL           R8, R4   # 0x50cc
        FFMA_F0          R9, R5, R3, R6   # 0x50ce
        FFMA_F0          R0, R0, R8, R9   # 0x50d2
        ANDI             R8, R3, 1   # 0x50d6
        SETP_NE_NPI      P1, R0, R8, 0   # 0x50da
        C_MOV            R8, R3   # 0x50de
        MOV_P            R8, 1, R7, R0, R0   # 0x50e0
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x50e4
        C_MOV            R12, R3   # 0x50e8
        MOV_P            R12, 0, R8, R0, R0   # 0x50ea
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x50ee
        MOV_P            R12, 0, R7, R0, R0   # 0x50f2
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x50f6
        C_MOV            R11, R3   # 0x50fa
        MOV_P            R11, 0, R12, R0, R0   # 0x50fc
        ADDI             R0, R3, 1   # 0x5100
        FSUB             R3, R0, R3, R0   # 0x5104
        C_FMUL           R3, R4   # 0x5108
        C_MOV            R7, R11   # 0x510a
        MOV_P            R7, 1, R0, R0, R0   # 0x510c
        FFMA_F0          R3, R5, R3, R9   # 0x5110
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5114
        C_MOV            R8, R11   # 0x5118
        MOV_P            R8, 0, R7, R0, R0   # 0x511a
        MOVI             R12, 0   # 0x511e
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x5122
        MOV_P            R8, 0, R0, R0, R0   # 0x5126
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x512a
        MOV_P            R11, 0, R8, R0, R0   # 0x512e
        SHRI             R0, R1, 23   # 0x5132
        MOVI             R1, 0   # 0x5136
        MOVI             R4, 24   # 0x513a
        LD_PRED_LOCAL    1, 196   # 0x513e
        MOV_P            R1, 0, R4, R0, R0   # 0x5142
        SUB              R0, R1, R0, R0   # 0x5146
        SHRI             R1, R10, 23   # 0x514a
        MOVI             R3, 0   # 0x514e
        MOV_P            R3, 2, R4, R0, R0   # 0x5152
        C_SUB            R1, R3   # 0x5156
        ADD              R0, R1, R0, R0   # 0x5158
        SHRI             R1, R11, 23   # 0x515c
        ADD              R0, R1, R0, R0   # 0x5160
        MOVI             R1, 1   # 0x5164
        SUB              R3, R1, R0, R0   # 0x5168
        SETP_LT_NP       P0, R0, R4, R3   # 0x516c
        ST_PRED_LOCAL    1, 196   # 0x5170
        MOV_P            R3, 0, R4, R0, R0   # 0x5174
        FFMA_ACC_F0      R6, R5, R11   # 0x5178
        MOVI48           R4, 8388607   # 0x517a
        AND              R7, R11, R4, R0   # 0x5180
        MOVI48           R11, 8388608   # 0x5184
        ADDI             R5, R3, -1   # 0x518a
        SHL              R5, R1, R5, R0   # 0x518e
        SHL              R8, R1, R3, R0   # 0x5192
        ADDI             R8, R8, -1   # 0x5196
        OR               R9, R7, R11, R0   # 0x519a
        AND              R8, R9, R8, R0   # 0x519e
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x51a2
        ST_PRED_LOCAL    1, 200   # 0x51a6
        SETP_EQ_NP       P0, R0, R8, R5   # 0x51aa
        ST_PRED_LOCAL    1, 204   # 0x51ae
        MOVI48           R8, 1065353216   # 0x51b2
        SHR              R5, R9, R3, R0   # 0x51b8
        ANDI             R3, R5, 1   # 0x51bc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x51c0
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x51c4
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x51c8
        PAND             P0, 2, 0   # 0x51cc
        POR              P0, 1, 0   # 0x51ce
        LD_PRED_LOCAL    2, 200   # 0x51d0
        PAND             P0, 1, 0   # 0x51d4
        ADDI             R0, R0, -127   # 0x51d6
        SHLI             R3, R0, 23   # 0x51da
        C_OR             R3, R7   # 0x51de
        LD_PRED_LOCAL    2, 196   # 0x51e0
        POR              P0, 1, 0   # 0x51e4
        C_ADD            R3, R8   # 0x51e6
        ADDI_P           R5, 0, R5, 1   # 0x51e8
        LD_PRED_LOCAL    1, 196   # 0x51ec
        MOV_P            R5, 0, R12, R0, R0   # 0x51f0
        MOVI48           R4, 4294967169   # 0x51f4
        SETP_LT_NP       P0, R0, R4, R0   # 0x51fa
        MOV_P            R5, 0, R3, R0, R0   # 0x51fe
        MOVI             R3, 127   # 0x5202
        SETP_LT_NP       P0, R0, R3, R0   # 0x5206
        MOVI48           R6, 2139095040   # 0x520a
        MOV_P            R5, 0, R6, R0, R0   # 0x5210
        SETP_EQ_NP       P0, R0, R14, R6   # 0x5214
        MOV_P            R5, 0, R12, R0, R0   # 0x5218
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x521c
        MOV_P            R5, 1, R12, R0, R0   # 0x5220
        LD_LOCAL         R0, 36   # 0x5224
        XOR              R0, R13, R0, R0   # 0x5228
        MOVI48           R3, 2147483648   # 0x522c
        C_AND            R0, R3   # 0x5232
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5234
        MOV_P            R5, 1, R6, R0, R0   # 0x5238
        SETP_EQ_NP       P1, R0, R2, R6   # 0x523c
        MOV_P            R5, 1, R6, R0, R0   # 0x5240
        OR               R4, R5, R0, R0   # 0x5244
        C_MOV            R0, R4   # 0x5248
        MOVI48           R3, 2147483647   # 0x524a
        MOV_P            R0, 0, R3, R0, R0   # 0x5250
        MOV_P            R4, 1, R0, R0, R0   # 0x5254
        OR               R0, R2, R14, R0   # 0x5258
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x525c
        SETP_LT_U_NP     P1, R0, R6, R14   # 0x5260
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5264
        MOVI48           R0, 2147483647   # 0x5268
        MOV_P            R4, 2, R0, R0, R0   # 0x526e
        MOV_P            R4, 1, R0, R0, R0   # 0x5272
        MOV_P            R4, 0, R0, R0, R0   # 0x5276
        LD_LOCAL         R0, 40   # 0x527a
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x527e
        LD_PRED_LOCAL    2, 28   # 0x5282
        PXOR             P0, 0, 1   # 0x5286
        MOVI48           R2, 4294967295   # 0x5288
        BRA_PRED         0, L5298   # 0x528e
L5292:  ST_LOCAL         R4, 40   # 0x5292
        C_MOV            R2, R1   # 0x5296
L5298:  ST_LOCAL         R2, 52   # 0x5298
        LD_LOCAL         R0, 28   # 0x529c
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x52a0
        PXOR             P0, 0, 1   # 0x52a4
        BRA_PRED         0, L5502   # 0x52a6
        MOVI48           R0, 3212836864   # 0x52aa
        LD_LOCAL         R1, 16   # 0x52b0
        FSUB             R9, R0, R1, R0   # 0x52b4
        ST_LOCAL         R9, 56   # 0x52b8
        LD_LOCAL         R13, 80   # 0x52bc
        SETP_LT_U_NP     P0, R0, R13, R11   # 0x52c0
        ST_PRED_LOCAL    1, 196   # 0x52c4
        C_MOV            R5, R13   # 0x52c8
        LD_LOCAL         R0, 120   # 0x52ca
        MOV_P            R5, 0, R0, R0, R0   # 0x52ce
        MOVI48           R0, 8388607   # 0x52d2
        AND              R0, R5, R0, R0   # 0x52d8
        MOVI48           R12, 8388607   # 0x52dc
        C_OR             R0, R8   # 0x52e2
        RCP_F32          R2, R0, R0, R0   # 0x52e4
        FNEG_F0          R4, R0, R0, R0   # 0x52e8
        FFMA_F0          R3, R4, R2, R8   # 0x52ec
        FFMA_ACC_F0      R2, R2, R3   # 0x52f0
        FABS_F0          R3, R9, R0, R0   # 0x52f2
        MOVI48           R1, 1266679808   # 0x52f6
        C_FMUL           R3, R1   # 0x52fc
        FFMA_F0          R6, R4, R2, R8   # 0x52fe
        FFMA_F0          R7, R2, R6, R2   # 0x5302
        MOVI48           R1, 2147483647   # 0x5306
        AND              R2, R9, R1, R0   # 0x530c
        SETP_LT_U_NP     P2, R0, R2, R11   # 0x5310
        C_MOV            R10, R2   # 0x5314
        MOV_P            R10, 2, R3, R0, R0   # 0x5316
        AND              R3, R10, R12, R0   # 0x531a
        OR               R6, R3, R8, R0   # 0x531e
        C_MOV            R3, R6   # 0x5322
        C_FMUL           R3, R7   # 0x5324
        FFMA_F0          R8, R4, R3, R6   # 0x5326
        FFMA_ACC_F0      R3, R8, R7   # 0x532a
        ADDI             R7, R3, -1   # 0x532c
        FSUB             R8, R3, R7, R0   # 0x5330
        MOVI48           R1, 1056964608   # 0x5334
        C_FMUL           R8, R1   # 0x533a
        FFMA_F0          R9, R4, R3, R6   # 0x533c
        FFMA_F0          R0, R0, R8, R9   # 0x5340
        ANDI             R8, R3, 1   # 0x5344
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5348
        C_MOV            R8, R3   # 0x534c
        MOV_P            R8, 1, R7, R0, R0   # 0x534e
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5352
        C_MOV            R12, R3   # 0x5356
        MOV_P            R12, 0, R8, R0, R0   # 0x5358
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x535c
        MOV_P            R12, 0, R7, R0, R0   # 0x5360
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x5364
        C_MOV            R11, R3   # 0x5368
        MOV_P            R11, 0, R12, R0, R0   # 0x536a
        MOVI48           R12, 8388608   # 0x536e
        ADDI             R0, R3, 1   # 0x5374
        FSUB             R3, R0, R3, R0   # 0x5378
        C_FMUL           R3, R1   # 0x537c
        C_MOV            R7, R11   # 0x537e
        MOV_P            R7, 1, R0, R0, R0   # 0x5380
        FFMA_F0          R3, R4, R3, R9   # 0x5384
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5388
        C_MOV            R8, R11   # 0x538c
        MOV_P            R8, 0, R7, R0, R0   # 0x538e
        MOVI             R14, 0   # 0x5392
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x5396
        MOV_P            R8, 0, R0, R0, R0   # 0x539a
        SETP_LT_F_NP     P0, R0, R14, R9   # 0x539e
        MOV_P            R11, 0, R8, R0, R0   # 0x53a2
        SHRI             R0, R5, 23   # 0x53a6
        MOVI             R3, 0   # 0x53aa
        MOVI             R1, 24   # 0x53ae
        LD_PRED_LOCAL    1, 196   # 0x53b2
        MOV_P            R3, 0, R1, R0, R0   # 0x53b6
        SUB              R0, R3, R0, R0   # 0x53ba
        SHRI             R3, R10, 23   # 0x53be
        MOVI             R5, 0   # 0x53c2
        MOV_P            R5, 2, R1, R0, R0   # 0x53c6
        C_SUB            R3, R5   # 0x53ca
        ADD              R0, R3, R0, R0   # 0x53cc
        SHRI             R3, R11, 23   # 0x53d0
        ADD              R0, R3, R0, R0   # 0x53d4
        MOVI             R7, 1   # 0x53d8
        SUB              R3, R7, R0, R0   # 0x53dc
        SETP_LT_NP       P0, R0, R1, R3   # 0x53e0
        ST_PRED_LOCAL    1, 196   # 0x53e4
        MOV_P            R3, 0, R1, R0, R0   # 0x53e8
        FFMA_F0          R5, R4, R11, R6   # 0x53ec
        MOVI48           R1, 8388607   # 0x53f0
        AND              R6, R11, R1, R0   # 0x53f6
        ADDI             R4, R3, -1   # 0x53fa
        SHL              R4, R7, R4, R0   # 0x53fe
        C_SHL            R7, R3   # 0x5402
        ADDI             R7, R7, -1   # 0x5404
        OR               R8, R6, R12, R0   # 0x5408
        AND              R7, R8, R7, R0   # 0x540c
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x5410
        ST_PRED_LOCAL    1, 200   # 0x5414
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5418
        ST_PRED_LOCAL    1, 204   # 0x541c
        SHR              R4, R8, R3, R0   # 0x5420
        MOVI48           R8, 1065353216   # 0x5424
        ANDI             R3, R4, 1   # 0x542a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x542e
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x5432
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5436
        PAND             P0, 2, 0   # 0x543a
        POR              P0, 1, 0   # 0x543c
        LD_PRED_LOCAL    2, 200   # 0x543e
        PAND             P0, 1, 0   # 0x5442
        ADDI             R0, R0, -127   # 0x5444
        SHLI             R3, R0, 23   # 0x5448
        C_OR             R3, R6   # 0x544c
        LD_PRED_LOCAL    2, 196   # 0x544e
        POR              P0, 1, 0   # 0x5452
        C_ADD            R3, R8   # 0x5454
        ADDI_P           R4, 0, R4, 1   # 0x5456
        LD_PRED_LOCAL    1, 196   # 0x545a
        MOV_P            R4, 0, R14, R0, R0   # 0x545e
        MOVI48           R1, 4294967169   # 0x5462
        SETP_LT_NP       P0, R0, R1, R0   # 0x5468
        MOV_P            R4, 0, R3, R0, R0   # 0x546c
        MOVI             R1, 127   # 0x5470
        SETP_LT_NP       P0, R0, R1, R0   # 0x5474
        MOVI48           R3, 2139095040   # 0x5478
        MOV_P            R4, 0, R3, R0, R0   # 0x547e
        SETP_EQ_NP       P0, R0, R13, R3   # 0x5482
        MOV_P            R4, 0, R14, R0, R0   # 0x5486
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x548a
        MOV_P            R4, 1, R14, R0, R0   # 0x548e
        LD_LOCAL         R0, 28   # 0x5492
        LD_LOCAL         R1, 56   # 0x5496
        XOR              R0, R1, R0, R0   # 0x549a
        MOVI48           R1, 2147483648   # 0x549e
        C_AND            R0, R1   # 0x54a4
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x54a6
        MOV_P            R4, 1, R3, R0, R0   # 0x54aa
        SETP_EQ_NP       P1, R0, R2, R3   # 0x54ae
        MOV_P            R4, 1, R3, R0, R0   # 0x54b2
        C_OR             R4, R0   # 0x54b6
        C_MOV            R0, R4   # 0x54b8
        MOVI48           R1, 2147483647   # 0x54ba
        MOV_P            R0, 0, R1, R0, R0   # 0x54c0
        MOV_P            R4, 1, R0, R0, R0   # 0x54c4
        OR               R0, R2, R13, R0   # 0x54c8
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x54cc
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x54d0
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x54d4
        MOVI48           R0, 2147483647   # 0x54d8
        MOV_P            R4, 2, R0, R0, R0   # 0x54de
        MOV_P            R4, 1, R0, R0, R0   # 0x54e2
        MOV_P            R4, 0, R0, R0, R0   # 0x54e6
        MOVI             R1, 2   # 0x54ea
        LD_LOCAL         R0, 40   # 0x54ee
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x54f2
        LD_PRED_LOCAL    2, 28   # 0x54f6
        BRA_PRED         0, L5752   # 0x54fa
        BRA              L575a   # 0x54fe
L5502:  LD_LOCAL         R13, 80   # 0x5502
        SETP_LT_U_NP     P0, R0, R13, R11   # 0x5506
        ST_PRED_LOCAL    1, 196   # 0x550a
        C_MOV            R5, R13   # 0x550e
        LD_LOCAL         R0, 120   # 0x5510
        MOV_P            R5, 0, R0, R0, R0   # 0x5514
        MOVI48           R0, 8388607   # 0x5518
        AND              R0, R5, R0, R0   # 0x551e
        MOVI48           R12, 8388607   # 0x5522
        C_OR             R0, R8   # 0x5528
        RCP_F32          R1, R0, R0, R0   # 0x552a
        FNEG_F0          R4, R0, R0, R0   # 0x552e
        FFMA_F0          R2, R4, R1, R8   # 0x5532
        FFMA_ACC_F0      R1, R1, R2   # 0x5536
        LD_LOCAL         R2, 16   # 0x5538
        FSUB             R9, R8, R2, R0   # 0x553c
        ST_LOCAL         R9, 56   # 0x5540
        FABS_F0          R3, R9, R0, R0   # 0x5544
        MOVI48           R2, 1266679808   # 0x5548
        C_FMUL           R3, R2   # 0x554e
        FFMA_F0          R6, R4, R1, R8   # 0x5550
        FFMA_F0          R7, R1, R6, R1   # 0x5554
        MOVI48           R1, 2147483647   # 0x5558
        AND              R1, R9, R1, R0   # 0x555e
        SETP_LT_U_NP     P2, R0, R1, R11   # 0x5562
        C_MOV            R10, R1   # 0x5566
        MOV_P            R10, 2, R3, R0, R0   # 0x5568
        AND              R3, R10, R12, R0   # 0x556c
        OR               R6, R3, R8, R0   # 0x5570
        C_MOV            R3, R6   # 0x5574
        C_FMUL           R3, R7   # 0x5576
        FFMA_F0          R8, R4, R3, R6   # 0x5578
        FFMA_ACC_F0      R3, R8, R7   # 0x557c
        ADDI             R7, R3, -1   # 0x557e
        FSUB             R8, R3, R7, R0   # 0x5582
        MOVI48           R2, 1056964608   # 0x5586
        C_FMUL           R8, R2   # 0x558c
        FFMA_F0          R9, R4, R3, R6   # 0x558e
        FFMA_F0          R0, R0, R8, R9   # 0x5592
        ANDI             R8, R3, 1   # 0x5596
        SETP_NE_NPI      P1, R0, R8, 0   # 0x559a
        C_MOV            R8, R3   # 0x559e
        MOV_P            R8, 1, R7, R0, R0   # 0x55a0
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x55a4
        C_MOV            R12, R3   # 0x55a8
        MOV_P            R12, 0, R8, R0, R0   # 0x55aa
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x55ae
        MOV_P            R12, 0, R7, R0, R0   # 0x55b2
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x55b6
        C_MOV            R11, R3   # 0x55ba
        MOV_P            R11, 0, R12, R0, R0   # 0x55bc
        MOVI48           R12, 8388608   # 0x55c0
        ADDI             R0, R3, 1   # 0x55c6
        FSUB             R3, R0, R3, R0   # 0x55ca
        C_FMUL           R3, R2   # 0x55ce
        C_MOV            R7, R11   # 0x55d0
        MOV_P            R7, 1, R0, R0, R0   # 0x55d2
        FFMA_F0          R3, R4, R3, R9   # 0x55d6
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x55da
        C_MOV            R8, R11   # 0x55de
        MOV_P            R8, 0, R7, R0, R0   # 0x55e0
        MOVI             R14, 0   # 0x55e4
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x55e8
        MOV_P            R8, 0, R0, R0, R0   # 0x55ec
        SETP_LT_F_NP     P0, R0, R14, R9   # 0x55f0
        MOV_P            R11, 0, R8, R0, R0   # 0x55f4
        SHRI             R0, R5, 23   # 0x55f8
        MOVI             R3, 0   # 0x55fc
        MOVI             R2, 24   # 0x5600
        LD_PRED_LOCAL    1, 196   # 0x5604
        MOV_P            R3, 0, R2, R0, R0   # 0x5608
        SUB              R0, R3, R0, R0   # 0x560c
        SHRI             R3, R10, 23   # 0x5610
        MOVI             R5, 0   # 0x5614
        MOV_P            R5, 2, R2, R0, R0   # 0x5618
        C_SUB            R3, R5   # 0x561c
        ADD              R0, R3, R0, R0   # 0x561e
        SHRI             R3, R11, 23   # 0x5622
        ADD              R0, R3, R0, R0   # 0x5626
        MOVI             R7, 1   # 0x562a
        SUB              R3, R7, R0, R0   # 0x562e
        SETP_LT_NP       P0, R0, R2, R3   # 0x5632
        ST_PRED_LOCAL    1, 196   # 0x5636
        MOV_P            R3, 0, R2, R0, R0   # 0x563a
        FFMA_F0          R5, R4, R11, R6   # 0x563e
        MOVI48           R2, 8388607   # 0x5642
        AND              R6, R11, R2, R0   # 0x5648
        ADDI             R4, R3, -1   # 0x564c
        SHL              R4, R7, R4, R0   # 0x5650
        C_SHL            R7, R3   # 0x5654
        ADDI             R7, R7, -1   # 0x5656
        OR               R8, R6, R12, R0   # 0x565a
        AND              R7, R8, R7, R0   # 0x565e
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x5662
        ST_PRED_LOCAL    1, 200   # 0x5666
        SETP_EQ_NP       P0, R0, R7, R4   # 0x566a
        ST_PRED_LOCAL    1, 204   # 0x566e
        SHR              R4, R8, R3, R0   # 0x5672
        MOVI48           R8, 1065353216   # 0x5676
        ANDI             R3, R4, 1   # 0x567c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5680
        SETP_LT_F_NP     P1, R0, R14, R5   # 0x5684
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5688
        PAND             P0, 2, 0   # 0x568c
        POR              P0, 1, 0   # 0x568e
        LD_PRED_LOCAL    2, 200   # 0x5690
        PAND             P0, 1, 0   # 0x5694
        ADDI             R0, R0, -127   # 0x5696
        SHLI             R3, R0, 23   # 0x569a
        C_OR             R3, R6   # 0x569e
        LD_PRED_LOCAL    2, 196   # 0x56a0
        POR              P0, 1, 0   # 0x56a4
        C_ADD            R3, R8   # 0x56a6
        ADDI_P           R4, 0, R4, 1   # 0x56a8
        LD_PRED_LOCAL    1, 196   # 0x56ac
        MOV_P            R4, 0, R14, R0, R0   # 0x56b0
        MOVI48           R2, 4294967169   # 0x56b4
        SETP_LT_NP       P0, R0, R2, R0   # 0x56ba
        MOV_P            R4, 0, R3, R0, R0   # 0x56be
        MOVI             R2, 127   # 0x56c2
        SETP_LT_NP       P0, R0, R2, R0   # 0x56c6
        MOVI48           R3, 2139095040   # 0x56ca
        MOV_P            R4, 0, R3, R0, R0   # 0x56d0
        SETP_EQ_NP       P0, R0, R13, R3   # 0x56d4
        MOV_P            R4, 0, R14, R0, R0   # 0x56d8
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x56dc
        MOV_P            R4, 1, R14, R0, R0   # 0x56e0
        LD_LOCAL         R0, 28   # 0x56e4
        LD_LOCAL         R2, 56   # 0x56e8
        XOR              R0, R2, R0, R0   # 0x56ec
        MOVI48           R2, 2147483648   # 0x56f0
        C_AND            R0, R2   # 0x56f6
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x56f8
        MOV_P            R4, 1, R3, R0, R0   # 0x56fc
        SETP_EQ_NP       P1, R0, R1, R3   # 0x5700
        MOV_P            R4, 1, R3, R0, R0   # 0x5704
        C_OR             R4, R0   # 0x5708
        C_MOV            R0, R4   # 0x570a
        MOVI48           R2, 2147483647   # 0x570c
        MOV_P            R0, 0, R2, R0, R0   # 0x5712
        MOV_P            R4, 1, R0, R0, R0   # 0x5716
        OR               R0, R1, R13, R0   # 0x571a
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x571e
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x5722
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5726
        MOVI48           R0, 2147483647   # 0x572a
        MOV_P            R4, 2, R0, R0, R0   # 0x5730
        MOV_P            R4, 1, R0, R0, R0   # 0x5734
        MOV_P            R4, 0, R0, R0, R0   # 0x5738
        LD_LOCAL         R0, 40   # 0x573c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x5740
        LD_PRED_LOCAL    2, 28   # 0x5744
        PXOR             P0, 0, 1   # 0x5748
        MOVI             R1, 3   # 0x574a
        BRA_PRED         0, L575a   # 0x574e
L5752:  ST_LOCAL         R4, 40   # 0x5752
        ST_LOCAL         R1, 52   # 0x5756
L575a:  LD_LOCAL         R0, 24   # 0x575a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x575e
        PXOR             P0, 0, 1   # 0x5762
        BRA_PRED         0, L59c8   # 0x5764
        MOVI48           R0, 3212836864   # 0x5768
        LD_LOCAL         R1, 12   # 0x576e
        FSUB             R13, R0, R1, R0   # 0x5772
        LD_LOCAL         R14, 76   # 0x5776
        SETP_LT_U_NP     P0, R0, R14, R12   # 0x577a
        ST_PRED_LOCAL    1, 196   # 0x577e
        C_MOV            R5, R14   # 0x5782
        LD_LOCAL         R0, 116   # 0x5784
        MOV_P            R5, 0, R0, R0, R0   # 0x5788
        MOVI48           R0, 8388607   # 0x578c
        AND              R0, R5, R0, R0   # 0x5792
        MOVI48           R9, 8388607   # 0x5796
        C_OR             R0, R8   # 0x579c
        RCP_F32          R2, R0, R0, R0   # 0x579e
        FNEG_F0          R4, R0, R0, R0   # 0x57a2
        FFMA_F0          R3, R4, R2, R8   # 0x57a6
        FFMA_ACC_F0      R2, R2, R3   # 0x57aa
        FABS_F0          R3, R13, R0, R0   # 0x57ac
        MOVI48           R1, 1266679808   # 0x57b0
        C_FMUL           R3, R1   # 0x57b6
        FFMA_F0          R6, R4, R2, R8   # 0x57b8
        FFMA_F0          R7, R2, R6, R2   # 0x57bc
        MOVI48           R1, 2147483647   # 0x57c0
        AND              R2, R13, R1, R0   # 0x57c6
        SETP_LT_U_NP     P2, R0, R2, R12   # 0x57ca
        C_MOV            R10, R2   # 0x57ce
        MOV_P            R10, 2, R3, R0, R0   # 0x57d0
        AND              R3, R10, R9, R0   # 0x57d4
        OR               R6, R3, R8, R0   # 0x57d8
        C_MOV            R3, R6   # 0x57dc
        C_FMUL           R3, R7   # 0x57de
        FFMA_F0          R8, R4, R3, R6   # 0x57e0
        FFMA_ACC_F0      R3, R8, R7   # 0x57e4
        ADDI             R7, R3, -1   # 0x57e6
        FSUB             R8, R3, R7, R0   # 0x57ea
        MOVI48           R1, 1056964608   # 0x57ee
        C_FMUL           R8, R1   # 0x57f4
        FFMA_F0          R9, R4, R3, R6   # 0x57f6
        FFMA_F0          R0, R0, R8, R9   # 0x57fa
        ANDI             R8, R3, 1   # 0x57fe
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5802
        C_MOV            R8, R3   # 0x5806
        MOV_P            R8, 1, R7, R0, R0   # 0x5808
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x580c
        C_MOV            R12, R3   # 0x5810
        MOV_P            R12, 0, R8, R0, R0   # 0x5812
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5816
        MOV_P            R12, 0, R7, R0, R0   # 0x581a
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x581e
        C_MOV            R11, R3   # 0x5822
        MOV_P            R11, 0, R12, R0, R0   # 0x5824
        ADDI             R0, R3, 1   # 0x5828
        FSUB             R3, R0, R3, R0   # 0x582c
        C_FMUL           R3, R1   # 0x5830
        C_MOV            R7, R11   # 0x5832
        MOV_P            R7, 1, R0, R0, R0   # 0x5834
        FFMA_F0          R3, R4, R3, R9   # 0x5838
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x583c
        C_MOV            R8, R11   # 0x5840
        MOV_P            R8, 0, R7, R0, R0   # 0x5842
        MOVI             R12, 0   # 0x5846
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x584a
        MOV_P            R8, 0, R0, R0, R0   # 0x584e
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x5852
        MOV_P            R11, 0, R8, R0, R0   # 0x5856
        SHRI             R0, R5, 23   # 0x585a
        MOVI             R3, 0   # 0x585e
        MOVI             R1, 24   # 0x5862
        LD_PRED_LOCAL    1, 196   # 0x5866
        MOV_P            R3, 0, R1, R0, R0   # 0x586a
        SUB              R0, R3, R0, R0   # 0x586e
        SHRI             R3, R10, 23   # 0x5872
        MOVI             R5, 0   # 0x5876
        MOV_P            R5, 2, R1, R0, R0   # 0x587a
        C_SUB            R3, R5   # 0x587e
        ADD              R0, R3, R0, R0   # 0x5880
        SHRI             R3, R11, 23   # 0x5884
        ADD              R0, R3, R0, R0   # 0x5888
        MOVI             R7, 1   # 0x588c
        SUB              R3, R7, R0, R0   # 0x5890
        SETP_LT_NP       P0, R0, R1, R3   # 0x5894
        ST_PRED_LOCAL    1, 196   # 0x5898
        MOV_P            R3, 0, R1, R0, R0   # 0x589c
        FFMA_F0          R5, R4, R11, R6   # 0x58a0
        MOVI48           R1, 8388607   # 0x58a4
        AND              R6, R11, R1, R0   # 0x58aa
        ADDI             R4, R3, -1   # 0x58ae
        SHL              R4, R7, R4, R0   # 0x58b2
        C_SHL            R7, R3   # 0x58b6
        ADDI             R7, R7, -1   # 0x58b8
        MOVI48           R11, 8388608   # 0x58bc
        MOVI48           R1, 8388608   # 0x58c2
        OR               R8, R6, R1, R0   # 0x58c8
        AND              R7, R8, R7, R0   # 0x58cc
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x58d0
        ST_PRED_LOCAL    1, 200   # 0x58d4
        SETP_EQ_NP       P0, R0, R7, R4   # 0x58d8
        ST_PRED_LOCAL    1, 204   # 0x58dc
        SHR              R4, R8, R3, R0   # 0x58e0
        MOVI48           R8, 1065353216   # 0x58e4
        ANDI             R3, R4, 1   # 0x58ea
        SETP_NE_NPI      P0, R0, R3, 0   # 0x58ee
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x58f2
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x58f6
        PAND             P0, 2, 0   # 0x58fa
        POR              P0, 1, 0   # 0x58fc
        LD_PRED_LOCAL    2, 200   # 0x58fe
        PAND             P0, 1, 0   # 0x5902
        ADDI             R0, R0, -127   # 0x5904
        SHLI             R3, R0, 23   # 0x5908
        C_OR             R3, R6   # 0x590c
        LD_PRED_LOCAL    2, 196   # 0x590e
        POR              P0, 1, 0   # 0x5912
        C_ADD            R3, R8   # 0x5914
        ADDI_P           R4, 0, R4, 1   # 0x5916
        LD_PRED_LOCAL    1, 196   # 0x591a
        MOV_P            R4, 0, R12, R0, R0   # 0x591e
        MOVI48           R1, 4294967169   # 0x5922
        SETP_LT_NP       P0, R0, R1, R0   # 0x5928
        MOV_P            R4, 0, R3, R0, R0   # 0x592c
        MOVI             R3, 0   # 0x5930
        MOVI             R1, 127   # 0x5934
        SETP_LT_NP       P0, R0, R1, R0   # 0x5938
        MOVI48           R9, 2139095040   # 0x593c
        MOV_P            R4, 0, R9, R0, R0   # 0x5942
        SETP_EQ_NP       P0, R0, R14, R9   # 0x5946
        MOV_P            R4, 0, R3, R0, R0   # 0x594a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x594e
        MOV_P            R4, 1, R3, R0, R0   # 0x5952
        LD_LOCAL         R3, 24   # 0x5956
        XOR              R0, R13, R3, R0   # 0x595a
        MOVI48           R1, 2147483648   # 0x595e
        C_AND            R0, R1   # 0x5964
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5966
        MOV_P            R4, 1, R9, R0, R0   # 0x596a
        SETP_EQ_NP       P1, R0, R2, R9   # 0x596e
        MOV_P            R4, 1, R9, R0, R0   # 0x5972
        OR               R1, R4, R0, R0   # 0x5976
        C_MOV            R0, R1   # 0x597a
        MOVI48           R4, 2147483647   # 0x597c
        MOV_P            R0, 0, R4, R0, R0   # 0x5982
        MOV_P            R1, 1, R0, R0, R0   # 0x5986
        OR               R0, R2, R14, R0   # 0x598a
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x598e
        SETP_LT_U_NP     P1, R0, R9, R14   # 0x5992
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5996
        MOVI48           R0, 2147483647   # 0x599a
        MOV_P            R1, 2, R0, R0, R0   # 0x59a0
        MOV_P            R1, 1, R0, R0, R0   # 0x59a4
        MOV_P            R1, 0, R0, R0, R0   # 0x59a8
        MOVI             R2, 4   # 0x59ac
        LD_LOCAL         R0, 40   # 0x59b0
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x59b4
        LD_PRED_LOCAL    2, 28   # 0x59b8
        LD_LOCAL         R12, 52   # 0x59bc
        BRA_PRED         0, L5c26   # 0x59c0
        BRA              L5c2c   # 0x59c4
L59c8:  MOVI48           R0, 1082130432   # 0x59c8
        LD_LOCAL         R1, 12   # 0x59ce
        FSUB             R13, R0, R1, R0   # 0x59d2
        LD_LOCAL         R14, 76   # 0x59d6
        SETP_LT_U_NP     P0, R0, R14, R12   # 0x59da
        ST_PRED_LOCAL    1, 196   # 0x59de
        C_MOV            R5, R14   # 0x59e2
        LD_LOCAL         R0, 116   # 0x59e4
        MOV_P            R5, 0, R0, R0, R0   # 0x59e8
        MOVI48           R0, 8388607   # 0x59ec
        AND              R0, R5, R0, R0   # 0x59f2
        MOVI48           R9, 8388607   # 0x59f6
        C_OR             R0, R8   # 0x59fc
        RCP_F32          R2, R0, R0, R0   # 0x59fe
        FNEG_F0          R4, R0, R0, R0   # 0x5a02
        FFMA_F0          R3, R4, R2, R8   # 0x5a06
        FFMA_ACC_F0      R2, R2, R3   # 0x5a0a
        FABS_F0          R3, R13, R0, R0   # 0x5a0c
        MOVI48           R1, 1266679808   # 0x5a10
        C_FMUL           R3, R1   # 0x5a16
        FFMA_F0          R6, R4, R2, R8   # 0x5a18
        FFMA_F0          R7, R2, R6, R2   # 0x5a1c
        MOVI48           R1, 2147483647   # 0x5a20
        AND              R2, R13, R1, R0   # 0x5a26
        SETP_LT_U_NP     P2, R0, R2, R12   # 0x5a2a
        C_MOV            R10, R2   # 0x5a2e
        MOV_P            R10, 2, R3, R0, R0   # 0x5a30
        AND              R3, R10, R9, R0   # 0x5a34
        OR               R6, R3, R8, R0   # 0x5a38
        C_MOV            R3, R6   # 0x5a3c
        C_FMUL           R3, R7   # 0x5a3e
        FFMA_F0          R8, R4, R3, R6   # 0x5a40
        FFMA_ACC_F0      R3, R8, R7   # 0x5a44
        ADDI             R7, R3, -1   # 0x5a46
        FSUB             R8, R3, R7, R0   # 0x5a4a
        MOVI48           R1, 1056964608   # 0x5a4e
        C_FMUL           R8, R1   # 0x5a54
        FFMA_F0          R9, R4, R3, R6   # 0x5a56
        FFMA_F0          R0, R0, R8, R9   # 0x5a5a
        ANDI             R8, R3, 1   # 0x5a5e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5a62
        C_MOV            R8, R3   # 0x5a66
        MOV_P            R8, 1, R7, R0, R0   # 0x5a68
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5a6c
        C_MOV            R12, R3   # 0x5a70
        MOV_P            R12, 0, R8, R0, R0   # 0x5a72
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5a76
        MOV_P            R12, 0, R7, R0, R0   # 0x5a7a
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x5a7e
        C_MOV            R11, R3   # 0x5a82
        MOV_P            R11, 0, R12, R0, R0   # 0x5a84
        ADDI             R0, R3, 1   # 0x5a88
        FSUB             R3, R0, R3, R0   # 0x5a8c
        C_FMUL           R3, R1   # 0x5a90
        C_MOV            R7, R11   # 0x5a92
        MOV_P            R7, 1, R0, R0, R0   # 0x5a94
        FFMA_F0          R3, R4, R3, R9   # 0x5a98
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5a9c
        C_MOV            R8, R11   # 0x5aa0
        MOV_P            R8, 0, R7, R0, R0   # 0x5aa2
        MOVI             R12, 0   # 0x5aa6
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x5aaa
        MOV_P            R8, 0, R0, R0, R0   # 0x5aae
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x5ab2
        MOV_P            R11, 0, R8, R0, R0   # 0x5ab6
        SHRI             R0, R5, 23   # 0x5aba
        MOVI             R3, 0   # 0x5abe
        MOVI             R1, 24   # 0x5ac2
        LD_PRED_LOCAL    1, 196   # 0x5ac6
        MOV_P            R3, 0, R1, R0, R0   # 0x5aca
        SUB              R0, R3, R0, R0   # 0x5ace
        SHRI             R3, R10, 23   # 0x5ad2
        MOVI             R5, 0   # 0x5ad6
        MOV_P            R5, 2, R1, R0, R0   # 0x5ada
        C_SUB            R3, R5   # 0x5ade
        ADD              R0, R3, R0, R0   # 0x5ae0
        SHRI             R3, R11, 23   # 0x5ae4
        ADD              R0, R3, R0, R0   # 0x5ae8
        MOVI             R7, 1   # 0x5aec
        SUB              R3, R7, R0, R0   # 0x5af0
        SETP_LT_NP       P0, R0, R1, R3   # 0x5af4
        ST_PRED_LOCAL    1, 196   # 0x5af8
        MOV_P            R3, 0, R1, R0, R0   # 0x5afc
        FFMA_F0          R5, R4, R11, R6   # 0x5b00
        MOVI48           R1, 8388607   # 0x5b04
        AND              R6, R11, R1, R0   # 0x5b0a
        ADDI             R4, R3, -1   # 0x5b0e
        SHL              R4, R7, R4, R0   # 0x5b12
        C_SHL            R7, R3   # 0x5b16
        ADDI             R7, R7, -1   # 0x5b18
        MOVI48           R11, 8388608   # 0x5b1c
        MOVI48           R1, 8388608   # 0x5b22
        OR               R8, R6, R1, R0   # 0x5b28
        AND              R7, R8, R7, R0   # 0x5b2c
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x5b30
        ST_PRED_LOCAL    1, 200   # 0x5b34
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5b38
        ST_PRED_LOCAL    1, 204   # 0x5b3c
        SHR              R4, R8, R3, R0   # 0x5b40
        MOVI48           R8, 1065353216   # 0x5b44
        ANDI             R3, R4, 1   # 0x5b4a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5b4e
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x5b52
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5b56
        PAND             P0, 2, 0   # 0x5b5a
        POR              P0, 1, 0   # 0x5b5c
        LD_PRED_LOCAL    2, 200   # 0x5b5e
        PAND             P0, 1, 0   # 0x5b62
        ADDI             R0, R0, -127   # 0x5b64
        SHLI             R3, R0, 23   # 0x5b68
        C_OR             R3, R6   # 0x5b6c
        LD_PRED_LOCAL    2, 196   # 0x5b6e
        POR              P0, 1, 0   # 0x5b72
        C_ADD            R3, R8   # 0x5b74
        ADDI_P           R4, 0, R4, 1   # 0x5b76
        LD_PRED_LOCAL    1, 196   # 0x5b7a
        MOV_P            R4, 0, R12, R0, R0   # 0x5b7e
        MOVI48           R1, 4294967169   # 0x5b82
        SETP_LT_NP       P0, R0, R1, R0   # 0x5b88
        MOV_P            R4, 0, R3, R0, R0   # 0x5b8c
        MOVI             R3, 0   # 0x5b90
        MOVI             R1, 127   # 0x5b94
        SETP_LT_NP       P0, R0, R1, R0   # 0x5b98
        MOVI48           R9, 2139095040   # 0x5b9c
        MOV_P            R4, 0, R9, R0, R0   # 0x5ba2
        SETP_EQ_NP       P0, R0, R14, R9   # 0x5ba6
        MOV_P            R4, 0, R3, R0, R0   # 0x5baa
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5bae
        MOV_P            R4, 1, R3, R0, R0   # 0x5bb2
        LD_LOCAL         R3, 24   # 0x5bb6
        XOR              R0, R13, R3, R0   # 0x5bba
        MOVI48           R1, 2147483648   # 0x5bbe
        C_AND            R0, R1   # 0x5bc4
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5bc6
        MOV_P            R4, 1, R9, R0, R0   # 0x5bca
        SETP_EQ_NP       P1, R0, R2, R9   # 0x5bce
        MOV_P            R4, 1, R9, R0, R0   # 0x5bd2
        OR               R1, R4, R0, R0   # 0x5bd6
        C_MOV            R0, R1   # 0x5bda
        MOVI48           R4, 2147483647   # 0x5bdc
        MOV_P            R0, 0, R4, R0, R0   # 0x5be2
        MOV_P            R1, 1, R0, R0, R0   # 0x5be6
        OR               R0, R2, R14, R0   # 0x5bea
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x5bee
        SETP_LT_U_NP     P1, R0, R9, R14   # 0x5bf2
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5bf6
        MOVI48           R0, 2147483647   # 0x5bfa
        MOV_P            R1, 2, R0, R0, R0   # 0x5c00
        MOV_P            R1, 1, R0, R0, R0   # 0x5c04
        MOV_P            R1, 0, R0, R0, R0   # 0x5c08
        LD_LOCAL         R0, 40   # 0x5c0c
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x5c10
        LD_PRED_LOCAL    2, 28   # 0x5c14
        PXOR             P0, 0, 1   # 0x5c18
        MOVI             R2, 5   # 0x5c1a
        LD_LOCAL         R12, 52   # 0x5c1e
        BRA_PRED         0, L5c2c   # 0x5c22
L5c26:  ST_LOCAL         R1, 40   # 0x5c26
        C_MOV            R12, R2   # 0x5c2a
L5c2c:  MOVI             R1, 2   # 0x5c2c
        SETP_LT_NP       P0, R0, R1, R12   # 0x5c30
        LD_LOCAL         R10, 88   # 0x5c34
        LD_LOCAL         R7, 64   # 0x5c38
        LD_LOCAL         R13, 68   # 0x5c3c
        LD_LOCAL         R14, 92   # 0x5c40
        BRA_PRED         0, L5c6c   # 0x5c44
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x5c48
        LD_LOCAL         R2, 28   # 0x5c4c
        BRA_PRED         0, L5ca8   # 0x5c50
        SETP_EQ_NPI      P0, R0, R12, 1   # 0x5c54
        BRA_PRED         0, L5ce6   # 0x5c58
        SETP_EQ_NPI      P0, R0, R12, 2   # 0x5c5c
        BRA_PRED         4, L5d08   # 0x5c60
        MOVI48           R7, 1065353216   # 0x5c64
        C_BRA            L5cd0   # 0x5c6a
L5c6c:  SETP_EQ_NPI      P0, R0, R12, 3   # 0x5c6c
        LD_LOCAL         R2, 28   # 0x5c70
        BRA_PRED         0, L5cca   # 0x5c74
        SETP_EQ_NPI      P0, R0, R12, 4   # 0x5c78
        BRA_PRED         0, L6ac2   # 0x5c7c
        SETP_EQ_NPI      P0, R0, R12, 5   # 0x5c80
        BRA_PRED         4, L5d08   # 0x5c84
        MOVI48           R13, 3212836864   # 0x5c88
        MOVI             R0, 0   # 0x5c8e
        ST_LOCAL         R0, 100   # 0x5c92
        MOVI             R14, 0   # 0x5c96
        ST_LOCAL         R0, 72   # 0x5c9a
        MOVI             R10, 0   # 0x5c9e
        MOVI             R7, 0   # 0x5ca2
        C_BRA            L5d08   # 0x5ca6
L5ca8:  MOVI             R7, 0   # 0x5ca8
        MOVI48           R10, 1065353216   # 0x5cac
        MOVI48           R14, 1048576000   # 0x5cb2
        MOVI48           R0, 1061158912   # 0x5cb8
        ST_LOCAL         R0, 100   # 0x5cbe
        MOVI48           R0, 1048576000   # 0x5cc2
        C_BRA            L5d00   # 0x5cc8
L5cca:  MOVI48           R7, 3212836864   # 0x5cca
L5cd0:  MOVI             R10, 0   # 0x5cd0
        MOVI48           R0, 1061158912   # 0x5cd4
        ST_LOCAL         R0, 100   # 0x5cda
        MOVI48           R14, 1061158912   # 0x5cde
        C_BRA            L5d00   # 0x5ce4
L5ce6:  MOVI             R7, 0   # 0x5ce6
        MOVI48           R10, 3212836864   # 0x5cea
        MOVI48           R14, 1061158912   # 0x5cf0
        MOVI48           R0, 1048576000   # 0x5cf6
        ST_LOCAL         R0, 100   # 0x5cfc
L5d00:  ST_LOCAL         R0, 72   # 0x5d00
        MOVI             R13, 0   # 0x5d04
L5d08:  LD_LOCAL         R0, 12   # 0x5d08
        LD_LOCAL         R4, 40   # 0x5d0c
        FFMA_F0          R6, R3, R4, R0   # 0x5d10
        LD_LOCAL         R0, 16   # 0x5d14
        FFMA_F0          R5, R2, R4, R0   # 0x5d18
        LD_LOCAL         R0, 20   # 0x5d1c
        LD_LOCAL         R2, 36   # 0x5d20
        FFMA_F0          R3, R2, R4, R0   # 0x5d24
        MOVI48           R0, 4294967295   # 0x5d28
        SETP_LT_NP       P0, R0, R0, R12   # 0x5d2e
        ST_LOCAL         R3, 56   # 0x5d32
        ST_LOCAL         R5, 76   # 0x5d36
        ST_LOCAL         R6, 80   # 0x5d3a
        BRA_PRED         4, L5d5e   # 0x5d3e
        MOVI             R4, 0   # 0x5d42
        MOVI             R3, 0   # 0x5d46
        MOVI             R6, 0   # 0x5d4a
        MOVI             R5, 0   # 0x5d4e
        MOVI             R12, 0   # 0x5d52
        LD_LOCAL         R9, 72   # 0x5d56
        BRA              L6026   # 0x5d5a
L5d5e:  LD_GLOBAL        R1, R1, 28   # 0x5d5e
        LD_LOCAL         R14, 48   # 0x5d62
        MULI             R2, R14, 40   # 0x5d66
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x5d6a
        FSUB             R6, R6, R0, R0   # 0x5d6e
        ST_LOCAL         R6, 68   # 0x5d72
        LD_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x5d76
        FSUB             R4, R5, R0, R0   # 0x5d7a
        ST_LOCAL         R4, 64   # 0x5d7e
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x5d82
        FSUB             R0, R3, R0, R0   # 0x5d86
        ST_LOCAL         R0, 88   # 0x5d8a
        C_FMUL           R0, R0   # 0x5d8e
        FFMA_ACC_F0      R0, R4, R4   # 0x5d90
        FFMA_F0          R4, R6, R6, R0   # 0x5d92
        C_MOV            R0, R4   # 0x5d96
        MOVI48           R10, 1266679808   # 0x5d98
        C_FMUL           R0, R10   # 0x5d9e
        SETP_LT_U_NP     P0, R0, R4, R11   # 0x5da0
        C_MOV            R3, R4   # 0x5da4
        MOV_P            R3, 0, R0, R0, R0   # 0x5da6
        MOVI             R0, 0   # 0x5daa
        MOVI             R5, 24   # 0x5dae
        MOV_P            R0, 0, R5, R0, R0   # 0x5db2
        SHRI             R5, R3, 23   # 0x5db6
        SUB              R0, R5, R0, R0   # 0x5dba
        MOVI48           R5, 8388607   # 0x5dbe
        C_AND            R3, R5   # 0x5dc4
        MOVI48           R11, 8388607   # 0x5dc6
        ADDI             R0, R0, -127   # 0x5dcc
        ANDI             R5, R0, 1   # 0x5dd0
        SHLI             R5, R5, 23   # 0x5dd4
        OR               R3, R5, R3, R0   # 0x5dd8
        C_ADD            R3, R8   # 0x5ddc
        RSQRT_F32        R5, R3, R0, R0   # 0x5dde
        C_MOV            R6, R3   # 0x5de2
        C_FMUL           R6, R5   # 0x5de4
        MOVI48           R12, 1056964608   # 0x5de6
        C_FMUL           R5, R12   # 0x5dec
        FNEG_F0          R7, R6, R0, R0   # 0x5dee
        FFMA_F0          R7, R7, R5, R12   # 0x5df2
        FFMA_ACC_F0      R6, R6, R7   # 0x5df6
        MOVI48           R13, 1065353216   # 0x5df8
        FNEG_F0          R8, R6, R0, R0   # 0x5dfe
        FFMA_ACC_F0      R3, R8, R6   # 0x5e02
        FFMA_ACC_F0      R5, R5, R7   # 0x5e04
        FFMA_F0          R3, R3, R5, R6   # 0x5e06
        ANDI             R0, R0, 1022   # 0x5e0a
        SHLI             R0, R0, 22   # 0x5e0e
        C_ADD            R3, R0   # 0x5e12
        SETP_EQ_NP       P0, R0, R4, R9   # 0x5e14
        MOV_P            R3, 0, R4, R0, R0   # 0x5e18
        MOVI48           R6, 2147483647   # 0x5e1c
        AND              R0, R4, R6, R0   # 0x5e22
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x5e26
        MOV_P            R3, 0, R4, R0, R0   # 0x5e2a
        SETP_LT_NPI      P0, R0, R4, 0   # 0x5e2e
        C_MOV            R4, R3   # 0x5e32
        MOV_P            R4, 0, R6, R0, R0   # 0x5e34
        SETP_NE_NPI      P0, R0, R0, 0   # 0x5e38
        MOV_P            R3, 0, R4, R0, R0   # 0x5e3c
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x5e40
        MOV_P            R3, 0, R6, R0, R0   # 0x5e44
        AND              R4, R3, R6, R0   # 0x5e48
        C_MOV            R0, R4   # 0x5e4c
        C_FMUL           R0, R10   # 0x5e4e
        MOVI48           R5, 8388608   # 0x5e50
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x5e56
        C_MOV            R6, R4   # 0x5e5a
        MOV_P            R6, 1, R0, R0, R0   # 0x5e5c
        AND              R0, R6, R11, R0   # 0x5e60
        C_OR             R0, R13   # 0x5e64
        RCP_F32          R7, R0, R0, R0   # 0x5e66
        FNEG_F0          R5, R0, R0, R0   # 0x5e6a
        FFMA_F0          R8, R5, R7, R13   # 0x5e6e
        FFMA_ACC_F0      R7, R7, R8   # 0x5e72
        FFMA_F0          R8, R5, R7, R13   # 0x5e74
        FFMA_ACC_F0      R7, R7, R8   # 0x5e78
        FFMA_F0          R8, R5, R7, R13   # 0x5e7a
        FFMA_ACC_F0      R7, R8, R7   # 0x5e7e
        ADDI             R8, R7, -1   # 0x5e80
        FSUB             R9, R7, R8, R0   # 0x5e84
        C_FMUL           R9, R12   # 0x5e88
        FFMA_F0          R10, R5, R7, R13   # 0x5e8a
        FFMA_F0          R0, R0, R9, R10   # 0x5e8e
        ANDI             R9, R7, 1   # 0x5e92
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5e96
        C_MOV            R9, R7   # 0x5e9a
        MOV_P            R9, 0, R8, R0, R0   # 0x5e9c
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5ea0
        C_MOV            R11, R7   # 0x5ea4
        MOV_P            R11, 2, R9, R0, R0   # 0x5ea6
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5eaa
        MOV_P            R11, 2, R8, R0, R0   # 0x5eae
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5eb2
        C_MOV            R0, R7   # 0x5eb6
        MOV_P            R0, 2, R11, R0, R0   # 0x5eb8
        ADDI             R8, R7, 1   # 0x5ebc
        FSUB             R7, R8, R7, R0   # 0x5ec0
        C_FMUL           R7, R12   # 0x5ec4
        C_MOV            R9, R0   # 0x5ec6
        MOV_P            R9, 0, R8, R0, R0   # 0x5ec8
        FFMA_F0          R7, R5, R7, R10   # 0x5ecc
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5ed0
        C_MOV            R11, R0   # 0x5ed4
        MOV_P            R11, 0, R9, R0, R0   # 0x5ed6
        MOVI             R12, 0   # 0x5eda
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x5ede
        MOV_P            R11, 0, R8, R0, R0   # 0x5ee2
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x5ee6
        MOV_P            R0, 0, R11, R0, R0   # 0x5eea
        SHRI             R6, R6, 23   # 0x5eee
        MOVI             R7, 0   # 0x5ef2
        MOVI             R8, 24   # 0x5ef6
        MOV_P            R7, 1, R8, R0, R0   # 0x5efa
        SUB              R6, R7, R6, R0   # 0x5efe
        SHRI             R7, R0, 23   # 0x5f02
        ADD              R6, R7, R6, R0   # 0x5f06
        MOVI48           R7, 4294967170   # 0x5f0a
        C_SUB            R7, R6   # 0x5f10
        SETP_LT_NP       P0, R0, R8, R7   # 0x5f12
        ST_PRED_LOCAL    1, 196   # 0x5f16
        MOVI             R8, 24   # 0x5f1a
        MOV_P            R7, 0, R8, R0, R0   # 0x5f1e
        FFMA_F0          R8, R5, R0, R13   # 0x5f22
        MOVI48           R13, 2147483648   # 0x5f26
        MOVI48           R5, 8388607   # 0x5f2c
        C_AND            R0, R5   # 0x5f32
        ADDI             R5, R7, -1   # 0x5f34
        MOVI             R10, 1   # 0x5f38
        SHL              R9, R10, R5, R0   # 0x5f3c
        C_SHL            R10, R7   # 0x5f40
        MOVI48           R5, 8388608   # 0x5f42
        OR               R11, R0, R5, R0   # 0x5f48
        SHR              R5, R11, R7, R0   # 0x5f4c
        ADDI             R7, R10, -1   # 0x5f50
        AND              R7, R11, R7, R0   # 0x5f54
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x5f58
        ST_PRED_LOCAL    1, 200   # 0x5f5c
        LD_LOCAL         R10, 88   # 0x5f60
        SETP_EQ_NP       P0, R0, R7, R9   # 0x5f64
        ST_PRED_LOCAL    1, 204   # 0x5f68
        SHLI             R7, R6, 23   # 0x5f6c
        OR               R0, R7, R0, R0   # 0x5f70
        ANDI             R7, R5, 1   # 0x5f74
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5f78
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x5f7c
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5f80
        MOVI48           R8, 1065353216   # 0x5f84
        PAND             P0, 2, 0   # 0x5f8a
        POR              P0, 1, 0   # 0x5f8c
        LD_PRED_LOCAL    2, 28   # 0x5f8e
        LD_PRED_LOCAL    4, 196   # 0x5f92
        PAND             P0, 2, 0   # 0x5f96
        C_ADD            R0, R8   # 0x5f98
        LD_PRED_LOCAL    4, 192   # 0x5f9a
        POR              P0, 2, 0   # 0x5f9e
        ADDI_P           R5, 0, R5, 1   # 0x5fa0
        LD_PRED_LOCAL    1, 196   # 0x5fa4
        MOV_P            R5, 0, R12, R0, R0   # 0x5fa8
        MOVI48           R7, 4294967169   # 0x5fac
        SETP_LT_NP       P0, R0, R7, R6   # 0x5fb2
        MOV_P            R5, 0, R0, R0, R0   # 0x5fb6
        MOVI             R0, 127   # 0x5fba
        SETP_LT_NP       P0, R0, R0, R6   # 0x5fbe
        MOVI48           R6, 2139095040   # 0x5fc2
        MOV_P            R5, 0, R6, R0, R0   # 0x5fc8
        SETP_EQ_NP       P0, R0, R4, R6   # 0x5fcc
        MOV_P            R5, 0, R12, R0, R0   # 0x5fd0
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x5fd4
        MOV_P            R5, 0, R6, R0, R0   # 0x5fd8
        SETP_LT_U_NP     P0, R0, R6, R4   # 0x5fdc
        AND              R0, R3, R13, R0   # 0x5fe0
        LD_LOCAL         R13, 68   # 0x5fe4
        LD_LOCAL         R7, 64   # 0x5fe8
        OR               R0, R5, R0, R0   # 0x5fec
        MOVI48           R3, 2147483647   # 0x5ff0
        MOV_P            R0, 0, R3, R0, R0   # 0x5ff6
        C_SHLI           R14, 2   # 0x5ffa
        ADDI             R4, R14, 2560   # 0x5ffc
        LD_GLOBAL_IDX    R5, R1, R2, 0, 36   # 0x6000
        LD_GLOBAL_IDX    R6, R1, R2, 0, 32   # 0x6004
        LD_GLOBAL_IDX    R3, R1, R2, 0, 28   # 0x6008
        LD_GLOBAL_IDX    R9, R1, R2, 0, 24   # 0x600c
        LD_GLOBAL_IDX    R14, R1, R2, 0, 20   # 0x6010
        LD_GLOBAL_IDX    R2, R1, R2, 0, 16   # 0x6014
        ST_LOCAL         R2, 100   # 0x6018
        LD_GLOBAL_IDX    R4, R1, R4, 0, 0   # 0x601c
        C_FMUL           R13, R0   # 0x6020
        C_FMUL           R7, R0   # 0x6022
        C_FMUL           R10, R0   # 0x6024
L6026:  LD_LOCAL         R0, 132   # 0x6026
        C_FMUL           R0, R6   # 0x602a
        ST_LOCAL         R0, 40   # 0x602c
        LD_LOCAL         R0, 136   # 0x6030
        C_FMUL           R0, R3   # 0x6034
        ST_LOCAL         R0, 52   # 0x6036
        LD_LOCAL         R0, 128   # 0x603a
        C_FMUL           R0, R5   # 0x603e
        ST_LOCAL         R0, 48   # 0x6040
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x6044
        MOVI             R11, 2   # 0x6048
        ST_LOCAL         R10, 88   # 0x604c
        ST_LOCAL         R7, 64   # 0x6050
        ST_LOCAL         R13, 68   # 0x6054
        BRA_PRED         4, L6082   # 0x6058
        MOVI48           R1, 2147483647   # 0x605c
        MOVI48           R12, 8388607   # 0x6062
        LD_LOCAL         R2, 104   # 0x6068
        LD_LOCAL         R3, 108   # 0x606c
        LD_LOCAL         R4, 112   # 0x6070
        LD_LOCAL         R6, 28   # 0x6074
        MOVI48           R13, 8388608   # 0x6078
        BRA              L75aa   # 0x607e
L6082:  LD_LOCAL         R0, 36   # 0x6082
        C_FMUL           R0, R10   # 0x6086
        LD_LOCAL         R6, 28   # 0x6088
        FFMA_ACC_F0      R0, R7, R6   # 0x608c
        LD_LOCAL         R5, 24   # 0x608e
        FFMA_F0          R1, R13, R5, R0   # 0x6092
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6096
        FNEG_F0          R12, R13, R0, R0   # 0x609a
        MOV_P            R12, 0, R13, R0, R0   # 0x609e
        FNEG_F0          R2, R7, R0, R0   # 0x60a2
        MOV_P            R2, 0, R7, R0, R0   # 0x60a6
        FNEG_F0          R3, R10, R0, R0   # 0x60aa
        MOV_P            R3, 0, R10, R0, R0   # 0x60ae
        LD_LOCAL         R0, 96   # 0x60b2
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x60b6
        ST_LOCAL         R3, 84   # 0x60ba
        ST_LOCAL         R2, 116   # 0x60be
        BRA_PRED         0, L6336   # 0x60c2
        SETP_LT_F_NP     P0, R0, R9, R14   # 0x60c6
        C_MOV            R2, R9   # 0x60ca
        MOV_P            R2, 0, R14, R0, R0   # 0x60cc
        LD_LOCAL         R7, 100   # 0x60d0
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x60d4
        C_MOV            R0, R2   # 0x60d8
        MOV_P            R0, 0, R7, R0, R0   # 0x60da
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x60de
        MOV_P            R2, 0, R0, R0, R0   # 0x60e2
        LD_LOCAL         R3, 140   # 0x60e6
        C_MOV            R0, R3   # 0x60ea
        C_SHLI           R0, 13   # 0x60ec
        C_XOR            R0, R3   # 0x60ee
        SHRI             R5, R0, 17   # 0x60f0
        XOR              R0, R5, R0, R0   # 0x60f4
        C_MOV            R5, R0   # 0x60f8
        C_SHLI           R5, 5   # 0x60fa
        XOR              R0, R5, R0, R0   # 0x60fc
        ST_LOCAL         R0, 140   # 0x6100
        C_SHRI           R0, 8   # 0x6104
        CVT_F32_U32      R5, R0, R0, R0   # 0x6106
        MOVI48           R0, 864026624   # 0x610a
        C_FMUL           R5, R0   # 0x6110
        SETP_LE_F_NP     P0, R0, R2, R5   # 0x6112
        MOVI48           R13, 8388608   # 0x6116
        BRA_PRED         0, L631a   # 0x611c
        FABS_F0          R0, R2, R0, R0   # 0x6120
        MOVI48           R3, 1266679808   # 0x6124
        C_FMUL           R0, R3   # 0x612a
        MOVI48           R3, 2147483647   # 0x612c
        AND              R6, R2, R3, R0   # 0x6132
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x6136
        C_MOV            R11, R6   # 0x613a
        MOV_P            R11, 1, R0, R0, R0   # 0x613c
        MOVI48           R0, 8388607   # 0x6140
        AND              R0, R11, R0, R0   # 0x6146
        C_OR             R0, R8   # 0x614a
        RCP_F32          R7, R0, R0, R0   # 0x614c
        FNEG_F0          R10, R0, R0, R0   # 0x6150
        MOVI48           R3, 1065353216   # 0x6154
        FFMA_F0          R8, R10, R7, R3   # 0x615a
        FFMA_ACC_F0      R7, R7, R8   # 0x615e
        FFMA_F0          R8, R10, R7, R3   # 0x6160
        FFMA_ACC_F0      R7, R7, R8   # 0x6164
        FFMA_F0          R8, R10, R7, R3   # 0x6166
        FFMA_ACC_F0      R7, R8, R7   # 0x616a
        ADDI             R8, R7, -1   # 0x616c
        ST_LOCAL         R9, 72   # 0x6170
        FSUB             R9, R7, R8, R0   # 0x6174
        ST_LOCAL         R14, 92   # 0x6178
        MOVI48           R14, 1056964608   # 0x617c
        C_FMUL           R9, R14   # 0x6182
        ST_LOCAL         R12, 120   # 0x6184
        FFMA_F0          R12, R10, R7, R3   # 0x6188
        FFMA_F0          R0, R0, R9, R12   # 0x618c
        ANDI             R9, R7, 1   # 0x6190
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6194
        C_MOV            R9, R7   # 0x6198
        MOV_P            R9, 0, R8, R0, R0   # 0x619a
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x619e
        C_MOV            R13, R7   # 0x61a2
        MOV_P            R13, 2, R9, R0, R0   # 0x61a4
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x61a8
        MOV_P            R13, 2, R8, R0, R0   # 0x61ac
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x61b0
        C_MOV            R0, R7   # 0x61b4
        MOV_P            R0, 2, R13, R0, R0   # 0x61b6
        ADDI             R8, R7, 1   # 0x61ba
        FSUB             R7, R8, R7, R0   # 0x61be
        C_FMUL           R7, R14   # 0x61c2
        C_MOV            R9, R0   # 0x61c4
        MOV_P            R9, 0, R8, R0, R0   # 0x61c6
        FFMA_F0          R7, R10, R7, R12   # 0x61ca
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x61ce
        C_MOV            R13, R0   # 0x61d2
        MOV_P            R13, 0, R9, R0, R0   # 0x61d4
        MOVI             R9, 0   # 0x61d8
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x61dc
        MOV_P            R13, 0, R8, R0, R0   # 0x61e0
        MOVI             R7, 0   # 0x61e4
        SETP_LT_F_NP     P0, R0, R7, R12   # 0x61e8
        MOV_P            R0, 0, R13, R0, R0   # 0x61ec
        SHRI             R7, R11, 23   # 0x61f0
        MOVI             R11, 0   # 0x61f4
        MOVI             R8, 0   # 0x61f8
        MOVI             R9, 24   # 0x61fc
        MOV_P            R8, 1, R9, R0, R0   # 0x6200
        SUB              R7, R8, R7, R0   # 0x6204
        SHRI             R8, R0, 23   # 0x6208
        ADD              R12, R8, R7, R0   # 0x620c
        MOVI48           R7, 4294967170   # 0x6210
        C_SUB            R7, R12   # 0x6216
        SETP_LT_NP       P0, R0, R9, R7   # 0x6218
        ST_PRED_LOCAL    1, 196   # 0x621c
        MOV_P            R7, 0, R9, R0, R0   # 0x6220
        FFMA_F0          R8, R10, R0, R3   # 0x6224
        MOVI48           R3, 8388607   # 0x6228
        C_AND            R0, R3   # 0x622e
        ADDI             R9, R7, -1   # 0x6230
        MOVI             R3, 1   # 0x6234
        SHL              R9, R3, R9, R0   # 0x6238
        SHL              R13, R3, R7, R0   # 0x623c
        MOVI48           R3, 8388608   # 0x6240
        OR               R14, R0, R3, R0   # 0x6246
        SHR              R10, R14, R7, R0   # 0x624a
        ADDI             R7, R13, -1   # 0x624e
        AND              R7, R14, R7, R0   # 0x6252
        LD_LOCAL         R14, 92   # 0x6256
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x625a
        ST_PRED_LOCAL    1, 200   # 0x625e
        SETP_EQ_NP       P0, R0, R7, R9   # 0x6262
        ST_PRED_LOCAL    1, 204   # 0x6266
        LD_LOCAL         R9, 72   # 0x626a
        SHLI             R7, R12, 23   # 0x626e
        OR               R0, R7, R0, R0   # 0x6272
        ANDI             R7, R10, 1   # 0x6276
        SETP_NE_NPI      P0, R0, R7, 0   # 0x627a
        MOVI             R3, 0   # 0x627e
        SETP_LT_F_NP     P1, R0, R3, R8   # 0x6282
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x6286
        MOVI48           R8, 1065353216   # 0x628a
        PAND             P0, 2, 0   # 0x6290
        POR              P0, 1, 0   # 0x6292
        LD_PRED_LOCAL    2, 28   # 0x6294
        LD_PRED_LOCAL    4, 196   # 0x6298
        PAND             P0, 2, 0   # 0x629c
        C_ADD            R0, R8   # 0x629e
        LD_PRED_LOCAL    4, 192   # 0x62a0
        POR              P0, 2, 0   # 0x62a4
        ADDI_P           R10, 0, R10, 1   # 0x62a6
        LD_PRED_LOCAL    1, 196   # 0x62aa
        MOV_P            R10, 0, R11, R0, R0   # 0x62ae
        MOVI48           R3, 4294967169   # 0x62b2
        SETP_LT_NP       P0, R0, R3, R12   # 0x62b8
        LD_LOCAL         R7, 100   # 0x62bc
        MOV_P            R10, 0, R0, R0, R0   # 0x62c0
        MOVI             R0, 127   # 0x62c4
        SETP_LT_NP       P0, R0, R0, R12   # 0x62c8
        LD_LOCAL         R12, 120   # 0x62cc
        MOVI48           R13, 8388608   # 0x62d0
        MOVI48           R3, 2139095040   # 0x62d6
        MOV_P            R10, 0, R3, R0, R0   # 0x62dc
        SETP_EQ_NP       P0, R0, R6, R3   # 0x62e0
        MOV_P            R10, 0, R11, R0, R0   # 0x62e4
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x62e8
        MOV_P            R10, 0, R3, R0, R0   # 0x62ec
        SETP_LT_U_NP     P0, R0, R3, R6   # 0x62f0
        LD_LOCAL         R6, 28   # 0x62f4
        MOVI48           R0, 2147483648   # 0x62f8
        AND              R0, R2, R0, R0   # 0x62fe
        OR               R0, R10, R0, R0   # 0x6302
        LD_LOCAL         R10, 88   # 0x6306
        MOVI48           R3, 2147483647   # 0x630a
        MOV_P            R0, 0, R3, R0, R0   # 0x6310
        C_FMUL           R7, R0   # 0x6314
        C_FMUL           R14, R0   # 0x6316
        C_FMUL           R9, R0   # 0x6318
L631a:  SETP_LE_F_NP     P0, R0, R2, R5   # 0x631a
        LD_LOCAL         R5, 24   # 0x631e
        LD_LOCAL         R3, 84   # 0x6322
        LD_LOCAL         R2, 116   # 0x6326
        BRA_PRED         4, L6340   # 0x632a
        ST_LOCAL         R7, 100   # 0x632e
        BRA              L6b36   # 0x6332
L6336:  LD_LOCAL         R7, 100   # 0x6336
        MOVI48           R13, 8388608   # 0x633a
L6340:  LD_LOCAL         R0, 128   # 0x6340
        C_FMUL           R0, R9   # 0x6344
        ST_LOCAL         R0, 128   # 0x6346
        LD_LOCAL         R0, 132   # 0x634a
        C_FMUL           R0, R14   # 0x634e
        ST_LOCAL         R0, 132   # 0x6350
        LD_LOCAL         R0, 136   # 0x6354
        C_FMUL           R0, R7   # 0x6358
        ST_LOCAL         R0, 136   # 0x635a
        SETP_EQ_NPI      P0, R0, R4, 1   # 0x635e
        ST_LOCAL         R7, 100   # 0x6362
        BRA_PRED         0, L6ae8   # 0x6366
        SETP_NE_NPI      P0, R0, R4, 0   # 0x636a
        BRA_PRED         0, L6b52   # 0x636e
        ST_LOCAL         R12, 120   # 0x6372
        ST_LOCAL         R9, 72   # 0x6376
        ST_LOCAL         R14, 92   # 0x637a
        MOVI48           R3, 864026624   # 0x637e
        MOVI48           R5, 3212836864   # 0x6384
        LD_LOCAL         R6, 140   # 0x638a
L638e:  C_MOV            R0, R6   # 0x638e
        C_SHLI           R0, 13   # 0x6390
        C_XOR            R0, R6   # 0x6392
        SHRI             R1, R0, 17   # 0x6394
        XOR              R0, R1, R0, R0   # 0x6398
        C_MOV            R1, R0   # 0x639c
        C_SHLI           R1, 5   # 0x639e
        C_XOR            R1, R0   # 0x63a0
        C_MOV            R0, R1   # 0x63a2
        C_SHLI           R0, 13   # 0x63a4
        C_XOR            R0, R1   # 0x63a6
        SHRI             R2, R0, 17   # 0x63a8
        XOR              R0, R2, R0, R0   # 0x63ac
        C_MOV            R2, R0   # 0x63b0
        C_SHLI           R2, 5   # 0x63b2
        XOR              R6, R2, R0, R0   # 0x63b4
        C_SHRI           R1, 8   # 0x63b8
        C_MOV            R0, R6   # 0x63ba
        C_SHRI           R0, 8   # 0x63bc
        CVT_F32_U32      R0, R0, R0, R0   # 0x63be
        CVT_F32_U32      R1, R1, R0, R0   # 0x63c2
        C_FMUL           R0, R3   # 0x63c6
        C_FMUL           R1, R3   # 0x63c8
        C_FADD           R0, R0   # 0x63ca
        C_FADD           R1, R1   # 0x63cc
        C_FADD           R0, R5   # 0x63ce
        C_FADD           R1, R5   # 0x63d0
        C_MOV            R2, R0   # 0x63d2
        C_FMUL           R2, R2   # 0x63d4
        FFMA_ACC_F0      R2, R1, R1   # 0x63d6
        SETP_LE_F_NP     P0, R0, R8, R2   # 0x63d8
        BRA_PRED         0, L638e   # 0x63dc
        ST_LOCAL         R6, 140   # 0x63e0
        FSUB             R7, R8, R2, R0   # 0x63e4
        C_MOV            R2, R7   # 0x63e8
        MOVI48           R12, 1266679808   # 0x63ea
        C_FMUL           R2, R12   # 0x63f0
        SETP_LT_U_NP     P0, R0, R7, R13   # 0x63f2
        C_MOV            R4, R7   # 0x63f6
        MOV_P            R4, 0, R2, R0, R0   # 0x63f8
        MOVI             R11, 0   # 0x63fc
        MOVI             R2, 0   # 0x6400
        MOVI             R13, 24   # 0x6404
        MOV_P            R2, 0, R13, R0, R0   # 0x6408
        SHRI             R5, R4, 23   # 0x640c
        SUB              R2, R5, R2, R0   # 0x6410
        MOVI48           R3, 8388607   # 0x6414
        C_AND            R4, R3   # 0x641a
        ADDI             R6, R2, -127   # 0x641c
        ANDI             R2, R6, 1   # 0x6420
        SHLI             R2, R2, 23   # 0x6424
        C_OR             R2, R4   # 0x6428
        C_ADD            R2, R8   # 0x642a
        RSQRT_F32        R4, R2, R0, R0   # 0x642c
        C_MOV            R5, R2   # 0x6430
        C_FMUL           R5, R4   # 0x6432
        MOVI48           R3, 1056964608   # 0x6434
        C_FMUL           R4, R3   # 0x643a
        FNEG_F0          R8, R5, R0, R0   # 0x643c
        FFMA_F0          R8, R8, R4, R3   # 0x6440
        FFMA_ACC_F0      R5, R5, R8   # 0x6444
        FNEG_F0          R9, R5, R0, R0   # 0x6446
        FFMA_ACC_F0      R2, R9, R5   # 0x644a
        FFMA_ACC_F0      R4, R4, R8   # 0x644c
        FFMA_F0          R2, R2, R4, R5   # 0x644e
        ST_LOCAL         R2, 20   # 0x6452
        FABS_F0          R2, R10, R0, R0   # 0x6456
        MOVI48           R3, 1036831949   # 0x645a
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x6460
        MOVI48           R2, 1065353216   # 0x6464
        MOVI             R8, 0   # 0x646a
        MOV_P            R2, 0, R8, R0, R0   # 0x646e
        MOVI             R5, 0   # 0x6472
        MOVI48           R3, 1065353216   # 0x6476
        MOV_P            R5, 0, R3, R0, R0   # 0x647c
        C_MOV            R4, R5   # 0x6480
        LD_LOCAL         R10, 84   # 0x6482
        C_FMUL           R4, R10   # 0x6486
        C_MOV            R9, R2   # 0x6488
        LD_LOCAL         R3, 116   # 0x648a
        C_FMUL           R9, R3   # 0x648e
        FSUB             R14, R9, R4, R0   # 0x6490
        ST_LOCAL         R14, 16   # 0x6494
        LD_LOCAL         R4, 120   # 0x6498
        C_FMUL           R2, R4   # 0x649c
        C_MOV            R9, R10   # 0x649e
        C_FMUL           R9, R8   # 0x64a0
        FSUB             R2, R9, R2, R0   # 0x64a2
        ST_LOCAL         R2, 12   # 0x64a6
        C_FMUL           R5, R4   # 0x64aa
        C_MOV            R9, R3   # 0x64ac
        C_FMUL           R9, R8   # 0x64ae
        FSUB             R5, R5, R9, R0   # 0x64b0
        C_MOV            R9, R5   # 0x64b4
        C_FMUL           R9, R9   # 0x64b6
        FFMA_ACC_F0      R9, R2, R2   # 0x64b8
        FFMA_F0          R10, R14, R14, R9   # 0x64ba
        C_MOV            R9, R10   # 0x64be
        C_FMUL           R9, R12   # 0x64c0
        MOVI48           R2, 8388608   # 0x64c2
        SETP_LT_U_NP     P0, R0, R10, R2   # 0x64c8
        C_MOV            R12, R10   # 0x64cc
        MOV_P            R12, 0, R9, R0, R0   # 0x64ce
        MOVI             R9, 0   # 0x64d2
        MOV_P            R9, 0, R13, R0, R0   # 0x64d6
        SHRI             R13, R12, 23   # 0x64da
        SUB              R9, R13, R9, R0   # 0x64de
        MOVI48           R2, 8388607   # 0x64e2
        AND              R13, R12, R2, R0   # 0x64e8
        ADDI             R12, R9, -127   # 0x64ec
        ANDI             R9, R12, 1   # 0x64f0
        SHLI             R9, R9, 23   # 0x64f4
        C_OR             R9, R13   # 0x64f8
        MOVI48           R2, 1065353216   # 0x64fa
        C_ADD            R9, R2   # 0x6500
        RSQRT_F32        R13, R9, R0, R0   # 0x6502
        C_MOV            R14, R9   # 0x6506
        C_FMUL           R14, R13   # 0x6508
        MOVI48           R2, 1056964608   # 0x650a
        C_FMUL           R13, R2   # 0x6510
        FNEG_F0          R8, R14, R0, R0   # 0x6512
        FFMA_F0          R8, R8, R13, R2   # 0x6516
        FFMA_ACC_F0      R14, R14, R8   # 0x651a
        FNEG_F0          R3, R14, R0, R0   # 0x651c
        FFMA_F0          R3, R3, R14, R9   # 0x6520
        FFMA_F0          R8, R13, R8, R13   # 0x6524
        FFMA_F0          R3, R3, R8, R14   # 0x6528
        ANDI             R6, R6, 1022   # 0x652c
        SHLI             R6, R6, 22   # 0x6530
        LD_LOCAL         R2, 20   # 0x6534
        ADD              R6, R2, R6, R0   # 0x6538
        MOVI48           R2, 2139095040   # 0x653c
        SETP_EQ_NP       P0, R0, R7, R2   # 0x6542
        MOV_P            R6, 0, R7, R0, R0   # 0x6546
        MOVI48           R4, 2147483647   # 0x654a
        AND              R9, R7, R4, R0   # 0x6550
        ST_LOCAL         R9, 24   # 0x6554
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x6558
        MOV_P            R6, 0, R7, R0, R0   # 0x655c
        SETP_LT_NPI      P0, R0, R7, 0   # 0x6560
        C_MOV            R7, R6   # 0x6564
        MOV_P            R7, 0, R4, R0, R0   # 0x6566
        SETP_NE_NPI      P0, R0, R9, 0   # 0x656a
        MOV_P            R6, 0, R7, R0, R0   # 0x656e
        ANDI             R7, R12, 1022   # 0x6572
        SHLI             R7, R7, 22   # 0x6576
        ADD              R7, R3, R7, R0   # 0x657a
        SETP_EQ_NP       P0, R0, R10, R2   # 0x657e
        MOV_P            R7, 0, R10, R0, R0   # 0x6582
        AND              R3, R10, R4, R0   # 0x6586
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x658a
        MOV_P            R7, 0, R10, R0, R0   # 0x658e
        SETP_LT_NPI      P0, R0, R10, 0   # 0x6592
        C_MOV            R8, R7   # 0x6596
        MOV_P            R8, 0, R4, R0, R0   # 0x6598
        SETP_NE_NPI      P0, R0, R3, 0   # 0x659c
        MOV_P            R7, 0, R8, R0, R0   # 0x65a0
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x65a4
        MOV_P            R7, 0, R4, R0, R0   # 0x65a8
        AND              R8, R7, R4, R0   # 0x65ac
        C_MOV            R3, R8   # 0x65b0
        MOVI48           R2, 1266679808   # 0x65b2
        C_FMUL           R3, R2   # 0x65b8
        MOVI48           R2, 8388608   # 0x65ba
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x65c0
        C_MOV            R12, R8   # 0x65c4
        MOV_P            R12, 1, R3, R0, R0   # 0x65c6
        MOVI48           R2, 8388607   # 0x65ca
        AND              R3, R12, R2, R0   # 0x65d0
        MOVI48           R2, 1065353216   # 0x65d4
        C_OR             R3, R2   # 0x65da
        RCP_F32          R13, R3, R0, R0   # 0x65dc
        FNEG_F0          R10, R3, R0, R0   # 0x65e0
        FFMA_F0          R14, R10, R13, R2   # 0x65e4
        FFMA_ACC_F0      R13, R13, R14   # 0x65e8
        FFMA_F0          R14, R10, R13, R2   # 0x65ea
        FFMA_ACC_F0      R13, R13, R14   # 0x65ee
        FFMA_F0          R14, R10, R13, R2   # 0x65f0
        FFMA_F0          R14, R14, R13, R13   # 0x65f4
        ADDI             R13, R14, -1   # 0x65f8
        FSUB             R2, R14, R13, R0   # 0x65fc
        MOVI48           R4, 1056964608   # 0x6600
        C_FMUL           R2, R4   # 0x6606
        MOVI48           R4, 1065353216   # 0x6608
        FFMA_ACC_F0      R4, R10, R14   # 0x660e
        FFMA_F0          R2, R3, R2, R4   # 0x6610
        ANDI             R3, R14, 1   # 0x6614
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6618
        C_MOV            R3, R14   # 0x661c
        MOV_P            R3, 0, R13, R0, R0   # 0x661e
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x6622
        C_MOV            R9, R14   # 0x6626
        MOV_P            R9, 2, R3, R0, R0   # 0x6628
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x662c
        MOV_P            R9, 2, R13, R0, R0   # 0x6630
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x6634
        C_MOV            R13, R14   # 0x6638
        MOV_P            R13, 2, R9, R0, R0   # 0x663a
        ADDI             R2, R14, 1   # 0x663e
        FSUB             R3, R2, R14, R0   # 0x6642
        C_MOV            R9, R13   # 0x6646
        MOV_P            R9, 0, R2, R0, R0   # 0x6648
        MOVI48           R14, 1056964608   # 0x664c
        C_FMUL           R3, R14   # 0x6652
        FFMA_F0          R3, R10, R3, R4   # 0x6654
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x6658
        C_MOV            R14, R13   # 0x665c
        MOV_P            R14, 0, R9, R0, R0   # 0x665e
        MOVI             R9, 0   # 0x6662
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x6666
        MOV_P            R14, 0, R2, R0, R0   # 0x666a
        SETP_LT_F_NP     P0, R0, R9, R4   # 0x666e
        MOV_P            R13, 0, R14, R0, R0   # 0x6672
        SHRI             R2, R12, 23   # 0x6676
        MOVI             R3, 0   # 0x667a
        MOVI             R4, 24   # 0x667e
        MOV_P            R3, 1, R4, R0, R0   # 0x6682
        SUB              R2, R3, R2, R0   # 0x6686
        SHRI             R3, R13, 23   # 0x668a
        ADD              R12, R3, R2, R0   # 0x668e
        MOVI48           R2, 4294967170   # 0x6692
        C_SUB            R2, R12   # 0x6698
        SETP_LT_NP       P0, R0, R4, R2   # 0x669a
        ST_PRED_LOCAL    1, 196   # 0x669e
        MOV_P            R2, 0, R4, R0, R0   # 0x66a2
        MOVI             R14, 1   # 0x66a6
        SHL              R3, R14, R2, R0   # 0x66aa
        ADDI             R3, R3, -1   # 0x66ae
        MOVI48           R4, 1065353216   # 0x66b2
        FFMA_ACC_F0      R4, R10, R13   # 0x66b8
        MOVI48           R9, 8388607   # 0x66ba
        AND              R9, R13, R9, R0   # 0x66c0
        MOVI48           R10, 8388608   # 0x66c4
        OR               R10, R9, R10, R0   # 0x66ca
        AND              R3, R10, R3, R0   # 0x66ce
        C_SHR            R10, R2   # 0x66d2
        ADDI             R2, R2, -1   # 0x66d4
        SHL              R2, R14, R2, R0   # 0x66d8
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x66dc
        ST_PRED_LOCAL    1, 200   # 0x66e0
        SETP_EQ_NP       P2, R0, R3, R2   # 0x66e4
        SHLI             R2, R12, 23   # 0x66e8
        C_OR             R2, R9   # 0x66ec
        ANDI             R3, R10, 1   # 0x66ee
        SETP_NE_NPI      P0, R0, R3, 0   # 0x66f2
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x66f6
        PAND             P0, 1, 0   # 0x66fa
        MOVI             R3, 0   # 0x66fc
        SETP_LT_F_NP     P1, R0, R3, R4   # 0x6700
        POR              P0, 1, 0   # 0x6704
        PAND             P0, 2, 0   # 0x6706
        LD_PRED_LOCAL    2, 196   # 0x6708
        POR              P0, 1, 0   # 0x670c
        ADDI_P           R10, 0, R10, 1   # 0x670e
        LD_PRED_LOCAL    1, 196   # 0x6712
        MOV_P            R10, 0, R11, R0, R0   # 0x6716
        MOVI48           R3, 1065353216   # 0x671a
        C_ADD            R2, R3   # 0x6720
        MOVI48           R3, 4294967169   # 0x6722
        SETP_LT_NP       P0, R0, R3, R12   # 0x6728
        MOV_P            R10, 0, R2, R0, R0   # 0x672c
        MOVI             R2, 127   # 0x6730
        SETP_LT_NP       P0, R0, R2, R12   # 0x6734
        MOVI48           R3, 2139095040   # 0x6738
        MOV_P            R10, 0, R3, R0, R0   # 0x673e
        SETP_EQ_NP       P0, R0, R8, R3   # 0x6742
        MOV_P            R10, 0, R11, R0, R0   # 0x6746
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x674a
        MOV_P            R10, 0, R3, R0, R0   # 0x674e
        MOVI48           R2, 2147483648   # 0x6752
        AND              R2, R7, R2, R0   # 0x6758
        OR               R2, R10, R2, R0   # 0x675c
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x6760
        MOVI48           R14, 2147483647   # 0x6764
        MOV_P            R2, 0, R14, R0, R0   # 0x676a
        LD_LOCAL         R10, 16   # 0x676e
        C_FMUL           R10, R2   # 0x6772
        LD_LOCAL         R13, 12   # 0x6774
        C_FMUL           R13, R2   # 0x6778
        C_FMUL           R5, R2   # 0x677a
        LD_LOCAL         R12, 116   # 0x677c
        C_MOV            R2, R12   # 0x6780
        C_FMUL           R2, R5   # 0x6782
        LD_LOCAL         R4, 84   # 0x6784
        C_MOV            R3, R4   # 0x6788
        C_FMUL           R3, R13   # 0x678a
        FSUB             R2, R3, R2, R0   # 0x678c
        C_MOV            R3, R4   # 0x6790
        C_MOV            R8, R4   # 0x6792
        C_FMUL           R3, R10   # 0x6794
        LD_LOCAL         R7, 120   # 0x6796
        C_MOV            R4, R7   # 0x679a
        C_FMUL           R4, R5   # 0x679c
        FSUB             R3, R4, R3, R0   # 0x679e
        C_MOV            R4, R7   # 0x67a2
        C_MOV            R9, R7   # 0x67a4
        C_FMUL           R4, R13   # 0x67a6
        C_MOV            R7, R12   # 0x67a8
        C_FMUL           R7, R10   # 0x67aa
        FSUB             R4, R7, R4, R0   # 0x67ac
        C_FMUL           R10, R1   # 0x67b0
        C_FMUL           R13, R1   # 0x67b2
        C_FMUL           R5, R1   # 0x67b4
        FFMA_F0          R1, R4, R0, R5   # 0x67b6
        FFMA_F0          R3, R3, R0, R13   # 0x67ba
        FFMA_F0          R0, R2, R0, R10   # 0x67be
        MOVI48           R2, 953267991   # 0x67c2
        LD_LOCAL         R4, 80   # 0x67c8
        FFMA_ACC_F0      R4, R9, R2   # 0x67cc
        ST_LOCAL         R4, 12   # 0x67ce
        LD_LOCAL         R4, 76   # 0x67d2
        FFMA_ACC_F0      R4, R12, R2   # 0x67d6
        ST_LOCAL         R4, 16   # 0x67d8
        LD_LOCAL         R4, 56   # 0x67dc
        FFMA_F0          R2, R8, R2, R4   # 0x67e0
        ST_LOCAL         R2, 20   # 0x67e4
        LD_LOCAL         R2, 24   # 0x67e8
        MOVI48           R4, 2139095040   # 0x67ec
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x67f2
        MOV_P            R6, 0, R14, R0, R0   # 0x67f6
        FFMA_F0          R13, R9, R6, R0   # 0x67fa
        FFMA_F0          R12, R12, R6, R3   # 0x67fe
        FFMA_F0          R10, R8, R6, R1   # 0x6802
        C_MOV            R0, R10   # 0x6806
        C_FMUL           R0, R0   # 0x6808
        FFMA_ACC_F0      R0, R12, R12   # 0x680a
        FFMA_F0          R2, R13, R13, R0   # 0x680c
        C_MOV            R0, R2   # 0x6810
        MOVI48           R1, 1266679808   # 0x6812
        C_FMUL           R0, R1   # 0x6818
        MOVI48           R8, 8388608   # 0x681a
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x6820
        C_MOV            R1, R2   # 0x6824
        MOV_P            R1, 0, R0, R0, R0   # 0x6826
        MOVI             R0, 0   # 0x682a
        MOVI             R3, 24   # 0x682e
        MOV_P            R0, 0, R3, R0, R0   # 0x6832
        SHRI             R3, R1, 23   # 0x6836
        SUB              R0, R3, R0, R0   # 0x683a
        MOVI48           R7, 8388607   # 0x683e
        C_AND            R1, R7   # 0x6844
        ADDI             R0, R0, -127   # 0x6846
        ANDI             R3, R0, 1   # 0x684a
        SHLI             R3, R3, 23   # 0x684e
        OR               R1, R3, R1, R0   # 0x6852
        MOVI48           R3, 1065353216   # 0x6856
        C_ADD            R1, R3   # 0x685c
        RSQRT_F32        R3, R1, R0, R0   # 0x685e
        C_MOV            R4, R1   # 0x6862
        C_FMUL           R4, R3   # 0x6864
        MOVI48           R6, 1056964608   # 0x6866
        C_FMUL           R3, R6   # 0x686c
        FNEG_F0          R5, R4, R0, R0   # 0x686e
        FFMA_F0          R5, R5, R3, R6   # 0x6872
        MOVI48           R14, 1056964608   # 0x6876
        FFMA_ACC_F0      R4, R4, R5   # 0x687c
        FNEG_F0          R6, R4, R0, R0   # 0x687e
        FFMA_ACC_F0      R1, R6, R4   # 0x6882
        FFMA_ACC_F0      R3, R3, R5   # 0x6884
        FFMA_F0          R1, R1, R3, R4   # 0x6886
        ANDI             R0, R0, 1022   # 0x688a
        SHLI             R0, R0, 22   # 0x688e
        C_ADD            R1, R0   # 0x6892
        MOVI48           R5, 2139095040   # 0x6894
        SETP_EQ_NP       P0, R0, R2, R5   # 0x689a
        MOV_P            R1, 0, R2, R0, R0   # 0x689e
        MOVI48           R4, 2147483647   # 0x68a2
        AND              R0, R2, R4, R0   # 0x68a8
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x68ac
        MOV_P            R1, 0, R2, R0, R0   # 0x68b0
        SETP_LT_NPI      P0, R0, R2, 0   # 0x68b4
        C_MOV            R2, R1   # 0x68b8
        MOV_P            R2, 0, R4, R0, R0   # 0x68ba
        SETP_NE_NPI      P0, R0, R0, 0   # 0x68be
        MOV_P            R1, 0, R2, R0, R0   # 0x68c2
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x68c6
        MOV_P            R1, 0, R4, R0, R0   # 0x68ca
        AND              R2, R1, R4, R0   # 0x68ce
        C_MOV            R0, R2   # 0x68d2
        MOVI48           R3, 1266679808   # 0x68d4
        C_FMUL           R0, R3   # 0x68da
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x68dc
        C_MOV            R4, R2   # 0x68e0
        MOV_P            R4, 1, R0, R0, R0   # 0x68e2
        AND              R0, R4, R7, R0   # 0x68e6
        MOVI48           R3, 1065353216   # 0x68ea
        C_OR             R0, R3   # 0x68f0
        RCP_F32          R5, R0, R0, R0   # 0x68f2
        FNEG_F0          R3, R0, R0, R0   # 0x68f6
        MOVI48           R6, 1065353216   # 0x68fa
        FFMA_ACC_F0      R6, R3, R5   # 0x6900
        FFMA_ACC_F0      R5, R5, R6   # 0x6902
        MOVI48           R6, 1065353216   # 0x6904
        FFMA_ACC_F0      R6, R3, R5   # 0x690a
        FFMA_ACC_F0      R5, R5, R6   # 0x690c
        MOVI48           R6, 1065353216   # 0x690e
        FFMA_ACC_F0      R6, R3, R5   # 0x6914
        FFMA_ACC_F0      R5, R6, R5   # 0x6916
        ADDI             R6, R5, -1   # 0x6918
        FSUB             R7, R5, R6, R0   # 0x691c
        C_FMUL           R7, R14   # 0x6920
        MOVI48           R8, 1065353216   # 0x6922
        FFMA_ACC_F0      R8, R3, R5   # 0x6928
        FFMA_F0          R0, R0, R7, R8   # 0x692a
        ANDI             R7, R5, 1   # 0x692e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6932
        C_MOV            R7, R5   # 0x6936
        MOV_P            R7, 0, R6, R0, R0   # 0x6938
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x693c
        C_MOV            R9, R5   # 0x6940
        MOV_P            R9, 2, R7, R0, R0   # 0x6942
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x6946
        MOV_P            R9, 2, R6, R0, R0   # 0x694a
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x694e
        C_MOV            R0, R5   # 0x6952
        MOV_P            R0, 2, R9, R0, R0   # 0x6954
        ADDI             R6, R5, 1   # 0x6958
        FSUB             R5, R6, R5, R0   # 0x695c
        C_FMUL           R5, R14   # 0x6960
        C_MOV            R7, R0   # 0x6962
        MOV_P            R7, 0, R6, R0, R0   # 0x6964
        FFMA_F0          R5, R3, R5, R8   # 0x6968
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x696c
        C_MOV            R9, R0   # 0x6970
        MOV_P            R9, 0, R7, R0, R0   # 0x6972
        MOVI             R7, 0   # 0x6976
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x697a
        MOV_P            R9, 0, R6, R0, R0   # 0x697e
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x6982
        MOVI             R14, 0   # 0x6986
        MOV_P            R0, 0, R9, R0, R0   # 0x698a
        SHRI             R4, R4, 23   # 0x698e
        MOVI             R5, 0   # 0x6992
        MOVI             R6, 24   # 0x6996
        MOV_P            R5, 1, R6, R0, R0   # 0x699a
        SUB              R4, R5, R4, R0   # 0x699e
        SHRI             R5, R0, 23   # 0x69a2
        ADD              R4, R5, R4, R0   # 0x69a6
        MOVI48           R5, 4294967170   # 0x69aa
        C_SUB            R5, R4   # 0x69b0
        SETP_LT_NP       P0, R0, R6, R5   # 0x69b2
        ST_PRED_LOCAL    1, 196   # 0x69b6
        MOVI             R6, 24   # 0x69ba
        MOV_P            R5, 0, R6, R0, R0   # 0x69be
        MOVI48           R6, 1065353216   # 0x69c2
        FFMA_ACC_F0      R6, R3, R0   # 0x69c8
        MOVI48           R3, 8388607   # 0x69ca
        C_AND            R0, R3   # 0x69d0
        ADDI             R3, R5, -1   # 0x69d2
        MOVI             R8, 1   # 0x69d6
        SHL              R7, R8, R3, R0   # 0x69da
        C_SHL            R8, R5   # 0x69de
        MOVI48           R3, 8388608   # 0x69e0
        OR               R9, R0, R3, R0   # 0x69e6
        SHR              R3, R9, R5, R0   # 0x69ea
        ADDI             R5, R8, -1   # 0x69ee
        AND              R5, R9, R5, R0   # 0x69f2
        SETP_LT_U_NP     P0, R0, R7, R5   # 0x69f6
        ST_PRED_LOCAL    1, 200   # 0x69fa
        MOVI48           R8, 1065353216   # 0x69fe
        SETP_EQ_NP       P0, R0, R5, R7   # 0x6a04
        ST_PRED_LOCAL    1, 204   # 0x6a08
        SHLI             R5, R4, 23   # 0x6a0c
        OR               R0, R5, R0, R0   # 0x6a10
        ANDI             R5, R3, 1   # 0x6a14
        SETP_NE_NPI      P0, R0, R5, 0   # 0x6a18
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x6a1c
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x6a20
        C_MOV            R6, R12   # 0x6a24
        MOVI48           R12, 8388607   # 0x6a26
        PAND             P0, 2, 0   # 0x6a2c
        POR              P0, 1, 0   # 0x6a2e
        LD_PRED_LOCAL    2, 200   # 0x6a30
        PAND             P0, 1, 0   # 0x6a34
        C_ADD            R0, R8   # 0x6a36
        LD_PRED_LOCAL    2, 196   # 0x6a38
        POR              P0, 1, 0   # 0x6a3c
        ADDI_P           R3, 0, R3, 1   # 0x6a3e
        LD_PRED_LOCAL    1, 196   # 0x6a42
        MOV_P            R3, 0, R11, R0, R0   # 0x6a46
        MOVI48           R5, 4294967169   # 0x6a4a
        SETP_LT_NP       P0, R0, R5, R4   # 0x6a50
        MOV_P            R3, 0, R0, R0, R0   # 0x6a54
        MOVI             R0, 127   # 0x6a58
        SETP_LT_NP       P0, R0, R0, R4   # 0x6a5c
        MOVI48           R4, 2139095040   # 0x6a60
        MOV_P            R3, 0, R4, R0, R0   # 0x6a66
        SETP_EQ_NP       P0, R0, R2, R4   # 0x6a6a
        MOV_P            R3, 0, R11, R0, R0   # 0x6a6e
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x6a72
        MOV_P            R3, 0, R4, R0, R0   # 0x6a76
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x6a7a
        MOVI48           R0, 2147483648   # 0x6a7e
        AND              R0, R1, R0, R0   # 0x6a84
        MOVI48           R1, 2147483647   # 0x6a88
        OR               R0, R3, R0, R0   # 0x6a8e
        MOV_P            R0, 0, R1, R0, R0   # 0x6a92
        C_FMUL           R13, R0   # 0x6a96
        ST_LOCAL         R13, 24   # 0x6a98
        MOVI48           R13, 8388608   # 0x6a9c
        C_FMUL           R6, R0   # 0x6aa2
        C_FMUL           R10, R0   # 0x6aa4
        ST_LOCAL         R10, 36   # 0x6aa6
        LD_LOCAL         R2, 104   # 0x6aaa
        LD_LOCAL         R3, 108   # 0x6aae
        LD_LOCAL         R4, 112   # 0x6ab2
        LD_LOCAL         R14, 92   # 0x6ab6
        LD_LOCAL         R9, 72   # 0x6aba
        BRA              L75aa   # 0x6abe
L6ac2:  MOVI48           R13, 1065353216   # 0x6ac2
        MOVI             R10, 0   # 0x6ac8
        MOVI48           R0, 1061158912   # 0x6acc
        ST_LOCAL         R0, 100   # 0x6ad2
        MOVI48           R14, 1061158912   # 0x6ad6
        ST_LOCAL         R0, 72   # 0x6adc
        MOVI             R7, 0   # 0x6ae0
        BRA              L5d08   # 0x6ae4
L6ae8:  MOVI48           R0, 953267991   # 0x6ae8
        C_MOV            R4, R2   # 0x6aee
        LD_LOCAL         R2, 80   # 0x6af0
        FFMA_ACC_F0      R2, R12, R0   # 0x6af4
        ST_LOCAL         R2, 12   # 0x6af6
        LD_LOCAL         R2, 76   # 0x6afa
        FFMA_ACC_F0      R2, R4, R0   # 0x6afe
        ST_LOCAL         R2, 16   # 0x6b00
        LD_LOCAL         R2, 56   # 0x6b04
        FFMA_F0          R0, R3, R0, R2   # 0x6b08
        ST_LOCAL         R0, 20   # 0x6b0c
        MOVI48           R0, 3221225472   # 0x6b10
        C_FMUL           R1, R0   # 0x6b16
        LD_LOCAL         R0, 68   # 0x6b18
        FFMA_ACC_F0      R5, R0, R1   # 0x6b1c
        ST_LOCAL         R5, 24   # 0x6b1e
        LD_LOCAL         R0, 64   # 0x6b22
        FFMA_ACC_F0      R6, R0, R1   # 0x6b26
        LD_LOCAL         R0, 36   # 0x6b28
        FFMA_ACC_F0      R0, R10, R1   # 0x6b2c
        ST_LOCAL         R0, 36   # 0x6b2e
        MOVI             R11, 0   # 0x6b32
L6b36:  MOVI48           R1, 2147483647   # 0x6b36
        LD_LOCAL         R2, 104   # 0x6b3c
        LD_LOCAL         R3, 108   # 0x6b40
        LD_LOCAL         R4, 112   # 0x6b44
        MOVI48           R12, 8388607   # 0x6b48
        BRA              L75aa   # 0x6b4e
L6b52:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6b52
        MOVI48           R2, 1074790400   # 0x6b56
        MOVI48           R0, 1055100474   # 0x6b5c
        MOV_P            R2, 0, R0, R0, R0   # 0x6b62
        C_MOV            R4, R1   # 0x6b66
        LD_LOCAL         R1, 36   # 0x6b68
        C_MOV            R0, R1   # 0x6b6c
        C_FMUL           R0, R3   # 0x6b6e
        LD_LOCAL         R11, 116   # 0x6b70
        FFMA_ACC_F0      R0, R6, R11   # 0x6b74
        FFMA_F0          R13, R5, R12, R0   # 0x6b76
        ST_LOCAL         R4, 16   # 0x6b7a
        C_MOV            R3, R4   # 0x6b7e
        MOVI48           R4, 3221225472   # 0x6b80
        C_FMUL           R3, R4   # 0x6b86
        LD_LOCAL         R0, 68   # 0x6b88
        FFMA_F0          R0, R0, R3, R5   # 0x6b8c
        ST_LOCAL         R0, 148   # 0x6b90
        LD_LOCAL         R0, 64   # 0x6b94
        FFMA_F0          R4, R0, R3, R6   # 0x6b98
        ST_LOCAL         R4, 152   # 0x6b9c
        C_MOV            R0, R1   # 0x6ba0
        FFMA_F0          R3, R10, R3, R1   # 0x6ba2
        ST_LOCAL         R3, 124   # 0x6ba6
        ST_LOCAL         R13, 12   # 0x6baa
        C_FMUL           R13, R13   # 0x6bae
        FSUB             R3, R8, R13, R0   # 0x6bb0
        C_FMUL           R2, R3   # 0x6bb4
        FSUB             R3, R8, R2, R0   # 0x6bb6
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x6bba
        PXOR             P0, 0, 1   # 0x6bbe
        ST_LOCAL         R3, 144   # 0x6bc0
        BRA_PRED         4, L7272   # 0x6bc4
        ST_LOCAL         R12, 120   # 0x6bc8
        LD_LOCAL         R1, 84   # 0x6bcc
        ST_LOCAL         R9, 72   # 0x6bd0
        ST_LOCAL         R14, 92   # 0x6bd4
        C_MOV            R2, R3   # 0x6bd8
        MOVI48           R4, 8388608   # 0x6bda
        MOVI48           R7, 1266679808   # 0x6be0
        C_FMUL           R2, R7   # 0x6be6
        C_MOV            R11, R3   # 0x6be8
        SETP_LT_U_NP     P0, R0, R11, R4   # 0x6bea
        C_MOV            R3, R11   # 0x6bee
        MOV_P            R3, 0, R2, R0, R0   # 0x6bf0
        MOVI             R2, 0   # 0x6bf4
        MOVI             R1, 24   # 0x6bf8
        MOV_P            R2, 0, R1, R0, R0   # 0x6bfc
        SHRI             R4, R3, 23   # 0x6c00
        SUB              R2, R4, R2, R0   # 0x6c04
        MOVI48           R4, 8388607   # 0x6c08
        C_AND            R3, R4   # 0x6c0e
        ADDI             R2, R2, -127   # 0x6c10
        ANDI             R4, R2, 1   # 0x6c14
        SHLI             R4, R4, 23   # 0x6c18
        OR               R3, R4, R3, R0   # 0x6c1c
        C_ADD            R3, R8   # 0x6c20
        RSQRT_F32        R4, R3, R0, R0   # 0x6c22
        C_MOV            R12, R5   # 0x6c26
        C_MOV            R5, R3   # 0x6c28
        C_FMUL           R5, R4   # 0x6c2a
        MOVI48           R14, 1056964608   # 0x6c2c
        C_FMUL           R4, R14   # 0x6c32
        C_MOV            R9, R6   # 0x6c34
        FNEG_F0          R6, R5, R0, R0   # 0x6c36
        FFMA_F0          R6, R6, R4, R14   # 0x6c3a
        FFMA_ACC_F0      R5, R5, R6   # 0x6c3e
        FNEG_F0          R7, R5, R0, R0   # 0x6c40
        FFMA_ACC_F0      R3, R7, R5   # 0x6c44
        FFMA_ACC_F0      R4, R4, R6   # 0x6c46
        FFMA_F0          R3, R3, R4, R5   # 0x6c48
        ANDI             R2, R2, 1022   # 0x6c4c
        SHLI             R2, R2, 22   # 0x6c50
        ADD              R2, R3, R2, R0   # 0x6c54
        MOVI48           R13, 2139095040   # 0x6c58
        SETP_EQ_NP       P0, R0, R11, R13   # 0x6c5e
        MOV_P            R2, 0, R11, R0, R0   # 0x6c62
        MOVI48           R6, 2147483647   # 0x6c66
        AND              R3, R11, R6, R0   # 0x6c6c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6c70
        MOV_P            R2, 0, R11, R0, R0   # 0x6c74
        SETP_LT_NPI      P0, R0, R11, 0   # 0x6c78
        C_MOV            R4, R2   # 0x6c7c
        MOV_P            R4, 0, R6, R0, R0   # 0x6c7e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6c82
        MOV_P            R2, 0, R4, R0, R0   # 0x6c86
        LD_LOCAL         R1, 16   # 0x6c8a
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6c8e
        MOVI48           R1, 1069547520   # 0x6c92
        MOVI48           R4, 1059760811   # 0x6c98
        MOV_P            R1, 0, R4, R0, R0   # 0x6c9e
        POR              P2, 0, 0   # 0x6ca2
        ST_PRED_LOCAL    4, 188   # 0x6ca4
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x6ca8
        MOV_P            R2, 0, R6, R0, R0   # 0x6cac
        C_MOV            R5, R0   # 0x6cb0
        C_FMUL           R5, R1   # 0x6cb2
        C_FMUL           R9, R1   # 0x6cb4
        C_FMUL           R12, R1   # 0x6cb6
        LD_LOCAL         R0, 12   # 0x6cb8
        C_FMUL           R1, R0   # 0x6cbc
        C_FADD           R1, R2   # 0x6cbe
        FNEG_F0          R2, R1, R0, R0   # 0x6cc0
        MOV_P            R2, 2, R1, R0, R0   # 0x6cc4
        LD_LOCAL         R1, 68   # 0x6cc8
        C_FMUL           R1, R2   # 0x6ccc
        FSUB             R4, R12, R1, R0   # 0x6cce
        MOVI48           R0, 2147483647   # 0x6cd2
        LD_LOCAL         R3, 64   # 0x6cd8
        C_FMUL           R3, R2   # 0x6cdc
        FSUB             R6, R9, R3, R0   # 0x6cde
        C_MOV            R3, R10   # 0x6ce2
        C_FMUL           R3, R2   # 0x6ce4
        FSUB             R1, R5, R3, R0   # 0x6ce6
        C_MOV            R2, R1   # 0x6cea
        C_FMUL           R2, R2   # 0x6cec
        FFMA_ACC_F0      R2, R6, R6   # 0x6cee
        FFMA_F0          R5, R4, R4, R2   # 0x6cf0
        C_MOV            R2, R5   # 0x6cf4
        MOVI48           R12, 1266679808   # 0x6cf6
        C_FMUL           R2, R12   # 0x6cfc
        MOVI48           R3, 8388608   # 0x6cfe
        SETP_LT_U_NP     P0, R0, R5, R3   # 0x6d04
        C_MOV            R3, R5   # 0x6d08
        MOV_P            R3, 0, R2, R0, R0   # 0x6d0a
        MOVI             R2, 0   # 0x6d0e
        MOVI             R7, 24   # 0x6d12
        MOV_P            R2, 0, R7, R0, R0   # 0x6d16
        SHRI             R7, R3, 23   # 0x6d1a
        SUB              R2, R7, R2, R0   # 0x6d1e
        MOVI48           R11, 8388607   # 0x6d22
        C_AND            R3, R11   # 0x6d28
        ADDI             R2, R2, -127   # 0x6d2a
        ANDI             R7, R2, 1   # 0x6d2e
        SHLI             R7, R7, 23   # 0x6d32
        OR               R3, R7, R3, R0   # 0x6d36
        C_ADD            R3, R8   # 0x6d3a
        RSQRT_F32        R7, R3, R0, R0   # 0x6d3c
        C_MOV            R8, R3   # 0x6d40
        C_FMUL           R8, R7   # 0x6d42
        C_FMUL           R7, R14   # 0x6d44
        FNEG_F0          R9, R8, R0, R0   # 0x6d46
        FFMA_F0          R9, R9, R7, R14   # 0x6d4a
        FFMA_ACC_F0      R8, R8, R9   # 0x6d4e
        FNEG_F0          R10, R8, R0, R0   # 0x6d50
        FFMA_ACC_F0      R3, R10, R8   # 0x6d54
        FFMA_ACC_F0      R7, R7, R9   # 0x6d56
        FFMA_F0          R3, R3, R7, R8   # 0x6d58
        ANDI             R2, R2, 1022   # 0x6d5c
        SHLI             R2, R2, 22   # 0x6d60
        ADD              R2, R3, R2, R0   # 0x6d64
        SETP_EQ_NP       P0, R0, R5, R13   # 0x6d68
        MOV_P            R2, 0, R5, R0, R0   # 0x6d6c
        AND              R3, R5, R0, R0   # 0x6d70
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6d74
        MOV_P            R2, 0, R5, R0, R0   # 0x6d78
        SETP_LT_NPI      P0, R0, R5, 0   # 0x6d7c
        C_MOV            R5, R2   # 0x6d80
        MOV_P            R5, 0, R0, R0, R0   # 0x6d82
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6d86
        MOV_P            R2, 0, R5, R0, R0   # 0x6d8a
        SETP_LT_U_NP     P0, R0, R13, R3   # 0x6d8e
        MOV_P            R2, 0, R0, R0, R0   # 0x6d92
        AND              R5, R2, R0, R0   # 0x6d96
        C_MOV            R3, R5   # 0x6d9a
        C_FMUL           R3, R12   # 0x6d9c
        MOVI48           R0, 8388608   # 0x6d9e
        SETP_LT_U_NP     P2, R0, R5, R0   # 0x6da4
        C_MOV            R8, R5   # 0x6da8
        MOV_P            R8, 2, R3, R0, R0   # 0x6daa
        AND              R3, R8, R11, R0   # 0x6dae
        MOVI48           R0, 1065353216   # 0x6db2
        C_OR             R3, R0   # 0x6db8
        RCP_F32          R9, R3, R0, R0   # 0x6dba
        FNEG_F0          R7, R3, R0, R0   # 0x6dbe
        FFMA_F0          R10, R7, R9, R0   # 0x6dc2
        FFMA_ACC_F0      R9, R9, R10   # 0x6dc6
        FFMA_F0          R10, R7, R9, R0   # 0x6dc8
        FFMA_ACC_F0      R9, R9, R10   # 0x6dcc
        FFMA_F0          R10, R7, R9, R0   # 0x6dce
        FFMA_F0          R10, R10, R9, R9   # 0x6dd2
        ADDI             R9, R10, -1   # 0x6dd6
        FSUB             R11, R10, R9, R0   # 0x6dda
        C_FMUL           R11, R14   # 0x6dde
        FFMA_F0          R12, R7, R10, R0   # 0x6de0
        FFMA_F0          R3, R3, R11, R12   # 0x6de4
        ANDI             R11, R10, 1   # 0x6de8
        SETP_NE_NPI      P0, R0, R11, 0   # 0x6dec
        C_MOV            R11, R10   # 0x6df0
        MOV_P            R11, 0, R9, R0, R0   # 0x6df2
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x6df6
        C_MOV            R13, R10   # 0x6dfa
        MOV_P            R13, 1, R11, R0, R0   # 0x6dfc
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x6e00
        MOV_P            R13, 1, R9, R0, R0   # 0x6e04
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6e08
        C_MOV            R9, R10   # 0x6e0c
        MOV_P            R9, 1, R13, R0, R0   # 0x6e0e
        ADDI             R3, R10, 1   # 0x6e12
        FSUB             R10, R3, R10, R0   # 0x6e16
        C_MOV            R11, R9   # 0x6e1a
        MOV_P            R11, 0, R3, R0, R0   # 0x6e1c
        C_FMUL           R10, R14   # 0x6e20
        FFMA_F0          R10, R7, R10, R12   # 0x6e22
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x6e26
        C_MOV            R13, R9   # 0x6e2a
        MOV_P            R13, 0, R11, R0, R0   # 0x6e2c
        MOVI             R0, 0   # 0x6e30
        SETP_LT_F_NP     P0, R0, R0, R10   # 0x6e34
        MOV_P            R13, 0, R3, R0, R0   # 0x6e38
        SETP_LT_F_NP     P0, R0, R0, R12   # 0x6e3c
        MOV_P            R9, 0, R13, R0, R0   # 0x6e40
        SHRI             R3, R8, 23   # 0x6e44
        MOVI             R8, 0   # 0x6e48
        MOVI             R11, 24   # 0x6e4c
        MOV_P            R8, 2, R11, R0, R0   # 0x6e50
        SUB              R3, R8, R3, R0   # 0x6e54
        SHRI             R8, R9, 23   # 0x6e58
        ADD              R10, R8, R3, R0   # 0x6e5c
        MOVI48           R3, 4294967170   # 0x6e60
        C_SUB            R3, R10   # 0x6e66
        SETP_LT_NP       P0, R0, R11, R3   # 0x6e68
        ST_PRED_LOCAL    1, 200   # 0x6e6c
        MOVI             R8, 24   # 0x6e70
        MOV_P            R3, 0, R8, R0, R0   # 0x6e74
        ADDI             R8, R3, -1   # 0x6e78
        MOVI             R12, 1   # 0x6e7c
        SHL              R11, R12, R8, R0   # 0x6e80
        C_SHL            R12, R3   # 0x6e84
        MOVI48           R8, 8388607   # 0x6e86
        AND              R13, R9, R8, R0   # 0x6e8c
        MOVI48           R8, 8388608   # 0x6e90
        OR               R14, R13, R8, R0   # 0x6e96
        SHR              R8, R14, R3, R0   # 0x6e9a
        ADDI             R3, R12, -1   # 0x6e9e
        AND              R3, R14, R3, R0   # 0x6ea2
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x6ea6
        ST_PRED_LOCAL    1, 204   # 0x6eaa
        MOVI48           R12, 1056964608   # 0x6eae
        SETP_EQ_NP       P0, R0, R3, R11   # 0x6eb4
        ST_PRED_LOCAL    1, 208   # 0x6eb8
        SHLI             R3, R10, 23   # 0x6ebc
        C_OR             R3, R13   # 0x6ec0
        MOVI48           R13, 2147483647   # 0x6ec2
        MOVI48           R11, 1065353216   # 0x6ec8
        FFMA_F0          R7, R7, R9, R11   # 0x6ece
        ANDI             R9, R8, 1   # 0x6ed2
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6ed6
        SETP_LT_F_NP     P1, R0, R0, R7   # 0x6eda
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6ede
        PAND             P0, 2, 0   # 0x6ee2
        POR              P0, 1, 0   # 0x6ee4
        LD_PRED_LOCAL    2, 204   # 0x6ee6
        PAND             P0, 1, 0   # 0x6eea
        MOVI48           R7, 1065353216   # 0x6eec
        C_ADD            R3, R7   # 0x6ef2
        LD_PRED_LOCAL    2, 200   # 0x6ef4
        POR              P0, 1, 0   # 0x6ef8
        ADDI_P           R8, 0, R8, 1   # 0x6efa
        LD_PRED_LOCAL    1, 200   # 0x6efe
        MOV_P            R8, 0, R0, R0, R0   # 0x6f02
        MOVI48           R7, 4294967169   # 0x6f06
        SETP_LT_NP       P0, R0, R7, R10   # 0x6f0c
        MOV_P            R8, 0, R3, R0, R0   # 0x6f10
        MOVI             R3, 127   # 0x6f14
        SETP_LT_NP       P0, R0, R3, R10   # 0x6f18
        MOVI48           R7, 2139095040   # 0x6f1c
        MOV_P            R8, 0, R7, R0, R0   # 0x6f22
        SETP_EQ_NP       P0, R0, R5, R7   # 0x6f26
        MOV_P            R8, 0, R0, R0, R0   # 0x6f2a
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x6f2e
        MOV_P            R8, 0, R7, R0, R0   # 0x6f32
        SETP_LT_U_NP     P0, R0, R7, R5   # 0x6f36
        MOVI48           R0, 2147483648   # 0x6f3a
        C_AND            R2, R0   # 0x6f40
        OR               R2, R8, R2, R0   # 0x6f42
        MOVI48           R8, 1065353216   # 0x6f46
        MOV_P            R2, 0, R13, R0, R0   # 0x6f4c
        C_FMUL           R6, R2   # 0x6f50
        C_FMUL           R1, R2   # 0x6f52
        LD_LOCAL         R3, 88   # 0x6f54
        ST_LOCAL         R1, 36   # 0x6f58
        C_FMUL           R3, R1   # 0x6f5c
        ST_LOCAL         R6, 28   # 0x6f5e
        LD_LOCAL         R0, 64   # 0x6f62
        FFMA_ACC_F0      R3, R6, R0   # 0x6f66
        C_FMUL           R4, R2   # 0x6f68
        ST_LOCAL         R4, 24   # 0x6f6a
        LD_LOCAL         R0, 68   # 0x6f6e
        FFMA_F0          R2, R4, R0, R3   # 0x6f72
        LD_LOCAL         R0, 12   # 0x6f76
        FNEG_F0          R0, R0, R0, R0   # 0x6f7a
        LD_PRED_LOCAL    1, 196   # 0x6f7e
        MOV_P            R2, 0, R0, R0, R0   # 0x6f82
        LD_LOCAL         R1, 140   # 0x6f86
        C_MOV            R0, R1   # 0x6f8a
        C_SHLI           R0, 13   # 0x6f8c
        C_XOR            R0, R1   # 0x6f8e
        SHRI             R3, R0, 17   # 0x6f90
        XOR              R0, R3, R0, R0   # 0x6f94
        C_MOV            R3, R0   # 0x6f98
        C_SHLI           R3, 5   # 0x6f9a
        XOR              R0, R3, R0, R0   # 0x6f9c
        ST_LOCAL         R0, 140   # 0x6fa0
        C_SHRI           R0, 8   # 0x6fa4
        CVT_F32_U32      R0, R0, R0, R0   # 0x6fa6
        MOVI48           R1, 864026624   # 0x6faa
        C_FMUL           R0, R1   # 0x6fb0
        FSUB             R2, R8, R2, R0   # 0x6fb2
        C_MOV            R3, R2   # 0x6fb6
        C_FMUL           R3, R3   # 0x6fb8
        C_MOV            R5, R3   # 0x6fba
        MOVI48           R1, 1064682127   # 0x6fbc
        C_FMUL           R5, R1   # 0x6fc2
        C_FMUL           R3, R5   # 0x6fc4
        C_FMUL           R2, R3   # 0x6fc6
        MOVI48           R1, 1025758986   # 0x6fc8
        C_FADD           R2, R1   # 0x6fce
        C_MOV            R5, R2   # 0x6fd0
        C_FMUL           R5, R12   # 0x6fd2
        MOVI48           R1, 1048576000   # 0x6fd4
        C_FADD           R5, R1   # 0x6fda
        SETP_LT_F_NP     P0, R0, R0, R5   # 0x6fdc
        LD_PRED_LOCAL    2, 28   # 0x6fe0
        PXOR             P0, 0, 1   # 0x6fe4
        BRA_PRED         0, L72ca   # 0x6fe6
        MOVI48           R0, 953267991   # 0x6fea
        LD_LOCAL         R1, 80   # 0x6ff0
        LD_LOCAL         R3, 120   # 0x6ff4
        FFMA_ACC_F0      R1, R3, R0   # 0x6ff8
        ST_LOCAL         R1, 12   # 0x6ffa
        LD_LOCAL         R1, 76   # 0x6ffe
        LD_LOCAL         R3, 116   # 0x7002
        FFMA_ACC_F0      R1, R3, R0   # 0x7006
        ST_LOCAL         R1, 16   # 0x7008
        LD_LOCAL         R1, 56   # 0x700c
        LD_LOCAL         R3, 84   # 0x7010
        FFMA_F0          R0, R3, R0, R1   # 0x7014
        ST_LOCAL         R0, 20   # 0x7018
        FABS_F0          R0, R5, R0, R0   # 0x701c
        MOVI48           R9, 1266679808   # 0x7020
        C_FMUL           R0, R9   # 0x7026
        MOVI48           R1, 2147483647   # 0x7028
        AND              R1, R5, R1, R0   # 0x702e
        MOVI48           R3, 8388608   # 0x7032
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x7038
        ST_PRED_LOCAL    1, 196   # 0x703c
        MOVI48           R10, 8388608   # 0x7040
        C_MOV            R6, R1   # 0x7046
        MOV_P            R6, 0, R0, R0, R0   # 0x7048
        MOVI48           R0, 8388607   # 0x704c
        AND              R0, R6, R0, R0   # 0x7052
        MOVI48           R13, 8388607   # 0x7056
        C_OR             R0, R8   # 0x705c
        RCP_F32          R3, R0, R0, R0   # 0x705e
        FNEG_F0          R4, R0, R0, R0   # 0x7062
        FFMA_F0          R7, R4, R3, R8   # 0x7066
        FFMA_ACC_F0      R3, R3, R7   # 0x706a
        FABS_F0          R7, R2, R0, R0   # 0x706c
        C_FMUL           R7, R9   # 0x7070
        FFMA_F0          R8, R4, R3, R11   # 0x7072
        FFMA_F0          R8, R3, R8, R3   # 0x7076
        MOVI48           R3, 2147483647   # 0x707a
        AND              R3, R2, R3, R0   # 0x7080
        SETP_LT_U_NP     P2, R0, R3, R10   # 0x7084
        C_MOV            R10, R3   # 0x7088
        MOV_P            R10, 2, R7, R0, R0   # 0x708a
        AND              R7, R10, R13, R0   # 0x708e
        OR               R9, R7, R11, R0   # 0x7092
        C_MOV            R7, R9   # 0x7096
        C_FMUL           R7, R8   # 0x7098
        FFMA_F0          R11, R4, R7, R9   # 0x709a
        FFMA_ACC_F0      R7, R11, R8   # 0x709e
        ADDI             R8, R7, -1   # 0x70a0
        FSUB             R11, R7, R8, R0   # 0x70a4
        C_FMUL           R11, R12   # 0x70a8
        MOVI48           R14, 1056964608   # 0x70aa
        FFMA_F0          R12, R4, R7, R9   # 0x70b0
        FFMA_F0          R0, R0, R11, R12   # 0x70b4
        ANDI             R11, R7, 1   # 0x70b8
        SETP_NE_NPI      P1, R0, R11, 0   # 0x70bc
        C_MOV            R11, R7   # 0x70c0
        MOV_P            R11, 1, R8, R0, R0   # 0x70c2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x70c6
        C_MOV            R13, R7   # 0x70ca
        MOV_P            R13, 0, R11, R0, R0   # 0x70cc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x70d0
        MOV_P            R13, 0, R8, R0, R0   # 0x70d4
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x70d8
        C_MOV            R11, R7   # 0x70dc
        MOV_P            R11, 0, R13, R0, R0   # 0x70de
        ADDI             R0, R7, 1   # 0x70e2
        FSUB             R7, R0, R7, R0   # 0x70e6
        C_FMUL           R7, R14   # 0x70ea
        C_MOV            R8, R11   # 0x70ec
        MOV_P            R8, 1, R0, R0, R0   # 0x70ee
        FFMA_F0          R7, R4, R7, R12   # 0x70f2
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x70f6
        C_MOV            R13, R11   # 0x70fa
        MOV_P            R13, 0, R8, R0, R0   # 0x70fc
        MOVI             R14, 0   # 0x7100
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x7104
        MOV_P            R13, 0, R0, R0, R0   # 0x7108
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x710c
        MOV_P            R11, 0, R13, R0, R0   # 0x7110
        SHRI             R0, R6, 23   # 0x7114
        MOVI             R6, 0   # 0x7118
        MOVI             R8, 24   # 0x711c
        LD_PRED_LOCAL    1, 196   # 0x7120
        MOV_P            R6, 0, R8, R0, R0   # 0x7124
        SUB              R0, R6, R0, R0   # 0x7128
        SHRI             R6, R10, 23   # 0x712c
        MOVI             R7, 0   # 0x7130
        MOV_P            R7, 2, R8, R0, R0   # 0x7134
        C_SUB            R6, R7   # 0x7138
        ADD              R0, R6, R0, R0   # 0x713a
        SHRI             R6, R11, 23   # 0x713e
        ADD              R0, R6, R0, R0   # 0x7142
        MOVI             R10, 1   # 0x7146
        SUB              R6, R10, R0, R0   # 0x714a
        SETP_LT_NP       P0, R0, R8, R6   # 0x714e
        ST_PRED_LOCAL    1, 196   # 0x7152
        MOV_P            R6, 0, R8, R0, R0   # 0x7156
        FFMA_F0          R7, R4, R11, R9   # 0x715a
        MOVI48           R4, 8388607   # 0x715e
        AND              R8, R11, R4, R0   # 0x7164
        ADDI             R4, R6, -1   # 0x7168
        SHL              R4, R10, R4, R0   # 0x716c
        SHL              R9, R10, R6, R0   # 0x7170
        ADDI             R9, R9, -1   # 0x7174
        MOVI48           R10, 8388608   # 0x7178
        OR               R10, R8, R10, R0   # 0x717e
        AND              R9, R10, R9, R0   # 0x7182
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x7186
        ST_PRED_LOCAL    1, 200   # 0x718a
        SETP_EQ_NP       P0, R0, R9, R4   # 0x718e
        ST_PRED_LOCAL    1, 204   # 0x7192
        SHR              R4, R10, R6, R0   # 0x7196
        ANDI             R6, R4, 1   # 0x719a
        SETP_NE_NPI      P0, R0, R6, 0   # 0x719e
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x71a2
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x71a6
        PAND             P0, 2, 0   # 0x71aa
        POR              P0, 1, 0   # 0x71ac
        LD_PRED_LOCAL    2, 200   # 0x71ae
        PAND             P0, 1, 0   # 0x71b2
        ADDI             R0, R0, -127   # 0x71b4
        SHLI             R6, R0, 23   # 0x71b8
        C_OR             R6, R8   # 0x71bc
        MOVI48           R8, 1065353216   # 0x71be
        LD_PRED_LOCAL    2, 196   # 0x71c4
        POR              P0, 1, 0   # 0x71c8
        C_ADD            R6, R8   # 0x71ca
        ADDI_P           R4, 0, R4, 1   # 0x71cc
        LD_PRED_LOCAL    1, 196   # 0x71d0
        MOV_P            R4, 0, R14, R0, R0   # 0x71d4
        MOVI48           R7, 4294967169   # 0x71d8
        SETP_LT_NP       P0, R0, R7, R0   # 0x71de
        MOV_P            R4, 0, R6, R0, R0   # 0x71e2
        MOVI             R6, 127   # 0x71e6
        SETP_LT_NP       P0, R0, R6, R0   # 0x71ea
        MOVI48           R6, 2139095040   # 0x71ee
        MOV_P            R4, 0, R6, R0, R0   # 0x71f4
        SETP_EQ_NP       P0, R0, R1, R6   # 0x71f8
        MOV_P            R4, 0, R14, R0, R0   # 0x71fc
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x7200
        MOV_P            R4, 1, R14, R0, R0   # 0x7204
        XOR              R0, R2, R5, R0   # 0x7208
        MOVI48           R2, 2147483648   # 0x720c
        C_AND            R0, R2   # 0x7212
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x7214
        MOV_P            R4, 1, R6, R0, R0   # 0x7218
        SETP_EQ_NP       P1, R0, R3, R6   # 0x721c
        MOV_P            R4, 1, R6, R0, R0   # 0x7220
        OR               R5, R4, R0, R0   # 0x7224
        C_MOV            R0, R5   # 0x7228
        MOVI48           R2, 2147483647   # 0x722a
        MOV_P            R0, 0, R2, R0, R0   # 0x7230
        MOV_P            R5, 1, R0, R0, R0   # 0x7234
        OR               R0, R3, R1, R0   # 0x7238
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x723c
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x7240
        MOVI48           R1, 2147483647   # 0x7244
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x724a
        MOV_P            R5, 2, R1, R0, R0   # 0x724e
        MOV_P            R5, 1, R1, R0, R0   # 0x7252
        MOV_P            R5, 0, R1, R0, R0   # 0x7256
        MOVI48           R13, 8388608   # 0x725a
        MOVI48           R12, 8388607   # 0x7260
        LD_LOCAL         R10, 148   # 0x7266
        LD_LOCAL         R6, 152   # 0x726a
        BRA              L7554   # 0x726e
L7272:  MOVI48           R0, 953267991   # 0x7272
        LD_LOCAL         R1, 80   # 0x7278
        FFMA_ACC_F0      R1, R12, R0   # 0x727c
        ST_LOCAL         R1, 12   # 0x727e
        LD_LOCAL         R1, 76   # 0x7282
        FFMA_ACC_F0      R1, R11, R0   # 0x7286
        ST_LOCAL         R1, 16   # 0x7288
        LD_LOCAL         R1, 56   # 0x728c
        LD_LOCAL         R2, 84   # 0x7290
        FFMA_F0          R0, R2, R0, R1   # 0x7294
        ST_LOCAL         R0, 20   # 0x7298
        MOVI             R11, 4   # 0x729c
        MOVI48           R1, 2147483647   # 0x72a0
        LD_LOCAL         R2, 104   # 0x72a6
        LD_LOCAL         R3, 108   # 0x72aa
        LD_LOCAL         R4, 112   # 0x72ae
        MOVI48           R13, 8388608   # 0x72b2
        MOVI48           R12, 8388607   # 0x72b8
        LD_LOCAL         R10, 148   # 0x72be
        LD_LOCAL         R6, 152   # 0x72c2
        BRA              L758e   # 0x72c6
L72ca:  MOVI48           R0, 3100751639   # 0x72ca
        LD_LOCAL         R1, 80   # 0x72d0
        LD_LOCAL         R3, 120   # 0x72d4
        FFMA_ACC_F0      R1, R3, R0   # 0x72d8
        ST_LOCAL         R1, 12   # 0x72da
        LD_LOCAL         R1, 76   # 0x72de
        LD_LOCAL         R3, 116   # 0x72e2
        FFMA_ACC_F0      R1, R3, R0   # 0x72e6
        ST_LOCAL         R1, 16   # 0x72e8
        LD_LOCAL         R1, 56   # 0x72ec
        LD_LOCAL         R3, 84   # 0x72f0
        FFMA_F0          R0, R3, R0, R1   # 0x72f4
        ST_LOCAL         R0, 20   # 0x72f8
        FSUB             R1, R8, R5, R0   # 0x72fc
        ST_LOCAL         R1, 56   # 0x7300
        FABS_F0          R0, R1, R0, R0   # 0x7304
        MOVI48           R4, 1266679808   # 0x7308
        C_FMUL           R0, R4   # 0x730e
        AND              R3, R1, R13, R0   # 0x7310
        MOVI48           R1, 8388608   # 0x7314
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x731a
        ST_PRED_LOCAL    1, 196   # 0x731e
        MOVI48           R5, 8388608   # 0x7322
        C_MOV            R11, R3   # 0x7328
        MOV_P            R11, 0, R0, R0, R0   # 0x732a
        MOVI48           R6, 8388607   # 0x732e
        AND              R0, R11, R6, R0   # 0x7334
        C_OR             R0, R8   # 0x7338
        RCP_F32          R7, R0, R0, R0   # 0x733a
        FNEG_F0          R10, R0, R0, R0   # 0x733e
        MOVI48           R1, 1065353216   # 0x7342
        FFMA_F0          R8, R10, R7, R1   # 0x7348
        FFMA_ACC_F0      R7, R7, R8   # 0x734c
        FSUB             R9, R1, R2, R0   # 0x734e
        FABS_F0          R8, R9, R0, R0   # 0x7352
        C_FMUL           R8, R4   # 0x7356
        FFMA_F0          R2, R10, R7, R1   # 0x7358
        FFMA_ACC_F0      R7, R7, R2   # 0x735c
        AND              R2, R9, R13, R0   # 0x735e
        MOVI48           R4, 1056964608   # 0x7362
        SETP_LT_U_NP     P2, R0, R2, R5   # 0x7368
        C_MOV            R13, R2   # 0x736c
        MOV_P            R13, 2, R8, R0, R0   # 0x736e
        AND              R8, R13, R6, R0   # 0x7372
        OR               R12, R8, R1, R0   # 0x7376
        C_MOV            R8, R12   # 0x737a
        C_FMUL           R8, R7   # 0x737c
        FFMA_F0          R14, R10, R8, R12   # 0x737e
        FFMA_F0          R7, R14, R7, R8   # 0x7382
        ADDI             R8, R7, -1   # 0x7386
        FSUB             R14, R7, R8, R0   # 0x738a
        C_FMUL           R14, R4   # 0x738e
        FFMA_F0          R1, R10, R7, R12   # 0x7390
        FFMA_F0          R0, R0, R14, R1   # 0x7394
        ANDI             R14, R7, 1   # 0x7398
        SETP_NE_NPI      P1, R0, R14, 0   # 0x739c
        C_MOV            R14, R7   # 0x73a0
        MOV_P            R14, 1, R8, R0, R0   # 0x73a2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x73a6
        C_MOV            R5, R7   # 0x73aa
        MOV_P            R5, 0, R14, R0, R0   # 0x73ac
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x73b0
        MOV_P            R5, 0, R8, R0, R0   # 0x73b4
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x73b8
        C_MOV            R14, R7   # 0x73bc
        MOV_P            R14, 0, R5, R0, R0   # 0x73be
        ADDI             R0, R7, 1   # 0x73c2
        FSUB             R5, R0, R7, R0   # 0x73c6
        C_FMUL           R5, R4   # 0x73ca
        C_MOV            R7, R14   # 0x73cc
        MOV_P            R7, 1, R0, R0, R0   # 0x73ce
        FFMA_F0          R5, R10, R5, R1   # 0x73d2
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x73d6
        C_MOV            R8, R14   # 0x73da
        MOV_P            R8, 0, R7, R0, R0   # 0x73dc
        MOVI             R4, 0   # 0x73e0
        SETP_LT_F_NP     P0, R0, R4, R5   # 0x73e4
        MOV_P            R8, 0, R0, R0, R0   # 0x73e8
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x73ec
        MOV_P            R14, 0, R8, R0, R0   # 0x73f0
        SHRI             R0, R11, 23   # 0x73f4
        MOVI             R1, 0   # 0x73f8
        MOVI             R7, 24   # 0x73fc
        LD_PRED_LOCAL    1, 196   # 0x7400
        MOV_P            R1, 0, R7, R0, R0   # 0x7404
        SUB              R0, R1, R0, R0   # 0x7408
        SHRI             R1, R13, 23   # 0x740c
        MOVI             R5, 0   # 0x7410
        MOV_P            R5, 2, R7, R0, R0   # 0x7414
        C_SUB            R1, R5   # 0x7418
        ADD              R0, R1, R0, R0   # 0x741a
        SHRI             R1, R14, 23   # 0x741e
        ADD              R0, R1, R0, R0   # 0x7422
        MOVI             R11, 1   # 0x7426
        SUB              R1, R11, R0, R0   # 0x742a
        SETP_LT_NP       P0, R0, R7, R1   # 0x742e
        ST_PRED_LOCAL    1, 196   # 0x7432
        MOV_P            R1, 0, R7, R0, R0   # 0x7436
        FFMA_F0          R5, R10, R14, R12   # 0x743a
        AND              R7, R14, R6, R0   # 0x743e
        ADDI             R8, R1, -1   # 0x7442
        SHL              R8, R11, R8, R0   # 0x7446
        SHL              R10, R11, R1, R0   # 0x744a
        ADDI             R10, R10, -1   # 0x744e
        MOVI48           R6, 8388608   # 0x7452
        OR               R11, R7, R6, R0   # 0x7458
        AND              R10, R11, R10, R0   # 0x745c
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x7460
        ST_PRED_LOCAL    1, 200   # 0x7464
        SETP_EQ_NP       P0, R0, R10, R8   # 0x7468
        ST_PRED_LOCAL    1, 204   # 0x746c
        MOVI48           R8, 1065353216   # 0x7470
        SHR              R10, R11, R1, R0   # 0x7476
        ANDI             R1, R10, 1   # 0x747a
        SETP_NE_NPI      P0, R0, R1, 0   # 0x747e
        SETP_LT_F_NP     P1, R0, R4, R5   # 0x7482
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x7486
        PAND             P0, 2, 0   # 0x748a
        POR              P0, 1, 0   # 0x748c
        LD_PRED_LOCAL    2, 200   # 0x748e
        PAND             P0, 1, 0   # 0x7492
        ADDI             R0, R0, -127   # 0x7494
        SHLI             R1, R0, 23   # 0x7498
        C_OR             R1, R7   # 0x749c
        LD_PRED_LOCAL    2, 196   # 0x749e
        POR              P0, 1, 0   # 0x74a2
        C_ADD            R1, R8   # 0x74a4
        ADDI_P           R10, 0, R10, 1   # 0x74a6
        LD_PRED_LOCAL    1, 196   # 0x74aa
        MOV_P            R10, 0, R4, R0, R0   # 0x74ae
        MOVI48           R5, 4294967169   # 0x74b2
        SETP_LT_NP       P0, R0, R5, R0   # 0x74b8
        MOV_P            R10, 0, R1, R0, R0   # 0x74bc
        MOVI             R1, 127   # 0x74c0
        SETP_LT_NP       P0, R0, R1, R0   # 0x74c4
        MOVI48           R7, 2139095040   # 0x74c8
        MOV_P            R10, 0, R7, R0, R0   # 0x74ce
        SETP_EQ_NP       P0, R0, R3, R7   # 0x74d2
        MOV_P            R10, 0, R4, R0, R0   # 0x74d6
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x74da
        MOV_P            R10, 1, R4, R0, R0   # 0x74de
        LD_LOCAL         R0, 56   # 0x74e2
        XOR              R0, R9, R0, R0   # 0x74e6
        MOVI48           R1, 2147483648   # 0x74ea
        C_AND            R0, R1   # 0x74f0
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x74f2
        MOV_P            R10, 1, R7, R0, R0   # 0x74f6
        SETP_EQ_NP       P1, R0, R2, R7   # 0x74fa
        MOV_P            R10, 1, R7, R0, R0   # 0x74fe
        OR               R5, R10, R0, R0   # 0x7502
        C_MOV            R0, R5   # 0x7506
        MOVI48           R1, 2147483647   # 0x7508
        MOV_P            R0, 0, R1, R0, R0   # 0x750e
        MOV_P            R5, 1, R0, R0, R0   # 0x7512
        OR               R0, R2, R3, R0   # 0x7516
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x751a
        SETP_LT_U_NP     P1, R0, R7, R3   # 0x751e
        MOVI48           R1, 2147483647   # 0x7522
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x7528
        MOV_P            R5, 2, R1, R0, R0   # 0x752c
        MOV_P            R5, 1, R1, R0, R0   # 0x7530
        MOV_P            R5, 0, R1, R0, R0   # 0x7534
        LD_LOCAL         R0, 36   # 0x7538
        ST_LOCAL         R0, 124   # 0x753c
        LD_LOCAL         R6, 28   # 0x7540
        LD_LOCAL         R10, 24   # 0x7544
        MOVI48           R13, 8388608   # 0x7548
        MOVI48           R12, 8388607   # 0x754e
L7554:  LD_LOCAL         R0, 136   # 0x7554
        C_FMUL           R0, R5   # 0x7558
        ST_LOCAL         R0, 136   # 0x755a
        LD_LOCAL         R0, 132   # 0x755e
        C_FMUL           R0, R5   # 0x7562
        ST_LOCAL         R0, 132   # 0x7564
        LD_LOCAL         R0, 128   # 0x7568
        C_FMUL           R0, R5   # 0x756c
        ST_LOCAL         R0, 128   # 0x756e
        MOVI             R11, 0   # 0x7572
        LD_LOCAL         R2, 104   # 0x7576
        LD_LOCAL         R3, 108   # 0x757a
        LD_LOCAL         R4, 112   # 0x757e
        LD_LOCAL         R7, 100   # 0x7582
        LD_LOCAL         R14, 92   # 0x7586
        LD_LOCAL         R9, 72   # 0x758a
L758e:  LD_LOCAL         R0, 144   # 0x758e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x7592
        BRA_PRED         0, L759e   # 0x7596
        MOVI             R11, 0   # 0x759a
L759e:  LD_LOCAL         R0, 124   # 0x759e
        ST_LOCAL         R0, 36   # 0x75a2
        ST_LOCAL         R10, 24   # 0x75a6
L75aa:  ST_LOCAL         R9, 72   # 0x75aa
        ST_LOCAL         R14, 92   # 0x75ae
        LD_LOCAL         R0, 52   # 0x75b2
        C_FADD           R4, R0   # 0x75b6
        LD_LOCAL         R0, 40   # 0x75b8
        C_FADD           R3, R0   # 0x75bc
        LD_LOCAL         R0, 48   # 0x75be
        C_FADD           R2, R0   # 0x75c2
        ORI              R0, R11, 4   # 0x75c4
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x75c8
        BRA_PRED         4, L3b5c   # 0x75cc
        LD_LOCAL         R0, 96   # 0x75d0
        C_ADDI           R0, 1   # 0x75d4
        ST_LOCAL         R0, 96   # 0x75d6
        SETP_NE_NPI      P0, R0, R0, 8   # 0x75da
        BRA_PRED         0, L4430   # 0x75de
        BRA              L3b5c   # 0x75e2
L75e6:  LD_LOCAL         R1, 188   # 0x75e6
L75ea:  C_SHLI           R1, 2   # 0x75ea
        MOVI             R0, 2   # 0x75ec
        LD_GLOBAL        R0, R0, 44   # 0x75f0
        C_ADD            R0, R1   # 0x75f4
        LD_LOCAL         R1, 60   # 0x75f6
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x75fa
        C_EXIT           0   # 0x75fe

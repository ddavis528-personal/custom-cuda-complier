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
        ST_PRED_LOCAL    2, 192   # 0x0046
        ST_LOCAL         R1, 188   # 0x004a
        ST_LOCAL         R2, 176   # 0x004e
        BRA_PRED         0, L3aea   # 0x0052
        SETP_LE_NP       P0, R0, R2, R1   # 0x0056
        BRA_PRED         0, L3aea   # 0x005a
        LD_LOCAL         R0, 180   # 0x005e
        CVT_F32_S32      R0, R0, R0, R0   # 0x0062
        ST_LOCAL         R0, 152   # 0x0066
        LD_LOCAL         R1, 168   # 0x006a
        CVT_F32_S32      R0, R1, R0, R0   # 0x006e
        ST_LOCAL         R0, 156   # 0x0072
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
        BRA_PRED         4, L3aea   # 0x00f0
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
        LD_LOCAL         R4, 152   # 0x018c
        FABS_F0          R0, R4, R0, R0   # 0x0190
        C_FMUL           R0, R14   # 0x0194
        MOVI48           R3, 2147483647   # 0x0196
        C_AND            R4, R3   # 0x019c
        ST_LOCAL         R4, 12   # 0x019e
        MOVI48           R10, 8388608   # 0x01a2
        SETP_LT_U_NP     P0, R0, R4, R10   # 0x01a8
        ST_PRED_LOCAL    1, 32   # 0x01ac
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
        LD_LOCAL         R5, 156   # 0x0260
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
        LD_PRED_LOCAL    1, 32   # 0x0426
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
        ST_PRED_LOCAL    1, 32   # 0x0460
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
        LD_PRED_LOCAL    1, 32   # 0x04c8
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
        ST_PRED_LOCAL    1, 32   # 0x0532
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
        LD_PRED_LOCAL    1, 32   # 0x059a
        MOV_P            R0, 0, R11, R0, R0   # 0x059e
        MOVI48           R5, 1065353216   # 0x05a2
        C_ADD            R1, R5   # 0x05a8
        MOVI48           R5, 4294967169   # 0x05aa
        SETP_LT_NP       P0, R0, R5, R3   # 0x05b0
        MOV_P            R0, 0, R1, R0, R0   # 0x05b4
        LD_LOCAL         R1, 152   # 0x05b8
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
        LD_LOCAL         R2, 156   # 0x0624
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
        ST_PRED_LOCAL    1, 32   # 0x0868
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
        LD_PRED_LOCAL    1, 32   # 0x08e2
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
        ST_PRED_LOCAL    1, 32   # 0x0a72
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
        LD_PRED_LOCAL    1, 32   # 0x0d80
        MOV_P            R2, 0, R13, R0, R0   # 0x0d84
        SUB              R0, R2, R0, R0   # 0x0d88
        SHRI             R2, R11, 23   # 0x0d8c
        ADD              R5, R2, R0, R0   # 0x0d90
        MOVI48           R0, 4294967170   # 0x0d94
        C_SUB            R0, R5   # 0x0d9a
        SETP_LT_NP       P0, R0, R13, R0   # 0x0d9c
        ST_PRED_LOCAL    1, 32   # 0x0da0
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
        LD_PRED_LOCAL    1, 32   # 0x0e20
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
        OR               R10, R4, R1, R0   # 0x0ed4
        MOV_P            R10, 1, R6, R0, R0   # 0x0ed8
        MOVI48           R1, 2147483647   # 0x0edc
        MOV_P            R0, 0, R1, R0, R0   # 0x0ee2
        ST_LOCAL         R0, 52   # 0x0ee6
        MOVI48           R0, 4294967295   # 0x0eea
        ST_LOCAL         R0, 44   # 0x0ef0
        MOVI48           R0, 1900671690   # 0x0ef4
        ST_LOCAL         R0, 40   # 0x0efa
        MOVI             R11, 0   # 0x0efe
        MOVI             R7, 2   # 0x0f02
L0f06:  LD_GLOBAL        R8, R7, 28   # 0x0f06
        MULI             R9, R12, 24   # 0x0f0a
        ADDI             R0, R9, 2816   # 0x0f0e
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0f12
        LD_LOCAL         R2, 20   # 0x0f16
        FSUB             R1, R0, R2, R0   # 0x0f1a
        ADDI             R0, R9, 2828   # 0x0f1e
        LD_GLOBAL_IDX    R0, R8, R0, 0, 0   # 0x0f22
        FSUB             R2, R0, R2, R0   # 0x0f26
        LD_LOCAL         R6, 52   # 0x0f2a
        C_MOV            R0, R6   # 0x0f2e
        C_FMUL           R0, R2   # 0x0f30
        C_FMUL           R6, R1   # 0x0f32
        SETP_LT_F_NP     P0, R0, R6, R0   # 0x0f34
        ST_PRED_LOCAL    1, 32   # 0x0f38
        C_MOV            R1, R6   # 0x0f3c
        MOV_P            R1, 0, R0, R0, R0   # 0x0f3e
        LD_LOCAL         R4, 40   # 0x0f42
        SETP_LT_F_NP     P0, R0, R1, R4   # 0x0f46
        MOV_P            R4, 0, R1, R0, R0   # 0x0f4a
        ADDI             R1, R9, 2820   # 0x0f4e
        LD_GLOBAL_IDX    R1, R8, R1, 0, 0   # 0x0f52
        LD_LOCAL         R3, 16   # 0x0f56
        FSUB             R2, R1, R3, R0   # 0x0f5a
        ADDI             R1, R9, 2832   # 0x0f5e
        LD_GLOBAL_IDX    R1, R8, R1, 0, 0   # 0x0f62
        FSUB             R13, R1, R3, R0   # 0x0f66
        C_MOV            R1, R10   # 0x0f6a
        C_FMUL           R1, R13   # 0x0f6c
        C_MOV            R13, R10   # 0x0f6e
        C_FMUL           R13, R2   # 0x0f70
        SETP_LT_F_NP     P0, R0, R13, R1   # 0x0f72
        C_MOV            R2, R13   # 0x0f76
        MOV_P            R2, 0, R1, R0, R0   # 0x0f78
        SETP_LT_F_NP     P2, R0, R2, R4   # 0x0f7c
        MOV_P            R4, 2, R2, R0, R0   # 0x0f80
        ADDI             R2, R9, 2836   # 0x0f84
        LD_GLOBAL_IDX    R2, R8, R2, 0, 0   # 0x0f88
        ADDI             R3, R9, 2824   # 0x0f8c
        LD_GLOBAL_IDX    R3, R8, R3, 0, 0   # 0x0f90
        LD_LOCAL         R8, 12   # 0x0f94
        FSUB             R3, R3, R8, R0   # 0x0f98
        FSUB             R2, R2, R8, R0   # 0x0f9c
        LD_LOCAL         R9, 48   # 0x0fa0
        C_MOV            R8, R9   # 0x0fa4
        C_FMUL           R8, R2   # 0x0fa6
        C_MOV            R2, R9   # 0x0fa8
        C_FMUL           R2, R3   # 0x0faa
        SETP_LT_F_NP     P2, R0, R2, R8   # 0x0fac
        C_MOV            R3, R2   # 0x0fb0
        MOV_P            R3, 2, R8, R0, R0   # 0x0fb2
        SETP_LT_F_NP     P1, R0, R3, R4   # 0x0fb6
        MOV_P            R4, 1, R3, R0, R0   # 0x0fba
        MOV_P            R1, 0, R13, R0, R0   # 0x0fbe
        LD_PRED_LOCAL    1, 32   # 0x0fc2
        MOV_P            R0, 0, R6, R0, R0   # 0x0fc6
        C_FMAX           R0, R5   # 0x0fca
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x0fcc
        MOV_P            R0, 0, R1, R0, R0   # 0x0fd0
        MOV_P            R8, 2, R2, R0, R0   # 0x0fd4
        SETP_LT_F_NP     P0, R0, R0, R8   # 0x0fd8
        MOV_P            R0, 0, R8, R0, R0   # 0x0fdc
        SETP_LE_F_NP     P0, R0, R0, R4   # 0x0fe0
        LD_PRED_LOCAL    2, 192   # 0x0fe4
        PXOR             P0, 0, 1   # 0x0fe8
        LD_LOCAL         R0, 60   # 0x0fea
        C_ADDI           R0, 1   # 0x0fee
        ST_LOCAL         R0, 60   # 0x0ff0
        BRA_PRED         0, L12e6   # 0x0ff4
        MOVI             R0, 32   # 0x0ff8
        SUB              R1, R0, R12, R0   # 0x0ffc
        MOVI48           R3, 321332815   # 0x1000
        SHL              R0, R3, R1, R0   # 0x1006
        MOVI48           R4, 642665631   # 0x100a
        SHR              R2, R4, R12, R0   # 0x1010
        OR               R0, R2, R0, R0   # 0x1014
        ADDI             R6, R12, -32   # 0x1018
        SHR              R2, R3, R6, R0   # 0x101c
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x1020
        MOV_P            R2, 0, R0, R0, R0   # 0x1024
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x1028
        MOV_P            R2, 0, R4, R0, R0   # 0x102c
        LD_GLOBAL        R0, R7, 28   # 0x1030
        C_MOV            R8, R12   # 0x1034
        C_SHLI           R8, 3   # 0x1036
        ADDI48           R3, R8, 4328   # 0x1038
        LD_GLOBAL_IDX    R4, R0, R3, 0, 0   # 0x103e
        ANDI             R0, R2, 1   # 0x1042
        SETP_NE_NPI      P0, R0, R0, 0   # 0x1046
        BRA_PRED         0, L1216   # 0x104a
        MOVI48           R3, 1826150832   # 0x104e
        SHL              R1, R3, R1, R0   # 0x1054
        MOVI48           R9, 3652301664   # 0x1058
        SHR              R2, R9, R12, R0   # 0x105e
        OR               R1, R2, R1, R0   # 0x1062
        SHR              R2, R3, R6, R0   # 0x1066
        SETP_LT_U_NPI    P0, R0, R12, 32   # 0x106a
        MOV_P            R2, 0, R1, R0, R0   # 0x106e
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x1072
        MOV_P            R2, 0, R9, R0, R0   # 0x1076
        LD_GLOBAL        R1, R7, 28   # 0x107a
        ADDI48           R3, R8, 4332   # 0x107e
        LD_GLOBAL_IDX    R1, R1, R3, 0, 0   # 0x1084
        C_ANDI           R2, 1   # 0x1088
        SETP_NE_NPI      P0, R0, R2, 0   # 0x108a
        BRA_PRED         4, L12de   # 0x108e
        ADD              R9, R1, R4, R0   # 0x1092
        C_BRA            L10ae   # 0x1096
L1098:  MOVI             R5, 0   # 0x1098
        MOVI             R7, 2   # 0x109c
L10a0:  LD_LOCAL         R14, 36   # 0x10a0
L10a4:  C_ADDI           R4, 1   # 0x10a4
        SETP_LT_NP       P0, R0, R4, R9   # 0x10a6
        BRA_PRED         4, L12de   # 0x10aa
L10ae:  MULI             R1, R4, 40   # 0x10ae
        LD_GLOBAL        R2, R7, 28   # 0x10b2
        LD_GLOBAL_IDX    R3, R2, R1, 0, 4   # 0x10b6
        LD_LOCAL         R6, 16   # 0x10ba
        FSUB             R3, R6, R3, R0   # 0x10be
        LD_GLOBAL_IDX    R6, R2, R1, 0, 0   # 0x10c2
        LD_LOCAL         R8, 20   # 0x10c6
        FSUB             R8, R8, R6, R0   # 0x10ca
        C_MOV            R6, R14   # 0x10ce
        C_FMUL           R6, R8   # 0x10d0
        LD_LOCAL         R13, 28   # 0x10d2
        FFMA_ACC_F0      R6, R3, R13   # 0x10d6
        LD_GLOBAL_IDX    R13, R2, R1, 0, 8   # 0x10d8
        LD_LOCAL         R14, 12   # 0x10dc
        FSUB             R13, R14, R13, R0   # 0x10e0
        LD_LOCAL         R14, 24   # 0x10e4
        FFMA_ACC_F0      R6, R13, R14   # 0x10e8
        C_FMUL           R8, R8   # 0x10ea
        FFMA_F0          R3, R3, R3, R8   # 0x10ec
        FFMA_ACC_F0      R3, R13, R13   # 0x10f0
        LD_GLOBAL_IDX    R1, R2, R1, 0, 12   # 0x10f2
        FNEG_F0          R2, R1, R0, R0   # 0x10f6
        FFMA_F0          R1, R1, R2, R3   # 0x10fa
        FNEG_F0          R1, R1, R0, R0   # 0x10fe
        FFMA_F0          R8, R6, R6, R1   # 0x1102
        SETP_LT_F_NP     P0, R0, R5, R8   # 0x1106
        PXOR             P0, 0, 1   # 0x110a
        BRA_PRED         0, L10a0   # 0x110c
        MOVI48           R1, 8388608   # 0x1110
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x1116
        MOVI             R1, 0   # 0x111a
        MOVI             R2, 24   # 0x111e
        MOV_P            R1, 0, R2, R0, R0   # 0x1122
        C_MOV            R2, R8   # 0x1126
        MOVI48           R3, 1266679808   # 0x1128
        C_FMUL           R2, R3   # 0x112e
        C_MOV            R3, R8   # 0x1130
        MOV_P            R3, 0, R2, R0, R0   # 0x1132
        MOVI48           R2, 8388607   # 0x1136
        AND              R2, R3, R2, R0   # 0x113c
        SHRI             R3, R3, 23   # 0x1140
        SUB              R1, R3, R1, R0   # 0x1144
        ADDI             R1, R1, -127   # 0x1148
        ANDI             R3, R1, 1   # 0x114c
        SHLI             R3, R3, 23   # 0x1150
        OR               R2, R3, R2, R0   # 0x1154
        MOVI48           R3, 1065353216   # 0x1158
        C_ADD            R2, R3   # 0x115e
        RSQRT_F32        R3, R2, R0, R0   # 0x1160
        C_MOV            R13, R2   # 0x1164
        C_FMUL           R13, R3   # 0x1166
        MOVI48           R5, 1056964608   # 0x1168
        C_FMUL           R3, R5   # 0x116e
        FNEG_F0          R7, R13, R0, R0   # 0x1170
        FFMA_F0          R7, R7, R3, R5   # 0x1174
        FFMA_ACC_F0      R13, R13, R7   # 0x1178
        FNEG_F0          R5, R13, R0, R0   # 0x117a
        FFMA_ACC_F0      R2, R5, R13   # 0x117e
        FFMA_ACC_F0      R3, R3, R7   # 0x1180
        FFMA_F0          R2, R2, R3, R13   # 0x1182
        ANDI             R1, R1, 1022   # 0x1186
        SHLI             R1, R1, 22   # 0x118a
        ADD              R1, R2, R1, R0   # 0x118e
        MOVI48           R13, 2139095040   # 0x1192
        SETP_EQ_NP       P0, R0, R8, R13   # 0x1198
        MOV_P            R1, 0, R8, R0, R0   # 0x119c
        MOVI48           R7, 2147483647   # 0x11a0
        AND              R2, R8, R7, R0   # 0x11a6
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x11aa
        MOV_P            R1, 0, R8, R0, R0   # 0x11ae
        SETP_LT_NPI      P0, R0, R8, 0   # 0x11b2
        C_MOV            R3, R1   # 0x11b6
        MOV_P            R3, 0, R7, R0, R0   # 0x11b8
        SETP_NE_NPI      P0, R0, R2, 0   # 0x11bc
        MOV_P            R1, 0, R3, R0, R0   # 0x11c0
        SETP_LT_U_NP     P0, R0, R13, R2   # 0x11c4
        MOV_P            R1, 0, R7, R0, R0   # 0x11c8
        FNEG_F0          R2, R6, R0, R0   # 0x11cc
        FSUB             R3, R1, R6, R0   # 0x11d0
        FSUB             R1, R2, R1, R0   # 0x11d4
        MOVI48           R5, 953267991   # 0x11d8
        SETP_LE_F_NP     P0, R0, R1, R5   # 0x11de
        MOV_P            R1, 0, R3, R0, R0   # 0x11e2
        SETP_LT_F_NP     P0, R0, R5, R1   # 0x11e6
        PXOR             P0, 0, 1   # 0x11ea
        BRA_PRED         0, L1098   # 0x11ec
        LD_LOCAL         R2, 40   # 0x11f0
        SETP_LT_F_NP     P0, R0, R1, R2   # 0x11f4
        PXOR             P0, 0, 1   # 0x11f8
        MOVI             R5, 0   # 0x11fa
        MOVI             R7, 2   # 0x11fe
        LD_LOCAL         R14, 36   # 0x1202
        BRA_PRED         0, L10a4   # 0x1206
        ST_LOCAL         R1, 40   # 0x120a
        ST_LOCAL         R4, 44   # 0x120e
        BRA              L10a4   # 0x1212
L1216:  LD_GLOBAL        R9, R7, 28   # 0x1216
        MULI             R8, R4, 24   # 0x121a
        ADDI             R1, R8, 2832   # 0x121e
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x1222
        ADDI             R2, R8, 2820   # 0x1226
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x122a
        C_FADD           R2, R1   # 0x122e
        ADDI             R6, R12, 1   # 0x1230
        MULI             R1, R6, 24   # 0x1234
        ADDI             R3, R1, 2832   # 0x1238
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x123c
        ADDI             R5, R1, 2820   # 0x1240
        LD_GLOBAL_IDX    R5, R9, R5, 0, 0   # 0x1244
        C_FADD           R5, R3   # 0x1248
        ADDI             R3, R1, 2828   # 0x124a
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x124e
        ADDI             R7, R1, 2816   # 0x1252
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x1256
        C_FADD           R7, R3   # 0x125a
        ADDI             R3, R8, 2828   # 0x125c
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1260
        ADDI             R12, R8, 2816   # 0x1264
        LD_GLOBAL_IDX    R12, R9, R12, 0, 0   # 0x1268
        C_FADD           R12, R3   # 0x126c
        C_MOV            R3, R14   # 0x126e
        C_FMUL           R3, R12   # 0x1270
        C_MOV            R12, R14   # 0x1272
        C_FMUL           R12, R7   # 0x1274
        LD_LOCAL         R7, 28   # 0x1276
        FFMA_F0          R5, R7, R5, R12   # 0x127a
        FFMA_F0          R2, R7, R2, R3   # 0x127e
        ADDI             R3, R8, 2836   # 0x1282
        LD_GLOBAL_IDX    R3, R9, R3, 0, 0   # 0x1286
        ADDI             R7, R8, 2824   # 0x128a
        LD_GLOBAL_IDX    R7, R9, R7, 0, 0   # 0x128e
        C_FADD           R7, R3   # 0x1292
        LD_LOCAL         R3, 24   # 0x1294
        FFMA_F0          R8, R3, R7, R2   # 0x1298
        ADDI             R2, R1, 2836   # 0x129c
        LD_GLOBAL_IDX    R2, R9, R2, 0, 0   # 0x12a0
        ADDI             R1, R1, 2824   # 0x12a4
        LD_GLOBAL_IDX    R1, R9, R1, 0, 0   # 0x12a8
        C_FADD           R1, R2   # 0x12ac
        FFMA_F0          R1, R3, R1, R5   # 0x12ae
        MOVI             R2, 23   # 0x12b2
        SETP_LT_NP       P0, R0, R2, R11   # 0x12b6
        SETP_LT_F_NP     P1, R0, R8, R1   # 0x12ba
        C_MOV            R12, R6   # 0x12be
        MOV_P            R12, 1, R4, R0, R0   # 0x12c0
        BRA_PRED         0, L12d6   # 0x12c4
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x12c8
        MOV_P            R4, 0, R6, R0, R0   # 0x12cc
        ST_GLOBAL_IDX    R4, R15, R11, 1, 0   # 0x12d0
        C_ADDI           R11, 1   # 0x12d4
L12d6:  MOVI             R5, 0   # 0x12d6
        MOVI             R7, 2   # 0x12da
L12de:  SETP_NE_NPI      P0, R0, R0, 0   # 0x12de
        BRA_PRED         0, L0f06   # 0x12e2
L12e6:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x12e6
        BRA_PRED         0, L12fa   # 0x12ea
        ADDI             R11, R11, -1   # 0x12ee
        LD_GLOBAL_IDX    R12, R15, R11, 1, 0   # 0x12f2
        BRA              L0f06   # 0x12f6
L12fa:  SETP_LT_F_NPI    P0, R0, R14, 0   # 0x12fa
        LD_PRED_LOCAL    2, 192   # 0x12fe
        PXOR             P0, 0, 1   # 0x1302
        BRA_PRED         0, L156e   # 0x1304
        MOVI48           R0, 3212836864   # 0x1308
        LD_LOCAL         R1, 20   # 0x130e
        FSUB             R13, R0, R1, R0   # 0x1312
        MOVI48           R0, 8388608   # 0x1316
        LD_LOCAL         R12, 68   # 0x131c
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x1320
        ST_PRED_LOCAL    1, 32   # 0x1324
        MOVI48           R4, 8388608   # 0x1328
        C_MOV            R0, R12   # 0x132e
        LD_LOCAL         R1, 112   # 0x1330
        MOV_P            R0, 0, R1, R0, R0   # 0x1334
        MOVI48           R1, 8388607   # 0x1338
        AND              R1, R0, R1, R0   # 0x133e
        MOVI48           R8, 8388607   # 0x1342
        MOVI48           R14, 1065353216   # 0x1348
        OR               R2, R1, R14, R0   # 0x134e
        RCP_F32          R1, R2, R0, R0   # 0x1352
        FNEG_F0          R5, R2, R0, R0   # 0x1356
        FFMA_F0          R3, R5, R1, R14   # 0x135a
        FFMA_ACC_F0      R1, R1, R3   # 0x135e
        FABS_F0          R3, R13, R0, R0   # 0x1360
        MOVI48           R6, 1266679808   # 0x1364
        C_FMUL           R3, R6   # 0x136a
        FFMA_F0          R6, R5, R1, R14   # 0x136c
        FFMA_F0          R7, R1, R6, R1   # 0x1370
        MOVI48           R1, 2147483647   # 0x1374
        AND              R1, R13, R1, R0   # 0x137a
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x137e
        C_MOV            R9, R1   # 0x1382
        MOV_P            R9, 2, R3, R0, R0   # 0x1384
        AND              R3, R9, R8, R0   # 0x1388
        OR               R6, R3, R14, R0   # 0x138c
        C_MOV            R3, R6   # 0x1390
        C_FMUL           R3, R7   # 0x1392
        FFMA_F0          R8, R5, R3, R6   # 0x1394
        FFMA_ACC_F0      R3, R8, R7   # 0x1398
        ADDI             R7, R3, -1   # 0x139a
        FSUB             R8, R3, R7, R0   # 0x139e
        MOVI48           R4, 1056964608   # 0x13a2
        C_FMUL           R8, R4   # 0x13a8
        FFMA_F0          R10, R5, R3, R6   # 0x13aa
        FFMA_F0          R2, R2, R8, R10   # 0x13ae
        ANDI             R8, R3, 1   # 0x13b2
        SETP_NE_NPI      P1, R0, R8, 0   # 0x13b6
        C_MOV            R8, R3   # 0x13ba
        MOV_P            R8, 1, R7, R0, R0   # 0x13bc
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x13c0
        C_MOV            R11, R3   # 0x13c4
        MOV_P            R11, 0, R8, R0, R0   # 0x13c6
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x13ca
        MOV_P            R11, 0, R7, R0, R0   # 0x13ce
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x13d2
        C_MOV            R8, R3   # 0x13d6
        MOV_P            R8, 0, R11, R0, R0   # 0x13d8
        ADDI             R2, R3, 1   # 0x13dc
        FSUB             R3, R2, R3, R0   # 0x13e0
        C_FMUL           R3, R4   # 0x13e4
        C_MOV            R7, R8   # 0x13e6
        MOV_P            R7, 1, R2, R0, R0   # 0x13e8
        FFMA_F0          R3, R5, R3, R10   # 0x13ec
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x13f0
        C_MOV            R11, R8   # 0x13f4
        MOV_P            R11, 0, R7, R0, R0   # 0x13f6
        MOVI             R4, 0   # 0x13fa
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x13fe
        MOV_P            R11, 0, R2, R0, R0   # 0x1402
        SETP_LT_F_NP     P0, R0, R4, R10   # 0x1406
        MOV_P            R8, 0, R11, R0, R0   # 0x140a
        SHRI             R2, R0, 23   # 0x140e
        MOVI             R0, 0   # 0x1412
        MOVI             R3, 0   # 0x1416
        MOVI             R10, 24   # 0x141a
        LD_PRED_LOCAL    1, 32   # 0x141e
        MOV_P            R3, 0, R10, R0, R0   # 0x1422
        SUB              R2, R3, R2, R0   # 0x1426
        SHRI             R3, R9, 23   # 0x142a
        MOVI             R7, 0   # 0x142e
        MOV_P            R7, 2, R10, R0, R0   # 0x1432
        C_SUB            R3, R7   # 0x1436
        ADD              R2, R3, R2, R0   # 0x1438
        SHRI             R3, R8, 23   # 0x143c
        ADD              R2, R3, R2, R0   # 0x1440
        MOVI             R9, 1   # 0x1444
        SUB              R3, R9, R2, R0   # 0x1448
        SETP_LT_NP       P0, R0, R10, R3   # 0x144c
        ST_PRED_LOCAL    1, 32   # 0x1450
        MOV_P            R3, 0, R10, R0, R0   # 0x1454
        FFMA_ACC_F0      R6, R5, R8   # 0x1458
        MOVI48           R5, 8388607   # 0x145a
        AND              R7, R8, R5, R0   # 0x1460
        ADDI             R5, R3, -1   # 0x1464
        SHL              R5, R9, R5, R0   # 0x1468
        SHL              R8, R9, R3, R0   # 0x146c
        ADDI             R8, R8, -1   # 0x1470
        MOVI48           R9, 8388608   # 0x1474
        OR               R9, R7, R9, R0   # 0x147a
        AND              R8, R9, R8, R0   # 0x147e
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x1482
        ST_PRED_LOCAL    1, 200   # 0x1486
        SETP_EQ_NP       P0, R0, R8, R5   # 0x148a
        ST_PRED_LOCAL    1, 204   # 0x148e
        SHR              R5, R9, R3, R0   # 0x1492
        ANDI             R3, R5, 1   # 0x1496
        SETP_NE_NPI      P0, R0, R3, 0   # 0x149a
        SETP_LT_F_NP     P1, R0, R4, R6   # 0x149e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x14a2
        PAND             P0, 2, 0   # 0x14a6
        POR              P0, 1, 0   # 0x14a8
        LD_PRED_LOCAL    2, 200   # 0x14aa
        PAND             P0, 1, 0   # 0x14ae
        ADDI             R2, R2, -127   # 0x14b0
        SHLI             R3, R2, 23   # 0x14b4
        C_OR             R3, R7   # 0x14b8
        LD_PRED_LOCAL    2, 196   # 0x14ba
        POR              P0, 1, 0   # 0x14be
        C_ADD            R3, R14   # 0x14c0
        ADDI_P           R5, 0, R5, 1   # 0x14c2
        LD_PRED_LOCAL    1, 32   # 0x14c6
        MOV_P            R5, 0, R0, R0, R0   # 0x14ca
        MOVI48           R6, 4294967169   # 0x14ce
        SETP_LT_NP       P0, R0, R6, R2   # 0x14d4
        MOV_P            R5, 0, R3, R0, R0   # 0x14d8
        LD_LOCAL         R3, 36   # 0x14dc
        XOR              R3, R13, R3, R0   # 0x14e0
        MOVI48           R4, 2147483648   # 0x14e4
        C_AND            R3, R4   # 0x14ea
        MOVI             R4, 127   # 0x14ec
        SETP_LT_NP       P0, R0, R4, R2   # 0x14f0
        MOVI48           R6, 2139095040   # 0x14f4
        MOV_P            R5, 0, R6, R0, R0   # 0x14fa
        SETP_EQ_NP       P0, R0, R12, R6   # 0x14fe
        MOV_P            R5, 0, R0, R0, R0   # 0x1502
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1506
        MOV_P            R5, 1, R0, R0, R0   # 0x150a
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x150e
        MOV_P            R5, 1, R6, R0, R0   # 0x1512
        SETP_EQ_NP       P1, R0, R1, R6   # 0x1516
        MOV_P            R5, 1, R6, R0, R0   # 0x151a
        OR               R4, R5, R3, R0   # 0x151e
        C_MOV            R2, R4   # 0x1522
        MOVI48           R3, 2147483647   # 0x1524
        MOV_P            R2, 0, R3, R0, R0   # 0x152a
        MOV_P            R4, 1, R2, R0, R0   # 0x152e
        OR               R2, R1, R12, R0   # 0x1532
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x1536
        SETP_LT_U_NP     P1, R0, R6, R12   # 0x153a
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x153e
        MOVI48           R1, 2147483647   # 0x1542
        MOV_P            R4, 2, R1, R0, R0   # 0x1548
        MOV_P            R4, 1, R1, R0, R0   # 0x154c
        MOV_P            R4, 0, R1, R0, R0   # 0x1550
        MOVI48           R2, 4294967295   # 0x1554
        LD_LOCAL         R1, 40   # 0x155a
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x155e
        LD_PRED_LOCAL    2, 192   # 0x1562
        BRA_PRED         0, L17c6   # 0x1566
        BRA              L17cc   # 0x156a
L156e:  MOVI48           R0, 8388608   # 0x156e
        LD_LOCAL         R12, 68   # 0x1574
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x1578
        ST_PRED_LOCAL    1, 32   # 0x157c
        MOVI48           R4, 8388608   # 0x1580
        C_MOV            R0, R12   # 0x1586
        LD_LOCAL         R1, 112   # 0x1588
        MOV_P            R0, 0, R1, R0, R0   # 0x158c
        MOVI48           R1, 8388607   # 0x1590
        AND              R1, R0, R1, R0   # 0x1596
        MOVI48           R8, 8388607   # 0x159a
        MOVI48           R14, 1065353216   # 0x15a0
        OR               R2, R1, R14, R0   # 0x15a6
        RCP_F32          R1, R2, R0, R0   # 0x15aa
        FNEG_F0          R5, R2, R0, R0   # 0x15ae
        FFMA_F0          R3, R5, R1, R14   # 0x15b2
        FFMA_ACC_F0      R1, R1, R3   # 0x15b6
        LD_LOCAL         R3, 20   # 0x15b8
        FSUB             R13, R14, R3, R0   # 0x15bc
        FABS_F0          R3, R13, R0, R0   # 0x15c0
        MOVI48           R6, 1266679808   # 0x15c4
        C_FMUL           R3, R6   # 0x15ca
        FFMA_F0          R6, R5, R1, R14   # 0x15cc
        FFMA_F0          R7, R1, R6, R1   # 0x15d0
        MOVI48           R1, 2147483647   # 0x15d4
        AND              R1, R13, R1, R0   # 0x15da
        SETP_LT_U_NP     P2, R0, R1, R4   # 0x15de
        C_MOV            R9, R1   # 0x15e2
        MOV_P            R9, 2, R3, R0, R0   # 0x15e4
        AND              R3, R9, R8, R0   # 0x15e8
        OR               R6, R3, R14, R0   # 0x15ec
        C_MOV            R3, R6   # 0x15f0
        C_FMUL           R3, R7   # 0x15f2
        FFMA_F0          R8, R5, R3, R6   # 0x15f4
        FFMA_ACC_F0      R3, R8, R7   # 0x15f8
        ADDI             R7, R3, -1   # 0x15fa
        FSUB             R8, R3, R7, R0   # 0x15fe
        MOVI48           R4, 1056964608   # 0x1602
        C_FMUL           R8, R4   # 0x1608
        FFMA_F0          R10, R5, R3, R6   # 0x160a
        FFMA_F0          R2, R2, R8, R10   # 0x160e
        ANDI             R8, R3, 1   # 0x1612
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1616
        C_MOV            R8, R3   # 0x161a
        MOV_P            R8, 1, R7, R0, R0   # 0x161c
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1620
        C_MOV            R11, R3   # 0x1624
        MOV_P            R11, 0, R8, R0, R0   # 0x1626
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x162a
        MOV_P            R11, 0, R7, R0, R0   # 0x162e
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1632
        C_MOV            R8, R3   # 0x1636
        MOV_P            R8, 0, R11, R0, R0   # 0x1638
        ADDI             R2, R3, 1   # 0x163c
        FSUB             R3, R2, R3, R0   # 0x1640
        C_FMUL           R3, R4   # 0x1644
        C_MOV            R7, R8   # 0x1646
        MOV_P            R7, 1, R2, R0, R0   # 0x1648
        FFMA_F0          R3, R5, R3, R10   # 0x164c
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1650
        C_MOV            R11, R8   # 0x1654
        MOV_P            R11, 0, R7, R0, R0   # 0x1656
        MOVI             R4, 0   # 0x165a
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x165e
        MOV_P            R11, 0, R2, R0, R0   # 0x1662
        SETP_LT_F_NP     P0, R0, R4, R10   # 0x1666
        MOV_P            R8, 0, R11, R0, R0   # 0x166a
        SHRI             R0, R0, 23   # 0x166e
        MOVI             R2, 0   # 0x1672
        MOVI             R10, 24   # 0x1676
        LD_PRED_LOCAL    1, 32   # 0x167a
        MOV_P            R2, 0, R10, R0, R0   # 0x167e
        SUB              R0, R2, R0, R0   # 0x1682
        SHRI             R2, R9, 23   # 0x1686
        MOVI             R3, 0   # 0x168a
        MOV_P            R3, 2, R10, R0, R0   # 0x168e
        C_SUB            R2, R3   # 0x1692
        ADD              R0, R2, R0, R0   # 0x1694
        SHRI             R2, R8, 23   # 0x1698
        C_ADD            R2, R0   # 0x169c
        MOVI             R0, 1   # 0x169e
        SUB              R3, R0, R2, R0   # 0x16a2
        SETP_LT_NP       P0, R0, R10, R3   # 0x16a6
        ST_PRED_LOCAL    1, 32   # 0x16aa
        MOV_P            R3, 0, R10, R0, R0   # 0x16ae
        FFMA_ACC_F0      R6, R5, R8   # 0x16b2
        MOVI48           R5, 8388607   # 0x16b4
        AND              R7, R8, R5, R0   # 0x16ba
        ADDI             R5, R3, -1   # 0x16be
        SHL              R5, R0, R5, R0   # 0x16c2
        SHL              R8, R0, R3, R0   # 0x16c6
        ADDI             R8, R8, -1   # 0x16ca
        MOVI48           R9, 8388608   # 0x16ce
        OR               R9, R7, R9, R0   # 0x16d4
        AND              R8, R9, R8, R0   # 0x16d8
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x16dc
        ST_PRED_LOCAL    1, 200   # 0x16e0
        SETP_EQ_NP       P0, R0, R8, R5   # 0x16e4
        ST_PRED_LOCAL    1, 204   # 0x16e8
        SHR              R5, R9, R3, R0   # 0x16ec
        ANDI             R3, R5, 1   # 0x16f0
        SETP_NE_NPI      P0, R0, R3, 0   # 0x16f4
        SETP_LT_F_NP     P1, R0, R4, R6   # 0x16f8
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x16fc
        PAND             P0, 2, 0   # 0x1700
        POR              P0, 1, 0   # 0x1702
        LD_PRED_LOCAL    2, 200   # 0x1704
        PAND             P0, 1, 0   # 0x1708
        ADDI             R2, R2, -127   # 0x170a
        SHLI             R3, R2, 23   # 0x170e
        C_OR             R3, R7   # 0x1712
        LD_PRED_LOCAL    2, 196   # 0x1714
        POR              P0, 1, 0   # 0x1718
        C_ADD            R3, R14   # 0x171a
        ADDI_P           R5, 0, R5, 1   # 0x171c
        LD_PRED_LOCAL    1, 32   # 0x1720
        MOV_P            R5, 0, R4, R0, R0   # 0x1724
        MOVI48           R6, 4294967169   # 0x1728
        SETP_LT_NP       P0, R0, R6, R2   # 0x172e
        MOV_P            R5, 0, R3, R0, R0   # 0x1732
        MOVI             R3, 127   # 0x1736
        SETP_LT_NP       P0, R0, R3, R2   # 0x173a
        MOVI48           R6, 2139095040   # 0x173e
        MOV_P            R5, 0, R6, R0, R0   # 0x1744
        SETP_EQ_NP       P0, R0, R12, R6   # 0x1748
        MOV_P            R5, 0, R4, R0, R0   # 0x174c
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1750
        MOV_P            R5, 1, R4, R0, R0   # 0x1754
        LD_LOCAL         R2, 36   # 0x1758
        XOR              R2, R13, R2, R0   # 0x175c
        MOVI48           R3, 2147483648   # 0x1760
        C_AND            R2, R3   # 0x1766
        SETP_EQ_NPI      P1, R0, R12, 0   # 0x1768
        MOV_P            R5, 1, R6, R0, R0   # 0x176c
        SETP_EQ_NP       P1, R0, R1, R6   # 0x1770
        MOV_P            R5, 1, R6, R0, R0   # 0x1774
        OR               R4, R5, R2, R0   # 0x1778
        C_MOV            R2, R4   # 0x177c
        MOVI48           R3, 2147483647   # 0x177e
        MOV_P            R2, 0, R3, R0, R0   # 0x1784
        MOV_P            R4, 1, R2, R0, R0   # 0x1788
        OR               R2, R1, R12, R0   # 0x178c
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x1790
        SETP_LT_U_NP     P1, R0, R6, R12   # 0x1794
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1798
        MOVI48           R1, 2147483647   # 0x179c
        MOV_P            R4, 2, R1, R0, R0   # 0x17a2
        MOV_P            R4, 1, R1, R0, R0   # 0x17a6
        MOV_P            R4, 0, R1, R0, R0   # 0x17aa
        LD_LOCAL         R1, 40   # 0x17ae
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x17b2
        LD_PRED_LOCAL    2, 192   # 0x17b6
        PXOR             P0, 0, 1   # 0x17ba
        MOVI48           R2, 4294967295   # 0x17bc
        BRA_PRED         0, L17cc   # 0x17c2
L17c6:  ST_LOCAL         R4, 40   # 0x17c6
        C_MOV            R2, R0   # 0x17ca
L17cc:  ST_LOCAL         R2, 48   # 0x17cc
        LD_LOCAL         R0, 28   # 0x17d0
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x17d4
        PXOR             P0, 0, 1   # 0x17d8
        BRA_PRED         0, L1a34   # 0x17da
        MOVI48           R0, 3212836864   # 0x17de
        LD_LOCAL         R1, 16   # 0x17e4
        FSUB             R0, R0, R1, R0   # 0x17e8
        MOVI48           R8, 8388608   # 0x17ec
        LD_LOCAL         R13, 64   # 0x17f2
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x17f6
        ST_PRED_LOCAL    1, 32   # 0x17fa
        C_MOV            R5, R13   # 0x17fe
        LD_LOCAL         R1, 108   # 0x1800
        MOV_P            R5, 0, R1, R0, R0   # 0x1804
        MOVI48           R1, 8388607   # 0x1808
        AND              R1, R5, R1, R0   # 0x180e
        MOVI48           R10, 8388607   # 0x1812
        OR               R2, R1, R14, R0   # 0x1818
        RCP_F32          R1, R2, R0, R0   # 0x181c
        FNEG_F0          R4, R2, R0, R0   # 0x1820
        FFMA_F0          R3, R4, R1, R14   # 0x1824
        FFMA_ACC_F0      R1, R1, R3   # 0x1828
        FABS_F0          R3, R0, R0, R0   # 0x182a
        MOVI48           R6, 1266679808   # 0x182e
        C_FMUL           R3, R6   # 0x1834
        FFMA_F0          R6, R4, R1, R14   # 0x1836
        FFMA_F0          R7, R1, R6, R1   # 0x183a
        MOVI48           R1, 2147483647   # 0x183e
        AND              R1, R0, R1, R0   # 0x1844
        SETP_LT_U_NP     P2, R0, R1, R8   # 0x1848
        C_MOV            R9, R1   # 0x184c
        MOV_P            R9, 2, R3, R0, R0   # 0x184e
        AND              R3, R9, R10, R0   # 0x1852
        OR               R6, R3, R14, R0   # 0x1856
        C_MOV            R3, R6   # 0x185a
        C_FMUL           R3, R7   # 0x185c
        FFMA_F0          R8, R4, R3, R6   # 0x185e
        FFMA_ACC_F0      R3, R8, R7   # 0x1862
        ADDI             R7, R3, -1   # 0x1864
        FSUB             R8, R3, R7, R0   # 0x1868
        MOVI48           R12, 1056964608   # 0x186c
        C_FMUL           R8, R12   # 0x1872
        FFMA_F0          R10, R4, R3, R6   # 0x1874
        FFMA_F0          R2, R2, R8, R10   # 0x1878
        ANDI             R8, R3, 1   # 0x187c
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1880
        C_MOV            R8, R3   # 0x1884
        MOV_P            R8, 1, R7, R0, R0   # 0x1886
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x188a
        C_MOV            R11, R3   # 0x188e
        MOV_P            R11, 0, R8, R0, R0   # 0x1890
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1894
        MOV_P            R11, 0, R7, R0, R0   # 0x1898
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x189c
        C_MOV            R8, R3   # 0x18a0
        MOV_P            R8, 0, R11, R0, R0   # 0x18a2
        ADDI             R2, R3, 1   # 0x18a6
        FSUB             R3, R2, R3, R0   # 0x18aa
        C_FMUL           R3, R12   # 0x18ae
        C_MOV            R7, R8   # 0x18b0
        MOV_P            R7, 1, R2, R0, R0   # 0x18b2
        FFMA_F0          R3, R4, R3, R10   # 0x18b6
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x18ba
        C_MOV            R11, R8   # 0x18be
        MOV_P            R11, 0, R7, R0, R0   # 0x18c0
        MOVI             R12, 0   # 0x18c4
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x18c8
        MOV_P            R11, 0, R2, R0, R0   # 0x18cc
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x18d0
        MOVI48           R10, 8388608   # 0x18d4
        MOV_P            R8, 0, R11, R0, R0   # 0x18da
        SHRI             R2, R5, 23   # 0x18de
        MOVI             R3, 0   # 0x18e2
        MOVI             R7, 24   # 0x18e6
        LD_PRED_LOCAL    1, 32   # 0x18ea
        MOV_P            R3, 0, R7, R0, R0   # 0x18ee
        SUB              R2, R3, R2, R0   # 0x18f2
        SHRI             R3, R9, 23   # 0x18f6
        MOVI             R5, 0   # 0x18fa
        MOV_P            R5, 2, R7, R0, R0   # 0x18fe
        C_SUB            R3, R5   # 0x1902
        ADD              R2, R3, R2, R0   # 0x1904
        SHRI             R3, R8, 23   # 0x1908
        ADD              R2, R3, R2, R0   # 0x190c
        MOVI             R9, 1   # 0x1910
        SUB              R3, R9, R2, R0   # 0x1914
        SETP_LT_NP       P0, R0, R7, R3   # 0x1918
        ST_PRED_LOCAL    1, 32   # 0x191c
        MOV_P            R3, 0, R7, R0, R0   # 0x1920
        FFMA_F0          R5, R4, R8, R6   # 0x1924
        MOVI48           R4, 8388607   # 0x1928
        AND              R6, R8, R4, R0   # 0x192e
        ADDI             R4, R3, -1   # 0x1932
        SHL              R4, R9, R4, R0   # 0x1936
        SHL              R7, R9, R3, R0   # 0x193a
        ADDI             R7, R7, -1   # 0x193e
        OR               R8, R6, R10, R0   # 0x1942
        AND              R7, R8, R7, R0   # 0x1946
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x194a
        ST_PRED_LOCAL    1, 200   # 0x194e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1952
        ST_PRED_LOCAL    1, 204   # 0x1956
        SHR              R4, R8, R3, R0   # 0x195a
        ANDI             R3, R4, 1   # 0x195e
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1962
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1966
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x196a
        PAND             P0, 2, 0   # 0x196e
        POR              P0, 1, 0   # 0x1970
        LD_PRED_LOCAL    2, 200   # 0x1972
        PAND             P0, 1, 0   # 0x1976
        ADDI             R2, R2, -127   # 0x1978
        SHLI             R3, R2, 23   # 0x197c
        C_OR             R3, R6   # 0x1980
        LD_PRED_LOCAL    2, 196   # 0x1982
        POR              P0, 1, 0   # 0x1986
        C_ADD            R3, R14   # 0x1988
        ADDI_P           R4, 0, R4, 1   # 0x198a
        LD_PRED_LOCAL    1, 32   # 0x198e
        MOV_P            R4, 0, R12, R0, R0   # 0x1992
        MOVI48           R5, 4294967169   # 0x1996
        SETP_LT_NP       P0, R0, R5, R2   # 0x199c
        MOVI             R5, 0   # 0x19a0
        MOV_P            R4, 0, R3, R0, R0   # 0x19a4
        MOVI             R3, 127   # 0x19a8
        SETP_LT_NP       P0, R0, R3, R2   # 0x19ac
        MOVI48           R3, 2139095040   # 0x19b0
        MOV_P            R4, 0, R3, R0, R0   # 0x19b6
        SETP_EQ_NP       P0, R0, R13, R3   # 0x19ba
        MOV_P            R4, 0, R5, R0, R0   # 0x19be
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x19c2
        MOV_P            R4, 1, R5, R0, R0   # 0x19c6
        LD_LOCAL         R2, 28   # 0x19ca
        C_XOR            R0, R2   # 0x19ce
        MOVI48           R2, 2147483648   # 0x19d0
        C_AND            R0, R2   # 0x19d6
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x19d8
        MOV_P            R4, 1, R3, R0, R0   # 0x19dc
        SETP_EQ_NP       P1, R0, R1, R3   # 0x19e0
        MOV_P            R4, 1, R3, R0, R0   # 0x19e4
        C_OR             R4, R0   # 0x19e8
        C_MOV            R0, R4   # 0x19ea
        MOVI48           R2, 2147483647   # 0x19ec
        MOV_P            R0, 0, R2, R0, R0   # 0x19f2
        MOV_P            R4, 1, R0, R0, R0   # 0x19f6
        OR               R0, R1, R13, R0   # 0x19fa
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x19fe
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1a02
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x1a06
        MOVI48           R0, 2147483647   # 0x1a0a
        MOV_P            R4, 2, R0, R0, R0   # 0x1a10
        MOV_P            R4, 1, R0, R0, R0   # 0x1a14
        MOV_P            R4, 0, R0, R0, R0   # 0x1a18
        MOVI             R0, 2   # 0x1a1c
        LD_LOCAL         R1, 40   # 0x1a20
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x1a24
        LD_PRED_LOCAL    2, 192   # 0x1a28
        BRA_PRED         0, L1c82   # 0x1a2c
        BRA              L1c8a   # 0x1a30
L1a34:  MOVI48           R8, 8388608   # 0x1a34
        LD_LOCAL         R13, 64   # 0x1a3a
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x1a3e
        ST_PRED_LOCAL    1, 32   # 0x1a42
        C_MOV            R5, R13   # 0x1a46
        LD_LOCAL         R0, 108   # 0x1a48
        MOV_P            R5, 0, R0, R0, R0   # 0x1a4c
        MOVI48           R0, 8388607   # 0x1a50
        AND              R0, R5, R0, R0   # 0x1a56
        MOVI48           R10, 8388607   # 0x1a5a
        OR               R2, R0, R14, R0   # 0x1a60
        RCP_F32          R0, R2, R0, R0   # 0x1a64
        FNEG_F0          R4, R2, R0, R0   # 0x1a68
        FFMA_F0          R1, R4, R0, R14   # 0x1a6c
        FFMA_ACC_F0      R0, R0, R1   # 0x1a70
        LD_LOCAL         R1, 16   # 0x1a72
        FSUB             R1, R14, R1, R0   # 0x1a76
        FABS_F0          R3, R1, R0, R0   # 0x1a7a
        MOVI48           R6, 1266679808   # 0x1a7e
        C_FMUL           R3, R6   # 0x1a84
        FFMA_F0          R6, R4, R0, R14   # 0x1a86
        FFMA_F0          R7, R0, R6, R0   # 0x1a8a
        MOVI48           R0, 2147483647   # 0x1a8e
        AND              R0, R1, R0, R0   # 0x1a94
        SETP_LT_U_NP     P2, R0, R0, R8   # 0x1a98
        C_MOV            R9, R0   # 0x1a9c
        MOV_P            R9, 2, R3, R0, R0   # 0x1a9e
        AND              R3, R9, R10, R0   # 0x1aa2
        OR               R6, R3, R14, R0   # 0x1aa6
        C_MOV            R3, R6   # 0x1aaa
        C_FMUL           R3, R7   # 0x1aac
        FFMA_F0          R8, R4, R3, R6   # 0x1aae
        FFMA_ACC_F0      R3, R8, R7   # 0x1ab2
        ADDI             R7, R3, -1   # 0x1ab4
        FSUB             R8, R3, R7, R0   # 0x1ab8
        MOVI48           R12, 1056964608   # 0x1abc
        C_FMUL           R8, R12   # 0x1ac2
        FFMA_F0          R10, R4, R3, R6   # 0x1ac4
        FFMA_F0          R2, R2, R8, R10   # 0x1ac8
        ANDI             R8, R3, 1   # 0x1acc
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1ad0
        C_MOV            R8, R3   # 0x1ad4
        MOV_P            R8, 1, R7, R0, R0   # 0x1ad6
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1ada
        C_MOV            R11, R3   # 0x1ade
        MOV_P            R11, 0, R8, R0, R0   # 0x1ae0
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1ae4
        MOV_P            R11, 0, R7, R0, R0   # 0x1ae8
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1aec
        C_MOV            R8, R3   # 0x1af0
        MOV_P            R8, 0, R11, R0, R0   # 0x1af2
        ADDI             R2, R3, 1   # 0x1af6
        FSUB             R3, R2, R3, R0   # 0x1afa
        C_FMUL           R3, R12   # 0x1afe
        C_MOV            R7, R8   # 0x1b00
        MOV_P            R7, 1, R2, R0, R0   # 0x1b02
        FFMA_F0          R3, R4, R3, R10   # 0x1b06
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1b0a
        C_MOV            R11, R8   # 0x1b0e
        MOV_P            R11, 0, R7, R0, R0   # 0x1b10
        MOVI             R12, 0   # 0x1b14
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1b18
        MOV_P            R11, 0, R2, R0, R0   # 0x1b1c
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1b20
        MOVI48           R10, 8388608   # 0x1b24
        MOV_P            R8, 0, R11, R0, R0   # 0x1b2a
        SHRI             R2, R5, 23   # 0x1b2e
        MOVI             R3, 0   # 0x1b32
        MOVI             R7, 24   # 0x1b36
        LD_PRED_LOCAL    1, 32   # 0x1b3a
        MOV_P            R3, 0, R7, R0, R0   # 0x1b3e
        SUB              R2, R3, R2, R0   # 0x1b42
        SHRI             R3, R9, 23   # 0x1b46
        MOVI             R5, 0   # 0x1b4a
        MOV_P            R5, 2, R7, R0, R0   # 0x1b4e
        C_SUB            R3, R5   # 0x1b52
        ADD              R2, R3, R2, R0   # 0x1b54
        SHRI             R3, R8, 23   # 0x1b58
        ADD              R2, R3, R2, R0   # 0x1b5c
        MOVI             R9, 1   # 0x1b60
        SUB              R3, R9, R2, R0   # 0x1b64
        SETP_LT_NP       P0, R0, R7, R3   # 0x1b68
        ST_PRED_LOCAL    1, 32   # 0x1b6c
        MOV_P            R3, 0, R7, R0, R0   # 0x1b70
        FFMA_F0          R5, R4, R8, R6   # 0x1b74
        MOVI48           R4, 8388607   # 0x1b78
        AND              R6, R8, R4, R0   # 0x1b7e
        ADDI             R4, R3, -1   # 0x1b82
        SHL              R4, R9, R4, R0   # 0x1b86
        SHL              R7, R9, R3, R0   # 0x1b8a
        ADDI             R7, R7, -1   # 0x1b8e
        OR               R8, R6, R10, R0   # 0x1b92
        AND              R7, R8, R7, R0   # 0x1b96
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1b9a
        ST_PRED_LOCAL    1, 200   # 0x1b9e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1ba2
        ST_PRED_LOCAL    1, 204   # 0x1ba6
        SHR              R4, R8, R3, R0   # 0x1baa
        ANDI             R3, R4, 1   # 0x1bae
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1bb2
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1bb6
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1bba
        PAND             P0, 2, 0   # 0x1bbe
        POR              P0, 1, 0   # 0x1bc0
        LD_PRED_LOCAL    2, 200   # 0x1bc2
        PAND             P0, 1, 0   # 0x1bc6
        ADDI             R2, R2, -127   # 0x1bc8
        SHLI             R3, R2, 23   # 0x1bcc
        C_OR             R3, R6   # 0x1bd0
        LD_PRED_LOCAL    2, 196   # 0x1bd2
        POR              P0, 1, 0   # 0x1bd6
        C_ADD            R3, R14   # 0x1bd8
        ADDI_P           R4, 0, R4, 1   # 0x1bda
        LD_PRED_LOCAL    1, 32   # 0x1bde
        MOV_P            R4, 0, R12, R0, R0   # 0x1be2
        MOVI48           R5, 4294967169   # 0x1be6
        SETP_LT_NP       P0, R0, R5, R2   # 0x1bec
        MOVI             R5, 0   # 0x1bf0
        MOV_P            R4, 0, R3, R0, R0   # 0x1bf4
        MOVI             R3, 127   # 0x1bf8
        SETP_LT_NP       P0, R0, R3, R2   # 0x1bfc
        MOVI48           R3, 2139095040   # 0x1c00
        MOV_P            R4, 0, R3, R0, R0   # 0x1c06
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1c0a
        MOV_P            R4, 0, R5, R0, R0   # 0x1c0e
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x1c12
        MOV_P            R4, 1, R5, R0, R0   # 0x1c16
        LD_LOCAL         R2, 28   # 0x1c1a
        C_XOR            R1, R2   # 0x1c1e
        MOVI48           R2, 2147483648   # 0x1c20
        C_AND            R1, R2   # 0x1c26
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1c28
        MOV_P            R4, 1, R3, R0, R0   # 0x1c2c
        SETP_EQ_NP       P1, R0, R0, R3   # 0x1c30
        MOV_P            R4, 1, R3, R0, R0   # 0x1c34
        C_OR             R4, R1   # 0x1c38
        C_MOV            R1, R4   # 0x1c3a
        MOVI48           R2, 2147483647   # 0x1c3c
        MOV_P            R1, 0, R2, R0, R0   # 0x1c42
        MOV_P            R4, 1, R1, R0, R0   # 0x1c46
        OR               R1, R0, R13, R0   # 0x1c4a
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x1c4e
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1c52
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x1c56
        MOVI48           R0, 2147483647   # 0x1c5a
        MOV_P            R4, 2, R0, R0, R0   # 0x1c60
        MOV_P            R4, 1, R0, R0, R0   # 0x1c64
        MOV_P            R4, 0, R0, R0, R0   # 0x1c68
        LD_LOCAL         R0, 40   # 0x1c6c
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x1c70
        LD_PRED_LOCAL    2, 192   # 0x1c74
        PXOR             P0, 0, 1   # 0x1c78
        MOVI             R0, 3   # 0x1c7a
        BRA_PRED         0, L1c8a   # 0x1c7e
L1c82:  ST_LOCAL         R4, 40   # 0x1c82
        ST_LOCAL         R0, 48   # 0x1c86
L1c8a:  LD_LOCAL         R0, 24   # 0x1c8a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x1c8e
        PXOR             P0, 0, 1   # 0x1c92
        BRA_PRED         0, L1eee   # 0x1c94
        MOVI48           R0, 3212836864   # 0x1c98
        LD_LOCAL         R1, 12   # 0x1c9e
        FSUB             R0, R0, R1, R0   # 0x1ca2
        LD_LOCAL         R13, 56   # 0x1ca6
        SETP_LT_U_NP     P0, R0, R13, R10   # 0x1caa
        ST_PRED_LOCAL    1, 32   # 0x1cae
        C_MOV            R5, R13   # 0x1cb2
        LD_LOCAL         R1, 104   # 0x1cb4
        MOV_P            R5, 0, R1, R0, R0   # 0x1cb8
        MOVI48           R1, 8388607   # 0x1cbc
        AND              R1, R5, R1, R0   # 0x1cc2
        MOVI48           R8, 8388607   # 0x1cc6
        OR               R2, R1, R14, R0   # 0x1ccc
        RCP_F32          R1, R2, R0, R0   # 0x1cd0
        FNEG_F0          R4, R2, R0, R0   # 0x1cd4
        FFMA_F0          R3, R4, R1, R14   # 0x1cd8
        FFMA_ACC_F0      R1, R1, R3   # 0x1cdc
        FABS_F0          R3, R0, R0, R0   # 0x1cde
        MOVI48           R6, 1266679808   # 0x1ce2
        C_FMUL           R3, R6   # 0x1ce8
        FFMA_F0          R6, R4, R1, R14   # 0x1cea
        FFMA_F0          R7, R1, R6, R1   # 0x1cee
        MOVI48           R1, 2147483647   # 0x1cf2
        AND              R1, R0, R1, R0   # 0x1cf8
        SETP_LT_U_NP     P2, R0, R1, R10   # 0x1cfc
        C_MOV            R9, R1   # 0x1d00
        MOV_P            R9, 2, R3, R0, R0   # 0x1d02
        AND              R3, R9, R8, R0   # 0x1d06
        OR               R6, R3, R14, R0   # 0x1d0a
        C_MOV            R3, R6   # 0x1d0e
        C_FMUL           R3, R7   # 0x1d10
        FFMA_F0          R8, R4, R3, R6   # 0x1d12
        FFMA_ACC_F0      R3, R8, R7   # 0x1d16
        ADDI             R7, R3, -1   # 0x1d18
        FSUB             R8, R3, R7, R0   # 0x1d1c
        MOVI48           R12, 1056964608   # 0x1d20
        C_FMUL           R8, R12   # 0x1d26
        FFMA_F0          R10, R4, R3, R6   # 0x1d28
        FFMA_F0          R2, R2, R8, R10   # 0x1d2c
        ANDI             R8, R3, 1   # 0x1d30
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1d34
        C_MOV            R8, R3   # 0x1d38
        MOV_P            R8, 1, R7, R0, R0   # 0x1d3a
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1d3e
        C_MOV            R11, R3   # 0x1d42
        MOV_P            R11, 0, R8, R0, R0   # 0x1d44
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1d48
        MOV_P            R11, 0, R7, R0, R0   # 0x1d4c
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1d50
        C_MOV            R8, R3   # 0x1d54
        MOV_P            R8, 0, R11, R0, R0   # 0x1d56
        ADDI             R2, R3, 1   # 0x1d5a
        FSUB             R3, R2, R3, R0   # 0x1d5e
        C_FMUL           R3, R12   # 0x1d62
        C_MOV            R7, R8   # 0x1d64
        MOV_P            R7, 1, R2, R0, R0   # 0x1d66
        FFMA_F0          R3, R4, R3, R10   # 0x1d6a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1d6e
        C_MOV            R11, R8   # 0x1d72
        MOV_P            R11, 0, R7, R0, R0   # 0x1d74
        MOVI             R12, 0   # 0x1d78
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1d7c
        MOV_P            R11, 0, R2, R0, R0   # 0x1d80
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1d84
        MOVI48           R10, 8388608   # 0x1d88
        MOV_P            R8, 0, R11, R0, R0   # 0x1d8e
        SHRI             R2, R5, 23   # 0x1d92
        MOVI             R3, 0   # 0x1d96
        MOVI             R11, 24   # 0x1d9a
        LD_PRED_LOCAL    1, 32   # 0x1d9e
        MOV_P            R3, 0, R11, R0, R0   # 0x1da2
        SUB              R2, R3, R2, R0   # 0x1da6
        SHRI             R3, R9, 23   # 0x1daa
        MOVI             R5, 0   # 0x1dae
        MOV_P            R5, 2, R11, R0, R0   # 0x1db2
        C_SUB            R3, R5   # 0x1db6
        ADD              R2, R3, R2, R0   # 0x1db8
        SHRI             R3, R8, 23   # 0x1dbc
        ADD              R2, R3, R2, R0   # 0x1dc0
        MOVI             R7, 1   # 0x1dc4
        SUB              R3, R7, R2, R0   # 0x1dc8
        SETP_LT_NP       P0, R0, R11, R3   # 0x1dcc
        ST_PRED_LOCAL    1, 32   # 0x1dd0
        MOV_P            R3, 0, R11, R0, R0   # 0x1dd4
        FFMA_F0          R5, R4, R8, R6   # 0x1dd8
        MOVI48           R4, 8388607   # 0x1ddc
        AND              R6, R8, R4, R0   # 0x1de2
        ADDI             R4, R3, -1   # 0x1de6
        SHL              R4, R7, R4, R0   # 0x1dea
        C_SHL            R7, R3   # 0x1dee
        ADDI             R7, R7, -1   # 0x1df0
        OR               R8, R6, R10, R0   # 0x1df4
        AND              R7, R8, R7, R0   # 0x1df8
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x1dfc
        ST_PRED_LOCAL    1, 200   # 0x1e00
        SETP_EQ_NP       P0, R0, R7, R4   # 0x1e04
        ST_PRED_LOCAL    1, 204   # 0x1e08
        SHR              R4, R8, R3, R0   # 0x1e0c
        ANDI             R3, R4, 1   # 0x1e10
        SETP_NE_NPI      P0, R0, R3, 0   # 0x1e14
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x1e18
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x1e1c
        PAND             P0, 2, 0   # 0x1e20
        POR              P0, 1, 0   # 0x1e22
        LD_PRED_LOCAL    2, 200   # 0x1e24
        PAND             P0, 1, 0   # 0x1e28
        ADDI             R2, R2, -127   # 0x1e2a
        SHLI             R3, R2, 23   # 0x1e2e
        C_OR             R3, R6   # 0x1e32
        LD_PRED_LOCAL    2, 196   # 0x1e34
        POR              P0, 1, 0   # 0x1e38
        C_ADD            R3, R14   # 0x1e3a
        ADDI_P           R4, 0, R4, 1   # 0x1e3c
        LD_PRED_LOCAL    1, 32   # 0x1e40
        MOV_P            R4, 0, R12, R0, R0   # 0x1e44
        MOVI48           R5, 4294967169   # 0x1e48
        SETP_LT_NP       P0, R0, R5, R2   # 0x1e4e
        MOVI             R5, 0   # 0x1e52
        MOV_P            R4, 0, R3, R0, R0   # 0x1e56
        MOVI             R3, 127   # 0x1e5a
        SETP_LT_NP       P0, R0, R3, R2   # 0x1e5e
        MOVI48           R3, 2139095040   # 0x1e62
        MOV_P            R4, 0, R3, R0, R0   # 0x1e68
        SETP_EQ_NP       P0, R0, R13, R3   # 0x1e6c
        MOV_P            R4, 0, R5, R0, R0   # 0x1e70
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x1e74
        MOV_P            R4, 1, R5, R0, R0   # 0x1e78
        LD_LOCAL         R5, 24   # 0x1e7c
        C_XOR            R0, R5   # 0x1e80
        MOVI48           R2, 2147483648   # 0x1e82
        C_AND            R0, R2   # 0x1e88
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x1e8a
        MOV_P            R4, 1, R3, R0, R0   # 0x1e8e
        SETP_EQ_NP       P1, R0, R1, R3   # 0x1e92
        MOV_P            R4, 1, R3, R0, R0   # 0x1e96
        OR               R0, R4, R0, R0   # 0x1e9a
        C_MOV            R2, R0   # 0x1e9e
        MOVI48           R4, 2147483647   # 0x1ea0
        MOV_P            R2, 0, R4, R0, R0   # 0x1ea6
        MOV_P            R0, 1, R2, R0, R0   # 0x1eaa
        OR               R2, R1, R13, R0   # 0x1eae
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x1eb2
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x1eb6
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x1eba
        MOVI48           R1, 2147483647   # 0x1ebe
        MOV_P            R0, 2, R1, R0, R0   # 0x1ec4
        MOV_P            R0, 1, R1, R0, R0   # 0x1ec8
        MOV_P            R0, 0, R1, R0, R0   # 0x1ecc
        MOVI             R1, 4   # 0x1ed0
        LD_LOCAL         R2, 40   # 0x1ed4
        SETP_LT_F_NP     P0, R0, R0, R2   # 0x1ed8
        LD_PRED_LOCAL    2, 192   # 0x1edc
        C_MOV            R2, R5   # 0x1ee0
        LD_LOCAL         R7, 48   # 0x1ee2
        BRA_PRED         0, L2142   # 0x1ee6
        BRA              L2148   # 0x1eea
L1eee:  MOVI48           R0, 1082130432   # 0x1eee
        LD_LOCAL         R1, 12   # 0x1ef4
        FSUB             R0, R0, R1, R0   # 0x1ef8
        LD_LOCAL         R13, 56   # 0x1efc
        SETP_LT_U_NP     P0, R0, R13, R10   # 0x1f00
        ST_PRED_LOCAL    1, 32   # 0x1f04
        C_MOV            R5, R13   # 0x1f08
        LD_LOCAL         R1, 104   # 0x1f0a
        MOV_P            R5, 0, R1, R0, R0   # 0x1f0e
        MOVI48           R1, 8388607   # 0x1f12
        AND              R1, R5, R1, R0   # 0x1f18
        MOVI48           R8, 8388607   # 0x1f1c
        OR               R2, R1, R14, R0   # 0x1f22
        RCP_F32          R1, R2, R0, R0   # 0x1f26
        FNEG_F0          R4, R2, R0, R0   # 0x1f2a
        FFMA_F0          R3, R4, R1, R14   # 0x1f2e
        FFMA_ACC_F0      R1, R1, R3   # 0x1f32
        FABS_F0          R3, R0, R0, R0   # 0x1f34
        MOVI48           R6, 1266679808   # 0x1f38
        C_FMUL           R3, R6   # 0x1f3e
        FFMA_F0          R6, R4, R1, R14   # 0x1f40
        FFMA_F0          R7, R1, R6, R1   # 0x1f44
        MOVI48           R1, 2147483647   # 0x1f48
        AND              R1, R0, R1, R0   # 0x1f4e
        SETP_LT_U_NP     P2, R0, R1, R10   # 0x1f52
        C_MOV            R9, R1   # 0x1f56
        MOV_P            R9, 2, R3, R0, R0   # 0x1f58
        AND              R3, R9, R8, R0   # 0x1f5c
        OR               R6, R3, R14, R0   # 0x1f60
        C_MOV            R3, R6   # 0x1f64
        C_FMUL           R3, R7   # 0x1f66
        FFMA_F0          R8, R4, R3, R6   # 0x1f68
        FFMA_ACC_F0      R3, R8, R7   # 0x1f6c
        ADDI             R7, R3, -1   # 0x1f6e
        FSUB             R8, R3, R7, R0   # 0x1f72
        MOVI48           R12, 1056964608   # 0x1f76
        C_FMUL           R8, R12   # 0x1f7c
        FFMA_F0          R10, R4, R3, R6   # 0x1f7e
        FFMA_F0          R2, R2, R8, R10   # 0x1f82
        ANDI             R8, R3, 1   # 0x1f86
        SETP_NE_NPI      P1, R0, R8, 0   # 0x1f8a
        C_MOV            R8, R3   # 0x1f8e
        MOV_P            R8, 1, R7, R0, R0   # 0x1f90
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x1f94
        C_MOV            R11, R3   # 0x1f98
        MOV_P            R11, 0, R8, R0, R0   # 0x1f9a
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x1f9e
        MOV_P            R11, 0, R7, R0, R0   # 0x1fa2
        SETP_LT_F_NPI    P0, R0, R10, 0   # 0x1fa6
        C_MOV            R8, R3   # 0x1faa
        MOV_P            R8, 0, R11, R0, R0   # 0x1fac
        ADDI             R2, R3, 1   # 0x1fb0
        FSUB             R3, R2, R3, R0   # 0x1fb4
        C_FMUL           R3, R12   # 0x1fb8
        C_MOV            R7, R8   # 0x1fba
        MOV_P            R7, 1, R2, R0, R0   # 0x1fbc
        FFMA_F0          R3, R4, R3, R10   # 0x1fc0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x1fc4
        C_MOV            R11, R8   # 0x1fc8
        MOV_P            R11, 0, R7, R0, R0   # 0x1fca
        MOVI             R12, 0   # 0x1fce
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x1fd2
        MOV_P            R11, 0, R2, R0, R0   # 0x1fd6
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x1fda
        MOVI48           R10, 8388608   # 0x1fde
        MOV_P            R8, 0, R11, R0, R0   # 0x1fe4
        SHRI             R2, R5, 23   # 0x1fe8
        MOVI             R3, 0   # 0x1fec
        MOVI             R11, 24   # 0x1ff0
        LD_PRED_LOCAL    1, 32   # 0x1ff4
        MOV_P            R3, 0, R11, R0, R0   # 0x1ff8
        SUB              R2, R3, R2, R0   # 0x1ffc
        SHRI             R3, R9, 23   # 0x2000
        MOVI             R5, 0   # 0x2004
        MOV_P            R5, 2, R11, R0, R0   # 0x2008
        C_SUB            R3, R5   # 0x200c
        ADD              R2, R3, R2, R0   # 0x200e
        SHRI             R3, R8, 23   # 0x2012
        ADD              R2, R3, R2, R0   # 0x2016
        MOVI             R7, 1   # 0x201a
        SUB              R3, R7, R2, R0   # 0x201e
        SETP_LT_NP       P0, R0, R11, R3   # 0x2022
        ST_PRED_LOCAL    1, 32   # 0x2026
        MOV_P            R3, 0, R11, R0, R0   # 0x202a
        FFMA_F0          R5, R4, R8, R6   # 0x202e
        MOVI48           R4, 8388607   # 0x2032
        AND              R6, R8, R4, R0   # 0x2038
        ADDI             R4, R3, -1   # 0x203c
        SHL              R4, R7, R4, R0   # 0x2040
        C_SHL            R7, R3   # 0x2044
        ADDI             R7, R7, -1   # 0x2046
        OR               R8, R6, R10, R0   # 0x204a
        AND              R7, R8, R7, R0   # 0x204e
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x2052
        ST_PRED_LOCAL    1, 200   # 0x2056
        SETP_EQ_NP       P0, R0, R7, R4   # 0x205a
        ST_PRED_LOCAL    1, 204   # 0x205e
        SHR              R4, R8, R3, R0   # 0x2062
        ANDI             R3, R4, 1   # 0x2066
        SETP_NE_NPI      P0, R0, R3, 0   # 0x206a
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x206e
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x2072
        PAND             P0, 2, 0   # 0x2076
        POR              P0, 1, 0   # 0x2078
        LD_PRED_LOCAL    2, 200   # 0x207a
        PAND             P0, 1, 0   # 0x207e
        ADDI             R2, R2, -127   # 0x2080
        SHLI             R3, R2, 23   # 0x2084
        C_OR             R3, R6   # 0x2088
        LD_PRED_LOCAL    2, 196   # 0x208a
        POR              P0, 1, 0   # 0x208e
        C_ADD            R3, R14   # 0x2090
        ADDI_P           R4, 0, R4, 1   # 0x2092
        LD_PRED_LOCAL    1, 32   # 0x2096
        MOV_P            R4, 0, R12, R0, R0   # 0x209a
        MOVI48           R5, 4294967169   # 0x209e
        SETP_LT_NP       P0, R0, R5, R2   # 0x20a4
        MOVI             R5, 0   # 0x20a8
        MOV_P            R4, 0, R3, R0, R0   # 0x20ac
        MOVI             R3, 127   # 0x20b0
        SETP_LT_NP       P0, R0, R3, R2   # 0x20b4
        MOVI48           R3, 2139095040   # 0x20b8
        MOV_P            R4, 0, R3, R0, R0   # 0x20be
        SETP_EQ_NP       P0, R0, R13, R3   # 0x20c2
        MOV_P            R4, 0, R5, R0, R0   # 0x20c6
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x20ca
        MOV_P            R4, 1, R5, R0, R0   # 0x20ce
        LD_LOCAL         R5, 24   # 0x20d2
        C_XOR            R0, R5   # 0x20d6
        MOVI48           R2, 2147483648   # 0x20d8
        C_AND            R0, R2   # 0x20de
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x20e0
        MOV_P            R4, 1, R3, R0, R0   # 0x20e4
        SETP_EQ_NP       P1, R0, R1, R3   # 0x20e8
        MOV_P            R4, 1, R3, R0, R0   # 0x20ec
        OR               R0, R4, R0, R0   # 0x20f0
        C_MOV            R2, R0   # 0x20f4
        MOVI48           R4, 2147483647   # 0x20f6
        MOV_P            R2, 0, R4, R0, R0   # 0x20fc
        MOV_P            R0, 1, R2, R0, R0   # 0x2100
        OR               R2, R1, R13, R0   # 0x2104
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x2108
        SETP_LT_U_NP     P1, R0, R3, R13   # 0x210c
        SETP_EQ_NPI      P2, R0, R2, 0   # 0x2110
        MOVI48           R1, 2147483647   # 0x2114
        MOV_P            R0, 2, R1, R0, R0   # 0x211a
        MOV_P            R0, 1, R1, R0, R0   # 0x211e
        MOV_P            R0, 0, R1, R0, R0   # 0x2122
        LD_LOCAL         R1, 40   # 0x2126
        SETP_LT_F_NP     P0, R0, R0, R1   # 0x212a
        LD_PRED_LOCAL    2, 192   # 0x212e
        PXOR             P0, 0, 1   # 0x2132
        MOVI             R1, 5   # 0x2134
        C_MOV            R2, R5   # 0x2138
        LD_LOCAL         R7, 48   # 0x213a
        BRA_PRED         0, L2148   # 0x213e
L2142:  ST_LOCAL         R0, 40   # 0x2142
        C_MOV            R7, R1   # 0x2146
L2148:  MOVI             R1, 2   # 0x2148
        SETP_LT_NP       P0, R0, R1, R7   # 0x214c
        LD_LOCAL         R14, 72   # 0x2150
        LD_LOCAL         R8, 76   # 0x2154
        LD_LOCAL         R9, 80   # 0x2158
        LD_LOCAL         R13, 84   # 0x215c
        LD_LOCAL         R3, 28   # 0x2160
        BRA_PRED         0, L2188   # 0x2164
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2168
        BRA_PRED         0, L21c0   # 0x216c
        SETP_EQ_NPI      P0, R0, R7, 1   # 0x2170
        BRA_PRED         0, L21f8   # 0x2174
        SETP_EQ_NPI      P0, R0, R7, 2   # 0x2178
        BRA_PRED         4, L2220   # 0x217c
        MOVI48           R8, 1065353216   # 0x2180
        C_BRA            L21e2   # 0x2186
L2188:  SETP_EQ_NPI      P0, R0, R7, 3   # 0x2188
        BRA_PRED         0, L21dc   # 0x218c
        SETP_EQ_NPI      P0, R0, R7, 4   # 0x2190
        BRA_PRED         0, L2fd0   # 0x2194
        SETP_EQ_NPI      P0, R0, R7, 5   # 0x2198
        BRA_PRED         4, L2220   # 0x219c
        MOVI48           R9, 3212836864   # 0x21a0
        MOVI             R13, 0   # 0x21a6
        MOVI             R0, 0   # 0x21aa
        ST_LOCAL         R0, 120   # 0x21ae
        ST_LOCAL         R0, 124   # 0x21b2
        MOVI             R14, 0   # 0x21b6
        MOVI             R8, 0   # 0x21ba
        C_BRA            L2220   # 0x21be
L21c0:  MOVI             R8, 0   # 0x21c0
        MOVI48           R14, 1065353216   # 0x21c4
        MOVI48           R0, 1048576000   # 0x21ca
        ST_LOCAL         R0, 120   # 0x21d0
        MOVI48           R13, 1061158912   # 0x21d4
        C_BRA            L2218   # 0x21da
L21dc:  MOVI48           R8, 3212836864   # 0x21dc
L21e2:  MOVI             R14, 0   # 0x21e2
        MOVI48           R13, 1061158912   # 0x21e6
        MOVI48           R0, 1061158912   # 0x21ec
        ST_LOCAL         R0, 120   # 0x21f2
        C_BRA            L2218   # 0x21f6
L21f8:  MOVI             R8, 0   # 0x21f8
        MOVI48           R14, 3212836864   # 0x21fc
        MOVI48           R0, 1061158912   # 0x2202
        ST_LOCAL         R0, 120   # 0x2208
        MOVI48           R13, 1048576000   # 0x220c
        MOVI48           R0, 1048576000   # 0x2212
L2218:  ST_LOCAL         R0, 124   # 0x2218
        MOVI             R9, 0   # 0x221c
L2220:  LD_LOCAL         R0, 12   # 0x2220
        LD_LOCAL         R4, 40   # 0x2224
        FFMA_F0          R6, R2, R4, R0   # 0x2228
        LD_LOCAL         R0, 16   # 0x222c
        FFMA_F0          R5, R3, R4, R0   # 0x2230
        LD_LOCAL         R0, 20   # 0x2234
        LD_LOCAL         R2, 36   # 0x2238
        FFMA_F0          R4, R2, R4, R0   # 0x223c
        MOVI48           R0, 4294967295   # 0x2240
        SETP_LT_NP       P0, R0, R0, R7   # 0x2246
        ST_LOCAL         R4, 48   # 0x224a
        ST_LOCAL         R5, 52   # 0x224e
        ST_LOCAL         R6, 56   # 0x2252
        BRA_PRED         4, L2272   # 0x2256
        MOVI             R0, 0   # 0x225a
        ST_LOCAL         R0, 40   # 0x225e
        MOVI             R4, 0   # 0x2262
        MOVI             R7, 0   # 0x2266
        MOVI             R6, 0   # 0x226a
        BRA              L253a   # 0x226e
L2272:  LD_GLOBAL        R0, R1, 28   # 0x2272
        LD_LOCAL         R1, 44   # 0x2276
        ST_LOCAL         R1, 44   # 0x227a
        MULI             R1, R1, 40   # 0x227e
        LD_GLOBAL_IDX    R2, R0, R1, 0, 8   # 0x2282
        FSUB             R6, R6, R2, R0   # 0x2286
        ST_LOCAL         R6, 80   # 0x228a
        LD_GLOBAL_IDX    R2, R0, R1, 0, 4   # 0x228e
        FSUB             R3, R5, R2, R0   # 0x2292
        ST_LOCAL         R3, 76   # 0x2296
        LD_GLOBAL_IDX    R2, R0, R1, 0, 0   # 0x229a
        FSUB             R2, R4, R2, R0   # 0x229e
        ST_LOCAL         R2, 72   # 0x22a2
        C_FMUL           R2, R2   # 0x22a6
        FFMA_ACC_F0      R2, R3, R3   # 0x22a8
        FFMA_F0          R5, R6, R6, R2   # 0x22aa
        C_MOV            R2, R5   # 0x22ae
        MOVI48           R9, 1266679808   # 0x22b0
        C_FMUL           R2, R9   # 0x22b6
        SETP_LT_U_NP     P0, R0, R5, R10   # 0x22b8
        C_MOV            R3, R5   # 0x22bc
        MOV_P            R3, 0, R2, R0, R0   # 0x22be
        MOVI             R2, 0   # 0x22c2
        MOV_P            R2, 0, R11, R0, R0   # 0x22c6
        SHRI             R4, R3, 23   # 0x22ca
        SUB              R2, R4, R2, R0   # 0x22ce
        MOVI48           R11, 8388607   # 0x22d2
        C_AND            R3, R11   # 0x22d8
        ADDI             R2, R2, -127   # 0x22da
        ANDI             R4, R2, 1   # 0x22de
        SHLI             R4, R4, 23   # 0x22e2
        OR               R3, R4, R3, R0   # 0x22e6
        MOVI48           R14, 1065353216   # 0x22ea
        C_ADD            R3, R14   # 0x22f0
        RSQRT_F32        R4, R3, R0, R0   # 0x22f2
        C_MOV            R6, R3   # 0x22f6
        C_FMUL           R6, R4   # 0x22f8
        MOVI48           R12, 1056964608   # 0x22fa
        C_FMUL           R4, R12   # 0x2300
        FNEG_F0          R7, R6, R0, R0   # 0x2302
        FFMA_F0          R7, R7, R4, R12   # 0x2306
        FFMA_ACC_F0      R6, R6, R7   # 0x230a
        FNEG_F0          R8, R6, R0, R0   # 0x230c
        FFMA_ACC_F0      R3, R8, R6   # 0x2310
        FFMA_ACC_F0      R4, R4, R7   # 0x2312
        FFMA_F0          R3, R3, R4, R6   # 0x2314
        ANDI             R2, R2, 1022   # 0x2318
        SHLI             R2, R2, 22   # 0x231c
        ADD              R4, R3, R2, R0   # 0x2320
        MOVI48           R7, 2139095040   # 0x2324
        SETP_EQ_NP       P0, R0, R5, R7   # 0x232a
        MOV_P            R4, 0, R5, R0, R0   # 0x232e
        MOVI48           R6, 2147483647   # 0x2332
        AND              R2, R5, R6, R0   # 0x2338
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x233c
        MOV_P            R4, 0, R5, R0, R0   # 0x2340
        SETP_LT_NPI      P0, R0, R5, 0   # 0x2344
        C_MOV            R3, R4   # 0x2348
        MOV_P            R3, 0, R6, R0, R0   # 0x234a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x234e
        MOV_P            R4, 0, R3, R0, R0   # 0x2352
        SETP_LT_U_NP     P0, R0, R7, R2   # 0x2356
        MOV_P            R4, 0, R6, R0, R0   # 0x235a
        AND              R5, R4, R6, R0   # 0x235e
        C_MOV            R2, R5   # 0x2362
        C_FMUL           R2, R9   # 0x2364
        SETP_LT_U_NP     P1, R0, R5, R10   # 0x2366
        C_MOV            R7, R5   # 0x236a
        MOV_P            R7, 1, R2, R0, R0   # 0x236c
        AND              R2, R7, R11, R0   # 0x2370
        C_OR             R2, R14   # 0x2374
        RCP_F32          R3, R2, R0, R0   # 0x2376
        FNEG_F0          R6, R2, R0, R0   # 0x237a
        FFMA_F0          R8, R6, R3, R14   # 0x237e
        FFMA_ACC_F0      R3, R3, R8   # 0x2382
        FFMA_F0          R8, R6, R3, R14   # 0x2384
        FFMA_ACC_F0      R3, R3, R8   # 0x2388
        FFMA_F0          R8, R6, R3, R14   # 0x238a
        FFMA_ACC_F0      R3, R8, R3   # 0x238e
        ADDI             R8, R3, -1   # 0x2390
        FSUB             R9, R3, R8, R0   # 0x2394
        C_FMUL           R9, R12   # 0x2398
        FFMA_F0          R10, R6, R3, R14   # 0x239a
        FFMA_F0          R2, R2, R9, R10   # 0x239e
        ANDI             R9, R3, 1   # 0x23a2
        SETP_NE_NPI      P0, R0, R9, 0   # 0x23a6
        C_MOV            R9, R3   # 0x23aa
        MOV_P            R9, 0, R8, R0, R0   # 0x23ac
        MOVI             R13, 24   # 0x23b0
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x23b4
        C_MOV            R11, R3   # 0x23b8
        MOV_P            R11, 2, R9, R0, R0   # 0x23ba
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x23be
        MOV_P            R11, 2, R8, R0, R0   # 0x23c2
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x23c6
        C_MOV            R2, R3   # 0x23ca
        MOV_P            R2, 2, R11, R0, R0   # 0x23cc
        ADDI             R8, R3, 1   # 0x23d0
        FSUB             R3, R8, R3, R0   # 0x23d4
        C_FMUL           R3, R12   # 0x23d8
        C_MOV            R9, R2   # 0x23da
        MOV_P            R9, 0, R8, R0, R0   # 0x23dc
        FFMA_F0          R3, R6, R3, R10   # 0x23e0
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x23e4
        C_MOV            R11, R2   # 0x23e8
        MOV_P            R11, 0, R9, R0, R0   # 0x23ea
        MOVI             R12, 0   # 0x23ee
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x23f2
        MOV_P            R11, 0, R8, R0, R0   # 0x23f6
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x23fa
        MOV_P            R2, 0, R11, R0, R0   # 0x23fe
        SHRI             R3, R7, 23   # 0x2402
        MOVI             R7, 0   # 0x2406
        MOV_P            R7, 1, R13, R0, R0   # 0x240a
        SUB              R3, R7, R3, R0   # 0x240e
        SHRI             R7, R2, 23   # 0x2412
        C_ADD            R7, R3   # 0x2416
        MOVI48           R3, 4294967170   # 0x2418
        C_SUB            R3, R7   # 0x241e
        SETP_LT_NP       P0, R0, R13, R3   # 0x2420
        ST_PRED_LOCAL    1, 32   # 0x2424
        MOV_P            R3, 0, R13, R0, R0   # 0x2428
        FFMA_F0          R8, R6, R2, R14   # 0x242c
        MOVI48           R6, 8388607   # 0x2430
        C_AND            R2, R6   # 0x2436
        ADDI             R6, R3, -1   # 0x2438
        MOVI             R10, 1   # 0x243c
        SHL              R9, R10, R6, R0   # 0x2440
        C_SHL            R10, R3   # 0x2444
        MOVI48           R6, 8388608   # 0x2446
        OR               R11, R2, R6, R0   # 0x244c
        SHR              R6, R11, R3, R0   # 0x2450
        ADDI             R3, R10, -1   # 0x2454
        AND              R3, R11, R3, R0   # 0x2458
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x245c
        ST_PRED_LOCAL    1, 200   # 0x2460
        SETP_EQ_NP       P0, R0, R3, R9   # 0x2464
        ST_PRED_LOCAL    1, 204   # 0x2468
        LD_LOCAL         R9, 80   # 0x246c
        SHLI             R3, R7, 23   # 0x2470
        OR               R2, R3, R2, R0   # 0x2474
        ANDI             R3, R6, 1   # 0x2478
        SETP_NE_NPI      P0, R0, R3, 0   # 0x247c
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x2480
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x2484
        LD_LOCAL         R8, 76   # 0x2488
        PAND             P0, 2, 0   # 0x248c
        POR              P0, 1, 0   # 0x248e
        LD_PRED_LOCAL    2, 192   # 0x2490
        LD_PRED_LOCAL    4, 196   # 0x2494
        PAND             P0, 2, 0   # 0x2498
        C_ADD            R2, R14   # 0x249a
        LD_LOCAL         R14, 72   # 0x249c
        LD_PRED_LOCAL    4, 192   # 0x24a0
        POR              P0, 2, 0   # 0x24a4
        ADDI_P           R6, 0, R6, 1   # 0x24a6
        LD_PRED_LOCAL    1, 32   # 0x24aa
        MOV_P            R6, 0, R12, R0, R0   # 0x24ae
        MOVI48           R3, 4294967169   # 0x24b2
        SETP_LT_NP       P0, R0, R3, R7   # 0x24b8
        MOV_P            R6, 0, R2, R0, R0   # 0x24bc
        MOVI             R2, 127   # 0x24c0
        SETP_LT_NP       P0, R0, R2, R7   # 0x24c4
        MOVI48           R3, 2139095040   # 0x24c8
        MOV_P            R6, 0, R3, R0, R0   # 0x24ce
        SETP_EQ_NP       P0, R0, R5, R3   # 0x24d2
        MOV_P            R6, 0, R12, R0, R0   # 0x24d6
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x24da
        MOV_P            R6, 0, R3, R0, R0   # 0x24de
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x24e2
        MOVI48           R2, 2147483648   # 0x24e6
        AND              R2, R4, R2, R0   # 0x24ec
        OR               R2, R6, R2, R0   # 0x24f0
        MOVI48           R3, 2147483647   # 0x24f4
        MOV_P            R2, 0, R3, R0, R0   # 0x24fa
        LD_LOCAL         R3, 44   # 0x24fe
        C_SHLI           R3, 2   # 0x2502
        ADDI             R3, R3, 2560   # 0x2504
        LD_GLOBAL_IDX    R6, R0, R1, 0, 36   # 0x2508
        LD_GLOBAL_IDX    R7, R0, R1, 0, 32   # 0x250c
        LD_GLOBAL_IDX    R4, R0, R1, 0, 28   # 0x2510
        LD_GLOBAL_IDX    R5, R0, R1, 0, 24   # 0x2514
        ST_LOCAL         R5, 124   # 0x2518
        LD_GLOBAL_IDX    R5, R0, R1, 0, 20   # 0x251c
        ST_LOCAL         R5, 120   # 0x2520
        LD_GLOBAL_IDX    R13, R0, R1, 0, 16   # 0x2524
        LD_GLOBAL_IDX    R0, R0, R3, 0, 0   # 0x2528
        ST_LOCAL         R0, 40   # 0x252c
        LD_LOCAL         R3, 28   # 0x2530
        C_FMUL           R9, R2   # 0x2534
        C_FMUL           R8, R2   # 0x2536
        C_FMUL           R14, R2   # 0x2538
L253a:  LD_LOCAL         R1, 132   # 0x253a
        C_FMUL           R1, R7   # 0x253e
        LD_LOCAL         R2, 136   # 0x2540
        C_FMUL           R2, R4   # 0x2544
        LD_LOCAL         R7, 128   # 0x2546
        C_FMUL           R7, R6   # 0x254a
        SETP_LT_F_NP     P0, R0, R12, R4   # 0x254c
        MOVI             R11, 2   # 0x2550
        ST_LOCAL         R8, 76   # 0x2554
        ST_LOCAL         R9, 80   # 0x2558
        ST_LOCAL         R14, 72   # 0x255c
        BRA_PRED         4, L2574   # 0x2560
        MOVI48           R14, 1266679808   # 0x2564
        MOVI48           R5, 1065353216   # 0x256a
        BRA              L3aa6   # 0x2570
L2574:  ST_LOCAL         R1, 68   # 0x2574
        LD_LOCAL         R0, 36   # 0x2578
        C_FMUL           R0, R14   # 0x257c
        FFMA_ACC_F0      R0, R8, R3   # 0x257e
        LD_LOCAL         R12, 24   # 0x2580
        FFMA_F0          R1, R9, R12, R0   # 0x2584
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x2588
        FNEG_F0          R5, R9, R0, R0   # 0x258c
        MOV_P            R5, 0, R9, R0, R0   # 0x2590
        FNEG_F0          R4, R8, R0, R0   # 0x2594
        MOV_P            R4, 0, R8, R0, R0   # 0x2598
        FNEG_F0          R6, R14, R0, R0   # 0x259c
        MOV_P            R6, 0, R14, R0, R0   # 0x25a0
        LD_LOCAL         R0, 88   # 0x25a4
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x25a8
        ST_LOCAL         R2, 104   # 0x25ac
        BRA_PRED         0, L282e   # 0x25b0
        ST_LOCAL         R5, 64   # 0x25b4
        ST_LOCAL         R4, 44   # 0x25b8
        ST_LOCAL         R7, 108   # 0x25bc
        LD_LOCAL         R7, 120   # 0x25c0
        LD_LOCAL         R5, 124   # 0x25c4
        SETP_LT_F_NP     P0, R0, R5, R7   # 0x25c8
        C_MOV            R0, R5   # 0x25cc
        MOV_P            R0, 0, R7, R0, R0   # 0x25ce
        SETP_LT_F_NP     P0, R0, R5, R13   # 0x25d2
        C_MOV            R2, R0   # 0x25d6
        MOV_P            R2, 0, R13, R0, R0   # 0x25d8
        SETP_LT_F_NP     P0, R0, R7, R13   # 0x25dc
        MOV_P            R0, 0, R2, R0, R0   # 0x25e0
        LD_LOCAL         R3, 140   # 0x25e4
        C_MOV            R2, R3   # 0x25e8
        C_SHLI           R2, 13   # 0x25ea
        C_XOR            R2, R3   # 0x25ec
        SHRI             R3, R2, 17   # 0x25ee
        XOR              R2, R3, R2, R0   # 0x25f2
        C_MOV            R3, R2   # 0x25f6
        C_SHLI           R3, 5   # 0x25f8
        XOR              R2, R3, R2, R0   # 0x25fa
        ST_LOCAL         R2, 140   # 0x25fe
        C_SHRI           R2, 8   # 0x2602
        CVT_F32_U32      R4, R2, R0, R0   # 0x2604
        MOVI48           R2, 864026624   # 0x2608
        C_FMUL           R4, R2   # 0x260e
        SETP_LE_F_NP     P0, R0, R0, R4   # 0x2610
        BRA_PRED         0, L2816   # 0x2614
        FABS_F0          R2, R0, R0, R0   # 0x2618
        MOVI48           R3, 1266679808   # 0x261c
        C_FMUL           R2, R3   # 0x2622
        MOVI48           R3, 2147483647   # 0x2624
        AND              R9, R0, R3, R0   # 0x262a
        MOVI48           R3, 8388608   # 0x262e
        SETP_LT_U_NP     P1, R0, R9, R3   # 0x2634
        C_MOV            R11, R9   # 0x2638
        MOV_P            R11, 1, R2, R0, R0   # 0x263a
        MOVI48           R2, 8388607   # 0x263e
        AND              R2, R11, R2, R0   # 0x2644
        MOVI48           R10, 1065353216   # 0x2648
        C_OR             R2, R10   # 0x264e
        RCP_F32          R3, R2, R0, R0   # 0x2650
        ST_LOCAL         R6, 112   # 0x2654
        FNEG_F0          R6, R2, R0, R0   # 0x2658
        FFMA_F0          R8, R6, R3, R10   # 0x265c
        FFMA_ACC_F0      R3, R3, R8   # 0x2660
        FFMA_F0          R8, R6, R3, R10   # 0x2662
        FFMA_ACC_F0      R3, R3, R8   # 0x2666
        FFMA_F0          R8, R6, R3, R10   # 0x2668
        MOVI48           R12, 1065353216   # 0x266c
        FFMA_ACC_F0      R3, R8, R3   # 0x2672
        ADDI             R8, R3, -1   # 0x2674
        FSUB             R10, R3, R8, R0   # 0x2678
        MOVI48           R14, 1056964608   # 0x267c
        C_FMUL           R10, R14   # 0x2682
        FFMA_ACC_F0      R12, R6, R3   # 0x2684
        FFMA_F0          R2, R2, R10, R12   # 0x2686
        ANDI             R10, R3, 1   # 0x268a
        SETP_NE_NPI      P0, R0, R10, 0   # 0x268e
        C_MOV            R10, R3   # 0x2692
        MOV_P            R10, 0, R8, R0, R0   # 0x2694
        ST_LOCAL         R13, 84   # 0x2698
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x269c
        C_MOV            R13, R3   # 0x26a0
        MOV_P            R13, 2, R10, R0, R0   # 0x26a2
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x26a6
        MOV_P            R13, 2, R8, R0, R0   # 0x26aa
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x26ae
        C_MOV            R2, R3   # 0x26b2
        MOV_P            R2, 2, R13, R0, R0   # 0x26b4
        ADDI             R8, R3, 1   # 0x26b8
        FSUB             R3, R8, R3, R0   # 0x26bc
        C_FMUL           R3, R14   # 0x26c0
        C_MOV            R10, R2   # 0x26c2
        MOV_P            R10, 0, R8, R0, R0   # 0x26c4
        FFMA_F0          R3, R6, R3, R12   # 0x26c8
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x26cc
        C_MOV            R13, R2   # 0x26d0
        MOV_P            R13, 0, R10, R0, R0   # 0x26d2
        MOVI             R10, 0   # 0x26d6
        SETP_LT_F_NP     P0, R0, R10, R3   # 0x26da
        MOV_P            R13, 0, R8, R0, R0   # 0x26de
        SETP_LT_F_NP     P0, R0, R10, R12   # 0x26e2
        MOV_P            R2, 0, R13, R0, R0   # 0x26e6
        SHRI             R3, R11, 23   # 0x26ea
        MOVI             R11, 0   # 0x26ee
        MOVI             R8, 0   # 0x26f2
        MOVI             R12, 24   # 0x26f6
        MOV_P            R8, 1, R12, R0, R0   # 0x26fa
        SUB              R3, R8, R3, R0   # 0x26fe
        SHRI             R8, R2, 23   # 0x2702
        C_ADD            R8, R3   # 0x2706
        MOVI48           R3, 4294967170   # 0x2708
        C_SUB            R3, R8   # 0x270e
        SETP_LT_NP       P0, R0, R12, R3   # 0x2710
        ST_PRED_LOCAL    1, 32   # 0x2714
        MOV_P            R3, 0, R12, R0, R0   # 0x2718
        MOVI48           R10, 1065353216   # 0x271c
        FFMA_ACC_F0      R10, R6, R2   # 0x2722
        MOVI48           R6, 8388607   # 0x2724
        C_AND            R2, R6   # 0x272a
        ADDI             R6, R3, -1   # 0x272c
        MOVI             R13, 1   # 0x2730
        SHL              R12, R13, R6, R0   # 0x2734
        C_SHL            R13, R3   # 0x2738
        MOVI48           R6, 8388608   # 0x273a
        OR               R14, R2, R6, R0   # 0x2740
        SHR              R6, R14, R3, R0   # 0x2744
        ADDI             R3, R13, -1   # 0x2748
        AND              R3, R14, R3, R0   # 0x274c
        LD_LOCAL         R14, 72   # 0x2750
        SETP_LT_U_NP     P0, R0, R12, R3   # 0x2754
        ST_PRED_LOCAL    1, 200   # 0x2758
        LD_LOCAL         R13, 84   # 0x275c
        SETP_EQ_NP       P0, R0, R3, R12   # 0x2760
        ST_PRED_LOCAL    1, 204   # 0x2764
        LD_LOCAL         R12, 24   # 0x2768
        SHLI             R3, R8, 23   # 0x276c
        OR               R2, R3, R2, R0   # 0x2770
        ANDI             R3, R6, 1   # 0x2774
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2778
        MOVI             R3, 0   # 0x277c
        SETP_LT_F_NP     P1, R0, R3, R10   # 0x2780
        SETP_EQ_F_NPI    P2, R0, R10, 0   # 0x2784
        PAND             P0, 2, 0   # 0x2788
        POR              P0, 1, 0   # 0x278a
        LD_PRED_LOCAL    2, 192   # 0x278c
        LD_PRED_LOCAL    4, 196   # 0x2790
        PAND             P0, 2, 0   # 0x2794
        MOVI48           R3, 1065353216   # 0x2796
        C_ADD            R2, R3   # 0x279c
        LD_PRED_LOCAL    4, 192   # 0x279e
        POR              P0, 2, 0   # 0x27a2
        ADDI_P           R6, 0, R6, 1   # 0x27a4
        LD_PRED_LOCAL    1, 32   # 0x27a8
        MOV_P            R6, 0, R11, R0, R0   # 0x27ac
        MOVI48           R3, 4294967169   # 0x27b0
        SETP_LT_NP       P0, R0, R3, R8   # 0x27b6
        MOV_P            R6, 0, R2, R0, R0   # 0x27ba
        MOVI             R2, 127   # 0x27be
        SETP_LT_NP       P0, R0, R2, R8   # 0x27c2
        LD_LOCAL         R8, 76   # 0x27c6
        MOVI48           R3, 2139095040   # 0x27ca
        MOV_P            R6, 0, R3, R0, R0   # 0x27d0
        SETP_EQ_NP       P0, R0, R9, R3   # 0x27d4
        MOV_P            R6, 0, R11, R0, R0   # 0x27d8
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x27dc
        MOV_P            R6, 0, R3, R0, R0   # 0x27e0
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x27e4
        LD_LOCAL         R9, 80   # 0x27e8
        MOVI48           R2, 2147483648   # 0x27ec
        AND              R2, R0, R2, R0   # 0x27f2
        OR               R2, R6, R2, R0   # 0x27f6
        LD_LOCAL         R6, 112   # 0x27fa
        MOVI48           R3, 2147483647   # 0x27fe
        MOV_P            R2, 0, R3, R0, R0   # 0x2804
        C_FMUL           R13, R2   # 0x2808
        C_FMUL           R7, R2   # 0x280a
        ST_LOCAL         R7, 120   # 0x280c
        C_FMUL           R5, R2   # 0x2810
        ST_LOCAL         R5, 124   # 0x2812
L2816:  SETP_LE_F_NP     P0, R0, R0, R4   # 0x2816
        LD_LOCAL         R3, 28   # 0x281a
        LD_LOCAL         R7, 108   # 0x281e
        LD_LOCAL         R4, 44   # 0x2822
        LD_LOCAL         R5, 64   # 0x2826
        BRA_PRED         0, L303a   # 0x282a
L282e:  LD_LOCAL         R0, 128   # 0x282e
        LD_LOCAL         R2, 124   # 0x2832
        C_FMUL           R0, R2   # 0x2836
        ST_LOCAL         R0, 128   # 0x2838
        LD_LOCAL         R0, 132   # 0x283c
        LD_LOCAL         R2, 120   # 0x2840
        C_FMUL           R0, R2   # 0x2844
        ST_LOCAL         R0, 132   # 0x2846
        LD_LOCAL         R0, 136   # 0x284a
        C_FMUL           R0, R13   # 0x284e
        ST_LOCAL         R0, 136   # 0x2850
        LD_LOCAL         R2, 40   # 0x2854
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x2858
        BRA_PRED         0, L2ff6   # 0x285c
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2860
        ST_LOCAL         R13, 84   # 0x2864
        BRA_PRED         0, L3052   # 0x2868
        ST_LOCAL         R5, 64   # 0x286c
        ST_LOCAL         R4, 44   # 0x2870
        C_MOV            R12, R6   # 0x2874
        ST_LOCAL         R7, 108   # 0x2876
        MOVI48           R4, 1065353216   # 0x287a
        MOVI48           R5, 864026624   # 0x2880
        MOVI48           R6, 3212836864   # 0x2886
        LD_LOCAL         R7, 140   # 0x288c
L2890:  C_MOV            R0, R7   # 0x2890
        C_SHLI           R0, 13   # 0x2892
        C_XOR            R0, R7   # 0x2894
        SHRI             R1, R0, 17   # 0x2896
        XOR              R0, R1, R0, R0   # 0x289a
        C_MOV            R1, R0   # 0x289e
        C_SHLI           R1, 5   # 0x28a0
        XOR              R0, R1, R0, R0   # 0x28a2
        C_MOV            R1, R0   # 0x28a6
        C_SHLI           R1, 13   # 0x28a8
        C_XOR            R1, R0   # 0x28aa
        SHRI             R2, R1, 17   # 0x28ac
        XOR              R1, R2, R1, R0   # 0x28b0
        C_MOV            R2, R1   # 0x28b4
        C_SHLI           R2, 5   # 0x28b6
        XOR              R7, R2, R1, R0   # 0x28b8
        C_SHRI           R0, 8   # 0x28bc
        C_MOV            R1, R7   # 0x28be
        C_SHRI           R1, 8   # 0x28c0
        CVT_F32_U32      R1, R1, R0, R0   # 0x28c2
        CVT_F32_U32      R2, R0, R0, R0   # 0x28c6
        C_FMUL           R1, R5   # 0x28ca
        C_FMUL           R2, R5   # 0x28cc
        C_FADD           R1, R1   # 0x28ce
        C_FADD           R2, R2   # 0x28d0
        C_FADD           R1, R6   # 0x28d2
        C_FADD           R2, R6   # 0x28d4
        C_MOV            R0, R1   # 0x28d6
        C_FMUL           R0, R0   # 0x28d8
        FFMA_ACC_F0      R0, R2, R2   # 0x28da
        SETP_LE_F_NP     P0, R0, R4, R0   # 0x28dc
        BRA_PRED         0, L2890   # 0x28e0
        ST_LOCAL         R7, 140   # 0x28e4
        FSUB             R8, R4, R0, R0   # 0x28e8
        C_MOV            R0, R8   # 0x28ec
        MOVI48           R3, 1266679808   # 0x28ee
        C_FMUL           R0, R3   # 0x28f4
        MOVI48           R3, 8388608   # 0x28f6
        SETP_LT_U_NP     P0, R0, R8, R3   # 0x28fc
        C_MOV            R3, R8   # 0x2900
        MOV_P            R3, 0, R0, R0, R0   # 0x2902
        MOVI             R11, 0   # 0x2906
        MOVI             R0, 0   # 0x290a
        MOVI             R13, 24   # 0x290e
        MOV_P            R0, 0, R13, R0, R0   # 0x2912
        SHRI             R4, R3, 23   # 0x2916
        SUB              R0, R4, R0, R0   # 0x291a
        MOVI48           R7, 8388607   # 0x291e
        C_AND            R3, R7   # 0x2924
        ADDI             R5, R0, -127   # 0x2926
        ANDI             R0, R5, 1   # 0x292a
        SHLI             R0, R0, 23   # 0x292e
        C_OR             R0, R3   # 0x2932
        MOVI48           R3, 1065353216   # 0x2934
        C_ADD            R0, R3   # 0x293a
        RSQRT_F32        R3, R0, R0, R0   # 0x293c
        C_MOV            R4, R0   # 0x2940
        C_FMUL           R4, R3   # 0x2942
        MOVI48           R9, 1056964608   # 0x2944
        C_FMUL           R3, R9   # 0x294a
        FNEG_F0          R6, R4, R0, R0   # 0x294c
        FFMA_F0          R6, R6, R3, R9   # 0x2950
        FFMA_ACC_F0      R4, R4, R6   # 0x2954
        FNEG_F0          R9, R4, R0, R0   # 0x2956
        FFMA_ACC_F0      R0, R9, R4   # 0x295a
        FFMA_ACC_F0      R3, R3, R6   # 0x295c
        FFMA_F0          R0, R0, R3, R4   # 0x295e
        ST_LOCAL         R0, 20   # 0x2962
        FABS_F0          R0, R14, R0, R0   # 0x2966
        MOVI48           R3, 1036831949   # 0x296a
        SETP_LT_F_NP     P0, R0, R3, R0   # 0x2970
        MOVI48           R3, 1065353216   # 0x2974
        MOVI             R14, 0   # 0x297a
        MOV_P            R3, 0, R14, R0, R0   # 0x297e
        MOVI             R4, 0   # 0x2982
        MOVI48           R0, 1065353216   # 0x2986
        MOV_P            R4, 0, R0, R0, R0   # 0x298c
        C_MOV            R0, R4   # 0x2990
        ST_LOCAL         R12, 112   # 0x2992
        C_FMUL           R0, R12   # 0x2996
        C_MOV            R9, R3   # 0x2998
        LD_LOCAL         R6, 44   # 0x299a
        C_FMUL           R9, R6   # 0x299e
        FSUB             R10, R9, R0, R0   # 0x29a0
        ST_LOCAL         R10, 16   # 0x29a4
        LD_LOCAL         R0, 64   # 0x29a8
        C_FMUL           R3, R0   # 0x29ac
        C_MOV            R9, R12   # 0x29ae
        C_FMUL           R9, R14   # 0x29b0
        FSUB             R3, R9, R3, R0   # 0x29b2
        ST_LOCAL         R3, 12   # 0x29b6
        C_FMUL           R4, R0   # 0x29ba
        C_MOV            R9, R6   # 0x29bc
        C_FMUL           R9, R14   # 0x29be
        FSUB             R4, R4, R9, R0   # 0x29c0
        C_MOV            R9, R4   # 0x29c4
        C_FMUL           R9, R9   # 0x29c6
        FFMA_ACC_F0      R9, R3, R3   # 0x29c8
        FFMA_ACC_F0      R9, R10, R10   # 0x29ca
        C_MOV            R10, R9   # 0x29cc
        MOVI48           R0, 1266679808   # 0x29ce
        C_FMUL           R10, R0   # 0x29d4
        MOVI48           R0, 8388608   # 0x29d6
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x29dc
        C_MOV            R12, R9   # 0x29e0
        MOV_P            R12, 0, R10, R0, R0   # 0x29e2
        MOVI             R10, 0   # 0x29e6
        MOV_P            R10, 0, R13, R0, R0   # 0x29ea
        SHRI             R13, R12, 23   # 0x29ee
        SUB              R10, R13, R10, R0   # 0x29f2
        C_AND            R12, R7   # 0x29f6
        ADDI             R10, R10, -127   # 0x29f8
        ANDI             R13, R10, 1   # 0x29fc
        SHLI             R13, R13, 23   # 0x2a00
        OR               R12, R13, R12, R0   # 0x2a04
        MOVI48           R0, 1065353216   # 0x2a08
        C_ADD            R12, R0   # 0x2a0e
        RSQRT_F32        R13, R12, R0, R0   # 0x2a10
        C_MOV            R14, R12   # 0x2a14
        C_FMUL           R14, R13   # 0x2a16
        MOVI48           R0, 1056964608   # 0x2a18
        C_FMUL           R13, R0   # 0x2a1e
        FNEG_F0          R6, R14, R0, R0   # 0x2a20
        FFMA_F0          R6, R6, R13, R0   # 0x2a24
        FFMA_ACC_F0      R14, R14, R6   # 0x2a28
        FNEG_F0          R7, R14, R0, R0   # 0x2a2a
        FFMA_F0          R7, R7, R14, R12   # 0x2a2e
        FFMA_F0          R6, R13, R6, R13   # 0x2a32
        FFMA_F0          R7, R7, R6, R14   # 0x2a36
        ANDI             R5, R5, 1022   # 0x2a3a
        SHLI             R5, R5, 22   # 0x2a3e
        LD_LOCAL         R0, 20   # 0x2a42
        ADD              R5, R0, R5, R0   # 0x2a46
        MOVI48           R3, 2139095040   # 0x2a4a
        SETP_EQ_NP       P0, R0, R8, R3   # 0x2a50
        MOV_P            R5, 0, R8, R0, R0   # 0x2a54
        MOVI48           R0, 2147483647   # 0x2a58
        AND              R6, R8, R0, R0   # 0x2a5e
        ST_LOCAL         R6, 24   # 0x2a62
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x2a66
        MOV_P            R5, 0, R8, R0, R0   # 0x2a6a
        SETP_LT_NPI      P0, R0, R8, 0   # 0x2a6e
        C_MOV            R8, R5   # 0x2a72
        MOV_P            R8, 0, R0, R0, R0   # 0x2a74
        SETP_NE_NPI      P0, R0, R6, 0   # 0x2a78
        MOV_P            R5, 0, R8, R0, R0   # 0x2a7c
        ANDI             R8, R10, 1022   # 0x2a80
        SHLI             R8, R8, 22   # 0x2a84
        ADD              R8, R7, R8, R0   # 0x2a88
        SETP_EQ_NP       P0, R0, R9, R3   # 0x2a8c
        MOV_P            R8, 0, R9, R0, R0   # 0x2a90
        AND              R7, R9, R0, R0   # 0x2a94
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x2a98
        MOV_P            R8, 0, R9, R0, R0   # 0x2a9c
        SETP_LT_NPI      P0, R0, R9, 0   # 0x2aa0
        C_MOV            R9, R8   # 0x2aa4
        MOV_P            R9, 0, R0, R0, R0   # 0x2aa6
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2aaa
        MOV_P            R8, 0, R9, R0, R0   # 0x2aae
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x2ab2
        MOV_P            R8, 0, R0, R0, R0   # 0x2ab6
        AND              R9, R8, R0, R0   # 0x2aba
        C_MOV            R7, R9   # 0x2abe
        MOVI48           R0, 1266679808   # 0x2ac0
        C_FMUL           R7, R0   # 0x2ac6
        MOVI48           R0, 8388608   # 0x2ac8
        SETP_LT_U_NP     P1, R0, R9, R0   # 0x2ace
        C_MOV            R12, R9   # 0x2ad2
        MOV_P            R12, 1, R7, R0, R0   # 0x2ad4
        MOVI48           R0, 8388607   # 0x2ad8
        AND              R7, R12, R0, R0   # 0x2ade
        MOVI48           R0, 1065353216   # 0x2ae2
        C_OR             R7, R0   # 0x2ae8
        RCP_F32          R13, R7, R0, R0   # 0x2aea
        FNEG_F0          R10, R7, R0, R0   # 0x2aee
        FFMA_F0          R14, R10, R13, R0   # 0x2af2
        FFMA_ACC_F0      R13, R13, R14   # 0x2af6
        FFMA_F0          R14, R10, R13, R0   # 0x2af8
        FFMA_ACC_F0      R13, R13, R14   # 0x2afc
        FFMA_F0          R14, R10, R13, R0   # 0x2afe
        FFMA_F0          R14, R14, R13, R13   # 0x2b02
        ADDI             R13, R14, -1   # 0x2b06
        FSUB             R0, R14, R13, R0   # 0x2b0a
        MOVI48           R3, 1056964608   # 0x2b0e
        C_FMUL           R0, R3   # 0x2b14
        MOVI48           R3, 1065353216   # 0x2b16
        FFMA_ACC_F0      R3, R10, R14   # 0x2b1c
        FFMA_F0          R0, R7, R0, R3   # 0x2b1e
        ANDI             R7, R14, 1   # 0x2b22
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2b26
        C_MOV            R7, R14   # 0x2b2a
        MOV_P            R7, 0, R13, R0, R0   # 0x2b2c
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x2b30
        C_MOV            R6, R14   # 0x2b34
        MOV_P            R6, 2, R7, R0, R0   # 0x2b36
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x2b3a
        MOV_P            R6, 2, R13, R0, R0   # 0x2b3e
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x2b42
        C_MOV            R13, R14   # 0x2b46
        MOV_P            R13, 2, R6, R0, R0   # 0x2b48
        ADDI             R0, R14, 1   # 0x2b4c
        FSUB             R6, R0, R14, R0   # 0x2b50
        C_MOV            R7, R13   # 0x2b54
        MOV_P            R7, 0, R0, R0, R0   # 0x2b56
        MOVI48           R14, 1056964608   # 0x2b5a
        C_FMUL           R6, R14   # 0x2b60
        FFMA_F0          R6, R10, R6, R3   # 0x2b62
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x2b66
        C_MOV            R14, R13   # 0x2b6a
        MOV_P            R14, 0, R7, R0, R0   # 0x2b6c
        MOVI             R7, 0   # 0x2b70
        SETP_LT_F_NP     P0, R0, R7, R6   # 0x2b74
        MOV_P            R14, 0, R0, R0, R0   # 0x2b78
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x2b7c
        MOV_P            R13, 0, R14, R0, R0   # 0x2b80
        SHRI             R0, R12, 23   # 0x2b84
        MOVI             R3, 0   # 0x2b88
        MOVI             R6, 24   # 0x2b8c
        MOV_P            R3, 1, R6, R0, R0   # 0x2b90
        SUB              R0, R3, R0, R0   # 0x2b94
        SHRI             R3, R13, 23   # 0x2b98
        ADD              R12, R3, R0, R0   # 0x2b9c
        MOVI48           R0, 4294967170   # 0x2ba0
        C_SUB            R0, R12   # 0x2ba6
        SETP_LT_NP       P0, R0, R6, R0   # 0x2ba8
        ST_PRED_LOCAL    1, 32   # 0x2bac
        MOV_P            R0, 0, R6, R0, R0   # 0x2bb0
        MOVI             R14, 1   # 0x2bb4
        SHL              R3, R14, R0, R0   # 0x2bb8
        ADDI             R3, R3, -1   # 0x2bbc
        MOVI48           R6, 1065353216   # 0x2bc0
        FFMA_ACC_F0      R6, R10, R13   # 0x2bc6
        MOVI48           R7, 8388607   # 0x2bc8
        AND              R7, R13, R7, R0   # 0x2bce
        MOVI48           R10, 8388608   # 0x2bd2
        OR               R10, R7, R10, R0   # 0x2bd8
        AND              R3, R10, R3, R0   # 0x2bdc
        C_SHR            R10, R0   # 0x2be0
        ADDI             R0, R0, -1   # 0x2be2
        SHL              R0, R14, R0, R0   # 0x2be6
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x2bea
        ST_PRED_LOCAL    1, 200   # 0x2bee
        SETP_EQ_NP       P2, R0, R3, R0   # 0x2bf2
        SHLI             R0, R12, 23   # 0x2bf6
        C_OR             R0, R7   # 0x2bfa
        ANDI             R3, R10, 1   # 0x2bfc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2c00
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x2c04
        PAND             P0, 1, 0   # 0x2c08
        MOVI             R3, 0   # 0x2c0a
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x2c0e
        POR              P0, 1, 0   # 0x2c12
        PAND             P0, 2, 0   # 0x2c14
        LD_PRED_LOCAL    2, 196   # 0x2c16
        POR              P0, 1, 0   # 0x2c1a
        ADDI_P           R10, 0, R10, 1   # 0x2c1c
        LD_PRED_LOCAL    1, 32   # 0x2c20
        MOV_P            R10, 0, R11, R0, R0   # 0x2c24
        MOVI48           R3, 1065353216   # 0x2c28
        C_ADD            R0, R3   # 0x2c2e
        MOVI48           R3, 4294967169   # 0x2c30
        SETP_LT_NP       P0, R0, R3, R12   # 0x2c36
        MOV_P            R10, 0, R0, R0, R0   # 0x2c3a
        MOVI             R0, 127   # 0x2c3e
        SETP_LT_NP       P0, R0, R0, R12   # 0x2c42
        MOVI48           R3, 2139095040   # 0x2c46
        MOV_P            R10, 0, R3, R0, R0   # 0x2c4c
        SETP_EQ_NP       P0, R0, R9, R3   # 0x2c50
        MOV_P            R10, 0, R11, R0, R0   # 0x2c54
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x2c58
        MOV_P            R10, 0, R3, R0, R0   # 0x2c5c
        MOVI48           R0, 2147483648   # 0x2c60
        AND              R0, R8, R0, R0   # 0x2c66
        OR               R0, R10, R0, R0   # 0x2c6a
        SETP_LT_U_NP     P0, R0, R3, R9   # 0x2c6e
        MOVI48           R10, 2139095040   # 0x2c72
        MOVI48           R3, 2147483647   # 0x2c78
        MOV_P            R0, 0, R3, R0, R0   # 0x2c7e
        LD_LOCAL         R12, 16   # 0x2c82
        C_FMUL           R12, R0   # 0x2c86
        LD_LOCAL         R14, 12   # 0x2c88
        C_FMUL           R14, R0   # 0x2c8c
        C_FMUL           R4, R0   # 0x2c8e
        LD_LOCAL         R13, 44   # 0x2c90
        C_MOV            R0, R13   # 0x2c94
        C_FMUL           R0, R4   # 0x2c96
        LD_LOCAL         R6, 112   # 0x2c98
        C_MOV            R3, R6   # 0x2c9c
        C_FMUL           R3, R14   # 0x2c9e
        FSUB             R0, R3, R0, R0   # 0x2ca0
        C_MOV            R3, R6   # 0x2ca4
        C_MOV            R8, R6   # 0x2ca6
        C_FMUL           R3, R12   # 0x2ca8
        LD_LOCAL         R7, 64   # 0x2caa
        C_MOV            R6, R7   # 0x2cae
        C_FMUL           R6, R4   # 0x2cb0
        FSUB             R3, R6, R3, R0   # 0x2cb2
        C_MOV            R6, R7   # 0x2cb6
        C_MOV            R9, R7   # 0x2cb8
        C_FMUL           R6, R14   # 0x2cba
        C_MOV            R7, R13   # 0x2cbc
        C_FMUL           R7, R12   # 0x2cbe
        FSUB             R6, R7, R6, R0   # 0x2cc0
        C_FMUL           R12, R2   # 0x2cc4
        C_FMUL           R14, R2   # 0x2cc6
        C_FMUL           R4, R2   # 0x2cc8
        FFMA_F0          R2, R6, R1, R4   # 0x2cca
        FFMA_F0          R3, R3, R1, R14   # 0x2cce
        FFMA_F0          R0, R0, R1, R12   # 0x2cd2
        MOVI48           R1, 953267991   # 0x2cd6
        LD_LOCAL         R4, 56   # 0x2cdc
        FFMA_ACC_F0      R4, R9, R1   # 0x2ce0
        ST_LOCAL         R4, 12   # 0x2ce2
        LD_LOCAL         R4, 52   # 0x2ce6
        FFMA_ACC_F0      R4, R13, R1   # 0x2cea
        ST_LOCAL         R4, 16   # 0x2cec
        LD_LOCAL         R4, 48   # 0x2cf0
        FFMA_F0          R1, R8, R1, R4   # 0x2cf4
        ST_LOCAL         R1, 20   # 0x2cf8
        LD_LOCAL         R1, 24   # 0x2cfc
        SETP_LT_U_NP     P0, R0, R10, R1   # 0x2d00
        MOVI48           R1, 2147483647   # 0x2d04
        MOV_P            R5, 0, R1, R0, R0   # 0x2d0a
        FFMA_F0          R12, R9, R5, R0   # 0x2d0e
        FFMA_F0          R1, R13, R5, R3   # 0x2d12
        ST_LOCAL         R1, 28   # 0x2d16
        FFMA_F0          R13, R8, R5, R2   # 0x2d1a
        C_MOV            R0, R13   # 0x2d1e
        C_FMUL           R0, R0   # 0x2d20
        FFMA_ACC_F0      R0, R1, R1   # 0x2d22
        FFMA_F0          R1, R12, R12, R0   # 0x2d24
        C_MOV            R0, R1   # 0x2d28
        MOVI48           R7, 1266679808   # 0x2d2a
        C_FMUL           R0, R7   # 0x2d30
        MOVI48           R9, 8388608   # 0x2d32
        SETP_LT_U_NP     P0, R0, R1, R9   # 0x2d38
        C_MOV            R2, R1   # 0x2d3c
        MOV_P            R2, 0, R0, R0, R0   # 0x2d3e
        MOVI             R0, 0   # 0x2d42
        MOVI             R3, 24   # 0x2d46
        MOV_P            R0, 0, R3, R0, R0   # 0x2d4a
        SHRI             R3, R2, 23   # 0x2d4e
        SUB              R0, R3, R0, R0   # 0x2d52
        MOVI48           R8, 8388607   # 0x2d56
        C_AND            R2, R8   # 0x2d5c
        ADDI             R0, R0, -127   # 0x2d5e
        ANDI             R3, R0, 1   # 0x2d62
        SHLI             R3, R3, 23   # 0x2d66
        OR               R2, R3, R2, R0   # 0x2d6a
        MOVI48           R3, 1065353216   # 0x2d6e
        C_ADD            R2, R3   # 0x2d74
        RSQRT_F32        R3, R2, R0, R0   # 0x2d76
        C_MOV            R4, R2   # 0x2d7a
        C_FMUL           R4, R3   # 0x2d7c
        MOVI48           R6, 1056964608   # 0x2d7e
        C_FMUL           R3, R6   # 0x2d84
        FNEG_F0          R5, R4, R0, R0   # 0x2d86
        FFMA_F0          R5, R5, R3, R6   # 0x2d8a
        MOVI48           R14, 1056964608   # 0x2d8e
        FFMA_ACC_F0      R4, R4, R5   # 0x2d94
        FNEG_F0          R6, R4, R0, R0   # 0x2d96
        FFMA_ACC_F0      R2, R6, R4   # 0x2d9a
        FFMA_ACC_F0      R3, R3, R5   # 0x2d9c
        FFMA_F0          R2, R2, R3, R4   # 0x2d9e
        ANDI             R0, R0, 1022   # 0x2da2
        SHLI             R0, R0, 22   # 0x2da6
        ADD              R0, R2, R0, R0   # 0x2daa
        MOVI48           R5, 2139095040   # 0x2dae
        SETP_EQ_NP       P0, R0, R1, R5   # 0x2db4
        MOV_P            R0, 0, R1, R0, R0   # 0x2db8
        MOVI48           R4, 2147483647   # 0x2dbc
        AND              R2, R1, R4, R0   # 0x2dc2
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x2dc6
        MOV_P            R0, 0, R1, R0, R0   # 0x2dca
        SETP_LT_NPI      P0, R0, R1, 0   # 0x2dce
        C_MOV            R1, R0   # 0x2dd2
        MOV_P            R1, 0, R4, R0, R0   # 0x2dd4
        SETP_NE_NPI      P0, R0, R2, 0   # 0x2dd8
        MOV_P            R0, 0, R1, R0, R0   # 0x2ddc
        SETP_LT_U_NP     P0, R0, R5, R2   # 0x2de0
        MOV_P            R0, 0, R4, R0, R0   # 0x2de4
        AND              R1, R0, R4, R0   # 0x2de8
        C_MOV            R2, R1   # 0x2dec
        C_FMUL           R2, R7   # 0x2dee
        SETP_LT_U_NP     P1, R0, R1, R9   # 0x2df0
        MOVI48           R10, 8388608   # 0x2df4
        C_MOV            R5, R1   # 0x2dfa
        MOV_P            R5, 1, R2, R0, R0   # 0x2dfc
        AND              R2, R5, R8, R0   # 0x2e00
        MOVI48           R3, 1065353216   # 0x2e04
        C_OR             R2, R3   # 0x2e0a
        RCP_F32          R3, R2, R0, R0   # 0x2e0c
        FNEG_F0          R4, R2, R0, R0   # 0x2e10
        MOVI48           R6, 1065353216   # 0x2e14
        FFMA_ACC_F0      R6, R4, R3   # 0x2e1a
        FFMA_ACC_F0      R3, R3, R6   # 0x2e1c
        MOVI48           R6, 1065353216   # 0x2e1e
        FFMA_ACC_F0      R6, R4, R3   # 0x2e24
        FFMA_ACC_F0      R3, R3, R6   # 0x2e26
        MOVI48           R6, 1065353216   # 0x2e28
        FFMA_ACC_F0      R6, R4, R3   # 0x2e2e
        FFMA_ACC_F0      R3, R6, R3   # 0x2e30
        ADDI             R6, R3, -1   # 0x2e32
        FSUB             R7, R3, R6, R0   # 0x2e36
        C_FMUL           R7, R14   # 0x2e3a
        MOVI48           R8, 1065353216   # 0x2e3c
        FFMA_ACC_F0      R8, R4, R3   # 0x2e42
        FFMA_F0          R2, R2, R7, R8   # 0x2e44
        ANDI             R7, R3, 1   # 0x2e48
        SETP_NE_NPI      P0, R0, R7, 0   # 0x2e4c
        C_MOV            R7, R3   # 0x2e50
        MOV_P            R7, 0, R6, R0, R0   # 0x2e52
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x2e56
        C_MOV            R9, R3   # 0x2e5a
        MOV_P            R9, 2, R7, R0, R0   # 0x2e5c
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x2e60
        MOV_P            R9, 2, R6, R0, R0   # 0x2e64
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x2e68
        C_MOV            R2, R3   # 0x2e6c
        MOV_P            R2, 2, R9, R0, R0   # 0x2e6e
        ADDI             R6, R3, 1   # 0x2e72
        FSUB             R3, R6, R3, R0   # 0x2e76
        C_FMUL           R3, R14   # 0x2e7a
        C_MOV            R7, R2   # 0x2e7c
        MOV_P            R7, 0, R6, R0, R0   # 0x2e7e
        FFMA_F0          R3, R4, R3, R8   # 0x2e82
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x2e86
        C_MOV            R9, R2   # 0x2e8a
        MOV_P            R9, 0, R7, R0, R0   # 0x2e8c
        MOVI             R7, 0   # 0x2e90
        SETP_LT_F_NP     P0, R0, R7, R3   # 0x2e94
        MOV_P            R9, 0, R6, R0, R0   # 0x2e98
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x2e9c
        MOV_P            R2, 0, R9, R0, R0   # 0x2ea0
        SHRI             R3, R5, 23   # 0x2ea4
        MOVI             R5, 0   # 0x2ea8
        MOVI             R6, 24   # 0x2eac
        MOV_P            R5, 1, R6, R0, R0   # 0x2eb0
        SUB              R3, R5, R3, R0   # 0x2eb4
        SHRI             R5, R2, 23   # 0x2eb8
        C_ADD            R5, R3   # 0x2ebc
        MOVI48           R3, 4294967170   # 0x2ebe
        C_SUB            R3, R5   # 0x2ec4
        SETP_LT_NP       P0, R0, R6, R3   # 0x2ec6
        ST_PRED_LOCAL    1, 32   # 0x2eca
        MOVI             R6, 24   # 0x2ece
        MOV_P            R3, 0, R6, R0, R0   # 0x2ed2
        MOVI48           R6, 1065353216   # 0x2ed6
        FFMA_ACC_F0      R6, R4, R2   # 0x2edc
        MOVI48           R4, 8388607   # 0x2ede
        C_AND            R2, R4   # 0x2ee4
        ADDI             R4, R3, -1   # 0x2ee6
        MOVI             R8, 1   # 0x2eea
        SHL              R7, R8, R4, R0   # 0x2eee
        C_SHL            R8, R3   # 0x2ef2
        MOVI48           R14, 1266679808   # 0x2ef4
        OR               R9, R2, R10, R0   # 0x2efa
        SHR              R4, R9, R3, R0   # 0x2efe
        ADDI             R3, R8, -1   # 0x2f02
        AND              R3, R9, R3, R0   # 0x2f06
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x2f0a
        ST_PRED_LOCAL    1, 200   # 0x2f0e
        SETP_EQ_NP       P0, R0, R3, R7   # 0x2f12
        ST_PRED_LOCAL    1, 204   # 0x2f16
        SHLI             R3, R5, 23   # 0x2f1a
        OR               R2, R3, R2, R0   # 0x2f1e
        ANDI             R3, R4, 1   # 0x2f22
        SETP_NE_NPI      P0, R0, R3, 0   # 0x2f26
        MOVI             R3, 0   # 0x2f2a
        SETP_LT_F_NP     P1, R0, R3, R6   # 0x2f2e
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x2f32
        PAND             P0, 2, 0   # 0x2f36
        POR              P0, 1, 0   # 0x2f38
        LD_PRED_LOCAL    2, 200   # 0x2f3a
        PAND             P0, 1, 0   # 0x2f3e
        MOVI48           R3, 1065353216   # 0x2f40
        C_ADD            R2, R3   # 0x2f46
        LD_PRED_LOCAL    2, 196   # 0x2f48
        POR              P0, 1, 0   # 0x2f4c
        ADDI_P           R4, 0, R4, 1   # 0x2f4e
        LD_PRED_LOCAL    1, 32   # 0x2f52
        MOV_P            R4, 0, R11, R0, R0   # 0x2f56
        MOVI48           R3, 4294967169   # 0x2f5a
        SETP_LT_NP       P0, R0, R3, R5   # 0x2f60
        LD_LOCAL         R3, 28   # 0x2f64
        MOV_P            R4, 0, R2, R0, R0   # 0x2f68
        MOVI             R2, 127   # 0x2f6c
        SETP_LT_NP       P0, R0, R2, R5   # 0x2f70
        MOVI48           R5, 1065353216   # 0x2f74
        MOVI48           R6, 2139095040   # 0x2f7a
        MOV_P            R4, 0, R6, R0, R0   # 0x2f80
        SETP_EQ_NP       P0, R0, R1, R6   # 0x2f84
        MOV_P            R4, 0, R11, R0, R0   # 0x2f88
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x2f8c
        MOV_P            R4, 0, R6, R0, R0   # 0x2f90
        SETP_LT_U_NP     P0, R0, R6, R1   # 0x2f94
        MOVI48           R1, 2147483648   # 0x2f98
        C_AND            R0, R1   # 0x2f9e
        OR               R0, R4, R0, R0   # 0x2fa0
        MOVI48           R1, 2147483647   # 0x2fa4
        MOV_P            R0, 0, R1, R0, R0   # 0x2faa
        C_FMUL           R12, R0   # 0x2fae
        ST_LOCAL         R12, 24   # 0x2fb0
        C_FMUL           R3, R0   # 0x2fb4
        C_FMUL           R13, R0   # 0x2fb6
        ST_LOCAL         R13, 36   # 0x2fb8
        LD_LOCAL         R13, 84   # 0x2fbc
        LD_LOCAL         R1, 68   # 0x2fc0
        LD_LOCAL         R7, 108   # 0x2fc4
        LD_LOCAL         R2, 104   # 0x2fc8
        BRA              L3aa6   # 0x2fcc
L2fd0:  MOVI48           R9, 1065353216   # 0x2fd0
        MOVI             R14, 0   # 0x2fd6
        MOVI48           R13, 1061158912   # 0x2fda
        MOVI48           R0, 1061158912   # 0x2fe0
        ST_LOCAL         R0, 120   # 0x2fe6
        ST_LOCAL         R0, 124   # 0x2fea
        MOVI             R8, 0   # 0x2fee
        BRA              L2220   # 0x2ff2
L2ff6:  MOVI48           R0, 953267991   # 0x2ff6
        LD_LOCAL         R2, 56   # 0x2ffc
        FFMA_ACC_F0      R2, R5, R0   # 0x3000
        ST_LOCAL         R2, 12   # 0x3002
        LD_LOCAL         R2, 52   # 0x3006
        FFMA_ACC_F0      R2, R4, R0   # 0x300a
        ST_LOCAL         R2, 16   # 0x300c
        LD_LOCAL         R2, 48   # 0x3010
        FFMA_F0          R0, R6, R0, R2   # 0x3014
        ST_LOCAL         R0, 20   # 0x3018
        MOVI48           R0, 3221225472   # 0x301c
        C_FMUL           R1, R0   # 0x3022
        FFMA_ACC_F0      R12, R9, R1   # 0x3024
        ST_LOCAL         R12, 24   # 0x3026
        FFMA_ACC_F0      R3, R8, R1   # 0x302a
        LD_LOCAL         R0, 36   # 0x302c
        FFMA_ACC_F0      R0, R14, R1   # 0x3030
        ST_LOCAL         R0, 36   # 0x3032
        MOVI             R11, 0   # 0x3036
L303a:  MOVI48           R14, 1266679808   # 0x303a
        MOVI48           R5, 1065353216   # 0x3040
        LD_LOCAL         R1, 68   # 0x3046
        LD_LOCAL         R2, 104   # 0x304a
        BRA              L3aa6   # 0x304e
L3052:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3052
        MOVI48           R0, 1074790400   # 0x3056
        MOVI48           R2, 1055100474   # 0x305c
        MOV_P            R0, 0, R2, R0, R0   # 0x3062
        LD_LOCAL         R13, 36   # 0x3066
        C_MOV            R2, R13   # 0x306a
        C_FMUL           R2, R6   # 0x306c
        FFMA_ACC_F0      R2, R3, R4   # 0x306e
        FFMA_F0          R10, R12, R5, R2   # 0x3070
        C_MOV            R11, R3   # 0x3074
        ST_LOCAL         R1, 16   # 0x3076
        C_MOV            R2, R4   # 0x307a
        MOVI48           R4, 3221225472   # 0x307c
        C_FMUL           R1, R4   # 0x3082
        FFMA_F0          R4, R9, R1, R12   # 0x3084
        ST_LOCAL         R4, 40   # 0x3088
        FFMA_F0          R4, R8, R1, R11   # 0x308c
        C_MOV            R11, R13   # 0x3090
        ST_LOCAL         R4, 116   # 0x3092
        FFMA_F0          R3, R14, R1, R11   # 0x3096
        ST_LOCAL         R3, 144   # 0x309a
        ST_LOCAL         R10, 12   # 0x309e
        C_FMUL           R10, R10   # 0x30a2
        C_MOV            R4, R5   # 0x30a4
        MOVI48           R5, 1065353216   # 0x30a6
        FSUB             R3, R5, R10, R0   # 0x30ac
        C_FMUL           R0, R3   # 0x30b0
        FSUB             R3, R5, R0, R0   # 0x30b2
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x30b6
        PXOR             P0, 0, 1   # 0x30ba
        BRA_PRED         4, L377e   # 0x30bc
        ST_LOCAL         R4, 64   # 0x30c0
        ST_LOCAL         R2, 44   # 0x30c4
        ST_LOCAL         R6, 112   # 0x30c8
        ST_LOCAL         R7, 108   # 0x30cc
        LD_LOCAL         R0, 84   # 0x30d0
        C_MOV            R0, R3   # 0x30d4
        MOVI48           R2, 1266679808   # 0x30d6
        C_FMUL           R0, R2   # 0x30dc
        C_MOV            R2, R3   # 0x30de
        MOVI48           R10, 8388608   # 0x30e0
        SETP_LT_U_NP     P0, R0, R2, R10   # 0x30e6
        C_MOV            R3, R2   # 0x30ea
        MOV_P            R3, 0, R0, R0, R0   # 0x30ec
        MOVI             R0, 0   # 0x30f0
        MOVI             R1, 24   # 0x30f4
        MOV_P            R0, 0, R1, R0, R0   # 0x30f8
        SHRI             R4, R3, 23   # 0x30fc
        SUB              R0, R4, R0, R0   # 0x3100
        MOVI48           R4, 8388607   # 0x3104
        C_AND            R3, R4   # 0x310a
        ADDI             R0, R0, -127   # 0x310c
        ANDI             R4, R0, 1   # 0x3110
        SHLI             R4, R4, 23   # 0x3114
        OR               R3, R4, R3, R0   # 0x3118
        C_ADD            R3, R5   # 0x311c
        RSQRT_F32        R4, R3, R0, R0   # 0x311e
        C_MOV            R5, R3   # 0x3122
        C_FMUL           R5, R4   # 0x3124
        MOVI48           R7, 1056964608   # 0x3126
        C_FMUL           R4, R7   # 0x312c
        FNEG_F0          R6, R5, R0, R0   # 0x312e
        FFMA_F0          R6, R6, R4, R7   # 0x3132
        FFMA_ACC_F0      R5, R5, R6   # 0x3136
        FNEG_F0          R7, R5, R0, R0   # 0x3138
        FFMA_ACC_F0      R3, R7, R5   # 0x313c
        FFMA_ACC_F0      R4, R4, R6   # 0x313e
        FFMA_F0          R3, R3, R4, R5   # 0x3140
        ANDI             R0, R0, 1022   # 0x3144
        SHLI             R0, R0, 22   # 0x3148
        ADD              R0, R3, R0, R0   # 0x314c
        MOVI48           R3, 2139095040   # 0x3150
        SETP_EQ_NP       P0, R0, R2, R3   # 0x3156
        MOVI48           R6, 2139095040   # 0x315a
        MOV_P            R0, 0, R2, R0, R0   # 0x3160
        MOVI48           R13, 2147483647   # 0x3164
        AND              R3, R2, R13, R0   # 0x316a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x316e
        MOV_P            R0, 0, R2, R0, R0   # 0x3172
        ST_LOCAL         R2, 148   # 0x3176
        SETP_LT_NPI      P0, R0, R2, 0   # 0x317a
        C_MOV            R4, R0   # 0x317e
        MOV_P            R4, 0, R13, R0, R0   # 0x3180
        SETP_NE_NPI      P0, R0, R3, 0   # 0x3184
        MOV_P            R0, 0, R4, R0, R0   # 0x3188
        LD_LOCAL         R1, 16   # 0x318c
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x3190
        MOVI48           R1, 1069547520   # 0x3194
        MOVI48           R4, 1059760811   # 0x319a
        MOV_P            R1, 0, R4, R0, R0   # 0x31a0
        POR              P2, 0, 0   # 0x31a4
        ST_PRED_LOCAL    4, 24   # 0x31a6
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x31aa
        MOV_P            R0, 0, R13, R0, R0   # 0x31ae
        C_FMUL           R11, R1   # 0x31b2
        LD_LOCAL         R4, 28   # 0x31b4
        C_FMUL           R4, R1   # 0x31b8
        C_FMUL           R12, R1   # 0x31ba
        LD_LOCAL         R2, 12   # 0x31bc
        C_FMUL           R1, R2   # 0x31c0
        C_FADD           R1, R0   # 0x31c2
        FNEG_F0          R0, R1, R0, R0   # 0x31c4
        MOV_P            R0, 2, R1, R0, R0   # 0x31c8
        C_MOV            R1, R9   # 0x31cc
        C_FMUL           R1, R0   # 0x31ce
        FSUB             R1, R12, R1, R0   # 0x31d0
        ST_LOCAL         R1, 24   # 0x31d4
        C_MOV            R3, R8   # 0x31d8
        C_FMUL           R3, R0   # 0x31da
        FSUB             R6, R4, R3, R0   # 0x31dc
        C_FMUL           R14, R0   # 0x31e0
        FSUB             R5, R11, R14, R0   # 0x31e2
        C_MOV            R0, R5   # 0x31e6
        C_FMUL           R0, R0   # 0x31e8
        FFMA_ACC_F0      R0, R6, R6   # 0x31ea
        FFMA_F0          R3, R1, R1, R0   # 0x31ec
        C_MOV            R0, R3   # 0x31f0
        MOVI48           R11, 1266679808   # 0x31f2
        C_FMUL           R0, R11   # 0x31f8
        SETP_LT_U_NP     P0, R0, R3, R10   # 0x31fa
        C_MOV            R4, R3   # 0x31fe
        MOV_P            R4, 0, R0, R0, R0   # 0x3200
        MOVI             R0, 0   # 0x3204
        MOVI             R1, 24   # 0x3208
        MOV_P            R0, 0, R1, R0, R0   # 0x320c
        SHRI             R7, R4, 23   # 0x3210
        SUB              R0, R7, R0, R0   # 0x3214
        MOVI48           R1, 8388607   # 0x3218
        C_AND            R4, R1   # 0x321e
        ADDI             R0, R0, -127   # 0x3220
        ANDI             R7, R0, 1   # 0x3224
        SHLI             R7, R7, 23   # 0x3228
        OR               R4, R7, R4, R0   # 0x322c
        MOVI48           R2, 1065353216   # 0x3230
        C_ADD            R4, R2   # 0x3236
        RSQRT_F32        R7, R4, R0, R0   # 0x3238
        C_MOV            R8, R4   # 0x323c
        C_FMUL           R8, R7   # 0x323e
        MOVI48           R2, 1056964608   # 0x3240
        C_FMUL           R7, R2   # 0x3246
        FNEG_F0          R9, R8, R0, R0   # 0x3248
        FFMA_F0          R9, R9, R7, R2   # 0x324c
        FFMA_ACC_F0      R8, R8, R9   # 0x3250
        MOVI48           R12, 8388608   # 0x3252
        FNEG_F0          R10, R8, R0, R0   # 0x3258
        FFMA_ACC_F0      R4, R10, R8   # 0x325c
        FFMA_ACC_F0      R7, R7, R9   # 0x325e
        FFMA_F0          R4, R4, R7, R8   # 0x3260
        ANDI             R0, R0, 1022   # 0x3264
        SHLI             R0, R0, 22   # 0x3268
        ADD              R0, R4, R0, R0   # 0x326c
        MOVI48           R8, 2139095040   # 0x3270
        SETP_EQ_NP       P0, R0, R3, R8   # 0x3276
        MOV_P            R0, 0, R3, R0, R0   # 0x327a
        AND              R4, R3, R13, R0   # 0x327e
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x3282
        MOV_P            R0, 0, R3, R0, R0   # 0x3286
        SETP_LT_NPI      P0, R0, R3, 0   # 0x328a
        C_MOV            R3, R0   # 0x328e
        MOV_P            R3, 0, R13, R0, R0   # 0x3290
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3294
        MOV_P            R0, 0, R3, R0, R0   # 0x3298
        SETP_LT_U_NP     P0, R0, R8, R4   # 0x329c
        MOV_P            R0, 0, R13, R0, R0   # 0x32a0
        AND              R3, R0, R13, R0   # 0x32a4
        C_MOV            R4, R3   # 0x32a8
        C_FMUL           R4, R11   # 0x32aa
        SETP_LT_U_NP     P2, R0, R3, R12   # 0x32ac
        C_MOV            R8, R3   # 0x32b0
        MOV_P            R8, 2, R4, R0, R0   # 0x32b2
        AND              R4, R8, R1, R0   # 0x32b6
        MOVI48           R14, 8388607   # 0x32ba
        MOVI48           R1, 1065353216   # 0x32c0
        OR               R7, R4, R1, R0   # 0x32c6
        RCP_F32          R9, R7, R0, R0   # 0x32ca
        FNEG_F0          R4, R7, R0, R0   # 0x32ce
        FFMA_F0          R10, R4, R9, R1   # 0x32d2
        FFMA_ACC_F0      R9, R9, R10   # 0x32d6
        FFMA_F0          R10, R4, R9, R1   # 0x32d8
        FFMA_ACC_F0      R9, R9, R10   # 0x32dc
        FFMA_F0          R10, R4, R9, R1   # 0x32de
        FFMA_F0          R10, R10, R9, R9   # 0x32e2
        ADDI             R9, R10, -1   # 0x32e6
        FSUB             R11, R10, R9, R0   # 0x32ea
        C_FMUL           R11, R2   # 0x32ee
        FFMA_F0          R12, R4, R10, R1   # 0x32f0
        FFMA_F0          R7, R7, R11, R12   # 0x32f4
        ANDI             R11, R10, 1   # 0x32f8
        SETP_NE_NPI      P0, R0, R11, 0   # 0x32fc
        C_MOV            R11, R10   # 0x3300
        MOV_P            R11, 0, R9, R0, R0   # 0x3302
        SETP_EQ_F_NPI    P1, R0, R7, 0   # 0x3306
        C_MOV            R13, R10   # 0x330a
        MOV_P            R13, 1, R11, R0, R0   # 0x330c
        SETP_LT_F_NPI    P1, R0, R7, 0   # 0x3310
        MOV_P            R13, 1, R9, R0, R0   # 0x3314
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x3318
        C_MOV            R9, R10   # 0x331c
        MOV_P            R9, 1, R13, R0, R0   # 0x331e
        ADDI             R7, R10, 1   # 0x3322
        FSUB             R10, R7, R10, R0   # 0x3326
        C_MOV            R11, R9   # 0x332a
        MOV_P            R11, 0, R7, R0, R0   # 0x332c
        C_FMUL           R10, R2   # 0x3330
        FFMA_F0          R10, R4, R10, R12   # 0x3332
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x3336
        C_MOV            R13, R9   # 0x333a
        MOV_P            R13, 0, R11, R0, R0   # 0x333c
        MOVI             R2, 0   # 0x3340
        SETP_LT_F_NP     P0, R0, R2, R10   # 0x3344
        MOV_P            R13, 0, R7, R0, R0   # 0x3348
        SETP_LT_F_NP     P0, R0, R2, R12   # 0x334c
        MOV_P            R9, 0, R13, R0, R0   # 0x3350
        SHRI             R7, R8, 23   # 0x3354
        MOVI             R8, 0   # 0x3358
        MOVI             R11, 24   # 0x335c
        MOV_P            R8, 2, R11, R0, R0   # 0x3360
        SUB              R7, R8, R7, R0   # 0x3364
        SHRI             R8, R9, 23   # 0x3368
        ADD              R10, R8, R7, R0   # 0x336c
        MOVI48           R1, 4294967170   # 0x3370
        SUB              R7, R1, R10, R0   # 0x3376
        SETP_LT_NP       P0, R0, R11, R7   # 0x337a
        ST_PRED_LOCAL    1, 200   # 0x337e
        MOVI             R1, 24   # 0x3382
        MOV_P            R7, 0, R1, R0, R0   # 0x3386
        ADDI             R8, R7, -1   # 0x338a
        MOVI             R1, 1   # 0x338e
        SHL              R11, R1, R8, R0   # 0x3392
        SHL              R12, R1, R7, R0   # 0x3396
        AND              R13, R9, R14, R0   # 0x339a
        MOVI48           R1, 8388608   # 0x339e
        OR               R14, R13, R1, R0   # 0x33a4
        SHR              R8, R14, R7, R0   # 0x33a8
        ADDI             R7, R12, -1   # 0x33ac
        AND              R7, R14, R7, R0   # 0x33b0
        MOVI48           R14, 2147483647   # 0x33b4
        SETP_LT_U_NP     P0, R0, R11, R7   # 0x33ba
        ST_PRED_LOCAL    1, 204   # 0x33be
        SETP_EQ_NP       P0, R0, R7, R11   # 0x33c2
        ST_PRED_LOCAL    1, 208   # 0x33c6
        SHLI             R7, R10, 23   # 0x33ca
        C_OR             R7, R13   # 0x33ce
        MOVI48           R1, 1065353216   # 0x33d0
        FFMA_F0          R4, R4, R9, R1   # 0x33d6
        ANDI             R9, R8, 1   # 0x33da
        SETP_NE_NPI      P0, R0, R9, 0   # 0x33de
        SETP_LT_F_NP     P1, R0, R2, R4   # 0x33e2
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x33e6
        PAND             P0, 2, 0   # 0x33ea
        POR              P0, 1, 0   # 0x33ec
        LD_PRED_LOCAL    2, 204   # 0x33ee
        PAND             P0, 1, 0   # 0x33f2
        ADD              R4, R7, R1, R0   # 0x33f4
        LD_PRED_LOCAL    2, 200   # 0x33f8
        POR              P0, 1, 0   # 0x33fc
        ADDI_P           R8, 0, R8, 1   # 0x33fe
        LD_PRED_LOCAL    1, 200   # 0x3402
        MOV_P            R8, 0, R2, R0, R0   # 0x3406
        MOVI48           R1, 4294967169   # 0x340a
        SETP_LT_NP       P0, R0, R1, R10   # 0x3410
        MOV_P            R8, 0, R4, R0, R0   # 0x3414
        MOVI             R1, 127   # 0x3418
        SETP_LT_NP       P0, R0, R1, R10   # 0x341c
        MOVI48           R1, 2139095040   # 0x3420
        MOV_P            R8, 0, R1, R0, R0   # 0x3426
        SETP_EQ_NP       P0, R0, R3, R1   # 0x342a
        MOV_P            R8, 0, R2, R0, R0   # 0x342e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x3432
        MOV_P            R8, 0, R1, R0, R0   # 0x3436
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x343a
        MOVI48           R4, 1065353216   # 0x343e
        MOVI48           R1, 2147483648   # 0x3444
        C_AND            R0, R1   # 0x344a
        OR               R0, R8, R0, R0   # 0x344c
        MOV_P            R0, 0, R14, R0, R0   # 0x3450
        C_FMUL           R6, R0   # 0x3454
        C_FMUL           R5, R0   # 0x3456
        LD_LOCAL         R3, 72   # 0x3458
        ST_LOCAL         R5, 36   # 0x345c
        C_FMUL           R3, R5   # 0x3460
        ST_LOCAL         R6, 28   # 0x3462
        LD_LOCAL         R1, 76   # 0x3466
        FFMA_ACC_F0      R3, R6, R1   # 0x346a
        LD_LOCAL         R1, 24   # 0x346c
        C_FMUL           R1, R0   # 0x3470
        ST_LOCAL         R1, 24   # 0x3472
        LD_LOCAL         R0, 80   # 0x3476
        FFMA_F0          R0, R1, R0, R3   # 0x347a
        LD_LOCAL         R1, 12   # 0x347e
        FNEG_F0          R2, R1, R0, R0   # 0x3482
        LD_PRED_LOCAL    1, 32   # 0x3486
        MOV_P            R0, 0, R2, R0, R0   # 0x348a
        LD_LOCAL         R1, 140   # 0x348e
        C_MOV            R2, R1   # 0x3492
        C_SHLI           R2, 13   # 0x3494
        C_XOR            R2, R1   # 0x3496
        SHRI             R3, R2, 17   # 0x3498
        XOR              R2, R3, R2, R0   # 0x349c
        C_MOV            R3, R2   # 0x34a0
        C_SHLI           R3, 5   # 0x34a2
        XOR              R2, R3, R2, R0   # 0x34a4
        ST_LOCAL         R2, 140   # 0x34a8
        C_SHRI           R2, 8   # 0x34ac
        CVT_F32_U32      R2, R2, R0, R0   # 0x34ae
        MOVI48           R1, 864026624   # 0x34b2
        C_FMUL           R2, R1   # 0x34b8
        MOVI48           R1, 1056964608   # 0x34ba
        MOVI48           R5, 1065353216   # 0x34c0
        FSUB             R0, R4, R0, R0   # 0x34c6
        C_MOV            R3, R0   # 0x34ca
        C_FMUL           R3, R3   # 0x34cc
        C_MOV            R4, R3   # 0x34ce
        MOVI48           R7, 1064682127   # 0x34d0
        C_FMUL           R4, R7   # 0x34d6
        C_FMUL           R3, R4   # 0x34d8
        C_FMUL           R0, R3   # 0x34da
        MOVI48           R3, 1025758986   # 0x34dc
        C_FADD           R0, R3   # 0x34e2
        C_MOV            R4, R0   # 0x34e4
        C_FMUL           R4, R1   # 0x34e6
        MOVI48           R3, 1048576000   # 0x34e8
        C_FADD           R4, R3   # 0x34ee
        SETP_LT_F_NP     P0, R0, R2, R4   # 0x34f0
        LD_PRED_LOCAL    2, 192   # 0x34f4
        PXOR             P0, 0, 1   # 0x34f8
        BRA_PRED         0, L37d2   # 0x34fa
        MOVI48           R1, 953267991   # 0x34fe
        LD_LOCAL         R2, 56   # 0x3504
        LD_LOCAL         R3, 64   # 0x3508
        FFMA_ACC_F0      R2, R3, R1   # 0x350c
        ST_LOCAL         R2, 12   # 0x350e
        LD_LOCAL         R2, 52   # 0x3512
        LD_LOCAL         R3, 44   # 0x3516
        FFMA_ACC_F0      R2, R3, R1   # 0x351a
        ST_LOCAL         R2, 16   # 0x351c
        LD_LOCAL         R2, 48   # 0x3520
        LD_LOCAL         R3, 112   # 0x3524
        FFMA_F0          R1, R3, R1, R2   # 0x3528
        ST_LOCAL         R1, 20   # 0x352c
        FABS_F0          R2, R4, R0, R0   # 0x3530
        MOVI48           R9, 1266679808   # 0x3534
        C_FMUL           R2, R9   # 0x353a
        MOVI48           R13, 1056964608   # 0x353c
        AND              R1, R4, R14, R0   # 0x3542
        MOVI48           R3, 8388608   # 0x3546
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x354c
        ST_PRED_LOCAL    1, 32   # 0x3550
        MOVI48           R11, 8388608   # 0x3554
        C_MOV            R7, R1   # 0x355a
        MOV_P            R7, 0, R2, R0, R0   # 0x355c
        MOVI48           R2, 8388607   # 0x3560
        AND              R2, R7, R2, R0   # 0x3566
        MOVI48           R12, 8388607   # 0x356a
        C_OR             R2, R5   # 0x3570
        RCP_F32          R3, R2, R0, R0   # 0x3572
        MOVI48           R10, 1065353216   # 0x3576
        FNEG_F0          R6, R2, R0, R0   # 0x357c
        FFMA_F0          R5, R6, R3, R10   # 0x3580
        FFMA_ACC_F0      R3, R3, R5   # 0x3584
        FABS_F0          R8, R0, R0, R0   # 0x3586
        C_FMUL           R8, R9   # 0x358a
        FFMA_F0          R5, R6, R3, R10   # 0x358c
        FFMA_ACC_F0      R3, R3, R5   # 0x3590
        AND              R5, R0, R14, R0   # 0x3592
        SETP_LT_U_NP     P2, R0, R5, R11   # 0x3596
        C_MOV            R9, R5   # 0x359a
        MOV_P            R9, 2, R8, R0, R0   # 0x359c
        AND              R8, R9, R12, R0   # 0x35a0
        C_OR             R8, R10   # 0x35a4
        C_MOV            R10, R8   # 0x35a6
        C_FMUL           R10, R3   # 0x35a8
        FFMA_F0          R11, R6, R10, R8   # 0x35aa
        FFMA_F0          R3, R11, R3, R10   # 0x35ae
        ADDI             R10, R3, -1   # 0x35b2
        FSUB             R11, R3, R10, R0   # 0x35b6
        C_FMUL           R11, R13   # 0x35ba
        MOVI48           R14, 1056964608   # 0x35bc
        FFMA_F0          R12, R6, R3, R8   # 0x35c2
        FFMA_F0          R2, R2, R11, R12   # 0x35c6
        ANDI             R11, R3, 1   # 0x35ca
        SETP_NE_NPI      P1, R0, R11, 0   # 0x35ce
        C_MOV            R11, R3   # 0x35d2
        MOV_P            R11, 1, R10, R0, R0   # 0x35d4
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x35d8
        C_MOV            R13, R3   # 0x35dc
        MOV_P            R13, 0, R11, R0, R0   # 0x35de
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x35e2
        MOV_P            R13, 0, R10, R0, R0   # 0x35e6
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x35ea
        C_MOV            R10, R3   # 0x35ee
        MOV_P            R10, 0, R13, R0, R0   # 0x35f0
        ADDI             R2, R3, 1   # 0x35f4
        FSUB             R3, R2, R3, R0   # 0x35f8
        C_FMUL           R3, R14   # 0x35fc
        C_MOV            R11, R10   # 0x35fe
        MOV_P            R11, 1, R2, R0, R0   # 0x3600
        FFMA_F0          R3, R6, R3, R12   # 0x3604
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x3608
        C_MOV            R13, R10   # 0x360c
        MOV_P            R13, 0, R11, R0, R0   # 0x360e
        MOVI             R14, 0   # 0x3612
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x3616
        MOV_P            R13, 0, R2, R0, R0   # 0x361a
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x361e
        MOV_P            R10, 0, R13, R0, R0   # 0x3622
        SHRI             R2, R7, 23   # 0x3626
        MOVI             R3, 0   # 0x362a
        MOVI             R11, 24   # 0x362e
        LD_PRED_LOCAL    1, 32   # 0x3632
        MOV_P            R3, 0, R11, R0, R0   # 0x3636
        SUB              R2, R3, R2, R0   # 0x363a
        SHRI             R3, R9, 23   # 0x363e
        MOVI             R7, 0   # 0x3642
        MOV_P            R7, 2, R11, R0, R0   # 0x3646
        C_SUB            R3, R7   # 0x364a
        ADD              R2, R3, R2, R0   # 0x364c
        SHRI             R3, R10, 23   # 0x3650
        ADD              R2, R3, R2, R0   # 0x3654
        MOVI             R9, 1   # 0x3658
        SUB              R3, R9, R2, R0   # 0x365c
        SETP_LT_NP       P0, R0, R11, R3   # 0x3660
        ST_PRED_LOCAL    1, 32   # 0x3664
        MOV_P            R3, 0, R11, R0, R0   # 0x3668
        FFMA_F0          R7, R6, R10, R8   # 0x366c
        MOVI48           R6, 8388607   # 0x3670
        AND              R8, R10, R6, R0   # 0x3676
        ADDI             R6, R3, -1   # 0x367a
        SHL              R6, R9, R6, R0   # 0x367e
        C_SHL            R9, R3   # 0x3682
        ADDI             R9, R9, -1   # 0x3684
        MOVI48           R10, 8388608   # 0x3688
        OR               R10, R8, R10, R0   # 0x368e
        AND              R9, R10, R9, R0   # 0x3692
        SETP_LT_U_NP     P0, R0, R6, R9   # 0x3696
        ST_PRED_LOCAL    1, 200   # 0x369a
        SETP_EQ_NP       P0, R0, R9, R6   # 0x369e
        ST_PRED_LOCAL    1, 204   # 0x36a2
        SHR              R6, R10, R3, R0   # 0x36a6
        ANDI             R3, R6, 1   # 0x36aa
        SETP_NE_NPI      P0, R0, R3, 0   # 0x36ae
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x36b2
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x36b6
        PAND             P0, 2, 0   # 0x36ba
        POR              P0, 1, 0   # 0x36bc
        LD_PRED_LOCAL    2, 200   # 0x36be
        PAND             P0, 1, 0   # 0x36c2
        ADDI             R2, R2, -127   # 0x36c4
        SHLI             R3, R2, 23   # 0x36c8
        C_OR             R3, R8   # 0x36cc
        LD_PRED_LOCAL    2, 196   # 0x36ce
        POR              P0, 1, 0   # 0x36d2
        MOVI48           R7, 1065353216   # 0x36d4
        C_ADD            R3, R7   # 0x36da
        ADDI_P           R6, 0, R6, 1   # 0x36dc
        LD_PRED_LOCAL    1, 32   # 0x36e0
        MOV_P            R6, 0, R14, R0, R0   # 0x36e4
        MOVI48           R7, 4294967169   # 0x36e8
        SETP_LT_NP       P0, R0, R7, R2   # 0x36ee
        MOV_P            R6, 0, R3, R0, R0   # 0x36f2
        MOVI             R3, 127   # 0x36f6
        SETP_LT_NP       P0, R0, R3, R2   # 0x36fa
        MOVI48           R3, 2139095040   # 0x36fe
        MOV_P            R6, 0, R3, R0, R0   # 0x3704
        SETP_EQ_NP       P0, R0, R1, R3   # 0x3708
        MOV_P            R6, 0, R14, R0, R0   # 0x370c
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x3710
        MOV_P            R6, 1, R14, R0, R0   # 0x3714
        C_XOR            R0, R4   # 0x3718
        MOVI48           R2, 2147483648   # 0x371a
        C_AND            R0, R2   # 0x3720
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x3722
        MOV_P            R6, 1, R3, R0, R0   # 0x3726
        SETP_EQ_NP       P1, R0, R5, R3   # 0x372a
        MOV_P            R6, 1, R3, R0, R0   # 0x372e
        OR               R7, R6, R0, R0   # 0x3732
        C_MOV            R0, R7   # 0x3736
        MOVI48           R2, 2147483647   # 0x3738
        MOV_P            R0, 0, R2, R0, R0   # 0x373e
        MOV_P            R7, 1, R0, R0, R0   # 0x3742
        OR               R0, R5, R1, R0   # 0x3746
        SETP_LT_U_NP     P0, R0, R3, R5   # 0x374a
        SETP_LT_U_NP     P1, R0, R3, R1   # 0x374e
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x3752
        MOVI48           R0, 2147483647   # 0x3756
        MOV_P            R7, 2, R0, R0, R0   # 0x375c
        MOV_P            R7, 1, R0, R0, R0   # 0x3760
        MOV_P            R7, 0, R0, R0, R0   # 0x3764
        MOVI48           R14, 1266679808   # 0x3768
        LD_LOCAL         R4, 40   # 0x376e
        LD_LOCAL         R6, 116   # 0x3772
        LD_LOCAL         R8, 144   # 0x3776
        BRA              L3a54   # 0x377a
L377e:  MOVI48           R0, 953267991   # 0x377e
        LD_LOCAL         R1, 56   # 0x3784
        FFMA_ACC_F0      R1, R4, R0   # 0x3788
        ST_LOCAL         R1, 12   # 0x378a
        LD_LOCAL         R1, 52   # 0x378e
        FFMA_ACC_F0      R1, R2, R0   # 0x3792
        ST_LOCAL         R1, 16   # 0x3794
        LD_LOCAL         R1, 48   # 0x3798
        FFMA_F0          R0, R6, R0, R1   # 0x379c
        ST_LOCAL         R0, 20   # 0x37a0
        MOVI             R11, 4   # 0x37a4
        MOVI48           R14, 1266679808   # 0x37a8
        LD_LOCAL         R1, 68   # 0x37ae
        LD_LOCAL         R2, 104   # 0x37b2
        LD_LOCAL         R4, 40   # 0x37b6
        LD_LOCAL         R6, 116   # 0x37ba
        LD_LOCAL         R8, 144   # 0x37be
        LD_LOCAL         R13, 84   # 0x37c2
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x37c6
        BRA_PRED         4, L3a98   # 0x37ca
        BRA              L3a9c   # 0x37ce
L37d2:  MOVI48           R2, 3100751639   # 0x37d2
        LD_LOCAL         R3, 56   # 0x37d8
        LD_LOCAL         R7, 64   # 0x37dc
        FFMA_ACC_F0      R3, R7, R2   # 0x37e0
        ST_LOCAL         R3, 12   # 0x37e2
        LD_LOCAL         R3, 52   # 0x37e6
        LD_LOCAL         R7, 44   # 0x37ea
        FFMA_ACC_F0      R3, R7, R2   # 0x37ee
        ST_LOCAL         R3, 16   # 0x37f0
        LD_LOCAL         R3, 48   # 0x37f4
        LD_LOCAL         R7, 112   # 0x37f8
        FFMA_F0          R2, R7, R2, R3   # 0x37fc
        ST_LOCAL         R2, 20   # 0x3800
        MOVI48           R6, 1065353216   # 0x3804
        FSUB             R3, R6, R4, R0   # 0x380a
        ST_LOCAL         R3, 40   # 0x380e
        FABS_F0          R2, R3, R0, R0   # 0x3812
        MOVI48           R5, 1266679808   # 0x3816
        C_FMUL           R2, R5   # 0x381c
        AND              R4, R3, R14, R0   # 0x381e
        MOVI48           R3, 8388608   # 0x3822
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x3828
        ST_PRED_LOCAL    1, 32   # 0x382c
        MOVI48           R7, 8388608   # 0x3830
        C_MOV            R10, R4   # 0x3836
        MOV_P            R10, 0, R2, R0, R0   # 0x3838
        MOVI48           R2, 8388607   # 0x383c
        AND              R2, R10, R2, R0   # 0x3842
        MOVI48           R13, 8388607   # 0x3846
        C_OR             R2, R6   # 0x384c
        RCP_F32          R3, R2, R0, R0   # 0x384e
        FNEG_F0          R9, R2, R0, R0   # 0x3852
        FFMA_F0          R8, R9, R3, R6   # 0x3856
        FFMA_ACC_F0      R3, R3, R8   # 0x385a
        FSUB             R8, R6, R0, R0   # 0x385c
        FABS_F0          R11, R8, R0, R0   # 0x3860
        C_FMUL           R11, R5   # 0x3864
        FFMA_F0          R0, R9, R3, R6   # 0x3866
        FFMA_ACC_F0      R3, R3, R0   # 0x386a
        AND              R0, R8, R14, R0   # 0x386c
        SETP_LT_U_NP     P2, R0, R0, R7   # 0x3870
        C_MOV            R12, R0   # 0x3874
        MOV_P            R12, 2, R11, R0, R0   # 0x3876
        AND              R11, R12, R13, R0   # 0x387a
        C_OR             R11, R6   # 0x387e
        C_MOV            R13, R11   # 0x3880
        C_FMUL           R13, R3   # 0x3882
        FFMA_F0          R14, R9, R13, R11   # 0x3884
        FFMA_F0          R3, R14, R3, R13   # 0x3888
        ADDI             R13, R3, -1   # 0x388c
        FSUB             R14, R3, R13, R0   # 0x3890
        C_FMUL           R14, R1   # 0x3894
        MOVI48           R5, 1056964608   # 0x3896
        FFMA_F0          R1, R9, R3, R11   # 0x389c
        FFMA_F0          R2, R2, R14, R1   # 0x38a0
        ANDI             R14, R3, 1   # 0x38a4
        SETP_NE_NPI      P1, R0, R14, 0   # 0x38a8
        C_MOV            R14, R3   # 0x38ac
        MOV_P            R14, 1, R13, R0, R0   # 0x38ae
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x38b2
        C_MOV            R7, R3   # 0x38b6
        MOV_P            R7, 0, R14, R0, R0   # 0x38b8
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x38bc
        MOV_P            R7, 0, R13, R0, R0   # 0x38c0
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x38c4
        C_MOV            R14, R3   # 0x38c8
        MOV_P            R14, 0, R7, R0, R0   # 0x38ca
        ADDI             R2, R3, 1   # 0x38ce
        FSUB             R3, R2, R3, R0   # 0x38d2
        C_FMUL           R3, R5   # 0x38d6
        C_MOV            R7, R14   # 0x38d8
        MOV_P            R7, 1, R2, R0, R0   # 0x38da
        FFMA_F0          R3, R9, R3, R1   # 0x38de
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x38e2
        C_MOV            R13, R14   # 0x38e6
        MOV_P            R13, 0, R7, R0, R0   # 0x38e8
        MOVI             R5, 0   # 0x38ec
        SETP_LT_F_NP     P0, R0, R5, R3   # 0x38f0
        MOV_P            R13, 0, R2, R0, R0   # 0x38f4
        SETP_LT_F_NP     P0, R0, R5, R1   # 0x38f8
        MOV_P            R14, 0, R13, R0, R0   # 0x38fc
        SHRI             R1, R10, 23   # 0x3900
        MOVI             R2, 0   # 0x3904
        MOVI             R7, 24   # 0x3908
        LD_PRED_LOCAL    1, 32   # 0x390c
        MOV_P            R2, 0, R7, R0, R0   # 0x3910
        SUB              R1, R2, R1, R0   # 0x3914
        SHRI             R2, R12, 23   # 0x3918
        MOVI             R3, 0   # 0x391c
        MOV_P            R3, 2, R7, R0, R0   # 0x3920
        C_SUB            R2, R3   # 0x3924
        ADD              R1, R2, R1, R0   # 0x3926
        SHRI             R2, R14, 23   # 0x392a
        ADD              R1, R2, R1, R0   # 0x392e
        MOVI             R10, 1   # 0x3932
        SUB              R2, R10, R1, R0   # 0x3936
        SETP_LT_NP       P0, R0, R7, R2   # 0x393a
        ST_PRED_LOCAL    1, 32   # 0x393e
        MOV_P            R2, 0, R7, R0, R0   # 0x3942
        FFMA_F0          R3, R9, R14, R11   # 0x3946
        MOVI48           R7, 8388607   # 0x394a
        AND              R7, R14, R7, R0   # 0x3950
        ADDI             R9, R2, -1   # 0x3954
        SHL              R9, R10, R9, R0   # 0x3958
        C_SHL            R10, R2   # 0x395c
        ADDI             R10, R10, -1   # 0x395e
        MOVI48           R11, 8388608   # 0x3962
        OR               R11, R7, R11, R0   # 0x3968
        AND              R10, R11, R10, R0   # 0x396c
        SETP_LT_U_NP     P0, R0, R9, R10   # 0x3970
        ST_PRED_LOCAL    1, 200   # 0x3974
        SETP_EQ_NP       P0, R0, R10, R9   # 0x3978
        ST_PRED_LOCAL    1, 204   # 0x397c
        SHR              R9, R11, R2, R0   # 0x3980
        ANDI             R2, R9, 1   # 0x3984
        SETP_NE_NPI      P0, R0, R2, 0   # 0x3988
        SETP_LT_F_NP     P1, R0, R5, R3   # 0x398c
        SETP_EQ_F_NPI    P2, R0, R3, 0   # 0x3990
        PAND             P0, 2, 0   # 0x3994
        POR              P0, 1, 0   # 0x3996
        LD_PRED_LOCAL    2, 200   # 0x3998
        PAND             P0, 1, 0   # 0x399c
        ADDI             R1, R1, -127   # 0x399e
        SHLI             R2, R1, 23   # 0x39a2
        C_OR             R2, R7   # 0x39a6
        LD_PRED_LOCAL    2, 196   # 0x39a8
        POR              P0, 1, 0   # 0x39ac
        C_ADD            R2, R6   # 0x39ae
        ADDI_P           R9, 0, R9, 1   # 0x39b0
        LD_PRED_LOCAL    1, 32   # 0x39b4
        MOV_P            R9, 0, R5, R0, R0   # 0x39b8
        MOVI48           R3, 4294967169   # 0x39bc
        SETP_LT_NP       P0, R0, R3, R1   # 0x39c2
        MOV_P            R9, 0, R2, R0, R0   # 0x39c6
        MOVI             R2, 127   # 0x39ca
        SETP_LT_NP       P0, R0, R2, R1   # 0x39ce
        MOVI48           R3, 2139095040   # 0x39d2
        MOV_P            R9, 0, R3, R0, R0   # 0x39d8
        SETP_EQ_NP       P0, R0, R4, R3   # 0x39dc
        MOV_P            R9, 0, R5, R0, R0   # 0x39e0
        SETP_EQ_NPI      P1, R0, R0, 0   # 0x39e4
        MOV_P            R9, 1, R5, R0, R0   # 0x39e8
        LD_LOCAL         R1, 40   # 0x39ec
        XOR              R1, R8, R1, R0   # 0x39f0
        MOVI48           R2, 2147483648   # 0x39f4
        C_AND            R1, R2   # 0x39fa
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x39fc
        MOV_P            R9, 1, R3, R0, R0   # 0x3a00
        SETP_EQ_NP       P1, R0, R0, R3   # 0x3a04
        MOV_P            R9, 1, R3, R0, R0   # 0x3a08
        OR               R7, R9, R1, R0   # 0x3a0c
        C_MOV            R1, R7   # 0x3a10
        MOVI48           R2, 2147483647   # 0x3a12
        MOV_P            R1, 0, R2, R0, R0   # 0x3a18
        MOV_P            R7, 1, R1, R0, R0   # 0x3a1c
        OR               R1, R0, R4, R0   # 0x3a20
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x3a24
        SETP_LT_U_NP     P1, R0, R3, R4   # 0x3a28
        SETP_EQ_NPI      P2, R0, R1, 0   # 0x3a2c
        MOVI48           R0, 2147483647   # 0x3a30
        MOV_P            R7, 2, R0, R0, R0   # 0x3a36
        MOV_P            R7, 1, R0, R0, R0   # 0x3a3a
        MOV_P            R7, 0, R0, R0, R0   # 0x3a3e
        LD_LOCAL         R8, 36   # 0x3a42
        LD_LOCAL         R6, 28   # 0x3a46
        LD_LOCAL         R4, 24   # 0x3a4a
        MOVI48           R14, 1266679808   # 0x3a4e
L3a54:  LD_LOCAL         R0, 136   # 0x3a54
        C_FMUL           R0, R7   # 0x3a58
        ST_LOCAL         R0, 136   # 0x3a5a
        LD_LOCAL         R0, 132   # 0x3a5e
        C_FMUL           R0, R7   # 0x3a62
        ST_LOCAL         R0, 132   # 0x3a64
        LD_LOCAL         R0, 128   # 0x3a68
        C_FMUL           R0, R7   # 0x3a6c
        ST_LOCAL         R0, 128   # 0x3a6e
        MOVI             R11, 0   # 0x3a72
        MOVI48           R5, 1065353216   # 0x3a76
        LD_LOCAL         R13, 84   # 0x3a7c
        LD_LOCAL         R1, 68   # 0x3a80
        LD_LOCAL         R7, 108   # 0x3a84
        LD_LOCAL         R2, 104   # 0x3a88
        LD_LOCAL         R3, 148   # 0x3a8c
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3a90
        BRA_PRED         0, L3a9c   # 0x3a94
L3a98:  MOVI             R11, 0   # 0x3a98
L3a9c:  ST_LOCAL         R8, 36   # 0x3a9c
        C_MOV            R3, R6   # 0x3aa0
        ST_LOCAL         R4, 24   # 0x3aa2
L3aa6:  ST_LOCAL         R13, 84   # 0x3aa6
        LD_LOCAL         R0, 100   # 0x3aaa
        C_FADD           R0, R2   # 0x3aae
        ST_LOCAL         R0, 100   # 0x3ab0
        LD_LOCAL         R0, 96   # 0x3ab4
        C_FADD           R0, R1   # 0x3ab8
        ST_LOCAL         R0, 96   # 0x3aba
        LD_LOCAL         R0, 92   # 0x3abe
        C_FADD           R0, R7   # 0x3ac2
        ST_LOCAL         R0, 92   # 0x3ac4
        ORI              R0, R11, 4   # 0x3ac8
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x3acc
        BRA_PRED         4, L00a2   # 0x3ad0
        LD_LOCAL         R0, 88   # 0x3ad4
        C_ADDI           R0, 1   # 0x3ad8
        ST_LOCAL         R0, 88   # 0x3ada
        SETP_NE_NPI      P0, R0, R0, 8   # 0x3ade
        BRA_PRED         0, L0984   # 0x3ae2
        BRA              L00a2   # 0x3ae6
L3aea:  LD_LOCAL         R0, 192   # 0x3aea
        SETP_LT_NPI      P0, R0, R0, 2   # 0x3aee
        BRA_PRED         0, L753c   # 0x3af2
        MOVI             R5, 1   # 0x3af6
        LD_LOCAL         R0, 180   # 0x3afa
        CVT_F32_S32      R0, R0, R0, R0   # 0x3afe
        ST_LOCAL         R0, 156   # 0x3b02
        LD_LOCAL         R0, 168   # 0x3b06
        CVT_F32_S32      R0, R0, R0, R0   # 0x3b0a
        ST_LOCAL         R0, 160   # 0x3b0e
        MOVI48           R10, 2147483647   # 0x3b12
        MOVI48           R8, 1065353216   # 0x3b18
        MOVI             R0, 1   # 0x3b1e
        ST_LOCAL         R0, 184   # 0x3b22
        LD_LOCAL         R1, 188   # 0x3b26
        C_BRA            L3b56   # 0x3b2a
L3b2c:  LD_LOCAL         R0, 60   # 0x3b2c
        LD_LOCAL         R1, 44   # 0x3b30
        ADD              R0, R1, R0, R0   # 0x3b34
        ST_LOCAL         R0, 60   # 0x3b38
        LD_LOCAL         R1, 184   # 0x3b3c
        C_ADDI           R1, 1   # 0x3b40
        LD_LOCAL         R0, 192   # 0x3b42
        ST_LOCAL         R1, 184   # 0x3b46
        SETP_NE_NP       P0, R0, R1, R0   # 0x3b4a
        LD_LOCAL         R1, 188   # 0x3b4e
        BRA_PRED         4, L7540   # 0x3b52
L3b56:  SETP_LE_NP       P0, R0, R2, R1   # 0x3b56
        MOVI             R0, 0   # 0x3b5a
        ST_LOCAL         R0, 44   # 0x3b5e
        BRA_PRED         0, L3b2c   # 0x3b62
        MOVI             R0, 6271   # 0x3b66
        LD_LOCAL         R1, 184   # 0x3b6a
        MUL_LO           R0, R1, R0, R0   # 0x3b6e
        C_ADDI           R0, 1   # 0x3b72
        ST_LOCAL         R0, 180   # 0x3b74
        LD_LOCAL         R9, 188   # 0x3b78
        MOVI             R0, 0   # 0x3b7c
        ST_LOCAL         R0, 44   # 0x3b80
        C_BRA            L3bcc   # 0x3b84
L3b86:  MOVI             R0, 2   # 0x3b86
        LD_GLOBAL        R0, R0, 36   # 0x3b8a
        MOVI             R1, 12   # 0x3b8e
        LD_LOCAL         R9, 164   # 0x3b92
        MAD_ACC          R0, R9, R1   # 0x3b96
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x3b98
        C_FADD           R4, R1   # 0x3b9c
        ST_GLOBAL_SLOT   R4, 0, R0, 0, 0   # 0x3b9e
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 4   # 0x3ba2
        C_FADD           R3, R1   # 0x3ba6
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 4   # 0x3ba8
        LD_GLOBAL_SLOT   R1, 0, R0, 0, 8   # 0x3bac
        C_FADD           R2, R1   # 0x3bb0
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 8   # 0x3bb2
        LD_LOCAL         R0, 172   # 0x3bb6
        C_ADD            R9, R0   # 0x3bba
        LD_LOCAL         R2, 176   # 0x3bbc
        SETP_LT_NP       P0, R0, R9, R2   # 0x3bc0
        MOVI             R5, 1   # 0x3bc4
        BRA_PRED         4, L3b2c   # 0x3bc8
L3bcc:  LD_LOCAL         R11, 168   # 0x3bcc
        SRAI             R0, R11, 31   # 0x3bd0
        XOR              R1, R11, R0, R0   # 0x3bd4
        SUB              R0, R1, R0, R0   # 0x3bd8
        SRAI             R1, R9, 31   # 0x3bdc
        XOR              R2, R9, R1, R0   # 0x3be0
        SUB              R1, R2, R1, R0   # 0x3be4
        RCP_U32          R2, R0, R0, R0   # 0x3be8
        MUL_LO           R3, R2, R0, R0   # 0x3bec
        C_NEG            R3, R3   # 0x3bf0
        MUL_HI_U         R3, R2, R3, R0   # 0x3bf2
        C_ADD            R2, R3   # 0x3bf6
        MUL_HI_U         R4, R1, R2, R0   # 0x3bf8
        MUL_LO           R2, R4, R0, R0   # 0x3bfc
        C_SUB            R1, R2   # 0x3c00
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3c02
        ADDI             R2, R4, 1   # 0x3c06
        MOV_P            R4, 0, R2, R0, R0   # 0x3c0a
        SUB              R2, R1, R0, R0   # 0x3c0e
        MOV_P            R1, 0, R2, R0, R0   # 0x3c12
        SETP_LE_U_NP     P0, R0, R0, R1   # 0x3c16
        ADDI             R0, R4, 1   # 0x3c1a
        MOV_P            R4, 0, R0, R0, R0   # 0x3c1e
        XOR              R0, R9, R11, R0   # 0x3c22
        SETP_LT_NPI      P0, R0, R0, 0   # 0x3c26
        C_NEG            R0, R4   # 0x3c2a
        MOV_P            R4, 0, R0, R0, R0   # 0x3c2c
        MOVI             R0, 9781   # 0x3c30
        LD_LOCAL         R1, 180   # 0x3c34
        MADLO            R0, R9, R0, R1   # 0x3c38
        SHRI             R1, R0, 16   # 0x3c3c
        C_XOR            R0, R1   # 0x3c40
        XORI             R0, R0, 61   # 0x3c42
        MULI             R0, R0, 9   # 0x3c46
        C_MOV            R1, R0   # 0x3c4a
        C_SHRI           R1, 4   # 0x3c4c
        XOR              R0, R1, R0, R0   # 0x3c4e
        MOVI48           R1, 668265261   # 0x3c52
        C_MUL_LO         R0, R1   # 0x3c58
        C_MOV            R1, R0   # 0x3c5a
        C_SHRI           R1, 15   # 0x3c5c
        XOR              R0, R1, R0, R0   # 0x3c5e
        SETP_LT_U_NP     P0, R0, R5, R0   # 0x3c62
        MOVI             R1, 1   # 0x3c66
        MOV_P            R1, 0, R0, R0, R0   # 0x3c6a
        LD_LOCAL         R2, 156   # 0x3c6e
        FABS_F0          R0, R2, R0, R0   # 0x3c72
        MOVI48           R6, 1266679808   # 0x3c76
        C_FMUL           R0, R6   # 0x3c7c
        AND              R3, R2, R10, R0   # 0x3c7e
        ST_LOCAL         R3, 12   # 0x3c82
        MOVI48           R12, 8388608   # 0x3c86
        SETP_LT_U_NP     P0, R0, R3, R12   # 0x3c8c
        ST_PRED_LOCAL    1, 32   # 0x3c90
        MOV_P            R3, 0, R0, R0, R0   # 0x3c94
        ST_LOCAL         R3, 36   # 0x3c98
        MOVI48           R0, 8388607   # 0x3c9c
        AND              R0, R3, R0, R0   # 0x3ca2
        OR               R3, R0, R8, R0   # 0x3ca6
        RCP_F32          R0, R3, R0, R0   # 0x3caa
        FNEG_F0          R7, R3, R0, R0   # 0x3cae
        MOVI48           R5, 1065353216   # 0x3cb2
        FFMA_F0          R2, R7, R0, R5   # 0x3cb8
        FFMA_ACC_F0      R0, R0, R2   # 0x3cbc
        C_MOV            R2, R1   # 0x3cbe
        C_SHLI           R2, 13   # 0x3cc0
        XOR              R1, R2, R1, R0   # 0x3cc2
        FFMA_F0          R2, R7, R0, R5   # 0x3cc6
        FFMA_ACC_F0      R0, R0, R2   # 0x3cca
        SHRI             R2, R1, 17   # 0x3ccc
        XOR              R1, R2, R1, R0   # 0x3cd0
        C_MOV            R2, R1   # 0x3cd4
        C_SHLI           R2, 5   # 0x3cd6
        C_XOR            R2, R1   # 0x3cd8
        C_MOV            R1, R2   # 0x3cda
        C_SHLI           R1, 13   # 0x3cdc
        C_XOR            R1, R2   # 0x3cde
        SHRI             R5, R1, 17   # 0x3ce0
        XOR              R1, R5, R1, R0   # 0x3ce4
        C_MOV            R5, R1   # 0x3ce8
        C_SHLI           R5, 5   # 0x3cea
        XOR              R1, R5, R1, R0   # 0x3cec
        ST_LOCAL         R1, 140   # 0x3cf0
        C_SHRI           R1, 8   # 0x3cf4
        CVT_F32_U32      R5, R1, R0, R0   # 0x3cf6
        MOVI48           R1, 864026624   # 0x3cfa
        C_FMUL           R5, R1   # 0x3d00
        CVT_F32_S32      R1, R4, R0, R0   # 0x3d02
        C_FADD           R5, R1   # 0x3d06
        ST_LOCAL         R5, 24   # 0x3d08
        FABS_F0          R1, R5, R0, R0   # 0x3d0c
        C_FMUL           R1, R6   # 0x3d10
        AND              R13, R5, R10, R0   # 0x3d12
        ST_LOCAL         R13, 20   # 0x3d16
        SETP_LT_U_NP     P0, R0, R13, R12   # 0x3d1a
        ST_PRED_LOCAL    1, 208   # 0x3d1e
        MOV_P            R13, 0, R1, R0, R0   # 0x3d22
        MOVI48           R14, 8388607   # 0x3d26
        AND              R1, R13, R14, R0   # 0x3d2c
        OR               R12, R1, R8, R0   # 0x3d30
        C_MOV            R1, R12   # 0x3d34
        C_FMUL           R1, R0   # 0x3d36
        FFMA_F0          R5, R7, R1, R12   # 0x3d38
        FFMA_ACC_F0      R1, R5, R0   # 0x3d3c
        LD_LOCAL         R5, 160   # 0x3d3e
        FABS_F0          R0, R5, R0, R0   # 0x3d42
        C_FMUL           R0, R6   # 0x3d46
        AND              R6, R5, R10, R0   # 0x3d48
        ST_LOCAL         R6, 16   # 0x3d4c
        MOVI48           R5, 8388608   # 0x3d50
        SETP_LT_U_NP     P0, R0, R6, R5   # 0x3d56
        ST_PRED_LOCAL    1, 200   # 0x3d5a
        MOV_P            R6, 0, R0, R0, R0   # 0x3d5e
        ST_LOCAL         R6, 40   # 0x3d62
        AND              R0, R6, R14, R0   # 0x3d66
        OR               R6, R0, R8, R0   # 0x3d6a
        RCP_F32          R5, R6, R0, R0   # 0x3d6e
        FNEG_F0          R8, R6, R0, R0   # 0x3d72
        MOVI48           R0, 1065353216   # 0x3d76
        FFMA_F0          R10, R8, R5, R0   # 0x3d7c
        FFMA_ACC_F0      R5, R5, R10   # 0x3d80
        FFMA_F0          R10, R8, R5, R0   # 0x3d82
        MOVI48           R0, 1266679808   # 0x3d86
        FFMA_F0          R14, R5, R10, R5   # 0x3d8c
        C_SHRI           R2, 8   # 0x3d90
        CVT_F32_U32      R5, R2, R0, R0   # 0x3d92
        MOVI48           R2, 864026624   # 0x3d96
        C_FMUL           R5, R2   # 0x3d9c
        MUL_LO           R2, R4, R11, R0   # 0x3d9e
        ST_LOCAL         R9, 164   # 0x3da2
        SUB              R2, R9, R2, R0   # 0x3da6
        CVT_F32_S32      R2, R2, R0, R0   # 0x3daa
        C_FADD           R5, R2   # 0x3dae
        FABS_F0          R2, R5, R0, R0   # 0x3db0
        C_FMUL           R2, R0   # 0x3db4
        MOVI48           R0, 2147483647   # 0x3db6
        AND              R11, R5, R0, R0   # 0x3dbc
        ST_LOCAL         R11, 28   # 0x3dc0
        MOVI48           R0, 8388608   # 0x3dc4
        SETP_LT_U_NP     P0, R0, R11, R0   # 0x3dca
        ST_PRED_LOCAL    1, 204   # 0x3dce
        MOV_P            R11, 0, R2, R0, R0   # 0x3dd2
        MOVI48           R0, 8388607   # 0x3dd6
        AND              R2, R11, R0, R0   # 0x3ddc
        MOVI48           R0, 1065353216   # 0x3de0
        OR               R0, R2, R0, R0   # 0x3de6
        C_MOV            R2, R0   # 0x3dea
        C_FMUL           R2, R14   # 0x3dec
        FFMA_F0          R4, R8, R2, R0   # 0x3dee
        C_MOV            R9, R0   # 0x3df2
        ST_LOCAL         R9, 48   # 0x3df4
        FFMA_F0          R14, R4, R14, R2   # 0x3df8
        ADDI             R4, R1, -1   # 0x3dfc
        FSUB             R0, R1, R4, R0   # 0x3e00
        MOVI48           R2, 1056964608   # 0x3e04
        C_FMUL           R0, R2   # 0x3e0a
        FFMA_F0          R2, R7, R1, R12   # 0x3e0c
        FFMA_F0          R0, R3, R0, R2   # 0x3e10
        ANDI             R3, R1, 1   # 0x3e14
        SETP_NE_NPI      P2, R0, R3, 0   # 0x3e18
        C_MOV            R3, R1   # 0x3e1c
        MOV_P            R3, 2, R4, R0, R0   # 0x3e1e
        SETP_EQ_F_NPI    P1, R0, R0, 0   # 0x3e22
        C_MOV            R10, R1   # 0x3e26
        MOV_P            R10, 1, R3, R0, R0   # 0x3e28
        SETP_LT_F_NPI    P1, R0, R0, 0   # 0x3e2c
        MOV_P            R10, 1, R4, R0, R0   # 0x3e30
        ADDI             R0, R14, -1   # 0x3e34
        FSUB             R4, R14, R0, R0   # 0x3e38
        MOVI48           R3, 1056964608   # 0x3e3c
        C_FMUL           R4, R3   # 0x3e42
        FFMA_F0          R3, R8, R14, R9   # 0x3e44
        FFMA_F0          R4, R6, R4, R3   # 0x3e48
        ANDI             R6, R14, 1   # 0x3e4c
        SETP_NE_NPI      P1, R0, R6, 0   # 0x3e50
        C_MOV            R6, R14   # 0x3e54
        MOV_P            R6, 1, R0, R0, R0   # 0x3e56
        SETP_EQ_F_NPI    P0, R0, R4, 0   # 0x3e5a
        C_MOV            R9, R14   # 0x3e5e
        MOV_P            R9, 0, R6, R0, R0   # 0x3e60
        SETP_LT_F_NPI    P0, R0, R4, 0   # 0x3e64
        MOV_P            R9, 0, R0, R0, R0   # 0x3e68
        SETP_LT_F_NPI    P0, R0, R2, 0   # 0x3e6c
        C_MOV            R0, R1   # 0x3e70
        MOV_P            R0, 0, R10, R0, R0   # 0x3e72
        ADDI             R4, R1, 1   # 0x3e76
        FSUB             R1, R4, R1, R0   # 0x3e7a
        C_MOV            R6, R0   # 0x3e7e
        MOV_P            R6, 2, R4, R0, R0   # 0x3e80
        MOVI48           R10, 1056964608   # 0x3e84
        C_FMUL           R1, R10   # 0x3e8a
        FFMA_F0          R1, R7, R1, R2   # 0x3e8c
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x3e90
        C_MOV            R10, R0   # 0x3e94
        MOV_P            R10, 0, R6, R0, R0   # 0x3e96
        MOVI             R6, 0   # 0x3e9a
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x3e9e
        MOV_P            R10, 0, R4, R0, R0   # 0x3ea2
        SETP_LT_F_NPI    P0, R0, R3, 0   # 0x3ea6
        C_MOV            R1, R14   # 0x3eaa
        MOV_P            R1, 0, R9, R0, R0   # 0x3eac
        ADDI             R4, R14, 1   # 0x3eb0
        FSUB             R6, R4, R14, R0   # 0x3eb4
        C_MOV            R9, R1   # 0x3eb8
        MOV_P            R9, 1, R4, R0, R0   # 0x3eba
        MOVI48           R14, 1056964608   # 0x3ebe
        C_FMUL           R6, R14   # 0x3ec4
        FFMA_F0          R6, R8, R6, R3   # 0x3ec6
        SETP_EQ_F_NPI    P0, R0, R6, 0   # 0x3eca
        C_MOV            R14, R1   # 0x3ece
        MOV_P            R14, 0, R9, R0, R0   # 0x3ed0
        MOVI             R9, 0   # 0x3ed4
        SETP_LT_F_NP     P0, R0, R9, R6   # 0x3ed8
        MOV_P            R14, 0, R4, R0, R0   # 0x3edc
        SETP_LT_F_NP     P0, R0, R9, R2   # 0x3ee0
        MOV_P            R0, 0, R10, R0, R0   # 0x3ee4
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x3ee8
        MOV_P            R1, 0, R14, R0, R0   # 0x3eec
        LD_LOCAL         R2, 36   # 0x3ef0
        SHRI             R2, R2, 23   # 0x3ef4
        MOVI             R3, 0   # 0x3ef8
        MOVI             R9, 24   # 0x3efc
        LD_PRED_LOCAL    1, 32   # 0x3f00
        MOV_P            R3, 0, R9, R0, R0   # 0x3f04
        SUB              R2, R3, R2, R0   # 0x3f08
        SHRI             R3, R13, 23   # 0x3f0c
        MOVI             R4, 0   # 0x3f10
        LD_PRED_LOCAL    1, 208   # 0x3f14
        MOV_P            R4, 0, R9, R0, R0   # 0x3f18
        C_SUB            R3, R4   # 0x3f1c
        ADD              R2, R3, R2, R0   # 0x3f1e
        SHRI             R3, R0, 23   # 0x3f22
        ADD              R2, R3, R2, R0   # 0x3f26
        FFMA_F0          R3, R7, R0, R12   # 0x3f2a
        MOVI48           R10, 8388608   # 0x3f2e
        MOVI             R7, 1   # 0x3f34
        SUB              R4, R7, R2, R0   # 0x3f38
        SETP_LT_NP       P0, R0, R9, R4   # 0x3f3c
        ST_PRED_LOCAL    1, 32   # 0x3f40
        MOV_P            R4, 0, R9, R0, R0   # 0x3f44
        ADDI             R6, R4, -1   # 0x3f48
        SHL              R6, R7, R6, R0   # 0x3f4c
        C_SHL            R7, R4   # 0x3f50
        ADDI             R7, R7, -1   # 0x3f52
        MOVI48           R14, 8388607   # 0x3f56
        C_AND            R0, R14   # 0x3f5c
        OR               R9, R0, R10, R0   # 0x3f5e
        MOVI48           R13, 8388608   # 0x3f62
        AND              R7, R9, R7, R0   # 0x3f68
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x3f6c
        ST_PRED_LOCAL    1, 208   # 0x3f70
        SETP_EQ_NP       P2, R0, R7, R6   # 0x3f74
        SHR              R6, R9, R4, R0   # 0x3f78
        ANDI             R4, R6, 1   # 0x3f7c
        SETP_NE_NPI      P0, R0, R4, 0   # 0x3f80
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x3f84
        PAND             P0, 1, 0   # 0x3f88
        MOVI             R4, 0   # 0x3f8a
        SETP_LT_F_NP     P1, R0, R4, R3   # 0x3f8e
        POR              P0, 1, 0   # 0x3f92
        PAND             P0, 2, 0   # 0x3f94
        ADDI             R2, R2, -127   # 0x3f96
        SHLI             R3, R2, 23   # 0x3f9a
        OR               R0, R3, R0, R0   # 0x3f9e
        LD_PRED_LOCAL    2, 204   # 0x3fa2
        POR              P0, 1, 0   # 0x3fa6
        ADDI_P           R6, 0, R6, 1   # 0x3fa8
        LD_PRED_LOCAL    1, 32   # 0x3fac
        MOV_P            R6, 0, R4, R0, R0   # 0x3fb0
        MOVI48           R3, 1065353216   # 0x3fb4
        C_ADD            R0, R3   # 0x3fba
        MOVI48           R3, 4294967169   # 0x3fbc
        SETP_LT_NP       P0, R0, R3, R2   # 0x3fc2
        MOVI48           R12, 4294967169   # 0x3fc6
        MOV_P            R6, 0, R0, R0, R0   # 0x3fcc
        LD_LOCAL         R0, 40   # 0x3fd0
        SHRI             R0, R0, 23   # 0x3fd4
        MOVI             R3, 0   # 0x3fd8
        MOVI             R9, 24   # 0x3fdc
        LD_PRED_LOCAL    1, 200   # 0x3fe0
        MOV_P            R3, 0, R9, R0, R0   # 0x3fe4
        SUB              R0, R3, R0, R0   # 0x3fe8
        SHRI             R3, R11, 23   # 0x3fec
        LD_PRED_LOCAL    1, 204   # 0x3ff0
        MOV_P            R4, 0, R9, R0, R0   # 0x3ff4
        C_SUB            R3, R4   # 0x3ff8
        ADD              R0, R3, R0, R0   # 0x3ffa
        SHRI             R3, R1, 23   # 0x3ffe
        C_ADD            R3, R0   # 0x4002
        LD_LOCAL         R0, 48   # 0x4004
        FFMA_F0          R4, R8, R1, R0   # 0x4008
        MOVI             R8, 1   # 0x400c
        SUB              R0, R8, R3, R0   # 0x4010
        SETP_LT_NP       P0, R0, R9, R0   # 0x4014
        ST_PRED_LOCAL    1, 32   # 0x4018
        MOV_P            R0, 0, R9, R0, R0   # 0x401c
        ADDI             R7, R0, -1   # 0x4020
        SHL              R7, R8, R7, R0   # 0x4024
        C_SHL            R8, R0   # 0x4028
        ADDI             R8, R8, -1   # 0x402a
        C_AND            R1, R14   # 0x402e
        OR               R9, R1, R13, R0   # 0x4030
        AND              R8, R9, R8, R0   # 0x4034
        SETP_LT_U_NP     P0, R0, R7, R8   # 0x4038
        ST_PRED_LOCAL    1, 200   # 0x403c
        MOVI48           R10, 2147483647   # 0x4040
        SETP_EQ_NP       P2, R0, R8, R7   # 0x4046
        SHR              R0, R9, R0, R0   # 0x404a
        ANDI             R7, R0, 1   # 0x404e
        SETP_NE_NPI      P0, R0, R7, 0   # 0x4052
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x4056
        PAND             P0, 1, 0   # 0x405a
        MOVI             R9, 0   # 0x405c
        SETP_LT_F_NP     P1, R0, R9, R4   # 0x4060
        POR              P0, 1, 0   # 0x4064
        PAND             P0, 2, 0   # 0x4066
        ADDI             R3, R3, -127   # 0x4068
        SHLI             R4, R3, 23   # 0x406c
        OR               R1, R4, R1, R0   # 0x4070
        LD_PRED_LOCAL    2, 196   # 0x4074
        POR              P0, 1, 0   # 0x4078
        ADDI_P           R0, 0, R0, 1   # 0x407a
        LD_PRED_LOCAL    1, 32   # 0x407e
        MOV_P            R0, 0, R9, R0, R0   # 0x4082
        MOVI48           R4, 1065353216   # 0x4086
        C_ADD            R1, R4   # 0x408c
        SETP_LT_NP       P0, R0, R12, R3   # 0x408e
        MOV_P            R0, 0, R1, R0, R0   # 0x4092
        LD_LOCAL         R1, 156   # 0x4096
        LD_LOCAL         R4, 24   # 0x409a
        XOR              R1, R4, R1, R0   # 0x409e
        MOVI             R4, 127   # 0x40a2
        SETP_LT_NP       P0, R0, R4, R2   # 0x40a6
        MOVI             R8, 127   # 0x40aa
        MOVI48           R13, 2139095040   # 0x40ae
        MOV_P            R6, 0, R13, R0, R0   # 0x40b4
        LD_LOCAL         R4, 12   # 0x40b8
        SETP_EQ_NP       P0, R0, R4, R13   # 0x40bc
        MOV_P            R6, 0, R9, R0, R0   # 0x40c0
        LD_LOCAL         R7, 20   # 0x40c4
        SETP_EQ_NPI      P1, R0, R7, 0   # 0x40c8
        MOV_P            R6, 1, R9, R0, R0   # 0x40cc
        MOVI             R11, 0   # 0x40d0
        SETP_EQ_NPI      P1, R0, R4, 0   # 0x40d4
        MOV_P            R6, 1, R13, R0, R0   # 0x40d8
        MOVI48           R2, 2147483648   # 0x40dc
        C_AND            R1, R2   # 0x40e2
        MOVI48           R9, 2147483648   # 0x40e4
        SETP_EQ_NP       P1, R0, R7, R13   # 0x40ea
        MOV_P            R6, 1, R13, R0, R0   # 0x40ee
        OR               R1, R6, R1, R0   # 0x40f2
        C_MOV            R2, R1   # 0x40f6
        MOV_P            R2, 0, R10, R0, R0   # 0x40f8
        MOV_P            R1, 1, R2, R0, R0   # 0x40fc
        LD_LOCAL         R2, 160   # 0x4100
        XOR              R2, R5, R2, R0   # 0x4104
        SETP_LT_NP       P0, R0, R8, R3   # 0x4108
        MOV_P            R0, 0, R13, R0, R0   # 0x410c
        LD_LOCAL         R5, 16   # 0x4110
        SETP_EQ_NP       P0, R0, R5, R13   # 0x4114
        MOV_P            R0, 0, R11, R0, R0   # 0x4118
        LD_LOCAL         R6, 28   # 0x411c
        SETP_EQ_NPI      P1, R0, R6, 0   # 0x4120
        MOV_P            R0, 1, R11, R0, R0   # 0x4124
        SETP_EQ_NPI      P1, R0, R5, 0   # 0x4128
        MOV_P            R0, 1, R13, R0, R0   # 0x412c
        C_AND            R2, R9   # 0x4130
        SETP_EQ_NP       P1, R0, R6, R13   # 0x4132
        MOV_P            R0, 1, R13, R0, R0   # 0x4136
        OR               R11, R0, R2, R0   # 0x413a
        C_MOV            R0, R11   # 0x413e
        MOV_P            R0, 0, R10, R0, R0   # 0x4140
        MOV_P            R11, 1, R0, R0, R0   # 0x4144
        OR               R0, R7, R4, R0   # 0x4148
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x414c
        MOV_P            R1, 0, R10, R0, R0   # 0x4150
        SETP_LT_U_NP     P0, R0, R13, R4   # 0x4154
        MOV_P            R1, 0, R10, R0, R0   # 0x4158
        SETP_LT_U_NP     P0, R0, R13, R7   # 0x415c
        MOV_P            R1, 0, R10, R0, R0   # 0x4160
        OR               R0, R6, R5, R0   # 0x4164
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x4168
        MOV_P            R11, 0, R10, R0, R0   # 0x416c
        SETP_LT_U_NP     P0, R0, R13, R5   # 0x4170
        MOV_P            R11, 0, R10, R0, R0   # 0x4174
        SETP_LT_U_NP     P0, R0, R13, R6   # 0x4178
        MOV_P            R11, 0, R10, R0, R0   # 0x417c
        C_FADD           R11, R11   # 0x4180
        MOVI48           R0, 3212836864   # 0x4182
        C_FADD           R11, R0   # 0x4188
        C_FADD           R1, R1   # 0x418a
        MOVI48           R2, 1065353216   # 0x418c
        FSUB             R12, R2, R1, R0   # 0x4192
        MOVI48           R0, 1056964608   # 0x4196
        C_FMUL           R12, R0   # 0x419c
        C_FMUL           R11, R0   # 0x419e
        MOVI48           R14, 1056964608   # 0x41a0
        C_MOV            R0, R11   # 0x41a6
        C_FMUL           R0, R0   # 0x41a8
        FFMA_F0          R1, R12, R12, R0   # 0x41aa
        C_FADD           R1, R2   # 0x41ae
        C_MOV            R0, R1   # 0x41b0
        MOVI48           R9, 1266679808   # 0x41b2
        C_FMUL           R0, R9   # 0x41b8
        MOVI48           R8, 8388608   # 0x41ba
        SETP_LT_U_NP     P0, R0, R1, R8   # 0x41c0
        C_MOV            R2, R1   # 0x41c4
        MOV_P            R2, 0, R0, R0, R0   # 0x41c6
        MOVI             R0, 0   # 0x41ca
        MOVI             R3, 24   # 0x41ce
        MOV_P            R0, 0, R3, R0, R0   # 0x41d2
        SHRI             R3, R2, 23   # 0x41d6
        SUB              R0, R3, R0, R0   # 0x41da
        MOVI48           R7, 8388607   # 0x41de
        C_AND            R2, R7   # 0x41e4
        ADDI             R0, R0, -127   # 0x41e6
        ANDI             R3, R0, 1   # 0x41ea
        SHLI             R3, R3, 23   # 0x41ee
        OR               R2, R3, R2, R0   # 0x41f2
        MOVI48           R3, 1065353216   # 0x41f6
        C_ADD            R2, R3   # 0x41fc
        RSQRT_F32        R3, R2, R0, R0   # 0x41fe
        C_MOV            R4, R2   # 0x4202
        C_FMUL           R4, R3   # 0x4204
        C_FMUL           R3, R14   # 0x4206
        FNEG_F0          R5, R4, R0, R0   # 0x4208
        FFMA_F0          R5, R5, R3, R14   # 0x420c
        FFMA_ACC_F0      R4, R4, R5   # 0x4210
        FNEG_F0          R6, R4, R0, R0   # 0x4212
        FFMA_ACC_F0      R2, R6, R4   # 0x4216
        FFMA_ACC_F0      R3, R3, R5   # 0x4218
        FFMA_F0          R2, R2, R3, R4   # 0x421a
        ANDI             R0, R0, 1022   # 0x421e
        SHLI             R0, R0, 22   # 0x4222
        ADD              R0, R2, R0, R0   # 0x4226
        SETP_EQ_NP       P0, R0, R1, R13   # 0x422a
        MOV_P            R0, 0, R1, R0, R0   # 0x422e
        AND              R2, R1, R10, R0   # 0x4232
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x4236
        MOV_P            R0, 0, R1, R0, R0   # 0x423a
        SETP_LT_NPI      P0, R0, R1, 0   # 0x423e
        C_MOV            R1, R0   # 0x4242
        MOV_P            R1, 0, R10, R0, R0   # 0x4244
        SETP_NE_NPI      P0, R0, R2, 0   # 0x4248
        MOV_P            R0, 0, R1, R0, R0   # 0x424c
        SETP_LT_U_NP     P0, R0, R13, R2   # 0x4250
        MOV_P            R0, 0, R10, R0, R0   # 0x4254
        AND              R1, R0, R10, R0   # 0x4258
        C_MOV            R2, R1   # 0x425c
        C_FMUL           R2, R9   # 0x425e
        SETP_LT_U_NP     P1, R0, R1, R8   # 0x4260
        C_MOV            R3, R1   # 0x4264
        MOV_P            R3, 1, R2, R0, R0   # 0x4266
        AND              R2, R3, R7, R0   # 0x426a
        MOVI48           R4, 1065353216   # 0x426e
        OR               R4, R2, R4, R0   # 0x4274
        RCP_F32          R5, R4, R0, R0   # 0x4278
        FNEG_F0          R2, R4, R0, R0   # 0x427c
        MOVI48           R8, 1065353216   # 0x4280
        FFMA_F0          R6, R2, R5, R8   # 0x4286
        FFMA_ACC_F0      R5, R5, R6   # 0x428a
        FFMA_F0          R6, R2, R5, R8   # 0x428c
        FFMA_ACC_F0      R5, R5, R6   # 0x4290
        FFMA_F0          R6, R2, R5, R8   # 0x4292
        FFMA_ACC_F0      R5, R6, R5   # 0x4296
        ADDI             R6, R5, -1   # 0x4298
        FSUB             R7, R5, R6, R0   # 0x429c
        C_FMUL           R7, R14   # 0x42a0
        FFMA_ACC_F0      R8, R2, R5   # 0x42a2
        FFMA_F0          R4, R4, R7, R8   # 0x42a4
        ANDI             R7, R5, 1   # 0x42a8
        SETP_NE_NPI      P0, R0, R7, 0   # 0x42ac
        C_MOV            R7, R5   # 0x42b0
        MOV_P            R7, 0, R6, R0, R0   # 0x42b2
        SETP_EQ_F_NPI    P2, R0, R4, 0   # 0x42b6
        C_MOV            R9, R5   # 0x42ba
        MOV_P            R9, 2, R7, R0, R0   # 0x42bc
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x42c0
        MOV_P            R9, 2, R6, R0, R0   # 0x42c4
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x42c8
        C_MOV            R4, R5   # 0x42cc
        MOV_P            R4, 2, R9, R0, R0   # 0x42ce
        ADDI             R6, R5, 1   # 0x42d2
        FSUB             R5, R6, R5, R0   # 0x42d6
        C_FMUL           R5, R14   # 0x42da
        C_MOV            R7, R4   # 0x42dc
        MOV_P            R7, 0, R6, R0, R0   # 0x42de
        FFMA_F0          R5, R2, R5, R8   # 0x42e2
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x42e6
        C_MOV            R9, R4   # 0x42ea
        MOV_P            R9, 0, R7, R0, R0   # 0x42ec
        MOVI             R7, 0   # 0x42f0
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x42f4
        MOV_P            R9, 0, R6, R0, R0   # 0x42f8
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x42fc
        MOVI             R14, 0   # 0x4300
        MOV_P            R4, 0, R9, R0, R0   # 0x4304
        SHRI             R3, R3, 23   # 0x4308
        MOVI             R5, 0   # 0x430c
        MOVI             R6, 24   # 0x4310
        MOV_P            R5, 1, R6, R0, R0   # 0x4314
        SUB              R3, R5, R3, R0   # 0x4318
        SHRI             R5, R4, 23   # 0x431c
        C_ADD            R5, R3   # 0x4320
        MOVI48           R3, 4294967170   # 0x4322
        C_SUB            R3, R5   # 0x4328
        SETP_LT_NP       P0, R0, R6, R3   # 0x432a
        ST_PRED_LOCAL    1, 32   # 0x432e
        MOVI             R6, 24   # 0x4332
        MOV_P            R3, 0, R6, R0, R0   # 0x4336
        ADDI             R6, R3, -1   # 0x433a
        MOVI             R7, 1   # 0x433e
        SHL              R6, R7, R6, R0   # 0x4342
        C_SHL            R7, R3   # 0x4346
        MOVI48           R8, 8388607   # 0x4348
        AND              R8, R4, R8, R0   # 0x434e
        MOVI48           R9, 8388608   # 0x4352
        OR               R9, R8, R9, R0   # 0x4358
        SHR              R3, R9, R3, R0   # 0x435c
        ADDI             R7, R7, -1   # 0x4360
        AND              R7, R9, R7, R0   # 0x4364
        SETP_LT_U_NP     P0, R0, R6, R7   # 0x4368
        ST_PRED_LOCAL    1, 200   # 0x436c
        SETP_EQ_NP       P2, R0, R7, R6   # 0x4370
        SHLI             R6, R5, 23   # 0x4374
        C_OR             R6, R8   # 0x4378
        MOVI48           R8, 1065353216   # 0x437a
        MOVI48           R7, 1065353216   # 0x4380
        ST_LOCAL         R7, 128   # 0x4386
        FFMA_F0          R2, R2, R4, R7   # 0x438a
        ANDI             R4, R3, 1   # 0x438e
        SETP_NE_NPI      P0, R0, R4, 0   # 0x4392
        SETP_EQ_F_NPI    P1, R0, R2, 0   # 0x4396
        PAND             P0, 1, 0   # 0x439a
        SETP_LT_F_NP     P1, R0, R14, R2   # 0x439c
        POR              P0, 1, 0   # 0x43a0
        PAND             P0, 2, 0   # 0x43a2
        ADD              R2, R6, R8, R0   # 0x43a4
        LD_PRED_LOCAL    2, 196   # 0x43a8
        POR              P0, 1, 0   # 0x43ac
        ADDI_P           R3, 0, R3, 1   # 0x43ae
        LD_PRED_LOCAL    1, 32   # 0x43b2
        MOV_P            R3, 0, R14, R0, R0   # 0x43b6
        MOVI48           R4, 4294967169   # 0x43ba
        SETP_LT_NP       P0, R0, R4, R5   # 0x43c0
        MOV_P            R3, 0, R2, R0, R0   # 0x43c4
        MOVI             R2, 127   # 0x43c8
        SETP_LT_NP       P0, R0, R2, R5   # 0x43cc
        C_MOV            R5, R12   # 0x43d0
        MOV_P            R3, 0, R13, R0, R0   # 0x43d2
        SETP_EQ_NP       P0, R0, R1, R13   # 0x43d6
        MOV_P            R3, 0, R14, R0, R0   # 0x43da
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x43de
        MOV_P            R3, 0, R13, R0, R0   # 0x43e2
        SETP_LT_U_NP     P0, R0, R13, R1   # 0x43e6
        MOVI48           R1, 2147483648   # 0x43ea
        C_AND            R0, R1   # 0x43f0
        OR               R1, R3, R0, R0   # 0x43f2
        MOV_P            R1, 0, R10, R0, R0   # 0x43f6
        MOVI48           R0, 1080452710   # 0x43fa
        ST_LOCAL         R0, 12   # 0x4400
        C_FMUL           R5, R1   # 0x4404
        C_FMUL           R11, R1   # 0x4406
        ST_LOCAL         R11, 24   # 0x4408
        FNEG_F0          R0, R1, R0, R0   # 0x440c
        ST_LOCAL         R0, 36   # 0x4410
        MOVI             R2, 0   # 0x4414
        MOVI             R3, 0   # 0x4418
        MOVI             R4, 0   # 0x441c
        MOVI             R0, 0   # 0x4420
        ST_LOCAL         R0, 16   # 0x4424
        ST_LOCAL         R0, 20   # 0x4428
        MOVI48           R0, 1065353216   # 0x442c
        ST_LOCAL         R0, 132   # 0x4432
        ST_LOCAL         R0, 136   # 0x4436
        MOVI             R0, 0   # 0x443a
        ST_LOCAL         R0, 88   # 0x443e
L4442:  ST_LOCAL         R5, 28   # 0x4442
        ST_LOCAL         R4, 112   # 0x4446
        ST_LOCAL         R3, 108   # 0x444a
        ST_LOCAL         R2, 104   # 0x444e
        FABS_F0          R2, R5, R0, R0   # 0x4452
        MOVI48           R0, 1266679808   # 0x4456
        C_FMUL           R2, R0   # 0x445c
        AND              R3, R5, R10, R0   # 0x445e
        ST_LOCAL         R3, 72   # 0x4462
        MOVI48           R1, 8388608   # 0x4466
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x446c
        ST_PRED_LOCAL    1, 200   # 0x4470
        ST_LOCAL         R2, 120   # 0x4474
        MOV_P            R3, 0, R2, R0, R0   # 0x4478
        ST_LOCAL         R3, 52   # 0x447c
        MOVI48           R1, 8388607   # 0x4480
        AND              R1, R3, R1, R0   # 0x4486
        MOVI48           R9, 8388607   # 0x448a
        C_OR             R1, R8   # 0x4490
        RCP_F32          R2, R1, R0, R0   # 0x4492
        FNEG_F0          R13, R1, R0, R0   # 0x4496
        FFMA_F0          R3, R13, R2, R8   # 0x449a
        FFMA_ACC_F0      R2, R2, R3   # 0x449e
        FFMA_F0          R3, R13, R2, R8   # 0x44a0
        FFMA_ACC_F0      R2, R2, R3   # 0x44a4
        FFMA_F0          R3, R13, R2, R8   # 0x44a6
        FFMA_ACC_F0      R2, R3, R2   # 0x44aa
        ADDI             R3, R2, -1   # 0x44ac
        FSUB             R5, R2, R3, R0   # 0x44b0
        MOVI48           R4, 1056964608   # 0x44b4
        C_FMUL           R5, R4   # 0x44ba
        MOVI48           R14, 2147483647   # 0x44bc
        FFMA_F0          R10, R13, R2, R8   # 0x44c2
        FFMA_F0          R1, R1, R5, R10   # 0x44c6
        ANDI             R5, R2, 1   # 0x44ca
        SETP_NE_NPI      P0, R0, R5, 0   # 0x44ce
        C_MOV            R5, R2   # 0x44d2
        MOV_P            R5, 0, R3, R0, R0   # 0x44d4
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x44d8
        C_MOV            R6, R2   # 0x44dc
        MOV_P            R6, 1, R5, R0, R0   # 0x44de
        SETP_LT_F_NPI    P1, R0, R1, 0   # 0x44e2
        MOV_P            R6, 1, R3, R0, R0   # 0x44e6
        SETP_LT_F_NPI    P1, R0, R10, 0   # 0x44ea
        C_MOV            R7, R2   # 0x44ee
        MOV_P            R7, 1, R6, R0, R0   # 0x44f0
        ADDI             R1, R2, 1   # 0x44f4
        FSUB             R2, R1, R2, R0   # 0x44f8
        C_MOV            R3, R7   # 0x44fc
        MOV_P            R3, 0, R1, R0, R0   # 0x44fe
        C_FMUL           R2, R4   # 0x4502
        MOVI48           R11, 1056964608   # 0x4504
        FFMA_F0          R2, R13, R2, R10   # 0x450a
        SETP_EQ_F_NPI    P0, R0, R2, 0   # 0x450e
        MOVI48           R4, 8388608   # 0x4512
        C_MOV            R12, R7   # 0x4518
        MOV_P            R12, 0, R3, R0, R0   # 0x451a
        MOVI             R3, 0   # 0x451e
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x4522
        MOV_P            R12, 0, R1, R0, R0   # 0x4526
        LD_LOCAL         R1, 24   # 0x452a
        ST_LOCAL         R1, 24   # 0x452e
        FABS_F0          R2, R1, R0, R0   # 0x4532
        C_FMUL           R2, R0   # 0x4536
        AND              R3, R1, R14, R0   # 0x4538
        ST_LOCAL         R3, 76   # 0x453c
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x4540
        ST_PRED_LOCAL    1, 32   # 0x4544
        MOVI48           R5, 1065353216   # 0x4548
        MOVI48           R14, 8388608   # 0x454e
        ST_LOCAL         R2, 124   # 0x4554
        MOV_P            R3, 0, R2, R0, R0   # 0x4558
        ST_LOCAL         R3, 48   # 0x455c
        AND              R1, R3, R9, R0   # 0x4560
        MOVI48           R8, 8388607   # 0x4564
        C_OR             R1, R5   # 0x456a
        RCP_F32          R2, R1, R0, R0   # 0x456c
        FNEG_F0          R4, R1, R0, R0   # 0x4570
        ST_LOCAL         R4, 40   # 0x4574
        FFMA_F0          R3, R4, R2, R5   # 0x4578
        FFMA_ACC_F0      R2, R2, R3   # 0x457c
        FFMA_F0          R3, R4, R2, R5   # 0x457e
        FFMA_ACC_F0      R2, R2, R3   # 0x4582
        FFMA_F0          R3, R4, R2, R5   # 0x4584
        FFMA_F0          R6, R3, R2, R2   # 0x4588
        ADDI             R2, R6, -1   # 0x458c
        FSUB             R9, R6, R2, R0   # 0x4590
        C_FMUL           R9, R11   # 0x4594
        FFMA_F0          R3, R4, R6, R5   # 0x4596
        FFMA_F0          R9, R1, R9, R3   # 0x459a
        ANDI             R1, R6, 1   # 0x459e
        SETP_NE_NPI      P1, R0, R1, 0   # 0x45a2
        C_MOV            R11, R6   # 0x45a6
        MOV_P            R11, 1, R2, R0, R0   # 0x45a8
        SETP_EQ_F_NPI    P0, R0, R9, 0   # 0x45ac
        C_MOV            R1, R6   # 0x45b0
        MOV_P            R1, 0, R11, R0, R0   # 0x45b2
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x45b6
        MOV_P            R1, 0, R2, R0, R0   # 0x45ba
        LD_LOCAL         R2, 36   # 0x45be
        ST_LOCAL         R2, 36   # 0x45c2
        FABS_F0          R4, R2, R0, R0   # 0x45c6
        C_FMUL           R4, R0   # 0x45ca
        MOVI48           R0, 2147483647   # 0x45cc
        AND              R0, R2, R0, R0   # 0x45d2
        ST_LOCAL         R0, 68   # 0x45d6
        SETP_LT_U_NP     P0, R0, R0, R14   # 0x45da
        ST_PRED_LOCAL    1, 204   # 0x45de
        ST_LOCAL         R4, 116   # 0x45e2
        MOV_P            R0, 0, R4, R0, R0   # 0x45e6
        ST_LOCAL         R0, 56   # 0x45ea
        AND              R2, R0, R8, R0   # 0x45ee
        OR               R9, R2, R5, R0   # 0x45f2
        RCP_F32          R2, R9, R0, R0   # 0x45f6
        FNEG_F0          R11, R9, R0, R0   # 0x45fa
        FFMA_F0          R14, R11, R2, R5   # 0x45fe
        FFMA_ACC_F0      R2, R2, R14   # 0x4602
        FFMA_F0          R14, R11, R2, R5   # 0x4604
        FFMA_ACC_F0      R2, R2, R14   # 0x4608
        FFMA_F0          R14, R11, R2, R5   # 0x460a
        FFMA_F0          R14, R14, R2, R2   # 0x460e
        ADDI             R0, R14, -1   # 0x4612
        MOVI48           R2, 1065353216   # 0x4616
        FSUB             R8, R14, R0, R0   # 0x461c
        MOVI48           R4, 1056964608   # 0x4620
        C_FMUL           R8, R4   # 0x4626
        FFMA_ACC_F0      R2, R11, R14   # 0x4628
        FFMA_F0          R8, R9, R8, R2   # 0x462a
        ANDI             R9, R14, 1   # 0x462e
        SETP_NE_NPI      P0, R0, R9, 0   # 0x4632
        C_MOV            R9, R14   # 0x4636
        MOV_P            R9, 0, R0, R0, R0   # 0x4638
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x463c
        C_MOV            R4, R14   # 0x4640
        MOV_P            R4, 2, R9, R0, R0   # 0x4642
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x4646
        MOV_P            R4, 2, R0, R0, R0   # 0x464a
        MOVI             R0, 0   # 0x464e
        SETP_LT_F_NP     P2, R0, R0, R10   # 0x4652
        MOV_P            R7, 2, R12, R0, R0   # 0x4656
        SETP_LT_F_NPI    P2, R0, R3, 0   # 0x465a
        C_MOV            R10, R6   # 0x465e
        MOV_P            R10, 2, R1, R0, R0   # 0x4660
        ADDI             R0, R6, 1   # 0x4664
        FSUB             R1, R0, R6, R0   # 0x4668
        C_MOV            R6, R10   # 0x466c
        MOV_P            R6, 1, R0, R0, R0   # 0x466e
        MOVI48           R9, 1056964608   # 0x4672
        C_FMUL           R1, R9   # 0x4678
        LD_LOCAL         R5, 40   # 0x467a
        FFMA_F0          R1, R5, R1, R3   # 0x467e
        SETP_EQ_F_NPI    P1, R0, R1, 0   # 0x4682
        C_MOV            R8, R10   # 0x4686
        MOV_P            R8, 1, R6, R0, R0   # 0x4688
        MOVI             R5, 0   # 0x468c
        SETP_LT_F_NP     P1, R0, R5, R1   # 0x4690
        MOV_P            R8, 1, R0, R0, R0   # 0x4694
        SETP_LT_F_NPI    P1, R0, R2, 0   # 0x4698
        C_MOV            R12, R14   # 0x469c
        MOV_P            R12, 1, R4, R0, R0   # 0x469e
        ADDI             R0, R14, 1   # 0x46a2
        FSUB             R1, R0, R14, R0   # 0x46a6
        C_FMUL           R1, R9   # 0x46aa
        C_MOV            R4, R12   # 0x46ac
        MOV_P            R4, 0, R0, R0, R0   # 0x46ae
        FFMA_F0          R1, R11, R1, R2   # 0x46b2
        SETP_EQ_F_NPI    P0, R0, R1, 0   # 0x46b6
        C_MOV            R6, R12   # 0x46ba
        MOV_P            R6, 0, R4, R0, R0   # 0x46bc
        MOVI             R4, 0   # 0x46c0
        SETP_LT_F_NP     P0, R0, R4, R1   # 0x46c4
        MOV_P            R6, 0, R0, R0, R0   # 0x46c8
        SETP_LT_F_NP     P0, R0, R4, R2   # 0x46cc
        MOV_P            R12, 0, R6, R0, R0   # 0x46d0
        SETP_LT_F_NP     P0, R0, R4, R3   # 0x46d4
        MOV_P            R10, 0, R8, R0, R0   # 0x46d8
        LD_LOCAL         R0, 52   # 0x46dc
        SHRI             R0, R0, 23   # 0x46e0
        MOVI             R1, 0   # 0x46e4
        MOVI             R14, 24   # 0x46e8
        LD_PRED_LOCAL    1, 200   # 0x46ec
        MOV_P            R1, 0, R14, R0, R0   # 0x46f0
        SUB              R0, R1, R0, R0   # 0x46f4
        SHRI             R1, R7, 23   # 0x46f8
        ADD              R2, R1, R0, R0   # 0x46fc
        MOVI48           R0, 4294967170   # 0x4700
        C_SUB            R0, R2   # 0x4706
        SETP_LT_NP       P0, R0, R14, R0   # 0x4708
        ST_PRED_LOCAL    1, 200   # 0x470c
        MOV_P            R0, 0, R14, R0, R0   # 0x4710
        MOVI             R8, 1   # 0x4714
        SHL              R1, R8, R0, R0   # 0x4718
        ADDI             R1, R1, -1   # 0x471c
        MOVI48           R3, 1065353216   # 0x4720
        FFMA_F0          R6, R13, R7, R3   # 0x4726
        MOVI48           R9, 8388607   # 0x472a
        AND              R5, R7, R9, R0   # 0x4730
        MOVI48           R3, 8388608   # 0x4734
        OR               R3, R5, R3, R0   # 0x473a
        AND              R1, R3, R1, R0   # 0x473e
        C_SHR            R3, R0   # 0x4742
        ADDI             R0, R0, -1   # 0x4744
        SHL              R0, R8, R0, R0   # 0x4748
        MOVI             R7, 1   # 0x474c
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x4750
        ST_PRED_LOCAL    1, 208   # 0x4754
        SETP_EQ_NP       P1, R0, R1, R0   # 0x4758
        SHLI             R0, R2, 23   # 0x475c
        C_OR             R0, R5   # 0x4760
        ANDI             R1, R3, 1   # 0x4762
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4766
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x476a
        PAND             P0, 2, 0   # 0x476e
        MOVI             R1, 0   # 0x4770
        SETP_LT_F_NP     P2, R0, R1, R6   # 0x4774
        POR              P0, 2, 0   # 0x4778
        PAND             P0, 1, 0   # 0x477a
        LD_PRED_LOCAL    2, 204   # 0x477c
        POR              P0, 1, 0   # 0x4780
        ADDI_P           R3, 0, R3, 1   # 0x4782
        LD_PRED_LOCAL    1, 200   # 0x4786
        MOV_P            R3, 0, R4, R0, R0   # 0x478a
        MOVI48           R5, 1065353216   # 0x478e
        C_ADD            R0, R5   # 0x4794
        MOVI48           R1, 4294967169   # 0x4796
        SETP_LT_NP       P0, R0, R1, R2   # 0x479c
        MOV_P            R3, 0, R0, R0, R0   # 0x47a0
        LD_LOCAL         R0, 56   # 0x47a4
        SHRI             R0, R0, 23   # 0x47a8
        MOVI             R1, 0   # 0x47ac
        LD_PRED_LOCAL    1, 204   # 0x47b0
        MOV_P            R1, 0, R14, R0, R0   # 0x47b4
        SUB              R0, R1, R0, R0   # 0x47b8
        SHRI             R1, R12, 23   # 0x47bc
        ADD              R13, R1, R0, R0   # 0x47c0
        MOVI48           R0, 4294967170   # 0x47c4
        C_SUB            R0, R13   # 0x47ca
        SETP_LT_NP       P0, R0, R14, R0   # 0x47cc
        ST_PRED_LOCAL    1, 200   # 0x47d0
        MOV_P            R0, 0, R14, R0, R0   # 0x47d4
        SHL              R1, R7, R0, R0   # 0x47d8
        ADDI             R1, R1, -1   # 0x47dc
        FFMA_F0          R6, R11, R12, R5   # 0x47e0
        AND              R8, R12, R9, R0   # 0x47e4
        MOVI48           R11, 8388607   # 0x47e8
        MOVI48           R12, 8388608   # 0x47ee
        OR               R5, R8, R12, R0   # 0x47f4
        AND              R1, R5, R1, R0   # 0x47f8
        C_SHR            R5, R0   # 0x47fc
        ADDI             R0, R0, -1   # 0x47fe
        SHL              R0, R7, R0, R0   # 0x4802
        SETP_LT_U_NP     P0, R0, R0, R1   # 0x4806
        ST_PRED_LOCAL    1, 204   # 0x480a
        SETP_EQ_NP       P2, R0, R1, R0   # 0x480e
        SHLI             R0, R13, 23   # 0x4812
        C_OR             R0, R8   # 0x4816
        ANDI             R1, R5, 1   # 0x4818
        SETP_NE_NPI      P0, R0, R1, 0   # 0x481c
        SETP_EQ_F_NPI    P1, R0, R6, 0   # 0x4820
        PAND             P0, 1, 0   # 0x4824
        MOVI             R1, 0   # 0x4826
        SETP_LT_F_NP     P1, R0, R1, R6   # 0x482a
        POR              P0, 1, 0   # 0x482e
        PAND             P0, 2, 0   # 0x4830
        LD_PRED_LOCAL    2, 200   # 0x4832
        POR              P0, 1, 0   # 0x4836
        ADDI_P           R5, 0, R5, 1   # 0x4838
        LD_PRED_LOCAL    1, 200   # 0x483c
        MOV_P            R5, 0, R4, R0, R0   # 0x4840
        MOVI48           R8, 1065353216   # 0x4844
        C_ADD            R0, R8   # 0x484a
        MOVI48           R1, 4294967169   # 0x484c
        SETP_LT_NP       P0, R0, R1, R13   # 0x4852
        MOV_P            R5, 0, R0, R0, R0   # 0x4856
        LD_LOCAL         R0, 48   # 0x485a
        SHRI             R0, R0, 23   # 0x485e
        MOVI             R1, 0   # 0x4862
        LD_PRED_LOCAL    1, 32   # 0x4866
        MOV_P            R1, 0, R14, R0, R0   # 0x486a
        SUB              R0, R1, R0, R0   # 0x486e
        SHRI             R1, R10, 23   # 0x4872
        ADD              R6, R1, R0, R0   # 0x4876
        MOVI48           R0, 4294967170   # 0x487a
        C_SUB            R0, R6   # 0x4880
        SETP_LT_NP       P0, R0, R14, R0   # 0x4882
        ST_PRED_LOCAL    1, 32   # 0x4886
        MOV_P            R0, 0, R14, R0, R0   # 0x488a
        LD_LOCAL         R1, 40   # 0x488e
        FFMA_ACC_F0      R8, R1, R10   # 0x4892
        MOVI48           R14, 1065353216   # 0x4894
        AND              R9, R10, R11, R0   # 0x489a
        ADDI             R1, R0, -1   # 0x489e
        SHL              R10, R7, R1, R0   # 0x48a2
        SHL              R11, R7, R0, R0   # 0x48a6
        OR               R12, R9, R12, R0   # 0x48aa
        SHR              R1, R12, R0, R0   # 0x48ae
        ADDI             R0, R11, -1   # 0x48b2
        AND              R0, R12, R0, R0   # 0x48b6
        SETP_LT_U_NP     P0, R0, R10, R0   # 0x48ba
        ST_PRED_LOCAL    1, 200   # 0x48be
        SETP_EQ_NP       P0, R0, R0, R10   # 0x48c2
        ST_PRED_LOCAL    1, 204   # 0x48c6
        SHLI             R0, R6, 23   # 0x48ca
        C_OR             R0, R9   # 0x48ce
        ANDI             R9, R1, 1   # 0x48d0
        SETP_NE_NPI      P0, R0, R9, 0   # 0x48d4
        MOVI             R7, 0   # 0x48d8
        SETP_LT_F_NP     P1, R0, R7, R8   # 0x48dc
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x48e0
        PAND             P0, 2, 0   # 0x48e4
        POR              P0, 1, 0   # 0x48e6
        LD_PRED_LOCAL    2, 200   # 0x48e8
        PAND             P0, 1, 0   # 0x48ec
        C_ADD            R0, R14   # 0x48ee
        LD_PRED_LOCAL    2, 196   # 0x48f0
        POR              P0, 1, 0   # 0x48f4
        ADDI_P           R1, 0, R1, 1   # 0x48f6
        LD_PRED_LOCAL    1, 32   # 0x48fa
        MOV_P            R1, 0, R4, R0, R0   # 0x48fe
        MOVI48           R7, 4294967169   # 0x4902
        SETP_LT_NP       P0, R0, R7, R6   # 0x4908
        MOV_P            R1, 0, R0, R0, R0   # 0x490c
        MOVI             R7, 127   # 0x4910
        SETP_LT_NP       P0, R0, R7, R2   # 0x4914
        SETP_LT_NP       P1, R0, R7, R13   # 0x4918
        SETP_LT_NP       P2, R0, R7, R6   # 0x491c
        MOVI48           R2, 2139095040   # 0x4920
        MOV_P            R1, 2, R2, R0, R0   # 0x4926
        MOV_P            R5, 1, R2, R0, R0   # 0x492a
        LD_LOCAL         R8, 68   # 0x492e
        SETP_EQ_NP       P1, R0, R8, R2   # 0x4932
        MOV_P            R5, 1, R4, R0, R0   # 0x4936
        LD_LOCAL         R7, 76   # 0x493a
        SETP_EQ_NP       P1, R0, R7, R2   # 0x493e
        MOV_P            R1, 1, R4, R0, R0   # 0x4942
        MOV_P            R3, 0, R2, R0, R0   # 0x4946
        LD_LOCAL         R6, 72   # 0x494a
        SETP_EQ_NP       P0, R0, R6, R2   # 0x494e
        MOV_P            R3, 0, R4, R0, R0   # 0x4952
        SETP_EQ_NPI      P0, R0, R6, 0   # 0x4956
        MOV_P            R3, 0, R2, R0, R0   # 0x495a
        SETP_EQ_NPI      P0, R0, R7, 0   # 0x495e
        MOV_P            R1, 0, R2, R0, R0   # 0x4962
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x4966
        MOV_P            R5, 0, R2, R0, R0   # 0x496a
        SETP_LT_U_NP     P0, R0, R2, R7   # 0x496e
        SETP_LT_U_NP     P1, R0, R2, R6   # 0x4972
        C_MOV            R0, R8   # 0x4976
        SETP_LT_U_NP     P2, R0, R2, R0   # 0x4978
        MOVI48           R6, 2147483648   # 0x497c
        LD_LOCAL         R0, 28   # 0x4982
        C_AND            R0, R6   # 0x4986
        LD_LOCAL         R2, 24   # 0x4988
        C_AND            R2, R6   # 0x498c
        LD_LOCAL         R7, 36   # 0x498e
        AND              R6, R7, R6, R0   # 0x4992
        C_OR             R5, R6   # 0x4996
        MOVI48           R6, 2147483647   # 0x4998
        MOV_P            R5, 2, R6, R0, R0   # 0x499e
        ST_LOCAL         R5, 52   # 0x49a2
        C_OR             R1, R2   # 0x49a6
        OR               R9, R3, R0, R0   # 0x49a8
        MOVI             R3, 0   # 0x49ac
        MOV_P            R9, 1, R6, R0, R0   # 0x49b0
        MOVI48           R0, 2147483647   # 0x49b4
        MOV_P            R1, 0, R0, R0, R0   # 0x49ba
        ST_LOCAL         R1, 56   # 0x49be
        MOVI48           R0, 4294967295   # 0x49c2
        ST_LOCAL         R0, 48   # 0x49c8
        MOVI48           R0, 1900671690   # 0x49cc
        ST_LOCAL         R0, 40   # 0x49d2
        MOVI             R11, 0   # 0x49d6
        MOVI             R6, 2   # 0x49da
L49de:  LD_GLOBAL        R13, R6, 28   # 0x49de
        MULI             R14, R4, 24   # 0x49e2
        ADDI             R0, R14, 2816   # 0x49e6
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x49ea
        LD_LOCAL         R2, 20   # 0x49ee
        FSUB             R0, R0, R2, R0   # 0x49f2
        ADDI             R1, R14, 2828   # 0x49f6
        LD_GLOBAL_IDX    R1, R13, R1, 0, 0   # 0x49fa
        FSUB             R1, R1, R2, R0   # 0x49fe
        LD_LOCAL         R12, 56   # 0x4a02
        C_MOV            R2, R12   # 0x4a06
        C_FMUL           R2, R1   # 0x4a08
        C_FMUL           R12, R0   # 0x4a0a
        SETP_LT_F_NP     P0, R0, R12, R2   # 0x4a0c
        ST_PRED_LOCAL    1, 32   # 0x4a10
        C_MOV            R0, R12   # 0x4a14
        MOV_P            R0, 0, R2, R0, R0   # 0x4a16
        LD_LOCAL         R5, 40   # 0x4a1a
        SETP_LT_F_NP     P0, R0, R0, R5   # 0x4a1e
        MOV_P            R5, 0, R0, R0, R0   # 0x4a22
        ADDI             R0, R14, 2820   # 0x4a26
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4a2a
        LD_LOCAL         R7, 16   # 0x4a2e
        FSUB             R0, R0, R7, R0   # 0x4a32
        ADDI             R1, R14, 2832   # 0x4a36
        LD_GLOBAL_IDX    R1, R13, R1, 0, 0   # 0x4a3a
        FSUB             R8, R1, R7, R0   # 0x4a3e
        C_MOV            R1, R9   # 0x4a42
        C_FMUL           R1, R8   # 0x4a44
        C_MOV            R8, R9   # 0x4a46
        C_FMUL           R8, R0   # 0x4a48
        SETP_LT_F_NP     P0, R0, R8, R1   # 0x4a4a
        C_MOV            R0, R8   # 0x4a4e
        MOV_P            R0, 0, R1, R0, R0   # 0x4a50
        SETP_LT_F_NP     P2, R0, R0, R5   # 0x4a54
        MOV_P            R5, 2, R0, R0, R0   # 0x4a58
        ADDI             R0, R14, 2836   # 0x4a5c
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4a60
        ADDI             R7, R14, 2824   # 0x4a64
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x4a68
        LD_LOCAL         R10, 12   # 0x4a6c
        FSUB             R7, R7, R10, R0   # 0x4a70
        FSUB             R0, R0, R10, R0   # 0x4a74
        LD_LOCAL         R10, 52   # 0x4a78
        C_MOV            R13, R10   # 0x4a7c
        C_FMUL           R13, R0   # 0x4a7e
        C_MOV            R0, R10   # 0x4a80
        C_FMUL           R0, R7   # 0x4a82
        SETP_LT_F_NP     P2, R0, R0, R13   # 0x4a84
        C_MOV            R7, R0   # 0x4a88
        MOV_P            R7, 2, R13, R0, R0   # 0x4a8a
        SETP_LT_F_NP     P1, R0, R7, R5   # 0x4a8e
        MOV_P            R5, 1, R7, R0, R0   # 0x4a92
        MOV_P            R1, 0, R8, R0, R0   # 0x4a96
        LD_PRED_LOCAL    1, 32   # 0x4a9a
        MOV_P            R2, 0, R12, R0, R0   # 0x4a9e
        C_FMAX           R2, R3   # 0x4aa2
        SETP_LT_F_NP     P0, R0, R2, R1   # 0x4aa4
        MOV_P            R2, 0, R1, R0, R0   # 0x4aa8
        MOV_P            R13, 2, R0, R0, R0   # 0x4aac
        SETP_LT_F_NP     P0, R0, R2, R13   # 0x4ab0
        MOV_P            R2, 0, R13, R0, R0   # 0x4ab4
        SETP_LE_F_NP     P0, R0, R2, R5   # 0x4ab8
        LD_PRED_LOCAL    2, 192   # 0x4abc
        PXOR             P0, 0, 1   # 0x4ac0
        LD_LOCAL         R0, 44   # 0x4ac2
        C_ADDI           R0, 1   # 0x4ac6
        ST_LOCAL         R0, 44   # 0x4ac8
        BRA_PRED         0, L4db8   # 0x4acc
        MOVI             R0, 32   # 0x4ad0
        SUB              R1, R0, R4, R0   # 0x4ad4
        MOVI48           R5, 321332815   # 0x4ad8
        SHL              R0, R5, R1, R0   # 0x4ade
        MOVI48           R7, 642665631   # 0x4ae2
        SHR              R2, R7, R4, R0   # 0x4ae8
        OR               R0, R2, R0, R0   # 0x4aec
        ADDI             R12, R4, -32   # 0x4af0
        C_SHR            R5, R12   # 0x4af4
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4af6
        MOV_P            R5, 0, R0, R0, R0   # 0x4afa
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4afe
        MOV_P            R5, 0, R7, R0, R0   # 0x4b02
        LD_GLOBAL        R0, R6, 28   # 0x4b06
        C_MOV            R13, R4   # 0x4b0a
        C_SHLI           R13, 3   # 0x4b0c
        ADDI48           R2, R13, 4328   # 0x4b0e
        LD_GLOBAL_IDX    R2, R0, R2, 0, 0   # 0x4b14
        C_ANDI           R5, 1   # 0x4b18
        SETP_NE_NPI      P0, R0, R5, 0   # 0x4b1a
        BRA_PRED         0, L4ce6   # 0x4b1e
        MOVI48           R7, 1826150832   # 0x4b22
        SHL              R0, R7, R1, R0   # 0x4b28
        MOVI48           R8, 3652301664   # 0x4b2c
        SHR              R1, R8, R4, R0   # 0x4b32
        OR               R0, R1, R0, R0   # 0x4b36
        C_SHR            R7, R12   # 0x4b3a
        SETP_LT_U_NPI    P0, R0, R4, 32   # 0x4b3c
        MOV_P            R7, 0, R0, R0, R0   # 0x4b40
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x4b44
        MOV_P            R7, 0, R8, R0, R0   # 0x4b48
        LD_GLOBAL        R0, R6, 28   # 0x4b4c
        ADDI48           R1, R13, 4332   # 0x4b50
        LD_GLOBAL_IDX    R1, R0, R1, 0, 0   # 0x4b56
        ANDI             R0, R7, 1   # 0x4b5a
        SETP_NE_NPI      P0, R0, R0, 0   # 0x4b5e
        BRA_PRED         4, L4db0   # 0x4b62
        ADD              R13, R1, R2, R0   # 0x4b66
        C_BRA            L4b7e   # 0x4b6a
L4b6c:  MOVI             R3, 0   # 0x4b6c
        MOVI             R6, 2   # 0x4b70
L4b74:  C_ADDI           R2, 1   # 0x4b74
        SETP_LT_NP       P0, R0, R2, R13   # 0x4b76
        BRA_PRED         4, L4db0   # 0x4b7a
L4b7e:  MULI             R0, R2, 40   # 0x4b7e
        LD_GLOBAL        R1, R6, 28   # 0x4b82
        LD_GLOBAL_IDX    R7, R1, R0, 0, 4   # 0x4b86
        LD_LOCAL         R8, 16   # 0x4b8a
        FSUB             R7, R8, R7, R0   # 0x4b8e
        LD_GLOBAL_IDX    R8, R1, R0, 0, 0   # 0x4b92
        LD_LOCAL         R10, 20   # 0x4b96
        FSUB             R8, R10, R8, R0   # 0x4b9a
        LD_LOCAL         R12, 24   # 0x4b9e
        C_FMUL           R12, R8   # 0x4ba2
        LD_LOCAL         R10, 28   # 0x4ba4
        FFMA_ACC_F0      R12, R7, R10   # 0x4ba8
        LD_GLOBAL_IDX    R14, R1, R0, 0, 8   # 0x4baa
        LD_LOCAL         R10, 12   # 0x4bae
        FSUB             R14, R10, R14, R0   # 0x4bb2
        LD_LOCAL         R10, 36   # 0x4bb6
        FFMA_ACC_F0      R12, R14, R10   # 0x4bba
        C_FMUL           R8, R8   # 0x4bbc
        FFMA_F0          R7, R7, R7, R8   # 0x4bbe
        FFMA_ACC_F0      R7, R14, R14   # 0x4bc2
        LD_GLOBAL_IDX    R0, R1, R0, 0, 12   # 0x4bc4
        FNEG_F0          R1, R0, R0, R0   # 0x4bc8
        FFMA_F0          R0, R0, R1, R7   # 0x4bcc
        FNEG_F0          R0, R0, R0, R0   # 0x4bd0
        FFMA_F0          R14, R12, R12, R0   # 0x4bd4
        SETP_LT_F_NP     P0, R0, R3, R14   # 0x4bd8
        PXOR             P0, 0, 1   # 0x4bdc
        BRA_PRED         0, L4b74   # 0x4bde
        MOVI48           R0, 8388608   # 0x4be2
        SETP_LT_U_NP     P0, R0, R14, R0   # 0x4be8
        MOVI             R0, 0   # 0x4bec
        MOVI             R1, 24   # 0x4bf0
        MOV_P            R0, 0, R1, R0, R0   # 0x4bf4
        C_MOV            R1, R14   # 0x4bf8
        MOVI48           R3, 1266679808   # 0x4bfa
        C_FMUL           R1, R3   # 0x4c00
        C_MOV            R7, R14   # 0x4c02
        MOV_P            R7, 0, R1, R0, R0   # 0x4c04
        MOVI48           R1, 8388607   # 0x4c08
        AND              R1, R7, R1, R0   # 0x4c0e
        SHRI             R7, R7, 23   # 0x4c12
        SUB              R0, R7, R0, R0   # 0x4c16
        ADDI             R0, R0, -127   # 0x4c1a
        ANDI             R7, R0, 1   # 0x4c1e
        SHLI             R7, R7, 23   # 0x4c22
        OR               R1, R7, R1, R0   # 0x4c26
        MOVI48           R3, 1065353216   # 0x4c2a
        C_ADD            R1, R3   # 0x4c30
        RSQRT_F32        R7, R1, R0, R0   # 0x4c32
        C_MOV            R8, R1   # 0x4c36
        C_FMUL           R8, R7   # 0x4c38
        MOVI48           R6, 1056964608   # 0x4c3a
        C_FMUL           R7, R6   # 0x4c40
        FNEG_F0          R3, R8, R0, R0   # 0x4c42
        FFMA_F0          R3, R3, R7, R6   # 0x4c46
        FFMA_ACC_F0      R8, R8, R3   # 0x4c4a
        FNEG_F0          R6, R8, R0, R0   # 0x4c4c
        FFMA_ACC_F0      R1, R6, R8   # 0x4c50
        FFMA_F0          R3, R7, R3, R7   # 0x4c52
        FFMA_F0          R1, R1, R3, R8   # 0x4c56
        ANDI             R0, R0, 1022   # 0x4c5a
        SHLI             R0, R0, 22   # 0x4c5e
        ADD              R0, R1, R0, R0   # 0x4c62
        MOVI48           R8, 2139095040   # 0x4c66
        SETP_EQ_NP       P0, R0, R14, R8   # 0x4c6c
        MOV_P            R0, 0, R14, R0, R0   # 0x4c70
        MOVI48           R7, 2147483647   # 0x4c74
        AND              R1, R14, R7, R0   # 0x4c7a
        SETP_EQ_NPI      P0, R0, R1, 0   # 0x4c7e
        MOV_P            R0, 0, R14, R0, R0   # 0x4c82
        SETP_LT_NPI      P0, R0, R14, 0   # 0x4c86
        C_MOV            R3, R0   # 0x4c8a
        MOV_P            R3, 0, R7, R0, R0   # 0x4c8c
        SETP_NE_NPI      P0, R0, R1, 0   # 0x4c90
        MOV_P            R0, 0, R3, R0, R0   # 0x4c94
        SETP_LT_U_NP     P0, R0, R8, R1   # 0x4c98
        MOV_P            R0, 0, R7, R0, R0   # 0x4c9c
        FNEG_F0          R1, R12, R0, R0   # 0x4ca0
        FSUB             R3, R0, R12, R0   # 0x4ca4
        FSUB             R1, R1, R0, R0   # 0x4ca8
        MOVI48           R6, 953267991   # 0x4cac
        SETP_LE_F_NP     P0, R0, R1, R6   # 0x4cb2
        MOV_P            R1, 0, R3, R0, R0   # 0x4cb6
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x4cba
        PXOR             P0, 0, 1   # 0x4cbe
        BRA_PRED         0, L4b6c   # 0x4cc0
        LD_LOCAL         R0, 40   # 0x4cc4
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x4cc8
        PXOR             P0, 0, 1   # 0x4ccc
        MOVI             R3, 0   # 0x4cce
        MOVI             R6, 2   # 0x4cd2
        BRA_PRED         0, L4b74   # 0x4cd6
        ST_LOCAL         R1, 40   # 0x4cda
        ST_LOCAL         R2, 48   # 0x4cde
        BRA              L4b74   # 0x4ce2
L4ce6:  LD_GLOBAL        R13, R6, 28   # 0x4ce6
        MULI             R14, R2, 24   # 0x4cea
        ADDI             R0, R14, 2832   # 0x4cee
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4cf2
        ADDI             R1, R14, 2820   # 0x4cf6
        LD_GLOBAL_IDX    R3, R13, R1, 0, 0   # 0x4cfa
        C_FADD           R3, R0   # 0x4cfe
        ADDI             R12, R4, 1   # 0x4d00
        MULI             R1, R12, 24   # 0x4d04
        ADDI             R0, R1, 2832   # 0x4d08
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d0c
        ADDI             R4, R1, 2820   # 0x4d10
        LD_GLOBAL_IDX    R4, R13, R4, 0, 0   # 0x4d14
        C_FADD           R4, R0   # 0x4d18
        ADDI             R0, R1, 2828   # 0x4d1a
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d1e
        ADDI             R6, R1, 2816   # 0x4d22
        LD_GLOBAL_IDX    R6, R13, R6, 0, 0   # 0x4d26
        C_FADD           R6, R0   # 0x4d2a
        ADDI             R0, R14, 2828   # 0x4d2c
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d30
        ADDI             R7, R14, 2816   # 0x4d34
        LD_GLOBAL_IDX    R7, R13, R7, 0, 0   # 0x4d38
        C_FADD           R7, R0   # 0x4d3c
        LD_LOCAL         R8, 24   # 0x4d3e
        C_MOV            R0, R8   # 0x4d42
        C_FMUL           R0, R7   # 0x4d44
        C_MOV            R7, R8   # 0x4d46
        C_FMUL           R7, R6   # 0x4d48
        LD_LOCAL         R6, 28   # 0x4d4a
        FFMA_F0          R4, R6, R4, R7   # 0x4d4e
        FFMA_ACC_F0      R0, R6, R3   # 0x4d52
        ADDI             R3, R14, 2836   # 0x4d54
        LD_GLOBAL_IDX    R3, R13, R3, 0, 0   # 0x4d58
        ADDI             R6, R14, 2824   # 0x4d5c
        LD_GLOBAL_IDX    R6, R13, R6, 0, 0   # 0x4d60
        C_FADD           R6, R3   # 0x4d64
        LD_LOCAL         R3, 36   # 0x4d66
        FFMA_F0          R14, R3, R6, R0   # 0x4d6a
        ADDI             R0, R1, 2836   # 0x4d6e
        LD_GLOBAL_IDX    R0, R13, R0, 0, 0   # 0x4d72
        ADDI             R1, R1, 2824   # 0x4d76
        LD_GLOBAL_IDX    R1, R13, R1, 0, 0   # 0x4d7a
        C_FADD           R1, R0   # 0x4d7e
        FFMA_F0          R1, R3, R1, R4   # 0x4d80
        MOVI             R0, 23   # 0x4d84
        SETP_LT_NP       P0, R0, R0, R11   # 0x4d88
        SETP_LT_F_NP     P1, R0, R14, R1   # 0x4d8c
        C_MOV            R4, R12   # 0x4d90
        MOV_P            R4, 1, R2, R0, R0   # 0x4d92
        BRA_PRED         0, L4da8   # 0x4d96
        SETP_LT_F_NP     P0, R0, R14, R1   # 0x4d9a
        MOV_P            R2, 0, R12, R0, R0   # 0x4d9e
        ST_GLOBAL_IDX    R2, R15, R11, 1, 96   # 0x4da2
        C_ADDI           R11, 1   # 0x4da6
L4da8:  MOVI             R3, 0   # 0x4da8
        MOVI             R6, 2   # 0x4dac
L4db0:  SETP_NE_NPI      P0, R0, R5, 0   # 0x4db0
        BRA_PRED         0, L49de   # 0x4db4
L4db8:  SETP_EQ_NPI      P0, R0, R11, 0   # 0x4db8
        BRA_PRED         0, L4dcc   # 0x4dbc
        ADDI             R11, R11, -1   # 0x4dc0
        LD_GLOBAL_IDX    R4, R15, R11, 1, 96   # 0x4dc4
        BRA              L49de   # 0x4dc8
L4dcc:  LD_LOCAL         R0, 24   # 0x4dcc
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4dd0
        LD_PRED_LOCAL    2, 192   # 0x4dd4
        PXOR             P0, 0, 1   # 0x4dd8
        BRA_PRED         0, L503c   # 0x4dda
        MOVI48           R0, 3212836864   # 0x4dde
        LD_LOCAL         R1, 20   # 0x4de4
        FSUB             R14, R0, R1, R0   # 0x4de8
        MOVI48           R8, 8388608   # 0x4dec
        LD_LOCAL         R13, 76   # 0x4df2
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x4df6
        ST_PRED_LOCAL    1, 32   # 0x4dfa
        C_MOV            R1, R13   # 0x4dfe
        LD_LOCAL         R0, 124   # 0x4e00
        MOV_P            R1, 0, R0, R0, R0   # 0x4e04
        MOVI48           R0, 8388607   # 0x4e08
        AND              R0, R1, R0, R0   # 0x4e0e
        MOVI48           R4, 8388607   # 0x4e12
        MOVI48           R9, 1065353216   # 0x4e18
        C_OR             R0, R9   # 0x4e1e
        RCP_F32          R2, R0, R0, R0   # 0x4e20
        FNEG_F0          R5, R0, R0, R0   # 0x4e24
        FFMA_F0          R3, R5, R2, R9   # 0x4e28
        FFMA_ACC_F0      R2, R2, R3   # 0x4e2c
        FABS_F0          R3, R14, R0, R0   # 0x4e2e
        MOVI48           R6, 1266679808   # 0x4e32
        C_FMUL           R3, R6   # 0x4e38
        FFMA_F0          R6, R5, R2, R9   # 0x4e3a
        FFMA_F0          R7, R2, R6, R2   # 0x4e3e
        MOVI48           R2, 2147483647   # 0x4e42
        AND              R2, R14, R2, R0   # 0x4e48
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x4e4c
        C_MOV            R10, R2   # 0x4e50
        MOV_P            R10, 2, R3, R0, R0   # 0x4e52
        AND              R3, R10, R4, R0   # 0x4e56
        OR               R6, R3, R9, R0   # 0x4e5a
        C_MOV            R3, R6   # 0x4e5e
        C_FMUL           R3, R7   # 0x4e60
        FFMA_F0          R8, R5, R3, R6   # 0x4e62
        FFMA_ACC_F0      R3, R8, R7   # 0x4e66
        ADDI             R7, R3, -1   # 0x4e68
        FSUB             R8, R3, R7, R0   # 0x4e6c
        MOVI48           R4, 1056964608   # 0x4e70
        C_FMUL           R8, R4   # 0x4e76
        FFMA_F0          R9, R5, R3, R6   # 0x4e78
        FFMA_F0          R0, R0, R8, R9   # 0x4e7c
        ANDI             R8, R3, 1   # 0x4e80
        SETP_NE_NPI      P1, R0, R8, 0   # 0x4e84
        C_MOV            R8, R3   # 0x4e88
        MOV_P            R8, 1, R7, R0, R0   # 0x4e8a
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x4e8e
        C_MOV            R12, R3   # 0x4e92
        MOV_P            R12, 0, R8, R0, R0   # 0x4e94
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x4e98
        MOV_P            R12, 0, R7, R0, R0   # 0x4e9c
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x4ea0
        C_MOV            R11, R3   # 0x4ea4
        MOV_P            R11, 0, R12, R0, R0   # 0x4ea6
        ADDI             R0, R3, 1   # 0x4eaa
        FSUB             R3, R0, R3, R0   # 0x4eae
        C_FMUL           R3, R4   # 0x4eb2
        C_MOV            R7, R11   # 0x4eb4
        MOV_P            R7, 1, R0, R0, R0   # 0x4eb6
        FFMA_F0          R3, R5, R3, R9   # 0x4eba
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x4ebe
        C_MOV            R8, R11   # 0x4ec2
        MOV_P            R8, 0, R7, R0, R0   # 0x4ec4
        MOVI             R12, 0   # 0x4ec8
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x4ecc
        MOV_P            R8, 0, R0, R0, R0   # 0x4ed0
        SETP_LT_F_NP     P0, R0, R12, R9   # 0x4ed4
        MOV_P            R11, 0, R8, R0, R0   # 0x4ed8
        SHRI             R0, R1, 23   # 0x4edc
        MOVI             R1, 0   # 0x4ee0
        MOVI             R3, 0   # 0x4ee4
        MOVI             R8, 24   # 0x4ee8
        LD_PRED_LOCAL    1, 32   # 0x4eec
        MOV_P            R3, 0, R8, R0, R0   # 0x4ef0
        SUB              R0, R3, R0, R0   # 0x4ef4
        SHRI             R3, R10, 23   # 0x4ef8
        MOVI             R7, 0   # 0x4efc
        MOV_P            R7, 2, R8, R0, R0   # 0x4f00
        C_SUB            R3, R7   # 0x4f04
        ADD              R0, R3, R0, R0   # 0x4f06
        SHRI             R3, R11, 23   # 0x4f0a
        ADD              R0, R3, R0, R0   # 0x4f0e
        MOVI             R9, 1   # 0x4f12
        SUB              R3, R9, R0, R0   # 0x4f16
        SETP_LT_NP       P0, R0, R8, R3   # 0x4f1a
        ST_PRED_LOCAL    1, 32   # 0x4f1e
        MOV_P            R3, 0, R8, R0, R0   # 0x4f22
        FFMA_ACC_F0      R6, R5, R11   # 0x4f26
        MOVI48           R4, 8388607   # 0x4f28
        AND              R7, R11, R4, R0   # 0x4f2e
        MOVI48           R11, 8388608   # 0x4f32
        ADDI             R5, R3, -1   # 0x4f38
        SHL              R5, R9, R5, R0   # 0x4f3c
        SHL              R8, R9, R3, R0   # 0x4f40
        ADDI             R8, R8, -1   # 0x4f44
        OR               R9, R7, R11, R0   # 0x4f48
        AND              R8, R9, R8, R0   # 0x4f4c
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x4f50
        ST_PRED_LOCAL    1, 200   # 0x4f54
        MOVI48           R10, 2147483647   # 0x4f58
        SETP_EQ_NP       P0, R0, R8, R5   # 0x4f5e
        ST_PRED_LOCAL    1, 204   # 0x4f62
        MOVI48           R8, 1065353216   # 0x4f66
        SHR              R5, R9, R3, R0   # 0x4f6c
        ANDI             R3, R5, 1   # 0x4f70
        SETP_NE_NPI      P0, R0, R3, 0   # 0x4f74
        SETP_LT_F_NP     P1, R0, R12, R6   # 0x4f78
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x4f7c
        PAND             P0, 2, 0   # 0x4f80
        POR              P0, 1, 0   # 0x4f82
        LD_PRED_LOCAL    2, 200   # 0x4f84
        PAND             P0, 1, 0   # 0x4f88
        ADDI             R0, R0, -127   # 0x4f8a
        SHLI             R3, R0, 23   # 0x4f8e
        C_OR             R3, R7   # 0x4f92
        LD_PRED_LOCAL    2, 196   # 0x4f94
        POR              P0, 1, 0   # 0x4f98
        C_ADD            R3, R8   # 0x4f9a
        ADDI_P           R5, 0, R5, 1   # 0x4f9c
        LD_PRED_LOCAL    1, 32   # 0x4fa0
        MOV_P            R5, 0, R1, R0, R0   # 0x4fa4
        MOVI48           R6, 4294967169   # 0x4fa8
        SETP_LT_NP       P0, R0, R6, R0   # 0x4fae
        MOV_P            R5, 0, R3, R0, R0   # 0x4fb2
        LD_LOCAL         R3, 24   # 0x4fb6
        XOR              R3, R14, R3, R0   # 0x4fba
        MOVI48           R4, 2147483648   # 0x4fbe
        C_AND            R3, R4   # 0x4fc4
        MOVI             R4, 127   # 0x4fc6
        SETP_LT_NP       P0, R0, R4, R0   # 0x4fca
        MOVI48           R6, 2139095040   # 0x4fce
        MOV_P            R5, 0, R6, R0, R0   # 0x4fd4
        SETP_EQ_NP       P0, R0, R13, R6   # 0x4fd8
        MOV_P            R5, 0, R1, R0, R0   # 0x4fdc
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x4fe0
        MOV_P            R5, 1, R1, R0, R0   # 0x4fe4
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x4fe8
        MOV_P            R5, 1, R6, R0, R0   # 0x4fec
        SETP_EQ_NP       P1, R0, R2, R6   # 0x4ff0
        MOV_P            R5, 1, R6, R0, R0   # 0x4ff4
        OR               R4, R5, R3, R0   # 0x4ff8
        C_MOV            R0, R4   # 0x4ffc
        MOV_P            R0, 0, R10, R0, R0   # 0x4ffe
        MOV_P            R4, 1, R0, R0, R0   # 0x5002
        OR               R0, R2, R13, R0   # 0x5006
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x500a
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x500e
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5012
        MOV_P            R4, 2, R10, R0, R0   # 0x5016
        MOV_P            R4, 1, R10, R0, R0   # 0x501a
        MOV_P            R4, 0, R10, R0, R0   # 0x501e
        MOVI48           R2, 4294967295   # 0x5022
        LD_LOCAL         R0, 40   # 0x5028
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x502c
        LD_PRED_LOCAL    2, 192   # 0x5030
        BRA_PRED         0, L528e   # 0x5034
        BRA              L5294   # 0x5038
L503c:  MOVI48           R8, 8388608   # 0x503c
        LD_LOCAL         R13, 76   # 0x5042
        SETP_LT_U_NP     P0, R0, R13, R8   # 0x5046
        ST_PRED_LOCAL    1, 32   # 0x504a
        C_MOV            R1, R13   # 0x504e
        LD_LOCAL         R0, 124   # 0x5050
        MOV_P            R1, 0, R0, R0, R0   # 0x5054
        MOVI48           R0, 8388607   # 0x5058
        AND              R0, R1, R0, R0   # 0x505e
        MOVI48           R11, 8388607   # 0x5062
        MOVI48           R9, 1065353216   # 0x5068
        C_OR             R0, R9   # 0x506e
        RCP_F32          R2, R0, R0, R0   # 0x5070
        FNEG_F0          R5, R0, R0, R0   # 0x5074
        FFMA_F0          R3, R5, R2, R9   # 0x5078
        FFMA_ACC_F0      R2, R2, R3   # 0x507c
        LD_LOCAL         R3, 20   # 0x507e
        FSUB             R4, R9, R3, R0   # 0x5082
        FABS_F0          R3, R4, R0, R0   # 0x5086
        MOVI48           R6, 1266679808   # 0x508a
        C_FMUL           R3, R6   # 0x5090
        FFMA_F0          R6, R5, R2, R9   # 0x5092
        FFMA_F0          R7, R2, R6, R2   # 0x5096
        MOVI48           R2, 2147483647   # 0x509a
        AND              R2, R4, R2, R0   # 0x50a0
        SETP_LT_U_NP     P2, R0, R2, R8   # 0x50a4
        C_MOV            R10, R2   # 0x50a8
        MOV_P            R10, 2, R3, R0, R0   # 0x50aa
        AND              R3, R10, R11, R0   # 0x50ae
        OR               R6, R3, R9, R0   # 0x50b2
        C_MOV            R3, R6   # 0x50b6
        C_FMUL           R3, R7   # 0x50b8
        FFMA_F0          R8, R5, R3, R6   # 0x50ba
        FFMA_ACC_F0      R3, R8, R7   # 0x50be
        ADDI             R7, R3, -1   # 0x50c0
        FSUB             R8, R3, R7, R0   # 0x50c4
        MOVI48           R14, 1056964608   # 0x50c8
        C_FMUL           R8, R14   # 0x50ce
        FFMA_F0          R9, R5, R3, R6   # 0x50d0
        FFMA_F0          R0, R0, R8, R9   # 0x50d4
        ANDI             R8, R3, 1   # 0x50d8
        SETP_NE_NPI      P1, R0, R8, 0   # 0x50dc
        C_MOV            R8, R3   # 0x50e0
        MOV_P            R8, 1, R7, R0, R0   # 0x50e2
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x50e6
        C_MOV            R12, R3   # 0x50ea
        MOV_P            R12, 0, R8, R0, R0   # 0x50ec
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x50f0
        MOV_P            R12, 0, R7, R0, R0   # 0x50f4
        SETP_LT_F_NPI    P0, R0, R9, 0   # 0x50f8
        C_MOV            R11, R3   # 0x50fc
        MOV_P            R11, 0, R12, R0, R0   # 0x50fe
        ADDI             R0, R3, 1   # 0x5102
        FSUB             R3, R0, R3, R0   # 0x5106
        C_FMUL           R3, R14   # 0x510a
        C_MOV            R7, R11   # 0x510c
        MOV_P            R7, 1, R0, R0, R0   # 0x510e
        FFMA_F0          R3, R5, R3, R9   # 0x5112
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5116
        C_MOV            R8, R11   # 0x511a
        MOV_P            R8, 0, R7, R0, R0   # 0x511c
        MOVI             R14, 0   # 0x5120
        SETP_LT_F_NP     P0, R0, R14, R3   # 0x5124
        MOV_P            R8, 0, R0, R0, R0   # 0x5128
        SETP_LT_F_NP     P0, R0, R14, R9   # 0x512c
        MOV_P            R11, 0, R8, R0, R0   # 0x5130
        SHRI             R0, R1, 23   # 0x5134
        MOVI             R1, 0   # 0x5138
        MOVI             R8, 24   # 0x513c
        LD_PRED_LOCAL    1, 32   # 0x5140
        MOV_P            R1, 0, R8, R0, R0   # 0x5144
        SUB              R0, R1, R0, R0   # 0x5148
        SHRI             R1, R10, 23   # 0x514c
        MOVI             R3, 0   # 0x5150
        MOV_P            R3, 2, R8, R0, R0   # 0x5154
        C_SUB            R1, R3   # 0x5158
        ADD              R0, R1, R0, R0   # 0x515a
        SHRI             R1, R11, 23   # 0x515e
        ADD              R0, R1, R0, R0   # 0x5162
        MOVI             R1, 1   # 0x5166
        SUB              R3, R1, R0, R0   # 0x516a
        SETP_LT_NP       P0, R0, R8, R3   # 0x516e
        ST_PRED_LOCAL    1, 32   # 0x5172
        MOV_P            R3, 0, R8, R0, R0   # 0x5176
        FFMA_ACC_F0      R6, R5, R11   # 0x517a
        MOVI48           R5, 8388607   # 0x517c
        AND              R7, R11, R5, R0   # 0x5182
        MOVI48           R11, 8388608   # 0x5186
        ADDI             R5, R3, -1   # 0x518c
        SHL              R5, R1, R5, R0   # 0x5190
        SHL              R8, R1, R3, R0   # 0x5194
        ADDI             R8, R8, -1   # 0x5198
        OR               R9, R7, R11, R0   # 0x519c
        AND              R8, R9, R8, R0   # 0x51a0
        SETP_LT_U_NP     P0, R0, R5, R8   # 0x51a4
        ST_PRED_LOCAL    1, 200   # 0x51a8
        MOVI48           R10, 2147483647   # 0x51ac
        SETP_EQ_NP       P0, R0, R8, R5   # 0x51b2
        ST_PRED_LOCAL    1, 204   # 0x51b6
        MOVI48           R8, 1065353216   # 0x51ba
        SHR              R5, R9, R3, R0   # 0x51c0
        ANDI             R3, R5, 1   # 0x51c4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x51c8
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x51cc
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x51d0
        PAND             P0, 2, 0   # 0x51d4
        POR              P0, 1, 0   # 0x51d6
        LD_PRED_LOCAL    2, 200   # 0x51d8
        PAND             P0, 1, 0   # 0x51dc
        ADDI             R0, R0, -127   # 0x51de
        SHLI             R3, R0, 23   # 0x51e2
        C_OR             R3, R7   # 0x51e6
        LD_PRED_LOCAL    2, 196   # 0x51e8
        POR              P0, 1, 0   # 0x51ec
        C_ADD            R3, R8   # 0x51ee
        ADDI_P           R5, 0, R5, 1   # 0x51f0
        LD_PRED_LOCAL    1, 32   # 0x51f4
        MOV_P            R5, 0, R14, R0, R0   # 0x51f8
        MOVI48           R6, 4294967169   # 0x51fc
        SETP_LT_NP       P0, R0, R6, R0   # 0x5202
        MOV_P            R5, 0, R3, R0, R0   # 0x5206
        MOVI             R3, 127   # 0x520a
        SETP_LT_NP       P0, R0, R3, R0   # 0x520e
        MOVI48           R6, 2139095040   # 0x5212
        MOV_P            R5, 0, R6, R0, R0   # 0x5218
        SETP_EQ_NP       P0, R0, R13, R6   # 0x521c
        MOV_P            R5, 0, R14, R0, R0   # 0x5220
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5224
        MOV_P            R5, 1, R14, R0, R0   # 0x5228
        LD_LOCAL         R0, 24   # 0x522c
        XOR              R0, R4, R0, R0   # 0x5230
        MOVI48           R3, 2147483648   # 0x5234
        C_AND            R0, R3   # 0x523a
        SETP_EQ_NPI      P1, R0, R13, 0   # 0x523c
        MOV_P            R5, 1, R6, R0, R0   # 0x5240
        SETP_EQ_NP       P1, R0, R2, R6   # 0x5244
        MOV_P            R5, 1, R6, R0, R0   # 0x5248
        OR               R4, R5, R0, R0   # 0x524c
        C_MOV            R0, R4   # 0x5250
        MOV_P            R0, 0, R10, R0, R0   # 0x5252
        MOV_P            R4, 1, R0, R0, R0   # 0x5256
        OR               R0, R2, R13, R0   # 0x525a
        SETP_LT_U_NP     P0, R0, R6, R2   # 0x525e
        SETP_LT_U_NP     P1, R0, R6, R13   # 0x5262
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5266
        MOV_P            R4, 2, R10, R0, R0   # 0x526a
        MOV_P            R4, 1, R10, R0, R0   # 0x526e
        MOV_P            R4, 0, R10, R0, R0   # 0x5272
        LD_LOCAL         R0, 40   # 0x5276
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x527a
        LD_PRED_LOCAL    2, 192   # 0x527e
        PXOR             P0, 0, 1   # 0x5282
        MOVI48           R2, 4294967295   # 0x5284
        BRA_PRED         0, L5294   # 0x528a
L528e:  ST_LOCAL         R4, 40   # 0x528e
        C_MOV            R2, R1   # 0x5292
L5294:  ST_LOCAL         R2, 52   # 0x5294
        LD_LOCAL         R0, 28   # 0x5298
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x529c
        PXOR             P0, 0, 1   # 0x52a0
        BRA_PRED         0, L54ec   # 0x52a2
        MOVI48           R0, 3212836864   # 0x52a6
        LD_LOCAL         R1, 16   # 0x52ac
        FSUB             R1, R0, R1, R0   # 0x52b0
        LD_LOCAL         R14, 72   # 0x52b4
        SETP_LT_U_NP     P0, R0, R14, R11   # 0x52b8
        ST_PRED_LOCAL    1, 32   # 0x52bc
        C_MOV            R5, R14   # 0x52c0
        LD_LOCAL         R0, 120   # 0x52c2
        MOV_P            R5, 0, R0, R0, R0   # 0x52c6
        MOVI48           R0, 8388607   # 0x52ca
        AND              R0, R5, R0, R0   # 0x52d0
        MOVI48           R9, 8388607   # 0x52d4
        C_OR             R0, R8   # 0x52da
        RCP_F32          R2, R0, R0, R0   # 0x52dc
        FNEG_F0          R4, R0, R0, R0   # 0x52e0
        FFMA_F0          R3, R4, R2, R8   # 0x52e4
        FFMA_ACC_F0      R2, R2, R3   # 0x52e8
        FABS_F0          R3, R1, R0, R0   # 0x52ea
        MOVI48           R6, 1266679808   # 0x52ee
        C_FMUL           R3, R6   # 0x52f4
        FFMA_F0          R6, R4, R2, R8   # 0x52f6
        FFMA_F0          R7, R2, R6, R2   # 0x52fa
        AND              R2, R1, R10, R0   # 0x52fe
        SETP_LT_U_NP     P2, R0, R2, R11   # 0x5302
        C_MOV            R10, R2   # 0x5306
        MOV_P            R10, 2, R3, R0, R0   # 0x5308
        AND              R3, R10, R9, R0   # 0x530c
        OR               R6, R3, R8, R0   # 0x5310
        C_MOV            R3, R6   # 0x5314
        C_FMUL           R3, R7   # 0x5316
        FFMA_F0          R8, R4, R3, R6   # 0x5318
        FFMA_ACC_F0      R3, R8, R7   # 0x531c
        ADDI             R7, R3, -1   # 0x531e
        FSUB             R8, R3, R7, R0   # 0x5322
        MOVI48           R13, 1056964608   # 0x5326
        C_FMUL           R8, R13   # 0x532c
        FFMA_F0          R11, R4, R3, R6   # 0x532e
        FFMA_F0          R0, R0, R8, R11   # 0x5332
        ANDI             R8, R3, 1   # 0x5336
        SETP_NE_NPI      P1, R0, R8, 0   # 0x533a
        C_MOV            R8, R3   # 0x533e
        MOV_P            R8, 1, R7, R0, R0   # 0x5340
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5344
        C_MOV            R12, R3   # 0x5348
        MOV_P            R12, 0, R8, R0, R0   # 0x534a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x534e
        MOV_P            R12, 0, R7, R0, R0   # 0x5352
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x5356
        C_MOV            R9, R3   # 0x535a
        MOV_P            R9, 0, R12, R0, R0   # 0x535c
        MOVI48           R12, 8388608   # 0x5360
        ADDI             R0, R3, 1   # 0x5366
        FSUB             R3, R0, R3, R0   # 0x536a
        C_FMUL           R3, R13   # 0x536e
        C_MOV            R7, R9   # 0x5370
        MOV_P            R7, 1, R0, R0, R0   # 0x5372
        FFMA_F0          R3, R4, R3, R11   # 0x5376
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x537a
        C_MOV            R8, R9   # 0x537e
        MOV_P            R8, 0, R7, R0, R0   # 0x5380
        MOVI             R13, 0   # 0x5384
        SETP_LT_F_NP     P0, R0, R13, R3   # 0x5388
        MOV_P            R8, 0, R0, R0, R0   # 0x538c
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x5390
        MOV_P            R9, 0, R8, R0, R0   # 0x5394
        SHRI             R0, R5, 23   # 0x5398
        MOVI             R3, 0   # 0x539c
        MOVI             R7, 24   # 0x53a0
        LD_PRED_LOCAL    1, 32   # 0x53a4
        MOV_P            R3, 0, R7, R0, R0   # 0x53a8
        SUB              R0, R3, R0, R0   # 0x53ac
        SHRI             R3, R10, 23   # 0x53b0
        MOVI48           R10, 2147483647   # 0x53b4
        MOVI             R5, 0   # 0x53ba
        MOV_P            R5, 2, R7, R0, R0   # 0x53be
        C_SUB            R3, R5   # 0x53c2
        ADD              R0, R3, R0, R0   # 0x53c4
        SHRI             R3, R9, 23   # 0x53c8
        ADD              R0, R3, R0, R0   # 0x53cc
        MOVI             R8, 1   # 0x53d0
        SUB              R3, R8, R0, R0   # 0x53d4
        SETP_LT_NP       P0, R0, R7, R3   # 0x53d8
        ST_PRED_LOCAL    1, 32   # 0x53dc
        MOV_P            R3, 0, R7, R0, R0   # 0x53e0
        FFMA_F0          R5, R4, R9, R6   # 0x53e4
        MOVI48           R4, 8388607   # 0x53e8
        AND              R6, R9, R4, R0   # 0x53ee
        ADDI             R4, R3, -1   # 0x53f2
        SHL              R4, R8, R4, R0   # 0x53f6
        SHL              R7, R8, R3, R0   # 0x53fa
        ADDI             R7, R7, -1   # 0x53fe
        OR               R8, R6, R12, R0   # 0x5402
        AND              R7, R8, R7, R0   # 0x5406
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x540a
        ST_PRED_LOCAL    1, 200   # 0x540e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5412
        ST_PRED_LOCAL    1, 204   # 0x5416
        SHR              R4, R8, R3, R0   # 0x541a
        MOVI48           R8, 1065353216   # 0x541e
        ANDI             R3, R4, 1   # 0x5424
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5428
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x542c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5430
        PAND             P0, 2, 0   # 0x5434
        POR              P0, 1, 0   # 0x5436
        LD_PRED_LOCAL    2, 200   # 0x5438
        PAND             P0, 1, 0   # 0x543c
        ADDI             R0, R0, -127   # 0x543e
        SHLI             R3, R0, 23   # 0x5442
        C_OR             R3, R6   # 0x5446
        LD_PRED_LOCAL    2, 196   # 0x5448
        POR              P0, 1, 0   # 0x544c
        C_ADD            R3, R8   # 0x544e
        ADDI_P           R4, 0, R4, 1   # 0x5450
        LD_PRED_LOCAL    1, 32   # 0x5454
        MOV_P            R4, 0, R13, R0, R0   # 0x5458
        MOVI48           R5, 4294967169   # 0x545c
        SETP_LT_NP       P0, R0, R5, R0   # 0x5462
        MOV_P            R4, 0, R3, R0, R0   # 0x5466
        MOVI             R3, 127   # 0x546a
        SETP_LT_NP       P0, R0, R3, R0   # 0x546e
        MOVI48           R3, 2139095040   # 0x5472
        MOV_P            R4, 0, R3, R0, R0   # 0x5478
        SETP_EQ_NP       P0, R0, R14, R3   # 0x547c
        MOV_P            R4, 0, R13, R0, R0   # 0x5480
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5484
        MOV_P            R4, 1, R13, R0, R0   # 0x5488
        LD_LOCAL         R0, 28   # 0x548c
        XOR              R0, R1, R0, R0   # 0x5490
        MOVI48           R1, 2147483648   # 0x5494
        C_AND            R0, R1   # 0x549a
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x549c
        MOV_P            R4, 1, R3, R0, R0   # 0x54a0
        SETP_EQ_NP       P1, R0, R2, R3   # 0x54a4
        MOV_P            R4, 1, R3, R0, R0   # 0x54a8
        C_OR             R4, R0   # 0x54ac
        C_MOV            R0, R4   # 0x54ae
        MOV_P            R0, 0, R10, R0, R0   # 0x54b0
        MOV_P            R4, 1, R0, R0, R0   # 0x54b4
        OR               R0, R2, R14, R0   # 0x54b8
        SETP_LT_U_NP     P0, R0, R3, R2   # 0x54bc
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x54c0
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x54c4
        MOV_P            R4, 2, R10, R0, R0   # 0x54c8
        MOV_P            R4, 1, R10, R0, R0   # 0x54cc
        MOV_P            R4, 0, R10, R0, R0   # 0x54d0
        MOVI             R1, 2   # 0x54d4
        LD_LOCAL         R0, 40   # 0x54d8
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x54dc
        LD_PRED_LOCAL    2, 192   # 0x54e0
        BRA_PRED         0, L572a   # 0x54e4
        BRA              L5732   # 0x54e8
L54ec:  LD_LOCAL         R14, 72   # 0x54ec
        SETP_LT_U_NP     P0, R0, R14, R11   # 0x54f0
        ST_PRED_LOCAL    1, 32   # 0x54f4
        C_MOV            R5, R14   # 0x54f8
        LD_LOCAL         R0, 120   # 0x54fa
        MOV_P            R5, 0, R0, R0, R0   # 0x54fe
        MOVI48           R0, 8388607   # 0x5502
        AND              R0, R5, R0, R0   # 0x5508
        MOVI48           R9, 8388607   # 0x550c
        C_OR             R0, R8   # 0x5512
        RCP_F32          R1, R0, R0, R0   # 0x5514
        FNEG_F0          R4, R0, R0, R0   # 0x5518
        FFMA_F0          R2, R4, R1, R8   # 0x551c
        FFMA_ACC_F0      R1, R1, R2   # 0x5520
        LD_LOCAL         R2, 16   # 0x5522
        FSUB             R2, R8, R2, R0   # 0x5526
        FABS_F0          R3, R2, R0, R0   # 0x552a
        MOVI48           R6, 1266679808   # 0x552e
        C_FMUL           R3, R6   # 0x5534
        FFMA_F0          R6, R4, R1, R8   # 0x5536
        FFMA_F0          R7, R1, R6, R1   # 0x553a
        AND              R1, R2, R10, R0   # 0x553e
        SETP_LT_U_NP     P2, R0, R1, R11   # 0x5542
        C_MOV            R10, R1   # 0x5546
        MOV_P            R10, 2, R3, R0, R0   # 0x5548
        AND              R3, R10, R9, R0   # 0x554c
        OR               R6, R3, R8, R0   # 0x5550
        C_MOV            R3, R6   # 0x5554
        C_FMUL           R3, R7   # 0x5556
        FFMA_F0          R8, R4, R3, R6   # 0x5558
        FFMA_ACC_F0      R3, R8, R7   # 0x555c
        ADDI             R7, R3, -1   # 0x555e
        FSUB             R8, R3, R7, R0   # 0x5562
        MOVI48           R13, 1056964608   # 0x5566
        C_FMUL           R8, R13   # 0x556c
        FFMA_F0          R11, R4, R3, R6   # 0x556e
        FFMA_F0          R0, R0, R8, R11   # 0x5572
        ANDI             R8, R3, 1   # 0x5576
        SETP_NE_NPI      P1, R0, R8, 0   # 0x557a
        C_MOV            R8, R3   # 0x557e
        MOV_P            R8, 1, R7, R0, R0   # 0x5580
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5584
        C_MOV            R12, R3   # 0x5588
        MOV_P            R12, 0, R8, R0, R0   # 0x558a
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x558e
        MOV_P            R12, 0, R7, R0, R0   # 0x5592
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x5596
        C_MOV            R9, R3   # 0x559a
        MOV_P            R9, 0, R12, R0, R0   # 0x559c
        MOVI48           R12, 8388608   # 0x55a0
        ADDI             R0, R3, 1   # 0x55a6
        FSUB             R3, R0, R3, R0   # 0x55aa
        C_FMUL           R3, R13   # 0x55ae
        C_MOV            R7, R9   # 0x55b0
        MOV_P            R7, 1, R0, R0, R0   # 0x55b2
        FFMA_F0          R3, R4, R3, R11   # 0x55b6
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x55ba
        C_MOV            R8, R9   # 0x55be
        MOV_P            R8, 0, R7, R0, R0   # 0x55c0
        MOVI             R13, 0   # 0x55c4
        SETP_LT_F_NP     P0, R0, R13, R3   # 0x55c8
        MOV_P            R8, 0, R0, R0, R0   # 0x55cc
        SETP_LT_F_NP     P0, R0, R13, R11   # 0x55d0
        MOV_P            R9, 0, R8, R0, R0   # 0x55d4
        SHRI             R0, R5, 23   # 0x55d8
        MOVI             R3, 0   # 0x55dc
        MOVI             R7, 24   # 0x55e0
        LD_PRED_LOCAL    1, 32   # 0x55e4
        MOV_P            R3, 0, R7, R0, R0   # 0x55e8
        SUB              R0, R3, R0, R0   # 0x55ec
        SHRI             R3, R10, 23   # 0x55f0
        MOVI48           R10, 2147483647   # 0x55f4
        MOVI             R5, 0   # 0x55fa
        MOV_P            R5, 2, R7, R0, R0   # 0x55fe
        C_SUB            R3, R5   # 0x5602
        ADD              R0, R3, R0, R0   # 0x5604
        SHRI             R3, R9, 23   # 0x5608
        ADD              R0, R3, R0, R0   # 0x560c
        MOVI             R8, 1   # 0x5610
        SUB              R3, R8, R0, R0   # 0x5614
        SETP_LT_NP       P0, R0, R7, R3   # 0x5618
        ST_PRED_LOCAL    1, 32   # 0x561c
        MOV_P            R3, 0, R7, R0, R0   # 0x5620
        FFMA_F0          R5, R4, R9, R6   # 0x5624
        MOVI48           R4, 8388607   # 0x5628
        AND              R6, R9, R4, R0   # 0x562e
        ADDI             R4, R3, -1   # 0x5632
        SHL              R4, R8, R4, R0   # 0x5636
        SHL              R7, R8, R3, R0   # 0x563a
        ADDI             R7, R7, -1   # 0x563e
        OR               R8, R6, R12, R0   # 0x5642
        AND              R7, R8, R7, R0   # 0x5646
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x564a
        ST_PRED_LOCAL    1, 200   # 0x564e
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5652
        ST_PRED_LOCAL    1, 204   # 0x5656
        SHR              R4, R8, R3, R0   # 0x565a
        MOVI48           R8, 1065353216   # 0x565e
        ANDI             R3, R4, 1   # 0x5664
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5668
        SETP_LT_F_NP     P1, R0, R13, R5   # 0x566c
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5670
        PAND             P0, 2, 0   # 0x5674
        POR              P0, 1, 0   # 0x5676
        LD_PRED_LOCAL    2, 200   # 0x5678
        PAND             P0, 1, 0   # 0x567c
        ADDI             R0, R0, -127   # 0x567e
        SHLI             R3, R0, 23   # 0x5682
        C_OR             R3, R6   # 0x5686
        LD_PRED_LOCAL    2, 196   # 0x5688
        POR              P0, 1, 0   # 0x568c
        C_ADD            R3, R8   # 0x568e
        ADDI_P           R4, 0, R4, 1   # 0x5690
        LD_PRED_LOCAL    1, 32   # 0x5694
        MOV_P            R4, 0, R13, R0, R0   # 0x5698
        MOVI48           R5, 4294967169   # 0x569c
        SETP_LT_NP       P0, R0, R5, R0   # 0x56a2
        MOV_P            R4, 0, R3, R0, R0   # 0x56a6
        MOVI             R3, 127   # 0x56aa
        SETP_LT_NP       P0, R0, R3, R0   # 0x56ae
        MOVI48           R3, 2139095040   # 0x56b2
        MOV_P            R4, 0, R3, R0, R0   # 0x56b8
        SETP_EQ_NP       P0, R0, R14, R3   # 0x56bc
        MOV_P            R4, 0, R13, R0, R0   # 0x56c0
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x56c4
        MOV_P            R4, 1, R13, R0, R0   # 0x56c8
        LD_LOCAL         R0, 28   # 0x56cc
        XOR              R0, R2, R0, R0   # 0x56d0
        MOVI48           R2, 2147483648   # 0x56d4
        C_AND            R0, R2   # 0x56da
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x56dc
        MOV_P            R4, 1, R3, R0, R0   # 0x56e0
        SETP_EQ_NP       P1, R0, R1, R3   # 0x56e4
        MOV_P            R4, 1, R3, R0, R0   # 0x56e8
        C_OR             R4, R0   # 0x56ec
        C_MOV            R0, R4   # 0x56ee
        MOV_P            R0, 0, R10, R0, R0   # 0x56f0
        MOV_P            R4, 1, R0, R0, R0   # 0x56f4
        OR               R0, R1, R14, R0   # 0x56f8
        SETP_LT_U_NP     P0, R0, R3, R1   # 0x56fc
        SETP_LT_U_NP     P1, R0, R3, R14   # 0x5700
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5704
        MOV_P            R4, 2, R10, R0, R0   # 0x5708
        MOV_P            R4, 1, R10, R0, R0   # 0x570c
        MOV_P            R4, 0, R10, R0, R0   # 0x5710
        LD_LOCAL         R0, 40   # 0x5714
        SETP_LT_F_NP     P0, R0, R4, R0   # 0x5718
        LD_PRED_LOCAL    2, 192   # 0x571c
        PXOR             P0, 0, 1   # 0x5720
        MOVI             R1, 3   # 0x5722
        BRA_PRED         0, L5732   # 0x5726
L572a:  ST_LOCAL         R4, 40   # 0x572a
        ST_LOCAL         R1, 52   # 0x572e
L5732:  LD_LOCAL         R0, 36   # 0x5732
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5736
        PXOR             P0, 0, 1   # 0x573a
        BRA_PRED         0, L598e   # 0x573c
        MOVI48           R0, 3212836864   # 0x5740
        LD_LOCAL         R1, 12   # 0x5746
        FSUB             R1, R0, R1, R0   # 0x574a
        LD_LOCAL         R14, 68   # 0x574e
        SETP_LT_U_NP     P0, R0, R14, R12   # 0x5752
        ST_PRED_LOCAL    1, 32   # 0x5756
        C_MOV            R5, R14   # 0x575a
        LD_LOCAL         R0, 116   # 0x575c
        MOV_P            R5, 0, R0, R0, R0   # 0x5760
        MOVI48           R0, 8388607   # 0x5764
        AND              R0, R5, R0, R0   # 0x576a
        MOVI48           R9, 8388607   # 0x576e
        C_OR             R0, R8   # 0x5774
        RCP_F32          R2, R0, R0, R0   # 0x5776
        FNEG_F0          R4, R0, R0, R0   # 0x577a
        FFMA_F0          R3, R4, R2, R8   # 0x577e
        FFMA_ACC_F0      R2, R2, R3   # 0x5782
        FABS_F0          R3, R1, R0, R0   # 0x5784
        MOVI48           R6, 1266679808   # 0x5788
        C_FMUL           R3, R6   # 0x578e
        FFMA_F0          R6, R4, R2, R8   # 0x5790
        FFMA_F0          R7, R2, R6, R2   # 0x5794
        AND              R2, R1, R10, R0   # 0x5798
        SETP_LT_U_NP     P2, R0, R2, R12   # 0x579c
        C_MOV            R10, R2   # 0x57a0
        MOV_P            R10, 2, R3, R0, R0   # 0x57a2
        AND              R3, R10, R9, R0   # 0x57a6
        OR               R6, R3, R8, R0   # 0x57aa
        C_MOV            R3, R6   # 0x57ae
        C_FMUL           R3, R7   # 0x57b0
        FFMA_F0          R8, R4, R3, R6   # 0x57b2
        FFMA_ACC_F0      R3, R8, R7   # 0x57b6
        ADDI             R7, R3, -1   # 0x57b8
        FSUB             R8, R3, R7, R0   # 0x57bc
        MOVI48           R13, 1056964608   # 0x57c0
        C_FMUL           R8, R13   # 0x57c6
        FFMA_F0          R11, R4, R3, R6   # 0x57c8
        FFMA_F0          R0, R0, R8, R11   # 0x57cc
        ANDI             R8, R3, 1   # 0x57d0
        SETP_NE_NPI      P1, R0, R8, 0   # 0x57d4
        C_MOV            R8, R3   # 0x57d8
        MOV_P            R8, 1, R7, R0, R0   # 0x57da
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x57de
        C_MOV            R12, R3   # 0x57e2
        MOV_P            R12, 0, R8, R0, R0   # 0x57e4
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x57e8
        MOV_P            R12, 0, R7, R0, R0   # 0x57ec
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x57f0
        C_MOV            R9, R3   # 0x57f4
        MOV_P            R9, 0, R12, R0, R0   # 0x57f6
        ADDI             R0, R3, 1   # 0x57fa
        FSUB             R3, R0, R3, R0   # 0x57fe
        C_FMUL           R3, R13   # 0x5802
        C_MOV            R7, R9   # 0x5804
        MOV_P            R7, 1, R0, R0, R0   # 0x5806
        FFMA_F0          R3, R4, R3, R11   # 0x580a
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x580e
        C_MOV            R8, R9   # 0x5812
        MOV_P            R8, 0, R7, R0, R0   # 0x5814
        MOVI             R12, 0   # 0x5818
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x581c
        MOV_P            R8, 0, R0, R0, R0   # 0x5820
        SETP_LT_F_NP     P0, R0, R12, R11   # 0x5824
        MOV_P            R9, 0, R8, R0, R0   # 0x5828
        SHRI             R0, R5, 23   # 0x582c
        MOVI             R3, 0   # 0x5830
        MOVI             R8, 24   # 0x5834
        LD_PRED_LOCAL    1, 32   # 0x5838
        MOV_P            R3, 0, R8, R0, R0   # 0x583c
        SUB              R0, R3, R0, R0   # 0x5840
        SHRI             R3, R10, 23   # 0x5844
        MOVI48           R10, 2147483647   # 0x5848
        MOVI             R5, 0   # 0x584e
        MOV_P            R5, 2, R8, R0, R0   # 0x5852
        C_SUB            R3, R5   # 0x5856
        ADD              R0, R3, R0, R0   # 0x5858
        SHRI             R3, R9, 23   # 0x585c
        ADD              R0, R3, R0, R0   # 0x5860
        MOVI             R7, 1   # 0x5864
        SUB              R3, R7, R0, R0   # 0x5868
        SETP_LT_NP       P0, R0, R8, R3   # 0x586c
        ST_PRED_LOCAL    1, 32   # 0x5870
        MOV_P            R3, 0, R8, R0, R0   # 0x5874
        FFMA_F0          R5, R4, R9, R6   # 0x5878
        MOVI48           R4, 8388607   # 0x587c
        AND              R6, R9, R4, R0   # 0x5882
        ADDI             R4, R3, -1   # 0x5886
        SHL              R4, R7, R4, R0   # 0x588a
        C_SHL            R7, R3   # 0x588e
        ADDI             R7, R7, -1   # 0x5890
        MOVI48           R8, 8388608   # 0x5894
        OR               R8, R6, R8, R0   # 0x589a
        AND              R7, R8, R7, R0   # 0x589e
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x58a2
        ST_PRED_LOCAL    1, 200   # 0x58a6
        SETP_EQ_NP       P0, R0, R7, R4   # 0x58aa
        ST_PRED_LOCAL    1, 204   # 0x58ae
        SHR              R4, R8, R3, R0   # 0x58b2
        MOVI48           R8, 1065353216   # 0x58b6
        ANDI             R3, R4, 1   # 0x58bc
        SETP_NE_NPI      P0, R0, R3, 0   # 0x58c0
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x58c4
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x58c8
        PAND             P0, 2, 0   # 0x58cc
        POR              P0, 1, 0   # 0x58ce
        LD_PRED_LOCAL    2, 200   # 0x58d0
        PAND             P0, 1, 0   # 0x58d4
        ADDI             R0, R0, -127   # 0x58d6
        SHLI             R3, R0, 23   # 0x58da
        C_OR             R3, R6   # 0x58de
        LD_PRED_LOCAL    2, 196   # 0x58e0
        POR              P0, 1, 0   # 0x58e4
        C_ADD            R3, R8   # 0x58e6
        ADDI_P           R4, 0, R4, 1   # 0x58e8
        LD_PRED_LOCAL    1, 32   # 0x58ec
        MOV_P            R4, 0, R12, R0, R0   # 0x58f0
        MOVI48           R5, 4294967169   # 0x58f4
        SETP_LT_NP       P0, R0, R5, R0   # 0x58fa
        MOV_P            R4, 0, R3, R0, R0   # 0x58fe
        MOVI             R3, 127   # 0x5902
        SETP_LT_NP       P0, R0, R3, R0   # 0x5906
        MOVI             R3, 0   # 0x590a
        MOVI48           R9, 2139095040   # 0x590e
        MOV_P            R4, 0, R9, R0, R0   # 0x5914
        SETP_EQ_NP       P0, R0, R14, R9   # 0x5918
        MOV_P            R4, 0, R3, R0, R0   # 0x591c
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5920
        MOV_P            R4, 1, R3, R0, R0   # 0x5924
        LD_LOCAL         R5, 36   # 0x5928
        XOR              R0, R1, R5, R0   # 0x592c
        MOVI48           R1, 2147483648   # 0x5930
        C_AND            R0, R1   # 0x5936
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5938
        MOV_P            R4, 1, R9, R0, R0   # 0x593c
        SETP_EQ_NP       P1, R0, R2, R9   # 0x5940
        MOV_P            R4, 1, R9, R0, R0   # 0x5944
        OR               R1, R4, R0, R0   # 0x5948
        C_MOV            R0, R1   # 0x594c
        MOV_P            R0, 0, R10, R0, R0   # 0x594e
        MOV_P            R1, 1, R0, R0, R0   # 0x5952
        OR               R0, R2, R14, R0   # 0x5956
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x595a
        SETP_LT_U_NP     P1, R0, R9, R14   # 0x595e
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5962
        MOV_P            R1, 2, R10, R0, R0   # 0x5966
        MOV_P            R1, 1, R10, R0, R0   # 0x596a
        MOV_P            R1, 0, R10, R0, R0   # 0x596e
        MOVI             R2, 4   # 0x5972
        LD_LOCAL         R0, 40   # 0x5976
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x597a
        LD_PRED_LOCAL    2, 192   # 0x597e
        LD_LOCAL         R12, 52   # 0x5982
        BRA_PRED         0, L5bda   # 0x5986
        BRA              L5be0   # 0x598a
L598e:  MOVI48           R0, 1082130432   # 0x598e
        LD_LOCAL         R1, 12   # 0x5994
        FSUB             R1, R0, R1, R0   # 0x5998
        LD_LOCAL         R14, 68   # 0x599c
        SETP_LT_U_NP     P0, R0, R14, R12   # 0x59a0
        ST_PRED_LOCAL    1, 32   # 0x59a4
        C_MOV            R5, R14   # 0x59a8
        LD_LOCAL         R0, 116   # 0x59aa
        MOV_P            R5, 0, R0, R0, R0   # 0x59ae
        MOVI48           R0, 8388607   # 0x59b2
        AND              R0, R5, R0, R0   # 0x59b8
        MOVI48           R9, 8388607   # 0x59bc
        C_OR             R0, R8   # 0x59c2
        RCP_F32          R2, R0, R0, R0   # 0x59c4
        FNEG_F0          R4, R0, R0, R0   # 0x59c8
        FFMA_F0          R3, R4, R2, R8   # 0x59cc
        FFMA_ACC_F0      R2, R2, R3   # 0x59d0
        FABS_F0          R3, R1, R0, R0   # 0x59d2
        MOVI48           R6, 1266679808   # 0x59d6
        C_FMUL           R3, R6   # 0x59dc
        FFMA_F0          R6, R4, R2, R8   # 0x59de
        FFMA_F0          R7, R2, R6, R2   # 0x59e2
        AND              R2, R1, R10, R0   # 0x59e6
        SETP_LT_U_NP     P2, R0, R2, R12   # 0x59ea
        C_MOV            R10, R2   # 0x59ee
        MOV_P            R10, 2, R3, R0, R0   # 0x59f0
        AND              R3, R10, R9, R0   # 0x59f4
        OR               R6, R3, R8, R0   # 0x59f8
        C_MOV            R3, R6   # 0x59fc
        C_FMUL           R3, R7   # 0x59fe
        FFMA_F0          R8, R4, R3, R6   # 0x5a00
        FFMA_ACC_F0      R3, R8, R7   # 0x5a04
        ADDI             R7, R3, -1   # 0x5a06
        FSUB             R8, R3, R7, R0   # 0x5a0a
        MOVI48           R13, 1056964608   # 0x5a0e
        C_FMUL           R8, R13   # 0x5a14
        FFMA_F0          R11, R4, R3, R6   # 0x5a16
        FFMA_F0          R0, R0, R8, R11   # 0x5a1a
        ANDI             R8, R3, 1   # 0x5a1e
        SETP_NE_NPI      P1, R0, R8, 0   # 0x5a22
        C_MOV            R8, R3   # 0x5a26
        MOV_P            R8, 1, R7, R0, R0   # 0x5a28
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x5a2c
        C_MOV            R12, R3   # 0x5a30
        MOV_P            R12, 0, R8, R0, R0   # 0x5a32
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x5a36
        MOV_P            R12, 0, R7, R0, R0   # 0x5a3a
        SETP_LT_F_NPI    P0, R0, R11, 0   # 0x5a3e
        C_MOV            R9, R3   # 0x5a42
        MOV_P            R9, 0, R12, R0, R0   # 0x5a44
        ADDI             R0, R3, 1   # 0x5a48
        FSUB             R3, R0, R3, R0   # 0x5a4c
        C_FMUL           R3, R13   # 0x5a50
        C_MOV            R7, R9   # 0x5a52
        MOV_P            R7, 1, R0, R0, R0   # 0x5a54
        FFMA_F0          R3, R4, R3, R11   # 0x5a58
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x5a5c
        C_MOV            R8, R9   # 0x5a60
        MOV_P            R8, 0, R7, R0, R0   # 0x5a62
        MOVI             R12, 0   # 0x5a66
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x5a6a
        MOV_P            R8, 0, R0, R0, R0   # 0x5a6e
        SETP_LT_F_NP     P0, R0, R12, R11   # 0x5a72
        MOV_P            R9, 0, R8, R0, R0   # 0x5a76
        SHRI             R0, R5, 23   # 0x5a7a
        MOVI             R3, 0   # 0x5a7e
        MOVI             R8, 24   # 0x5a82
        LD_PRED_LOCAL    1, 32   # 0x5a86
        MOV_P            R3, 0, R8, R0, R0   # 0x5a8a
        SUB              R0, R3, R0, R0   # 0x5a8e
        SHRI             R3, R10, 23   # 0x5a92
        MOVI48           R10, 2147483647   # 0x5a96
        MOVI             R5, 0   # 0x5a9c
        MOV_P            R5, 2, R8, R0, R0   # 0x5aa0
        C_SUB            R3, R5   # 0x5aa4
        ADD              R0, R3, R0, R0   # 0x5aa6
        SHRI             R3, R9, 23   # 0x5aaa
        ADD              R0, R3, R0, R0   # 0x5aae
        MOVI             R7, 1   # 0x5ab2
        SUB              R3, R7, R0, R0   # 0x5ab6
        SETP_LT_NP       P0, R0, R8, R3   # 0x5aba
        ST_PRED_LOCAL    1, 32   # 0x5abe
        MOV_P            R3, 0, R8, R0, R0   # 0x5ac2
        FFMA_F0          R5, R4, R9, R6   # 0x5ac6
        MOVI48           R4, 8388607   # 0x5aca
        AND              R6, R9, R4, R0   # 0x5ad0
        ADDI             R4, R3, -1   # 0x5ad4
        SHL              R4, R7, R4, R0   # 0x5ad8
        C_SHL            R7, R3   # 0x5adc
        ADDI             R7, R7, -1   # 0x5ade
        MOVI48           R8, 8388608   # 0x5ae2
        OR               R8, R6, R8, R0   # 0x5ae8
        AND              R7, R8, R7, R0   # 0x5aec
        SETP_LT_U_NP     P0, R0, R4, R7   # 0x5af0
        ST_PRED_LOCAL    1, 200   # 0x5af4
        SETP_EQ_NP       P0, R0, R7, R4   # 0x5af8
        ST_PRED_LOCAL    1, 204   # 0x5afc
        SHR              R4, R8, R3, R0   # 0x5b00
        MOVI48           R8, 1065353216   # 0x5b04
        ANDI             R3, R4, 1   # 0x5b0a
        SETP_NE_NPI      P0, R0, R3, 0   # 0x5b0e
        SETP_LT_F_NP     P1, R0, R12, R5   # 0x5b12
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x5b16
        PAND             P0, 2, 0   # 0x5b1a
        POR              P0, 1, 0   # 0x5b1c
        LD_PRED_LOCAL    2, 200   # 0x5b1e
        PAND             P0, 1, 0   # 0x5b22
        ADDI             R0, R0, -127   # 0x5b24
        SHLI             R3, R0, 23   # 0x5b28
        C_OR             R3, R6   # 0x5b2c
        LD_PRED_LOCAL    2, 196   # 0x5b2e
        POR              P0, 1, 0   # 0x5b32
        C_ADD            R3, R8   # 0x5b34
        ADDI_P           R4, 0, R4, 1   # 0x5b36
        LD_PRED_LOCAL    1, 32   # 0x5b3a
        MOV_P            R4, 0, R12, R0, R0   # 0x5b3e
        MOVI48           R5, 4294967169   # 0x5b42
        SETP_LT_NP       P0, R0, R5, R0   # 0x5b48
        MOV_P            R4, 0, R3, R0, R0   # 0x5b4c
        MOVI             R3, 127   # 0x5b50
        SETP_LT_NP       P0, R0, R3, R0   # 0x5b54
        MOVI             R3, 0   # 0x5b58
        MOVI48           R9, 2139095040   # 0x5b5c
        MOV_P            R4, 0, R9, R0, R0   # 0x5b62
        SETP_EQ_NP       P0, R0, R14, R9   # 0x5b66
        MOV_P            R4, 0, R3, R0, R0   # 0x5b6a
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x5b6e
        MOV_P            R4, 1, R3, R0, R0   # 0x5b72
        LD_LOCAL         R5, 36   # 0x5b76
        XOR              R0, R1, R5, R0   # 0x5b7a
        MOVI48           R1, 2147483648   # 0x5b7e
        C_AND            R0, R1   # 0x5b84
        SETP_EQ_NPI      P1, R0, R14, 0   # 0x5b86
        MOV_P            R4, 1, R9, R0, R0   # 0x5b8a
        SETP_EQ_NP       P1, R0, R2, R9   # 0x5b8e
        MOV_P            R4, 1, R9, R0, R0   # 0x5b92
        OR               R1, R4, R0, R0   # 0x5b96
        C_MOV            R0, R1   # 0x5b9a
        MOV_P            R0, 0, R10, R0, R0   # 0x5b9c
        MOV_P            R1, 1, R0, R0, R0   # 0x5ba0
        OR               R0, R2, R14, R0   # 0x5ba4
        SETP_LT_U_NP     P0, R0, R9, R2   # 0x5ba8
        SETP_LT_U_NP     P1, R0, R9, R14   # 0x5bac
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x5bb0
        MOV_P            R1, 2, R10, R0, R0   # 0x5bb4
        MOV_P            R1, 1, R10, R0, R0   # 0x5bb8
        MOV_P            R1, 0, R10, R0, R0   # 0x5bbc
        LD_LOCAL         R0, 40   # 0x5bc0
        SETP_LT_F_NP     P0, R0, R1, R0   # 0x5bc4
        LD_PRED_LOCAL    2, 192   # 0x5bc8
        PXOR             P0, 0, 1   # 0x5bcc
        MOVI             R2, 5   # 0x5bce
        LD_LOCAL         R12, 52   # 0x5bd2
        BRA_PRED         0, L5be0   # 0x5bd6
L5bda:  ST_LOCAL         R1, 40   # 0x5bda
        C_MOV            R12, R2   # 0x5bde
L5be0:  MOVI             R1, 2   # 0x5be0
        SETP_LT_NP       P0, R0, R1, R12   # 0x5be4
        LD_LOCAL         R14, 100   # 0x5be8
        LD_LOCAL         R7, 80   # 0x5bec
        LD_LOCAL         R13, 84   # 0x5bf0
        LD_LOCAL         R2, 64   # 0x5bf4
        LD_LOCAL         R4, 24   # 0x5bf8
        BRA_PRED         0, L5c24   # 0x5bfc
        SETP_EQ_NPI      P0, R0, R12, 0   # 0x5c00
        LD_LOCAL         R3, 28   # 0x5c04
        BRA_PRED         0, L5c60   # 0x5c08
        SETP_EQ_NPI      P0, R0, R12, 1   # 0x5c0c
        BRA_PRED         0, L5c98   # 0x5c10
        SETP_EQ_NPI      P0, R0, R12, 2   # 0x5c14
        BRA_PRED         4, L5cc0   # 0x5c18
        MOVI48           R7, 1065353216   # 0x5c1c
        C_BRA            L5c82   # 0x5c22
L5c24:  SETP_EQ_NPI      P0, R0, R12, 3   # 0x5c24
        LD_LOCAL         R3, 28   # 0x5c28
        BRA_PRED         0, L5c7c   # 0x5c2c
        SETP_EQ_NPI      P0, R0, R12, 4   # 0x5c30
        BRA_PRED         0, L6a4e   # 0x5c34
        SETP_EQ_NPI      P0, R0, R12, 5   # 0x5c38
        BRA_PRED         4, L5cc0   # 0x5c3c
        MOVI48           R13, 3212836864   # 0x5c40
        MOVI             R2, 0   # 0x5c46
        MOVI             R0, 0   # 0x5c4a
        ST_LOCAL         R0, 92   # 0x5c4e
        ST_LOCAL         R0, 96   # 0x5c52
        MOVI             R14, 0   # 0x5c56
        MOVI             R7, 0   # 0x5c5a
        C_BRA            L5cc0   # 0x5c5e
L5c60:  MOVI             R7, 0   # 0x5c60
        MOVI48           R14, 1065353216   # 0x5c64
        MOVI48           R0, 1048576000   # 0x5c6a
        ST_LOCAL         R0, 92   # 0x5c70
        MOVI48           R2, 1061158912   # 0x5c74
        C_BRA            L5cb8   # 0x5c7a
L5c7c:  MOVI48           R7, 3212836864   # 0x5c7c
L5c82:  MOVI             R14, 0   # 0x5c82
        MOVI48           R2, 1061158912   # 0x5c86
        MOVI48           R0, 1061158912   # 0x5c8c
        ST_LOCAL         R0, 92   # 0x5c92
        C_BRA            L5cb8   # 0x5c96
L5c98:  MOVI             R7, 0   # 0x5c98
        MOVI48           R14, 3212836864   # 0x5c9c
        MOVI48           R0, 1061158912   # 0x5ca2
        ST_LOCAL         R0, 92   # 0x5ca8
        MOVI48           R2, 1048576000   # 0x5cac
        MOVI48           R0, 1048576000   # 0x5cb2
L5cb8:  ST_LOCAL         R0, 96   # 0x5cb8
        MOVI             R13, 0   # 0x5cbc
L5cc0:  LD_LOCAL         R0, 12   # 0x5cc0
        LD_LOCAL         R6, 40   # 0x5cc4
        FFMA_F0          R11, R5, R6, R0   # 0x5cc8
        LD_LOCAL         R0, 16   # 0x5ccc
        FFMA_F0          R5, R3, R6, R0   # 0x5cd0
        LD_LOCAL         R0, 20   # 0x5cd4
        FFMA_F0          R3, R4, R6, R0   # 0x5cd8
        MOVI48           R0, 4294967295   # 0x5cdc
        SETP_LT_NP       P0, R0, R0, R12   # 0x5ce2
        ST_LOCAL         R3, 52   # 0x5ce6
        ST_LOCAL         R5, 56   # 0x5cea
        ST_LOCAL         R11, 68   # 0x5cee
        BRA_PRED         4, L5d12   # 0x5cf2
        ST_LOCAL         R2, 64   # 0x5cf6
        MOVI             R2, 0   # 0x5cfa
        MOVI             R3, 0   # 0x5cfe
        MOVI             R6, 0   # 0x5d02
        MOVI             R5, 0   # 0x5d06
        MOVI             R12, 0   # 0x5d0a
        BRA              L5fea   # 0x5d0e
L5d12:  LD_GLOBAL        R1, R1, 28   # 0x5d12
        LD_LOCAL         R0, 48   # 0x5d16
        ST_LOCAL         R0, 48   # 0x5d1a
        MULI             R2, R0, 40   # 0x5d1e
        LD_GLOBAL_IDX    R0, R1, R2, 0, 8   # 0x5d22
        FSUB             R6, R11, R0, R0   # 0x5d26
        ST_LOCAL         R6, 84   # 0x5d2a
        LD_GLOBAL_IDX    R0, R1, R2, 0, 4   # 0x5d2e
        FSUB             R4, R5, R0, R0   # 0x5d32
        ST_LOCAL         R4, 80   # 0x5d36
        LD_GLOBAL_IDX    R0, R1, R2, 0, 0   # 0x5d3a
        FSUB             R13, R3, R0, R0   # 0x5d3e
        C_MOV            R0, R13   # 0x5d42
        C_FMUL           R0, R0   # 0x5d44
        FFMA_ACC_F0      R0, R4, R4   # 0x5d46
        FFMA_F0          R4, R6, R6, R0   # 0x5d48
        C_MOV            R0, R4   # 0x5d4c
        MOVI48           R11, 1266679808   # 0x5d4e
        C_FMUL           R0, R11   # 0x5d54
        MOVI48           R3, 8388608   # 0x5d56
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x5d5c
        C_MOV            R3, R4   # 0x5d60
        MOV_P            R3, 0, R0, R0, R0   # 0x5d62
        MOVI             R0, 0   # 0x5d66
        MOVI             R5, 24   # 0x5d6a
        MOV_P            R0, 0, R5, R0, R0   # 0x5d6e
        SHRI             R5, R3, 23   # 0x5d72
        SUB              R0, R5, R0, R0   # 0x5d76
        MOVI48           R5, 8388607   # 0x5d7a
        C_AND            R3, R5   # 0x5d80
        ADDI             R0, R0, -127   # 0x5d82
        ANDI             R5, R0, 1   # 0x5d86
        SHLI             R5, R5, 23   # 0x5d8a
        OR               R3, R5, R3, R0   # 0x5d8e
        C_ADD            R3, R8   # 0x5d92
        RSQRT_F32        R5, R3, R0, R0   # 0x5d94
        C_MOV            R6, R3   # 0x5d98
        C_FMUL           R6, R5   # 0x5d9a
        MOVI48           R12, 1056964608   # 0x5d9c
        C_FMUL           R5, R12   # 0x5da2
        FNEG_F0          R7, R6, R0, R0   # 0x5da4
        FFMA_F0          R7, R7, R5, R12   # 0x5da8
        FFMA_ACC_F0      R6, R6, R7   # 0x5dac
        MOVI48           R14, 1065353216   # 0x5dae
        FNEG_F0          R8, R6, R0, R0   # 0x5db4
        FFMA_ACC_F0      R3, R8, R6   # 0x5db8
        FFMA_ACC_F0      R5, R5, R7   # 0x5dba
        FFMA_F0          R3, R3, R5, R6   # 0x5dbc
        ANDI             R0, R0, 1022   # 0x5dc0
        SHLI             R0, R0, 22   # 0x5dc4
        C_ADD            R3, R0   # 0x5dc8
        SETP_EQ_NP       P0, R0, R4, R9   # 0x5dca
        MOV_P            R3, 0, R4, R0, R0   # 0x5dce
        AND              R0, R4, R10, R0   # 0x5dd2
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x5dd6
        MOV_P            R3, 0, R4, R0, R0   # 0x5dda
        SETP_LT_NPI      P0, R0, R4, 0   # 0x5dde
        C_MOV            R4, R3   # 0x5de2
        MOV_P            R4, 0, R10, R0, R0   # 0x5de4
        SETP_NE_NPI      P0, R0, R0, 0   # 0x5de8
        MOV_P            R3, 0, R4, R0, R0   # 0x5dec
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x5df0
        MOV_P            R3, 0, R10, R0, R0   # 0x5df4
        AND              R4, R3, R10, R0   # 0x5df8
        C_MOV            R0, R4   # 0x5dfc
        C_FMUL           R0, R11   # 0x5dfe
        MOVI48           R5, 8388608   # 0x5e00
        SETP_LT_U_NP     P1, R0, R4, R5   # 0x5e06
        C_MOV            R6, R4   # 0x5e0a
        MOV_P            R6, 1, R0, R0, R0   # 0x5e0c
        MOVI48           R0, 8388607   # 0x5e10
        AND              R0, R6, R0, R0   # 0x5e16
        C_OR             R0, R14   # 0x5e1a
        RCP_F32          R7, R0, R0, R0   # 0x5e1c
        FNEG_F0          R5, R0, R0, R0   # 0x5e20
        FFMA_F0          R8, R5, R7, R14   # 0x5e24
        FFMA_ACC_F0      R7, R7, R8   # 0x5e28
        FFMA_F0          R8, R5, R7, R14   # 0x5e2a
        FFMA_ACC_F0      R7, R7, R8   # 0x5e2e
        FFMA_F0          R8, R5, R7, R14   # 0x5e30
        FFMA_ACC_F0      R7, R8, R7   # 0x5e34
        ADDI             R8, R7, -1   # 0x5e36
        FSUB             R9, R7, R8, R0   # 0x5e3a
        C_FMUL           R9, R12   # 0x5e3e
        FFMA_F0          R10, R5, R7, R14   # 0x5e40
        FFMA_F0          R0, R0, R9, R10   # 0x5e44
        ANDI             R9, R7, 1   # 0x5e48
        SETP_NE_NPI      P0, R0, R9, 0   # 0x5e4c
        C_MOV            R9, R7   # 0x5e50
        MOV_P            R9, 0, R8, R0, R0   # 0x5e52
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x5e56
        C_MOV            R11, R7   # 0x5e5a
        MOV_P            R11, 2, R9, R0, R0   # 0x5e5c
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x5e60
        MOV_P            R11, 2, R8, R0, R0   # 0x5e64
        SETP_LT_F_NPI    P2, R0, R10, 0   # 0x5e68
        C_MOV            R0, R7   # 0x5e6c
        MOV_P            R0, 2, R11, R0, R0   # 0x5e6e
        ADDI             R8, R7, 1   # 0x5e72
        FSUB             R7, R8, R7, R0   # 0x5e76
        C_FMUL           R7, R12   # 0x5e7a
        C_MOV            R9, R0   # 0x5e7c
        MOV_P            R9, 0, R8, R0, R0   # 0x5e7e
        FFMA_F0          R7, R5, R7, R10   # 0x5e82
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x5e86
        C_MOV            R11, R0   # 0x5e8a
        MOV_P            R11, 0, R9, R0, R0   # 0x5e8c
        MOVI             R12, 0   # 0x5e90
        SETP_LT_F_NP     P0, R0, R12, R7   # 0x5e94
        MOV_P            R11, 0, R8, R0, R0   # 0x5e98
        SETP_LT_F_NP     P0, R0, R12, R10   # 0x5e9c
        MOV_P            R0, 0, R11, R0, R0   # 0x5ea0
        SHRI             R6, R6, 23   # 0x5ea4
        MOVI             R7, 0   # 0x5ea8
        MOVI             R8, 24   # 0x5eac
        MOV_P            R7, 1, R8, R0, R0   # 0x5eb0
        SUB              R6, R7, R6, R0   # 0x5eb4
        SHRI             R7, R0, 23   # 0x5eb8
        ADD              R6, R7, R6, R0   # 0x5ebc
        MOVI48           R7, 4294967170   # 0x5ec0
        C_SUB            R7, R6   # 0x5ec6
        SETP_LT_NP       P0, R0, R8, R7   # 0x5ec8
        ST_PRED_LOCAL    1, 32   # 0x5ecc
        MOVI             R8, 24   # 0x5ed0
        MOV_P            R7, 0, R8, R0, R0   # 0x5ed4
        FFMA_F0          R8, R5, R0, R14   # 0x5ed8
        C_MOV            R14, R13   # 0x5edc
        LD_LOCAL         R13, 84   # 0x5ede
        MOVI48           R5, 8388607   # 0x5ee2
        C_AND            R0, R5   # 0x5ee8
        ADDI             R5, R7, -1   # 0x5eea
        MOVI             R10, 1   # 0x5eee
        SHL              R9, R10, R5, R0   # 0x5ef2
        C_SHL            R10, R7   # 0x5ef6
        MOVI48           R5, 8388608   # 0x5ef8
        OR               R11, R0, R5, R0   # 0x5efe
        SHR              R5, R11, R7, R0   # 0x5f02
        ADDI             R7, R10, -1   # 0x5f06
        AND              R7, R11, R7, R0   # 0x5f0a
        SETP_LT_U_NP     P0, R0, R9, R7   # 0x5f0e
        ST_PRED_LOCAL    1, 200   # 0x5f12
        MOVI48           R10, 2147483647   # 0x5f16
        SETP_EQ_NP       P0, R0, R7, R9   # 0x5f1c
        ST_PRED_LOCAL    1, 204   # 0x5f20
        MOVI48           R9, 2139095040   # 0x5f24
        SHLI             R7, R6, 23   # 0x5f2a
        OR               R0, R7, R0, R0   # 0x5f2e
        ANDI             R7, R5, 1   # 0x5f32
        SETP_NE_NPI      P0, R0, R7, 0   # 0x5f36
        SETP_LT_F_NP     P1, R0, R12, R8   # 0x5f3a
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x5f3e
        MOVI48           R8, 1065353216   # 0x5f42
        PAND             P0, 2, 0   # 0x5f48
        POR              P0, 1, 0   # 0x5f4a
        LD_PRED_LOCAL    2, 192   # 0x5f4c
        LD_PRED_LOCAL    4, 196   # 0x5f50
        PAND             P0, 2, 0   # 0x5f54
        C_ADD            R0, R8   # 0x5f56
        LD_PRED_LOCAL    4, 192   # 0x5f58
        POR              P0, 2, 0   # 0x5f5c
        ADDI_P           R5, 0, R5, 1   # 0x5f5e
        LD_PRED_LOCAL    1, 32   # 0x5f62
        MOV_P            R5, 0, R12, R0, R0   # 0x5f66
        MOVI48           R7, 4294967169   # 0x5f6a
        SETP_LT_NP       P0, R0, R7, R6   # 0x5f70
        LD_LOCAL         R7, 80   # 0x5f74
        MOV_P            R5, 0, R0, R0, R0   # 0x5f78
        MOVI             R0, 127   # 0x5f7c
        SETP_LT_NP       P0, R0, R0, R6   # 0x5f80
        MOV_P            R5, 0, R9, R0, R0   # 0x5f84
        SETP_EQ_NP       P0, R0, R4, R9   # 0x5f88
        MOV_P            R5, 0, R12, R0, R0   # 0x5f8c
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x5f90
        MOV_P            R5, 0, R9, R0, R0   # 0x5f94
        SETP_LT_U_NP     P0, R0, R9, R4   # 0x5f98
        MOVI48           R0, 2147483648   # 0x5f9c
        AND              R0, R3, R0, R0   # 0x5fa2
        OR               R0, R5, R0, R0   # 0x5fa6
        MOV_P            R0, 0, R10, R0, R0   # 0x5faa
        LD_LOCAL         R3, 48   # 0x5fae
        C_SHLI           R3, 2   # 0x5fb2
        ADDI             R4, R3, 2560   # 0x5fb4
        LD_GLOBAL_IDX    R5, R1, R2, 0, 36   # 0x5fb8
        LD_GLOBAL_IDX    R6, R1, R2, 0, 32   # 0x5fbc
        LD_GLOBAL_IDX    R3, R1, R2, 0, 28   # 0x5fc0
        LD_GLOBAL_IDX    R11, R1, R2, 0, 24   # 0x5fc4
        ST_LOCAL         R11, 96   # 0x5fc8
        LD_GLOBAL_IDX    R11, R1, R2, 0, 20   # 0x5fcc
        ST_LOCAL         R11, 92   # 0x5fd0
        LD_GLOBAL_IDX    R2, R1, R2, 0, 16   # 0x5fd4
        ST_LOCAL         R2, 64   # 0x5fd8
        LD_GLOBAL_IDX    R2, R1, R4, 0, 0   # 0x5fdc
        LD_LOCAL         R4, 24   # 0x5fe0
        C_FMUL           R13, R0   # 0x5fe4
        C_FMUL           R7, R0   # 0x5fe6
        C_FMUL           R14, R0   # 0x5fe8
L5fea:  LD_LOCAL         R1, 132   # 0x5fea
        C_FMUL           R1, R6   # 0x5fee
        LD_LOCAL         R0, 136   # 0x5ff0
        C_FMUL           R0, R3   # 0x5ff4
        ST_LOCAL         R0, 40   # 0x5ff6
        LD_LOCAL         R6, 128   # 0x5ffa
        C_FMUL           R6, R5   # 0x5ffe
        SETP_LT_F_NP     P0, R0, R12, R3   # 0x6000
        MOVI             R11, 2   # 0x6004
        ST_LOCAL         R14, 100   # 0x6008
        ST_LOCAL         R7, 80   # 0x600c
        ST_LOCAL         R13, 84   # 0x6010
        BRA_PRED         4, L602c   # 0x6014
        LD_LOCAL         R2, 104   # 0x6018
        LD_LOCAL         R3, 108   # 0x601c
        LD_LOCAL         R4, 112   # 0x6020
        LD_LOCAL         R5, 28   # 0x6024
        BRA              L7510   # 0x6028
L602c:  ST_LOCAL         R6, 116   # 0x602c
        ST_LOCAL         R1, 76   # 0x6030
        C_MOV            R0, R4   # 0x6034
        C_FMUL           R0, R14   # 0x6036
        LD_LOCAL         R5, 28   # 0x6038
        FFMA_ACC_F0      R0, R7, R5   # 0x603c
        LD_LOCAL         R1, 36   # 0x603e
        FFMA_F0          R1, R13, R1, R0   # 0x6042
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6046
        FNEG_F0          R0, R13, R0, R0   # 0x604a
        MOV_P            R0, 0, R13, R0, R0   # 0x604e
        ST_LOCAL         R0, 48   # 0x6052
        FNEG_F0          R3, R7, R0, R0   # 0x6056
        MOV_P            R3, 0, R7, R0, R0   # 0x605a
        FNEG_F0          R0, R14, R0, R0   # 0x605e
        MOV_P            R0, 0, R14, R0, R0   # 0x6062
        ST_LOCAL         R0, 72   # 0x6066
        LD_LOCAL         R0, 88   # 0x606a
        SETP_LT_U_NPI    P0, R0, R0, 3   # 0x606e
        LD_LOCAL         R12, 64   # 0x6072
        LD_LOCAL         R4, 92   # 0x6076
        LD_LOCAL         R6, 96   # 0x607a
        BRA_PRED         0, L62ec   # 0x607e
        ST_LOCAL         R2, 124   # 0x6082
        ST_LOCAL         R3, 120   # 0x6086
        SETP_LT_F_NP     P0, R0, R6, R4   # 0x608a
        C_MOV            R2, R6   # 0x608e
        MOV_P            R2, 0, R4, R0, R0   # 0x6090
        SETP_LT_F_NP     P0, R0, R6, R12   # 0x6094
        C_MOV            R0, R2   # 0x6098
        MOV_P            R0, 0, R12, R0, R0   # 0x609a
        SETP_LT_F_NP     P0, R0, R4, R12   # 0x609e
        MOV_P            R2, 0, R0, R0, R0   # 0x60a2
        LD_LOCAL         R3, 140   # 0x60a6
        C_MOV            R0, R3   # 0x60aa
        C_SHLI           R0, 13   # 0x60ac
        C_XOR            R0, R3   # 0x60ae
        SHRI             R5, R0, 17   # 0x60b0
        XOR              R0, R5, R0, R0   # 0x60b4
        C_MOV            R5, R0   # 0x60b8
        C_SHLI           R5, 5   # 0x60ba
        XOR              R0, R5, R0, R0   # 0x60bc
        ST_LOCAL         R0, 140   # 0x60c0
        C_SHRI           R0, 8   # 0x60c4
        CVT_F32_U32      R5, R0, R0, R0   # 0x60c6
        MOVI48           R0, 864026624   # 0x60ca
        C_FMUL           R5, R0   # 0x60d0
        SETP_LE_F_NP     P0, R0, R2, R5   # 0x60d2
        BRA_PRED         0, L62d0   # 0x60d6
        FABS_F0          R0, R2, R0, R0   # 0x60da
        MOVI48           R3, 1266679808   # 0x60de
        C_FMUL           R0, R3   # 0x60e4
        AND              R11, R2, R10, R0   # 0x60e6
        ST_LOCAL         R11, 144   # 0x60ea
        MOVI48           R3, 8388608   # 0x60ee
        SETP_LT_U_NP     P1, R0, R11, R3   # 0x60f4
        MOV_P            R11, 1, R0, R0, R0   # 0x60f8
        MOVI48           R0, 8388607   # 0x60fc
        AND              R0, R11, R0, R0   # 0x6102
        C_OR             R0, R8   # 0x6106
        RCP_F32          R7, R0, R0, R0   # 0x6108
        FNEG_F0          R10, R0, R0, R0   # 0x610c
        MOVI48           R3, 1065353216   # 0x6110
        FFMA_F0          R8, R10, R7, R3   # 0x6116
        FFMA_ACC_F0      R7, R7, R8   # 0x611a
        FFMA_F0          R8, R10, R7, R3   # 0x611c
        FFMA_ACC_F0      R7, R7, R8   # 0x6120
        FFMA_F0          R8, R10, R7, R3   # 0x6122
        FFMA_ACC_F0      R7, R8, R7   # 0x6126
        ADDI             R8, R7, -1   # 0x6128
        FSUB             R9, R7, R8, R0   # 0x612c
        MOVI48           R14, 1056964608   # 0x6130
        C_FMUL           R9, R14   # 0x6136
        FFMA_F0          R12, R10, R7, R3   # 0x6138
        FFMA_F0          R0, R0, R9, R12   # 0x613c
        ANDI             R9, R7, 1   # 0x6140
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6144
        C_MOV            R9, R7   # 0x6148
        MOV_P            R9, 0, R8, R0, R0   # 0x614a
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x614e
        C_MOV            R13, R7   # 0x6152
        MOV_P            R13, 2, R9, R0, R0   # 0x6154
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x6158
        MOV_P            R13, 2, R8, R0, R0   # 0x615c
        SETP_LT_F_NPI    P2, R0, R12, 0   # 0x6160
        C_MOV            R0, R7   # 0x6164
        MOV_P            R0, 2, R13, R0, R0   # 0x6166
        ADDI             R8, R7, 1   # 0x616a
        FSUB             R7, R8, R7, R0   # 0x616e
        C_FMUL           R7, R14   # 0x6172
        C_MOV            R9, R0   # 0x6174
        MOV_P            R9, 0, R8, R0, R0   # 0x6176
        FFMA_F0          R7, R10, R7, R12   # 0x617a
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x617e
        C_MOV            R13, R0   # 0x6182
        MOV_P            R13, 0, R9, R0, R0   # 0x6184
        MOVI             R9, 0   # 0x6188
        SETP_LT_F_NP     P0, R0, R9, R7   # 0x618c
        MOV_P            R13, 0, R8, R0, R0   # 0x6190
        MOVI             R7, 0   # 0x6194
        SETP_LT_F_NP     P0, R0, R7, R12   # 0x6198
        MOV_P            R0, 0, R13, R0, R0   # 0x619c
        SHRI             R7, R11, 23   # 0x61a0
        MOVI             R11, 0   # 0x61a4
        MOVI             R8, 0   # 0x61a8
        MOVI             R9, 24   # 0x61ac
        MOV_P            R8, 1, R9, R0, R0   # 0x61b0
        SUB              R7, R8, R7, R0   # 0x61b4
        SHRI             R8, R0, 23   # 0x61b8
        ADD              R9, R8, R7, R0   # 0x61bc
        MOVI48           R7, 4294967170   # 0x61c0
        C_SUB            R7, R9   # 0x61c6
        MOVI             R8, 24   # 0x61c8
        SETP_LT_NP       P0, R0, R8, R7   # 0x61cc
        ST_PRED_LOCAL    1, 32   # 0x61d0
        MOVI             R8, 24   # 0x61d4
        MOV_P            R7, 0, R8, R0, R0   # 0x61d8
        FFMA_F0          R8, R10, R0, R3   # 0x61dc
        MOVI48           R3, 8388607   # 0x61e0
        C_AND            R0, R3   # 0x61e6
        ADDI             R10, R7, -1   # 0x61e8
        MOVI             R3, 1   # 0x61ec
        SHL              R12, R3, R10, R0   # 0x61f0
        SHL              R13, R3, R7, R0   # 0x61f4
        MOVI48           R3, 8388608   # 0x61f8
        OR               R14, R0, R3, R0   # 0x61fe
        SHR              R10, R14, R7, R0   # 0x6202
        ADDI             R7, R13, -1   # 0x6206
        AND              R7, R14, R7, R0   # 0x620a
        LD_LOCAL         R14, 100   # 0x620e
        SETP_LT_U_NP     P0, R0, R12, R7   # 0x6212
        ST_PRED_LOCAL    1, 200   # 0x6216
        LD_LOCAL         R13, 84   # 0x621a
        SETP_EQ_NP       P0, R0, R7, R12   # 0x621e
        ST_PRED_LOCAL    1, 204   # 0x6222
        LD_LOCAL         R12, 64   # 0x6226
        SHLI             R7, R9, 23   # 0x622a
        OR               R0, R7, R0, R0   # 0x622e
        ANDI             R7, R10, 1   # 0x6232
        SETP_NE_NPI      P0, R0, R7, 0   # 0x6236
        MOVI             R3, 0   # 0x623a
        SETP_LT_F_NP     P1, R0, R3, R8   # 0x623e
        SETP_EQ_F_NPI    P2, R0, R8, 0   # 0x6242
        MOVI48           R8, 1065353216   # 0x6246
        PAND             P0, 2, 0   # 0x624c
        POR              P0, 1, 0   # 0x624e
        LD_PRED_LOCAL    2, 192   # 0x6250
        LD_PRED_LOCAL    4, 196   # 0x6254
        PAND             P0, 2, 0   # 0x6258
        C_ADD            R0, R8   # 0x625a
        LD_PRED_LOCAL    4, 192   # 0x625c
        POR              P0, 2, 0   # 0x6260
        ADDI_P           R10, 0, R10, 1   # 0x6262
        LD_PRED_LOCAL    1, 32   # 0x6266
        MOV_P            R10, 0, R11, R0, R0   # 0x626a
        MOVI48           R3, 4294967169   # 0x626e
        SETP_LT_NP       P0, R0, R3, R9   # 0x6274
        LD_LOCAL         R7, 80   # 0x6278
        MOV_P            R10, 0, R0, R0, R0   # 0x627c
        MOVI             R0, 127   # 0x6280
        SETP_LT_NP       P0, R0, R0, R9   # 0x6284
        MOVI48           R9, 2139095040   # 0x6288
        MOV_P            R10, 0, R9, R0, R0   # 0x628e
        LD_LOCAL         R3, 144   # 0x6292
        SETP_EQ_NP       P0, R0, R3, R9   # 0x6296
        MOV_P            R10, 0, R11, R0, R0   # 0x629a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x629e
        MOV_P            R10, 0, R9, R0, R0   # 0x62a2
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x62a6
        MOVI48           R0, 2147483648   # 0x62aa
        AND              R0, R2, R0, R0   # 0x62b0
        OR               R0, R10, R0, R0   # 0x62b4
        MOVI48           R10, 2147483647   # 0x62b8
        MOV_P            R0, 0, R10, R0, R0   # 0x62be
        C_FMUL           R12, R0   # 0x62c2
        C_FMUL           R4, R0   # 0x62c4
        ST_LOCAL         R4, 92   # 0x62c6
        C_FMUL           R6, R0   # 0x62ca
        ST_LOCAL         R6, 96   # 0x62cc
L62d0:  SETP_LE_F_NP     P0, R0, R2, R5   # 0x62d0
        LD_LOCAL         R4, 92   # 0x62d4
        LD_LOCAL         R6, 96   # 0x62d8
        LD_LOCAL         R5, 28   # 0x62dc
        LD_LOCAL         R3, 120   # 0x62e0
        LD_LOCAL         R2, 124   # 0x62e4
        BRA_PRED         0, L6ac6   # 0x62e8
L62ec:  LD_LOCAL         R0, 128   # 0x62ec
        C_FMUL           R0, R6   # 0x62f0
        ST_LOCAL         R0, 128   # 0x62f2
        LD_LOCAL         R0, 132   # 0x62f6
        C_FMUL           R0, R4   # 0x62fa
        ST_LOCAL         R0, 132   # 0x62fc
        LD_LOCAL         R0, 136   # 0x6300
        ST_LOCAL         R12, 64   # 0x6304
        C_FMUL           R0, R12   # 0x6308
        ST_LOCAL         R0, 136   # 0x630a
        SETP_EQ_NPI      P0, R0, R2, 1   # 0x630e
        ST_LOCAL         R4, 92   # 0x6312
        ST_LOCAL         R6, 96   # 0x6316
        BRA_PRED         0, L6a74   # 0x631a
        SETP_NE_NPI      P0, R0, R2, 0   # 0x631e
        LD_LOCAL         R11, 48   # 0x6322
        BRA_PRED         0, L6ae2   # 0x6326
        C_MOV            R10, R3   # 0x632a
        MOVI48           R3, 864026624   # 0x632c
        MOVI48           R5, 3212836864   # 0x6332
        LD_LOCAL         R6, 140   # 0x6338
L633c:  C_MOV            R0, R6   # 0x633c
        C_SHLI           R0, 13   # 0x633e
        C_XOR            R0, R6   # 0x6340
        SHRI             R1, R0, 17   # 0x6342
        XOR              R0, R1, R0, R0   # 0x6346
        C_MOV            R1, R0   # 0x634a
        C_SHLI           R1, 5   # 0x634c
        C_XOR            R1, R0   # 0x634e
        C_MOV            R0, R1   # 0x6350
        C_SHLI           R0, 13   # 0x6352
        C_XOR            R0, R1   # 0x6354
        SHRI             R2, R0, 17   # 0x6356
        XOR              R0, R2, R0, R0   # 0x635a
        C_MOV            R2, R0   # 0x635e
        C_SHLI           R2, 5   # 0x6360
        XOR              R6, R2, R0, R0   # 0x6362
        C_SHRI           R1, 8   # 0x6366
        C_MOV            R0, R6   # 0x6368
        C_SHRI           R0, 8   # 0x636a
        CVT_F32_U32      R0, R0, R0, R0   # 0x636c
        CVT_F32_U32      R1, R1, R0, R0   # 0x6370
        C_FMUL           R0, R3   # 0x6374
        C_FMUL           R1, R3   # 0x6376
        C_FADD           R0, R0   # 0x6378
        C_FADD           R1, R1   # 0x637a
        C_FADD           R0, R5   # 0x637c
        C_FADD           R1, R5   # 0x637e
        C_MOV            R2, R0   # 0x6380
        C_FMUL           R2, R2   # 0x6382
        FFMA_ACC_F0      R2, R1, R1   # 0x6384
        SETP_LE_F_NP     P0, R0, R8, R2   # 0x6386
        BRA_PRED         0, L633c   # 0x638a
        ST_LOCAL         R6, 140   # 0x638e
        FSUB             R7, R8, R2, R0   # 0x6392
        C_MOV            R2, R7   # 0x6396
        MOVI48           R12, 1266679808   # 0x6398
        C_FMUL           R2, R12   # 0x639e
        MOVI48           R3, 8388608   # 0x63a0
        SETP_LT_U_NP     P0, R0, R7, R3   # 0x63a6
        C_MOV            R4, R7   # 0x63aa
        MOV_P            R4, 0, R2, R0, R0   # 0x63ac
        MOVI             R11, 0   # 0x63b0
        MOVI             R2, 0   # 0x63b4
        MOVI             R13, 24   # 0x63b8
        MOV_P            R2, 0, R13, R0, R0   # 0x63bc
        SHRI             R5, R4, 23   # 0x63c0
        SUB              R2, R5, R2, R0   # 0x63c4
        MOVI48           R3, 8388607   # 0x63c8
        C_AND            R4, R3   # 0x63ce
        ADDI             R6, R2, -127   # 0x63d0
        ANDI             R2, R6, 1   # 0x63d4
        SHLI             R2, R2, 23   # 0x63d8
        C_OR             R2, R4   # 0x63dc
        C_ADD            R2, R8   # 0x63de
        RSQRT_F32        R4, R2, R0, R0   # 0x63e0
        C_MOV            R5, R2   # 0x63e4
        C_FMUL           R5, R4   # 0x63e6
        MOVI48           R3, 1056964608   # 0x63e8
        C_FMUL           R4, R3   # 0x63ee
        FNEG_F0          R8, R5, R0, R0   # 0x63f0
        FFMA_F0          R8, R8, R4, R3   # 0x63f4
        FFMA_ACC_F0      R5, R5, R8   # 0x63f8
        FNEG_F0          R9, R5, R0, R0   # 0x63fa
        FFMA_ACC_F0      R2, R9, R5   # 0x63fe
        FFMA_ACC_F0      R4, R4, R8   # 0x6400
        FFMA_F0          R2, R2, R4, R5   # 0x6402
        ST_LOCAL         R2, 20   # 0x6406
        FABS_F0          R2, R14, R0, R0   # 0x640a
        MOVI48           R3, 1036831949   # 0x640e
        SETP_LT_F_NP     P0, R0, R3, R2   # 0x6414
        MOVI48           R2, 1065353216   # 0x6418
        MOVI             R8, 0   # 0x641e
        MOV_P            R2, 0, R8, R0, R0   # 0x6422
        MOVI             R5, 0   # 0x6426
        MOVI48           R3, 1065353216   # 0x642a
        MOV_P            R5, 0, R3, R0, R0   # 0x6430
        C_MOV            R4, R5   # 0x6434
        LD_LOCAL         R3, 72   # 0x6436
        C_FMUL           R4, R3   # 0x643a
        C_MOV            R9, R2   # 0x643c
        ST_LOCAL         R10, 120   # 0x643e
        C_FMUL           R9, R10   # 0x6442
        FSUB             R14, R9, R4, R0   # 0x6444
        ST_LOCAL         R14, 16   # 0x6448
        LD_LOCAL         R4, 48   # 0x644c
        C_FMUL           R2, R4   # 0x6450
        C_MOV            R9, R3   # 0x6452
        C_FMUL           R9, R8   # 0x6454
        FSUB             R2, R9, R2, R0   # 0x6456
        ST_LOCAL         R2, 12   # 0x645a
        C_FMUL           R5, R4   # 0x645e
        C_MOV            R9, R10   # 0x6460
        C_FMUL           R9, R8   # 0x6462
        FSUB             R5, R5, R9, R0   # 0x6464
        C_MOV            R9, R5   # 0x6468
        C_FMUL           R9, R9   # 0x646a
        FFMA_ACC_F0      R9, R2, R2   # 0x646c
        FFMA_F0          R10, R14, R14, R9   # 0x646e
        C_MOV            R9, R10   # 0x6472
        C_FMUL           R9, R12   # 0x6474
        MOVI48           R2, 8388608   # 0x6476
        SETP_LT_U_NP     P0, R0, R10, R2   # 0x647c
        C_MOV            R12, R10   # 0x6480
        MOV_P            R12, 0, R9, R0, R0   # 0x6482
        MOVI             R9, 0   # 0x6486
        MOV_P            R9, 0, R13, R0, R0   # 0x648a
        SHRI             R13, R12, 23   # 0x648e
        SUB              R9, R13, R9, R0   # 0x6492
        MOVI48           R2, 8388607   # 0x6496
        AND              R13, R12, R2, R0   # 0x649c
        ADDI             R12, R9, -127   # 0x64a0
        ANDI             R9, R12, 1   # 0x64a4
        SHLI             R9, R9, 23   # 0x64a8
        C_OR             R9, R13   # 0x64ac
        MOVI48           R2, 1065353216   # 0x64ae
        C_ADD            R9, R2   # 0x64b4
        RSQRT_F32        R13, R9, R0, R0   # 0x64b6
        C_MOV            R14, R9   # 0x64ba
        C_FMUL           R14, R13   # 0x64bc
        MOVI48           R2, 1056964608   # 0x64be
        C_FMUL           R13, R2   # 0x64c4
        FNEG_F0          R8, R14, R0, R0   # 0x64c6
        FFMA_F0          R8, R8, R13, R2   # 0x64ca
        FFMA_ACC_F0      R14, R14, R8   # 0x64ce
        FNEG_F0          R3, R14, R0, R0   # 0x64d0
        FFMA_F0          R3, R3, R14, R9   # 0x64d4
        FFMA_F0          R8, R13, R8, R13   # 0x64d8
        FFMA_F0          R3, R3, R8, R14   # 0x64dc
        ANDI             R6, R6, 1022   # 0x64e0
        SHLI             R6, R6, 22   # 0x64e4
        LD_LOCAL         R2, 20   # 0x64e8
        ADD              R6, R2, R6, R0   # 0x64ec
        MOVI48           R4, 2139095040   # 0x64f0
        SETP_EQ_NP       P0, R0, R7, R4   # 0x64f6
        MOV_P            R6, 0, R7, R0, R0   # 0x64fa
        MOVI48           R2, 2147483647   # 0x64fe
        AND              R9, R7, R2, R0   # 0x6504
        ST_LOCAL         R9, 24   # 0x6508
        SETP_EQ_NPI      P0, R0, R9, 0   # 0x650c
        MOV_P            R6, 0, R7, R0, R0   # 0x6510
        SETP_LT_NPI      P0, R0, R7, 0   # 0x6514
        C_MOV            R7, R6   # 0x6518
        MOV_P            R7, 0, R2, R0, R0   # 0x651a
        SETP_NE_NPI      P0, R0, R9, 0   # 0x651e
        MOV_P            R6, 0, R7, R0, R0   # 0x6522
        ANDI             R7, R12, 1022   # 0x6526
        SHLI             R7, R7, 22   # 0x652a
        ADD              R7, R3, R7, R0   # 0x652e
        SETP_EQ_NP       P0, R0, R10, R4   # 0x6532
        MOV_P            R7, 0, R10, R0, R0   # 0x6536
        AND              R3, R10, R2, R0   # 0x653a
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x653e
        MOV_P            R7, 0, R10, R0, R0   # 0x6542
        SETP_LT_NPI      P0, R0, R10, 0   # 0x6546
        C_MOV            R8, R7   # 0x654a
        MOV_P            R8, 0, R2, R0, R0   # 0x654c
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6550
        MOV_P            R7, 0, R8, R0, R0   # 0x6554
        SETP_LT_U_NP     P0, R0, R4, R3   # 0x6558
        MOV_P            R7, 0, R2, R0, R0   # 0x655c
        AND              R8, R7, R2, R0   # 0x6560
        C_MOV            R3, R8   # 0x6564
        MOVI48           R2, 1266679808   # 0x6566
        C_FMUL           R3, R2   # 0x656c
        MOVI48           R2, 8388608   # 0x656e
        SETP_LT_U_NP     P1, R0, R8, R2   # 0x6574
        C_MOV            R12, R8   # 0x6578
        MOV_P            R12, 1, R3, R0, R0   # 0x657a
        MOVI48           R2, 8388607   # 0x657e
        AND              R3, R12, R2, R0   # 0x6584
        MOVI48           R2, 1065353216   # 0x6588
        C_OR             R3, R2   # 0x658e
        RCP_F32          R13, R3, R0, R0   # 0x6590
        FNEG_F0          R10, R3, R0, R0   # 0x6594
        FFMA_F0          R14, R10, R13, R2   # 0x6598
        FFMA_ACC_F0      R13, R13, R14   # 0x659c
        FFMA_F0          R14, R10, R13, R2   # 0x659e
        FFMA_ACC_F0      R13, R13, R14   # 0x65a2
        FFMA_F0          R14, R10, R13, R2   # 0x65a4
        FFMA_F0          R14, R14, R13, R13   # 0x65a8
        ADDI             R13, R14, -1   # 0x65ac
        FSUB             R2, R14, R13, R0   # 0x65b0
        MOVI48           R4, 1056964608   # 0x65b4
        C_FMUL           R2, R4   # 0x65ba
        MOVI48           R4, 1065353216   # 0x65bc
        FFMA_ACC_F0      R4, R10, R14   # 0x65c2
        FFMA_F0          R2, R3, R2, R4   # 0x65c4
        ANDI             R3, R14, 1   # 0x65c8
        SETP_NE_NPI      P0, R0, R3, 0   # 0x65cc
        C_MOV            R3, R14   # 0x65d0
        MOV_P            R3, 0, R13, R0, R0   # 0x65d2
        SETP_EQ_F_NPI    P2, R0, R2, 0   # 0x65d6
        C_MOV            R9, R14   # 0x65da
        MOV_P            R9, 2, R3, R0, R0   # 0x65dc
        SETP_LT_F_NPI    P2, R0, R2, 0   # 0x65e0
        MOV_P            R9, 2, R13, R0, R0   # 0x65e4
        SETP_LT_F_NPI    P2, R0, R4, 0   # 0x65e8
        C_MOV            R13, R14   # 0x65ec
        MOV_P            R13, 2, R9, R0, R0   # 0x65ee
        ADDI             R2, R14, 1   # 0x65f2
        FSUB             R3, R2, R14, R0   # 0x65f6
        C_MOV            R9, R13   # 0x65fa
        MOV_P            R9, 0, R2, R0, R0   # 0x65fc
        MOVI48           R14, 1056964608   # 0x6600
        C_FMUL           R3, R14   # 0x6606
        FFMA_F0          R3, R10, R3, R4   # 0x6608
        SETP_EQ_F_NPI    P0, R0, R3, 0   # 0x660c
        C_MOV            R14, R13   # 0x6610
        MOV_P            R14, 0, R9, R0, R0   # 0x6612
        MOVI             R9, 0   # 0x6616
        SETP_LT_F_NP     P0, R0, R9, R3   # 0x661a
        MOV_P            R14, 0, R2, R0, R0   # 0x661e
        SETP_LT_F_NP     P0, R0, R9, R4   # 0x6622
        MOV_P            R13, 0, R14, R0, R0   # 0x6626
        SHRI             R2, R12, 23   # 0x662a
        MOVI             R3, 0   # 0x662e
        MOVI             R4, 24   # 0x6632
        MOV_P            R3, 1, R4, R0, R0   # 0x6636
        SUB              R2, R3, R2, R0   # 0x663a
        SHRI             R3, R13, 23   # 0x663e
        ADD              R12, R3, R2, R0   # 0x6642
        MOVI48           R2, 4294967170   # 0x6646
        C_SUB            R2, R12   # 0x664c
        SETP_LT_NP       P0, R0, R4, R2   # 0x664e
        ST_PRED_LOCAL    1, 32   # 0x6652
        MOV_P            R2, 0, R4, R0, R0   # 0x6656
        MOVI             R14, 1   # 0x665a
        SHL              R3, R14, R2, R0   # 0x665e
        ADDI             R3, R3, -1   # 0x6662
        MOVI48           R4, 1065353216   # 0x6666
        FFMA_ACC_F0      R4, R10, R13   # 0x666c
        MOVI48           R9, 8388607   # 0x666e
        AND              R9, R13, R9, R0   # 0x6674
        MOVI48           R10, 8388608   # 0x6678
        OR               R10, R9, R10, R0   # 0x667e
        AND              R3, R10, R3, R0   # 0x6682
        C_SHR            R10, R2   # 0x6686
        ADDI             R2, R2, -1   # 0x6688
        SHL              R2, R14, R2, R0   # 0x668c
        SETP_LT_U_NP     P0, R0, R2, R3   # 0x6690
        ST_PRED_LOCAL    1, 200   # 0x6694
        SETP_EQ_NP       P2, R0, R3, R2   # 0x6698
        SHLI             R2, R12, 23   # 0x669c
        C_OR             R2, R9   # 0x66a0
        ANDI             R3, R10, 1   # 0x66a2
        SETP_NE_NPI      P0, R0, R3, 0   # 0x66a6
        SETP_EQ_F_NPI    P1, R0, R4, 0   # 0x66aa
        PAND             P0, 1, 0   # 0x66ae
        MOVI             R3, 0   # 0x66b0
        SETP_LT_F_NP     P1, R0, R3, R4   # 0x66b4
        POR              P0, 1, 0   # 0x66b8
        PAND             P0, 2, 0   # 0x66ba
        LD_PRED_LOCAL    2, 196   # 0x66bc
        POR              P0, 1, 0   # 0x66c0
        ADDI_P           R10, 0, R10, 1   # 0x66c2
        LD_PRED_LOCAL    1, 32   # 0x66c6
        MOV_P            R10, 0, R11, R0, R0   # 0x66ca
        MOVI48           R3, 1065353216   # 0x66ce
        C_ADD            R2, R3   # 0x66d4
        MOVI48           R3, 4294967169   # 0x66d6
        SETP_LT_NP       P0, R0, R3, R12   # 0x66dc
        MOV_P            R10, 0, R2, R0, R0   # 0x66e0
        MOVI             R2, 127   # 0x66e4
        SETP_LT_NP       P0, R0, R2, R12   # 0x66e8
        MOVI48           R3, 2139095040   # 0x66ec
        MOV_P            R10, 0, R3, R0, R0   # 0x66f2
        SETP_EQ_NP       P0, R0, R8, R3   # 0x66f6
        MOV_P            R10, 0, R11, R0, R0   # 0x66fa
        SETP_EQ_NPI      P0, R0, R8, 0   # 0x66fe
        MOV_P            R10, 0, R3, R0, R0   # 0x6702
        MOVI48           R2, 2147483648   # 0x6706
        AND              R2, R7, R2, R0   # 0x670c
        OR               R2, R10, R2, R0   # 0x6710
        MOVI48           R10, 2147483647   # 0x6714
        SETP_LT_U_NP     P0, R0, R3, R8   # 0x671a
        MOV_P            R2, 0, R10, R0, R0   # 0x671e
        LD_LOCAL         R12, 16   # 0x6722
        C_FMUL           R12, R2   # 0x6726
        LD_LOCAL         R14, 12   # 0x6728
        C_FMUL           R14, R2   # 0x672c
        C_FMUL           R5, R2   # 0x672e
        LD_LOCAL         R13, 120   # 0x6730
        C_MOV            R2, R13   # 0x6734
        C_FMUL           R2, R5   # 0x6736
        LD_LOCAL         R4, 72   # 0x6738
        C_MOV            R3, R4   # 0x673c
        C_FMUL           R3, R14   # 0x673e
        FSUB             R2, R3, R2, R0   # 0x6740
        C_MOV            R3, R4   # 0x6744
        C_MOV            R8, R4   # 0x6746
        C_FMUL           R3, R12   # 0x6748
        LD_LOCAL         R7, 48   # 0x674a
        C_MOV            R4, R7   # 0x674e
        C_FMUL           R4, R5   # 0x6750
        FSUB             R3, R4, R3, R0   # 0x6752
        C_MOV            R4, R7   # 0x6756
        C_MOV            R9, R7   # 0x6758
        C_FMUL           R4, R14   # 0x675a
        C_MOV            R7, R13   # 0x675c
        C_FMUL           R7, R12   # 0x675e
        FSUB             R4, R7, R4, R0   # 0x6760
        C_FMUL           R12, R1   # 0x6764
        C_FMUL           R14, R1   # 0x6766
        C_FMUL           R5, R1   # 0x6768
        FFMA_F0          R1, R4, R0, R5   # 0x676a
        FFMA_F0          R3, R3, R0, R14   # 0x676e
        FFMA_F0          R0, R2, R0, R12   # 0x6772
        MOVI48           R2, 953267991   # 0x6776
        LD_LOCAL         R4, 68   # 0x677c
        FFMA_ACC_F0      R4, R9, R2   # 0x6780
        ST_LOCAL         R4, 12   # 0x6782
        LD_LOCAL         R4, 56   # 0x6786
        FFMA_ACC_F0      R4, R13, R2   # 0x678a
        ST_LOCAL         R4, 16   # 0x678c
        LD_LOCAL         R4, 52   # 0x6790
        FFMA_F0          R2, R8, R2, R4   # 0x6794
        ST_LOCAL         R2, 20   # 0x6798
        LD_LOCAL         R2, 24   # 0x679c
        MOVI48           R4, 2139095040   # 0x67a0
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x67a6
        MOV_P            R6, 0, R10, R0, R0   # 0x67aa
        FFMA_F0          R12, R9, R6, R0   # 0x67ae
        FFMA_F0          R2, R13, R6, R3   # 0x67b2
        ST_LOCAL         R2, 28   # 0x67b6
        FFMA_F0          R13, R8, R6, R1   # 0x67ba
        C_MOV            R0, R13   # 0x67be
        C_FMUL           R0, R0   # 0x67c0
        FFMA_ACC_F0      R0, R2, R2   # 0x67c2
        FFMA_F0          R2, R12, R12, R0   # 0x67c4
        C_MOV            R0, R2   # 0x67c8
        MOVI48           R1, 1266679808   # 0x67ca
        C_FMUL           R0, R1   # 0x67d0
        MOVI48           R8, 8388608   # 0x67d2
        SETP_LT_U_NP     P0, R0, R2, R8   # 0x67d8
        C_MOV            R1, R2   # 0x67dc
        MOV_P            R1, 0, R0, R0, R0   # 0x67de
        MOVI             R0, 0   # 0x67e2
        MOVI             R3, 24   # 0x67e6
        MOV_P            R0, 0, R3, R0, R0   # 0x67ea
        SHRI             R3, R1, 23   # 0x67ee
        SUB              R0, R3, R0, R0   # 0x67f2
        MOVI48           R7, 8388607   # 0x67f6
        C_AND            R1, R7   # 0x67fc
        ADDI             R0, R0, -127   # 0x67fe
        ANDI             R3, R0, 1   # 0x6802
        SHLI             R3, R3, 23   # 0x6806
        OR               R1, R3, R1, R0   # 0x680a
        MOVI48           R3, 1065353216   # 0x680e
        C_ADD            R1, R3   # 0x6814
        RSQRT_F32        R3, R1, R0, R0   # 0x6816
        C_MOV            R4, R1   # 0x681a
        C_FMUL           R4, R3   # 0x681c
        MOVI48           R6, 1056964608   # 0x681e
        C_FMUL           R3, R6   # 0x6824
        FNEG_F0          R5, R4, R0, R0   # 0x6826
        FFMA_F0          R5, R5, R3, R6   # 0x682a
        MOVI48           R14, 1056964608   # 0x682e
        FFMA_ACC_F0      R4, R4, R5   # 0x6834
        FNEG_F0          R6, R4, R0, R0   # 0x6836
        FFMA_ACC_F0      R1, R6, R4   # 0x683a
        FFMA_ACC_F0      R3, R3, R5   # 0x683c
        FFMA_F0          R1, R1, R3, R4   # 0x683e
        ANDI             R0, R0, 1022   # 0x6842
        SHLI             R0, R0, 22   # 0x6846
        C_ADD            R1, R0   # 0x684a
        MOVI48           R4, 2139095040   # 0x684c
        SETP_EQ_NP       P0, R0, R2, R4   # 0x6852
        MOV_P            R1, 0, R2, R0, R0   # 0x6856
        AND              R0, R2, R10, R0   # 0x685a
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x685e
        MOV_P            R1, 0, R2, R0, R0   # 0x6862
        SETP_LT_NPI      P0, R0, R2, 0   # 0x6866
        C_MOV            R2, R1   # 0x686a
        MOV_P            R2, 0, R10, R0, R0   # 0x686c
        SETP_NE_NPI      P0, R0, R0, 0   # 0x6870
        MOV_P            R1, 0, R2, R0, R0   # 0x6874
        SETP_LT_U_NP     P0, R0, R4, R0   # 0x6878
        MOV_P            R1, 0, R10, R0, R0   # 0x687c
        AND              R2, R1, R10, R0   # 0x6880
        C_MOV            R0, R2   # 0x6884
        MOVI48           R3, 1266679808   # 0x6886
        C_FMUL           R0, R3   # 0x688c
        SETP_LT_U_NP     P1, R0, R2, R8   # 0x688e
        C_MOV            R4, R2   # 0x6892
        MOV_P            R4, 1, R0, R0, R0   # 0x6894
        AND              R0, R4, R7, R0   # 0x6898
        MOVI48           R3, 1065353216   # 0x689c
        C_OR             R0, R3   # 0x68a2
        RCP_F32          R5, R0, R0, R0   # 0x68a4
        FNEG_F0          R3, R0, R0, R0   # 0x68a8
        MOVI48           R6, 1065353216   # 0x68ac
        FFMA_ACC_F0      R6, R3, R5   # 0x68b2
        FFMA_ACC_F0      R5, R5, R6   # 0x68b4
        MOVI48           R6, 1065353216   # 0x68b6
        FFMA_ACC_F0      R6, R3, R5   # 0x68bc
        FFMA_ACC_F0      R5, R5, R6   # 0x68be
        MOVI48           R6, 1065353216   # 0x68c0
        FFMA_ACC_F0      R6, R3, R5   # 0x68c6
        FFMA_ACC_F0      R5, R6, R5   # 0x68c8
        ADDI             R6, R5, -1   # 0x68ca
        FSUB             R7, R5, R6, R0   # 0x68ce
        C_FMUL           R7, R14   # 0x68d2
        MOVI48           R8, 1065353216   # 0x68d4
        FFMA_ACC_F0      R8, R3, R5   # 0x68da
        FFMA_F0          R0, R0, R7, R8   # 0x68dc
        ANDI             R7, R5, 1   # 0x68e0
        SETP_NE_NPI      P0, R0, R7, 0   # 0x68e4
        C_MOV            R7, R5   # 0x68e8
        MOV_P            R7, 0, R6, R0, R0   # 0x68ea
        SETP_EQ_F_NPI    P2, R0, R0, 0   # 0x68ee
        C_MOV            R9, R5   # 0x68f2
        MOV_P            R9, 2, R7, R0, R0   # 0x68f4
        SETP_LT_F_NPI    P2, R0, R0, 0   # 0x68f8
        MOV_P            R9, 2, R6, R0, R0   # 0x68fc
        SETP_LT_F_NPI    P2, R0, R8, 0   # 0x6900
        C_MOV            R0, R5   # 0x6904
        MOV_P            R0, 2, R9, R0, R0   # 0x6906
        ADDI             R6, R5, 1   # 0x690a
        FSUB             R5, R6, R5, R0   # 0x690e
        C_FMUL           R5, R14   # 0x6912
        C_MOV            R7, R0   # 0x6914
        MOV_P            R7, 0, R6, R0, R0   # 0x6916
        FFMA_F0          R5, R3, R5, R8   # 0x691a
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x691e
        C_MOV            R9, R0   # 0x6922
        MOV_P            R9, 0, R7, R0, R0   # 0x6924
        MOVI             R7, 0   # 0x6928
        SETP_LT_F_NP     P0, R0, R7, R5   # 0x692c
        MOV_P            R9, 0, R6, R0, R0   # 0x6930
        SETP_LT_F_NP     P0, R0, R7, R8   # 0x6934
        MOVI             R14, 0   # 0x6938
        MOV_P            R0, 0, R9, R0, R0   # 0x693c
        SHRI             R4, R4, 23   # 0x6940
        MOVI             R5, 0   # 0x6944
        MOVI             R6, 24   # 0x6948
        MOV_P            R5, 1, R6, R0, R0   # 0x694c
        SUB              R4, R5, R4, R0   # 0x6950
        SHRI             R5, R0, 23   # 0x6954
        ADD              R4, R5, R4, R0   # 0x6958
        MOVI48           R5, 4294967170   # 0x695c
        C_SUB            R5, R4   # 0x6962
        SETP_LT_NP       P0, R0, R6, R5   # 0x6964
        ST_PRED_LOCAL    1, 32   # 0x6968
        MOVI             R6, 24   # 0x696c
        MOV_P            R5, 0, R6, R0, R0   # 0x6970
        MOVI48           R6, 1065353216   # 0x6974
        FFMA_ACC_F0      R6, R3, R0   # 0x697a
        MOVI48           R3, 8388607   # 0x697c
        C_AND            R0, R3   # 0x6982
        ADDI             R3, R5, -1   # 0x6984
        MOVI             R8, 1   # 0x6988
        SHL              R7, R8, R3, R0   # 0x698c
        C_SHL            R8, R5   # 0x6990
        MOVI48           R3, 8388608   # 0x6992
        OR               R9, R0, R3, R0   # 0x6998
        SHR              R3, R9, R5, R0   # 0x699c
        ADDI             R5, R8, -1   # 0x69a0
        AND              R5, R9, R5, R0   # 0x69a4
        SETP_LT_U_NP     P0, R0, R7, R5   # 0x69a8
        ST_PRED_LOCAL    1, 200   # 0x69ac
        MOVI48           R8, 1065353216   # 0x69b0
        SETP_EQ_NP       P0, R0, R5, R7   # 0x69b6
        ST_PRED_LOCAL    1, 204   # 0x69ba
        SHLI             R5, R4, 23   # 0x69be
        OR               R0, R5, R0, R0   # 0x69c2
        ANDI             R5, R3, 1   # 0x69c6
        SETP_NE_NPI      P0, R0, R5, 0   # 0x69ca
        SETP_LT_F_NP     P1, R0, R14, R6   # 0x69ce
        SETP_EQ_F_NPI    P2, R0, R6, 0   # 0x69d2
        PAND             P0, 2, 0   # 0x69d6
        POR              P0, 1, 0   # 0x69d8
        LD_PRED_LOCAL    2, 200   # 0x69da
        PAND             P0, 1, 0   # 0x69de
        C_ADD            R0, R8   # 0x69e0
        LD_PRED_LOCAL    2, 196   # 0x69e2
        POR              P0, 1, 0   # 0x69e6
        ADDI_P           R3, 0, R3, 1   # 0x69e8
        LD_PRED_LOCAL    1, 32   # 0x69ec
        MOV_P            R3, 0, R11, R0, R0   # 0x69f0
        MOVI48           R5, 4294967169   # 0x69f4
        SETP_LT_NP       P0, R0, R5, R4   # 0x69fa
        LD_LOCAL         R5, 28   # 0x69fe
        MOV_P            R3, 0, R0, R0, R0   # 0x6a02
        MOVI             R0, 127   # 0x6a06
        SETP_LT_NP       P0, R0, R0, R4   # 0x6a0a
        MOVI48           R4, 2139095040   # 0x6a0e
        MOV_P            R3, 0, R4, R0, R0   # 0x6a14
        SETP_EQ_NP       P0, R0, R2, R4   # 0x6a18
        MOV_P            R3, 0, R11, R0, R0   # 0x6a1c
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x6a20
        MOV_P            R3, 0, R4, R0, R0   # 0x6a24
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x6a28
        MOVI48           R0, 2147483648   # 0x6a2c
        AND              R0, R1, R0, R0   # 0x6a32
        OR               R0, R3, R0, R0   # 0x6a36
        MOV_P            R0, 0, R10, R0, R0   # 0x6a3a
        C_FMUL           R12, R0   # 0x6a3e
        ST_LOCAL         R12, 36   # 0x6a40
        C_FMUL           R5, R0   # 0x6a44
        C_FMUL           R13, R0   # 0x6a46
        ST_LOCAL         R13, 24   # 0x6a48
        C_BRA            L6aca   # 0x6a4c
L6a4e:  MOVI48           R13, 1065353216   # 0x6a4e
        MOVI             R14, 0   # 0x6a54
        MOVI48           R2, 1061158912   # 0x6a58
        MOVI48           R0, 1061158912   # 0x6a5e
        ST_LOCAL         R0, 92   # 0x6a64
        ST_LOCAL         R0, 96   # 0x6a68
        MOVI             R7, 0   # 0x6a6c
        BRA              L5cc0   # 0x6a70
L6a74:  MOVI48           R0, 953267991   # 0x6a74
        LD_LOCAL         R2, 68   # 0x6a7a
        LD_LOCAL         R4, 48   # 0x6a7e
        FFMA_ACC_F0      R2, R4, R0   # 0x6a82
        ST_LOCAL         R2, 12   # 0x6a84
        LD_LOCAL         R2, 56   # 0x6a88
        FFMA_ACC_F0      R2, R3, R0   # 0x6a8c
        ST_LOCAL         R2, 16   # 0x6a8e
        LD_LOCAL         R2, 52   # 0x6a92
        LD_LOCAL         R3, 72   # 0x6a96
        FFMA_F0          R0, R3, R0, R2   # 0x6a9a
        ST_LOCAL         R0, 20   # 0x6a9e
        MOVI48           R0, 3221225472   # 0x6aa2
        C_FMUL           R1, R0   # 0x6aa8
        LD_LOCAL         R0, 36   # 0x6aaa
        FFMA_ACC_F0      R0, R13, R1   # 0x6aae
        ST_LOCAL         R0, 36   # 0x6ab0
        FFMA_ACC_F0      R5, R7, R1   # 0x6ab4
        LD_LOCAL         R0, 24   # 0x6ab6
        FFMA_ACC_F0      R0, R14, R1   # 0x6aba
        ST_LOCAL         R0, 24   # 0x6abc
        MOVI             R11, 0   # 0x6ac0
        C_BRA            L6aca   # 0x6ac4
L6ac6:  ST_LOCAL         R12, 64   # 0x6ac6
L6aca:  LD_LOCAL         R2, 104   # 0x6aca
        LD_LOCAL         R3, 108   # 0x6ace
        LD_LOCAL         R4, 112   # 0x6ad2
        LD_LOCAL         R1, 76   # 0x6ad6
        LD_LOCAL         R6, 116   # 0x6ada
        BRA              L7510   # 0x6ade
L6ae2:  SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6ae2
        MOVI48           R2, 1074790400   # 0x6ae6
        MOVI48           R0, 1055100474   # 0x6aec
        MOV_P            R2, 0, R0, R0, R0   # 0x6af2
        LD_LOCAL         R4, 24   # 0x6af6
        C_MOV            R0, R4   # 0x6afa
        LD_LOCAL         R6, 72   # 0x6afc
        C_FMUL           R0, R6   # 0x6b00
        FFMA_ACC_F0      R0, R5, R3   # 0x6b02
        LD_LOCAL         R6, 36   # 0x6b04
        FFMA_F0          R12, R6, R11, R0   # 0x6b08
        C_MOV            R11, R3   # 0x6b0c
        C_MOV            R3, R1   # 0x6b0e
        MOVI48           R0, 3221225472   # 0x6b10
        C_FMUL           R3, R0   # 0x6b16
        FFMA_F0          R0, R13, R3, R6   # 0x6b18
        ST_LOCAL         R0, 144   # 0x6b1c
        FFMA_F0          R0, R7, R3, R5   # 0x6b20
        ST_LOCAL         R0, 148   # 0x6b24
        FFMA_F0          R0, R14, R3, R4   # 0x6b28
        ST_LOCAL         R0, 152   # 0x6b2c
        ST_LOCAL         R12, 12   # 0x6b30
        C_MOV            R3, R12   # 0x6b34
        C_FMUL           R3, R3   # 0x6b36
        FSUB             R3, R8, R3, R0   # 0x6b38
        C_FMUL           R2, R3   # 0x6b3c
        FSUB             R12, R8, R2, R0   # 0x6b3e
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x6b42
        PXOR             P0, 0, 1   # 0x6b46
        ST_LOCAL         R12, 124   # 0x6b48
        BRA_PRED         4, L71f0   # 0x6b4c
        ST_LOCAL         R11, 120   # 0x6b50
        C_MOV            R2, R12   # 0x6b54
        MOVI48           R0, 1266679808   # 0x6b56
        C_FMUL           R2, R0   # 0x6b5c
        MOVI48           R0, 8388608   # 0x6b5e
        SETP_LT_U_NP     P0, R0, R12, R0   # 0x6b64
        C_MOV            R3, R12   # 0x6b68
        MOV_P            R3, 0, R2, R0, R0   # 0x6b6a
        MOVI             R2, 0   # 0x6b6e
        MOVI             R0, 24   # 0x6b72
        MOV_P            R2, 0, R0, R0, R0   # 0x6b76
        C_MOV            R11, R4   # 0x6b7a
        SHRI             R4, R3, 23   # 0x6b7c
        SUB              R2, R4, R2, R0   # 0x6b80
        MOVI48           R0, 8388607   # 0x6b84
        C_AND            R3, R0   # 0x6b8a
        ADDI             R2, R2, -127   # 0x6b8c
        ANDI             R4, R2, 1   # 0x6b90
        SHLI             R4, R4, 23   # 0x6b94
        OR               R3, R4, R3, R0   # 0x6b98
        MOVI48           R0, 1065353216   # 0x6b9c
        C_ADD            R3, R0   # 0x6ba2
        RSQRT_F32        R4, R3, R0, R0   # 0x6ba4
        C_MOV            R0, R5   # 0x6ba8
        C_MOV            R5, R3   # 0x6baa
        C_FMUL           R5, R4   # 0x6bac
        MOVI48           R8, 1056964608   # 0x6bae
        C_FMUL           R4, R8   # 0x6bb4
        FNEG_F0          R6, R5, R0, R0   # 0x6bb6
        FFMA_F0          R6, R6, R4, R8   # 0x6bba
        FFMA_ACC_F0      R5, R5, R6   # 0x6bbe
        C_MOV            R8, R7   # 0x6bc0
        FNEG_F0          R7, R5, R0, R0   # 0x6bc2
        FFMA_ACC_F0      R3, R7, R5   # 0x6bc6
        FFMA_ACC_F0      R4, R4, R6   # 0x6bc8
        FFMA_F0          R3, R3, R4, R5   # 0x6bca
        ANDI             R2, R2, 1022   # 0x6bce
        SHLI             R2, R2, 22   # 0x6bd2
        ADD              R2, R3, R2, R0   # 0x6bd6
        SETP_EQ_NP       P0, R0, R12, R9   # 0x6bda
        MOV_P            R2, 0, R12, R0, R0   # 0x6bde
        AND              R3, R12, R10, R0   # 0x6be2
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6be6
        MOV_P            R2, 0, R12, R0, R0   # 0x6bea
        SETP_LT_NPI      P0, R0, R12, 0   # 0x6bee
        C_MOV            R4, R2   # 0x6bf2
        MOV_P            R4, 0, R10, R0, R0   # 0x6bf4
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6bf8
        MOV_P            R2, 0, R4, R0, R0   # 0x6bfc
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x6c00
        MOVI48           R1, 1069547520   # 0x6c04
        MOVI48           R4, 1059760811   # 0x6c0a
        MOV_P            R1, 0, R4, R0, R0   # 0x6c10
        POR              P2, 0, 0   # 0x6c14
        ST_PRED_LOCAL    4, 24   # 0x6c16
        SETP_LT_U_NP     P0, R0, R9, R3   # 0x6c1a
        MOV_P            R2, 0, R10, R0, R0   # 0x6c1e
        C_FMUL           R11, R1   # 0x6c22
        C_FMUL           R0, R1   # 0x6c24
        LD_LOCAL         R4, 36   # 0x6c26
        C_FMUL           R4, R1   # 0x6c2a
        LD_LOCAL         R3, 12   # 0x6c2c
        C_FMUL           R1, R3   # 0x6c30
        C_FADD           R1, R2   # 0x6c32
        FNEG_F0          R2, R1, R0, R0   # 0x6c34
        MOV_P            R2, 2, R1, R0, R0   # 0x6c38
        C_MOV            R1, R13   # 0x6c3c
        C_FMUL           R1, R2   # 0x6c3e
        FSUB             R1, R4, R1, R0   # 0x6c40
        ST_LOCAL         R1, 24   # 0x6c44
        C_FMUL           R8, R2   # 0x6c48
        FSUB             R6, R0, R8, R0   # 0x6c4a
        C_MOV            R3, R14   # 0x6c4e
        C_FMUL           R3, R2   # 0x6c50
        FSUB             R4, R11, R3, R0   # 0x6c52
        C_MOV            R2, R4   # 0x6c56
        C_FMUL           R2, R2   # 0x6c58
        FFMA_ACC_F0      R2, R6, R6   # 0x6c5a
        FFMA_F0          R5, R1, R1, R2   # 0x6c5c
        C_MOV            R2, R5   # 0x6c60
        MOVI48           R11, 1266679808   # 0x6c62
        C_FMUL           R2, R11   # 0x6c68
        MOVI48           R12, 8388608   # 0x6c6a
        SETP_LT_U_NP     P0, R0, R5, R12   # 0x6c70
        C_MOV            R3, R5   # 0x6c74
        MOV_P            R3, 0, R2, R0, R0   # 0x6c76
        MOVI             R2, 0   # 0x6c7a
        MOVI             R0, 24   # 0x6c7e
        MOV_P            R2, 0, R0, R0, R0   # 0x6c82
        SHRI             R7, R3, 23   # 0x6c86
        SUB              R2, R7, R2, R0   # 0x6c8a
        MOVI48           R0, 8388607   # 0x6c8e
        C_AND            R3, R0   # 0x6c94
        ADDI             R2, R2, -127   # 0x6c96
        ANDI             R7, R2, 1   # 0x6c9a
        SHLI             R7, R7, 23   # 0x6c9e
        OR               R3, R7, R3, R0   # 0x6ca2
        MOVI48           R0, 1065353216   # 0x6ca6
        C_ADD            R3, R0   # 0x6cac
        RSQRT_F32        R7, R3, R0, R0   # 0x6cae
        C_MOV            R8, R3   # 0x6cb2
        C_FMUL           R8, R7   # 0x6cb4
        MOVI48           R1, 1056964608   # 0x6cb6
        C_FMUL           R7, R1   # 0x6cbc
        MOVI48           R0, 2139095040   # 0x6cbe
        FNEG_F0          R9, R8, R0, R0   # 0x6cc4
        FFMA_F0          R9, R9, R7, R1   # 0x6cc8
        FFMA_ACC_F0      R8, R8, R9   # 0x6ccc
        MOVI48           R1, 2147483647   # 0x6cce
        FNEG_F0          R10, R8, R0, R0   # 0x6cd4
        FFMA_ACC_F0      R3, R10, R8   # 0x6cd8
        FFMA_ACC_F0      R7, R7, R9   # 0x6cda
        FFMA_F0          R3, R3, R7, R8   # 0x6cdc
        ANDI             R2, R2, 1022   # 0x6ce0
        SHLI             R2, R2, 22   # 0x6ce4
        ADD              R2, R3, R2, R0   # 0x6ce8
        SETP_EQ_NP       P0, R0, R5, R0   # 0x6cec
        MOV_P            R2, 0, R5, R0, R0   # 0x6cf0
        AND              R3, R5, R1, R0   # 0x6cf4
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x6cf8
        MOV_P            R2, 0, R5, R0, R0   # 0x6cfc
        SETP_LT_NPI      P0, R0, R5, 0   # 0x6d00
        C_MOV            R5, R2   # 0x6d04
        MOV_P            R5, 0, R1, R0, R0   # 0x6d06
        SETP_NE_NPI      P0, R0, R3, 0   # 0x6d0a
        MOV_P            R2, 0, R5, R0, R0   # 0x6d0e
        SETP_LT_U_NP     P0, R0, R0, R3   # 0x6d12
        MOV_P            R2, 0, R1, R0, R0   # 0x6d16
        AND              R5, R2, R1, R0   # 0x6d1a
        MOVI48           R0, 8388607   # 0x6d1e
        C_MOV            R3, R5   # 0x6d24
        C_FMUL           R3, R11   # 0x6d26
        SETP_LT_U_NP     P2, R0, R5, R12   # 0x6d28
        C_MOV            R8, R5   # 0x6d2c
        MOV_P            R8, 2, R3, R0, R0   # 0x6d2e
        AND              R3, R8, R0, R0   # 0x6d32
        MOVI48           R0, 1065353216   # 0x6d36
        C_OR             R3, R0   # 0x6d3c
        RCP_F32          R9, R3, R0, R0   # 0x6d3e
        FNEG_F0          R7, R3, R0, R0   # 0x6d42
        FFMA_F0          R10, R7, R9, R0   # 0x6d46
        FFMA_ACC_F0      R9, R9, R10   # 0x6d4a
        FFMA_F0          R10, R7, R9, R0   # 0x6d4c
        FFMA_ACC_F0      R9, R9, R10   # 0x6d50
        FFMA_F0          R10, R7, R9, R0   # 0x6d52
        FFMA_F0          R10, R10, R9, R9   # 0x6d56
        ADDI             R9, R10, -1   # 0x6d5a
        FSUB             R11, R10, R9, R0   # 0x6d5e
        MOVI48           R0, 1056964608   # 0x6d62
        C_FMUL           R11, R0   # 0x6d68
        MOVI48           R0, 1065353216   # 0x6d6a
        FFMA_F0          R12, R7, R10, R0   # 0x6d70
        FFMA_F0          R3, R3, R11, R12   # 0x6d74
        ANDI             R11, R10, 1   # 0x6d78
        SETP_NE_NPI      P0, R0, R11, 0   # 0x6d7c
        C_MOV            R11, R10   # 0x6d80
        MOV_P            R11, 0, R9, R0, R0   # 0x6d82
        MOVI48           R14, 1056964608   # 0x6d86
        MOVI             R0, 24   # 0x6d8c
        SETP_EQ_F_NPI    P1, R0, R3, 0   # 0x6d90
        C_MOV            R13, R10   # 0x6d94
        MOV_P            R13, 1, R11, R0, R0   # 0x6d96
        SETP_LT_F_NPI    P1, R0, R3, 0   # 0x6d9a
        MOV_P            R13, 1, R9, R0, R0   # 0x6d9e
        SETP_LT_F_NPI    P1, R0, R12, 0   # 0x6da2
        C_MOV            R9, R10   # 0x6da6
        MOV_P            R9, 1, R13, R0, R0   # 0x6da8
        ADDI             R3, R10, 1   # 0x6dac
        FSUB             R10, R3, R10, R0   # 0x6db0
        C_MOV            R11, R9   # 0x6db4
        MOV_P            R11, 0, R3, R0, R0   # 0x6db6
        C_FMUL           R10, R14   # 0x6dba
        FFMA_F0          R10, R7, R10, R12   # 0x6dbc
        SETP_EQ_F_NPI    P0, R0, R10, 0   # 0x6dc0
        C_MOV            R13, R9   # 0x6dc4
        MOV_P            R13, 0, R11, R0, R0   # 0x6dc6
        MOVI             R1, 0   # 0x6dca
        SETP_LT_F_NP     P0, R0, R1, R10   # 0x6dce
        MOV_P            R13, 0, R3, R0, R0   # 0x6dd2
        SETP_LT_F_NP     P0, R0, R1, R12   # 0x6dd6
        MOV_P            R9, 0, R13, R0, R0   # 0x6dda
        SHRI             R3, R8, 23   # 0x6dde
        MOVI             R8, 0   # 0x6de2
        MOV_P            R8, 2, R0, R0, R0   # 0x6de6
        SUB              R3, R8, R3, R0   # 0x6dea
        SHRI             R8, R9, 23   # 0x6dee
        ADD              R10, R8, R3, R0   # 0x6df2
        MOVI48           R3, 4294967170   # 0x6df6
        C_SUB            R3, R10   # 0x6dfc
        SETP_LT_NP       P0, R0, R0, R3   # 0x6dfe
        ST_PRED_LOCAL    1, 200   # 0x6e02
        MOV_P            R3, 0, R0, R0, R0   # 0x6e06
        ADDI             R8, R3, -1   # 0x6e0a
        MOVI             R0, 1   # 0x6e0e
        SHL              R11, R0, R8, R0   # 0x6e12
        SHL              R12, R0, R3, R0   # 0x6e16
        MOVI48           R0, 8388607   # 0x6e1a
        AND              R13, R9, R0, R0   # 0x6e20
        MOVI48           R0, 8388608   # 0x6e24
        OR               R14, R13, R0, R0   # 0x6e2a
        SHR              R8, R14, R3, R0   # 0x6e2e
        ADDI             R3, R12, -1   # 0x6e32
        AND              R3, R14, R3, R0   # 0x6e36
        SETP_LT_U_NP     P0, R0, R11, R3   # 0x6e3a
        ST_PRED_LOCAL    1, 204   # 0x6e3e
        SETP_EQ_NP       P0, R0, R3, R11   # 0x6e42
        ST_PRED_LOCAL    1, 208   # 0x6e46
        SHLI             R3, R10, 23   # 0x6e4a
        C_OR             R3, R13   # 0x6e4e
        MOVI48           R12, 1056964608   # 0x6e50
        MOVI48           R0, 1065353216   # 0x6e56
        FFMA_F0          R7, R7, R9, R0   # 0x6e5c
        ANDI             R9, R8, 1   # 0x6e60
        SETP_NE_NPI      P0, R0, R9, 0   # 0x6e64
        SETP_LT_F_NP     P1, R0, R1, R7   # 0x6e68
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x6e6c
        PAND             P0, 2, 0   # 0x6e70
        POR              P0, 1, 0   # 0x6e72
        LD_PRED_LOCAL    2, 204   # 0x6e74
        PAND             P0, 1, 0   # 0x6e78
        C_ADD            R3, R0   # 0x6e7a
        LD_PRED_LOCAL    2, 200   # 0x6e7c
        POR              P0, 1, 0   # 0x6e80
        ADDI_P           R8, 0, R8, 1   # 0x6e82
        LD_PRED_LOCAL    1, 200   # 0x6e86
        MOV_P            R8, 0, R1, R0, R0   # 0x6e8a
        MOVI48           R0, 4294967169   # 0x6e8e
        SETP_LT_NP       P0, R0, R0, R10   # 0x6e94
        MOV_P            R8, 0, R3, R0, R0   # 0x6e98
        MOVI             R0, 127   # 0x6e9c
        SETP_LT_NP       P0, R0, R0, R10   # 0x6ea0
        MOVI48           R9, 2147483647   # 0x6ea4
        MOVI48           R0, 2139095040   # 0x6eaa
        MOV_P            R8, 0, R0, R0, R0   # 0x6eb0
        SETP_EQ_NP       P0, R0, R5, R0   # 0x6eb4
        MOV_P            R8, 0, R1, R0, R0   # 0x6eb8
        SETP_EQ_NPI      P0, R0, R5, 0   # 0x6ebc
        MOV_P            R8, 0, R0, R0, R0   # 0x6ec0
        SETP_LT_U_NP     P0, R0, R0, R5   # 0x6ec4
        LD_LOCAL         R0, 24   # 0x6ec8
        MOVI48           R1, 2147483648   # 0x6ecc
        C_AND            R2, R1   # 0x6ed2
        OR               R2, R8, R2, R0   # 0x6ed4
        MOVI48           R8, 1065353216   # 0x6ed8
        MOV_P            R2, 0, R9, R0, R0   # 0x6ede
        C_FMUL           R6, R2   # 0x6ee2
        C_FMUL           R4, R2   # 0x6ee4
        LD_LOCAL         R3, 100   # 0x6ee6
        ST_LOCAL         R4, 36   # 0x6eea
        C_FMUL           R3, R4   # 0x6eee
        ST_LOCAL         R6, 28   # 0x6ef0
        LD_LOCAL         R1, 80   # 0x6ef4
        FFMA_ACC_F0      R3, R6, R1   # 0x6ef8
        C_FMUL           R0, R2   # 0x6efa
        ST_LOCAL         R0, 24   # 0x6efc
        LD_LOCAL         R1, 84   # 0x6f00
        FFMA_F0          R2, R0, R1, R3   # 0x6f04
        LD_LOCAL         R0, 12   # 0x6f08
        FNEG_F0          R0, R0, R0, R0   # 0x6f0c
        LD_PRED_LOCAL    1, 32   # 0x6f10
        MOV_P            R2, 0, R0, R0, R0   # 0x6f14
        LD_LOCAL         R3, 140   # 0x6f18
        C_MOV            R0, R3   # 0x6f1c
        C_SHLI           R0, 13   # 0x6f1e
        C_XOR            R0, R3   # 0x6f20
        SHRI             R3, R0, 17   # 0x6f22
        XOR              R0, R3, R0, R0   # 0x6f26
        C_MOV            R3, R0   # 0x6f2a
        C_SHLI           R3, 5   # 0x6f2c
        XOR              R0, R3, R0, R0   # 0x6f2e
        ST_LOCAL         R0, 140   # 0x6f32
        C_SHRI           R0, 8   # 0x6f36
        CVT_F32_U32      R0, R0, R0, R0   # 0x6f38
        MOVI48           R3, 864026624   # 0x6f3c
        C_FMUL           R0, R3   # 0x6f42
        FSUB             R2, R8, R2, R0   # 0x6f44
        C_MOV            R3, R2   # 0x6f48
        C_FMUL           R3, R3   # 0x6f4a
        C_MOV            R5, R3   # 0x6f4c
        MOVI48           R7, 1064682127   # 0x6f4e
        C_FMUL           R5, R7   # 0x6f54
        C_FMUL           R3, R5   # 0x6f56
        C_FMUL           R2, R3   # 0x6f58
        MOVI48           R3, 1025758986   # 0x6f5a
        C_FADD           R2, R3   # 0x6f60
        C_MOV            R5, R2   # 0x6f62
        C_FMUL           R5, R12   # 0x6f64
        MOVI48           R3, 1048576000   # 0x6f66
        C_FADD           R5, R3   # 0x6f6c
        SETP_LT_F_NP     P0, R0, R0, R5   # 0x6f6e
        LD_PRED_LOCAL    2, 192   # 0x6f72
        PXOR             P0, 0, 1   # 0x6f76
        BRA_PRED         0, L7246   # 0x6f78
        MOVI48           R0, 953267991   # 0x6f7c
        LD_LOCAL         R1, 68   # 0x6f82
        LD_LOCAL         R3, 48   # 0x6f86
        FFMA_ACC_F0      R1, R3, R0   # 0x6f8a
        ST_LOCAL         R1, 12   # 0x6f8c
        LD_LOCAL         R1, 56   # 0x6f90
        LD_LOCAL         R3, 120   # 0x6f94
        FFMA_ACC_F0      R1, R3, R0   # 0x6f98
        ST_LOCAL         R1, 16   # 0x6f9a
        LD_LOCAL         R1, 52   # 0x6f9e
        LD_LOCAL         R3, 72   # 0x6fa2
        FFMA_F0          R0, R3, R0, R1   # 0x6fa6
        ST_LOCAL         R0, 20   # 0x6faa
        FABS_F0          R0, R5, R0, R0   # 0x6fae
        MOVI48           R10, 1266679808   # 0x6fb2
        C_FMUL           R0, R10   # 0x6fb8
        MOVI48           R4, 8388607   # 0x6fba
        AND              R1, R5, R9, R0   # 0x6fc0
        MOVI48           R3, 8388608   # 0x6fc4
        SETP_LT_U_NP     P0, R0, R1, R3   # 0x6fca
        ST_PRED_LOCAL    1, 32   # 0x6fce
        MOVI48           R13, 8388608   # 0x6fd2
        C_MOV            R6, R1   # 0x6fd8
        MOV_P            R6, 0, R0, R0, R0   # 0x6fda
        AND              R0, R6, R4, R0   # 0x6fde
        MOVI48           R14, 8388607   # 0x6fe2
        C_OR             R0, R8   # 0x6fe8
        RCP_F32          R3, R0, R0, R0   # 0x6fea
        FNEG_F0          R4, R0, R0, R0   # 0x6fee
        FFMA_F0          R7, R4, R3, R8   # 0x6ff2
        FFMA_ACC_F0      R3, R3, R7   # 0x6ff6
        FABS_F0          R7, R2, R0, R0   # 0x6ff8
        C_FMUL           R7, R10   # 0x6ffc
        MOVI48           R11, 1065353216   # 0x6ffe
        FFMA_F0          R8, R4, R3, R11   # 0x7004
        FFMA_F0          R8, R3, R8, R3   # 0x7008
        AND              R3, R2, R9, R0   # 0x700c
        SETP_LT_U_NP     P2, R0, R3, R13   # 0x7010
        C_MOV            R10, R3   # 0x7014
        MOV_P            R10, 2, R7, R0, R0   # 0x7016
        AND              R7, R10, R14, R0   # 0x701a
        OR               R9, R7, R11, R0   # 0x701e
        C_MOV            R7, R9   # 0x7022
        C_FMUL           R7, R8   # 0x7024
        FFMA_F0          R11, R4, R7, R9   # 0x7026
        FFMA_ACC_F0      R7, R11, R8   # 0x702a
        ADDI             R8, R7, -1   # 0x702c
        FSUB             R11, R7, R8, R0   # 0x7030
        C_FMUL           R11, R12   # 0x7034
        FFMA_F0          R12, R4, R7, R9   # 0x7036
        FFMA_F0          R0, R0, R11, R12   # 0x703a
        ANDI             R11, R7, 1   # 0x703e
        SETP_NE_NPI      P1, R0, R11, 0   # 0x7042
        C_MOV            R11, R7   # 0x7046
        MOV_P            R11, 1, R8, R0, R0   # 0x7048
        MOVI48           R14, 1056964608   # 0x704c
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x7052
        C_MOV            R13, R7   # 0x7056
        MOV_P            R13, 0, R11, R0, R0   # 0x7058
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x705c
        MOV_P            R13, 0, R8, R0, R0   # 0x7060
        SETP_LT_F_NPI    P0, R0, R12, 0   # 0x7064
        C_MOV            R11, R7   # 0x7068
        MOV_P            R11, 0, R13, R0, R0   # 0x706a
        ADDI             R0, R7, 1   # 0x706e
        FSUB             R7, R0, R7, R0   # 0x7072
        C_FMUL           R7, R14   # 0x7076
        C_MOV            R8, R11   # 0x7078
        MOV_P            R8, 1, R0, R0, R0   # 0x707a
        FFMA_F0          R7, R4, R7, R12   # 0x707e
        SETP_EQ_F_NPI    P0, R0, R7, 0   # 0x7082
        C_MOV            R13, R11   # 0x7086
        MOV_P            R13, 0, R8, R0, R0   # 0x7088
        MOVI             R14, 0   # 0x708c
        SETP_LT_F_NP     P0, R0, R14, R7   # 0x7090
        MOV_P            R13, 0, R0, R0, R0   # 0x7094
        SETP_LT_F_NP     P0, R0, R14, R12   # 0x7098
        MOV_P            R11, 0, R13, R0, R0   # 0x709c
        SHRI             R0, R6, 23   # 0x70a0
        MOVI             R6, 0   # 0x70a4
        MOVI             R8, 24   # 0x70a8
        LD_PRED_LOCAL    1, 32   # 0x70ac
        MOV_P            R6, 0, R8, R0, R0   # 0x70b0
        SUB              R0, R6, R0, R0   # 0x70b4
        SHRI             R6, R10, 23   # 0x70b8
        MOVI             R7, 0   # 0x70bc
        MOV_P            R7, 2, R8, R0, R0   # 0x70c0
        C_SUB            R6, R7   # 0x70c4
        ADD              R0, R6, R0, R0   # 0x70c6
        SHRI             R6, R11, 23   # 0x70ca
        ADD              R0, R6, R0, R0   # 0x70ce
        MOVI             R10, 1   # 0x70d2
        SUB              R6, R10, R0, R0   # 0x70d6
        SETP_LT_NP       P0, R0, R8, R6   # 0x70da
        ST_PRED_LOCAL    1, 32   # 0x70de
        MOV_P            R6, 0, R8, R0, R0   # 0x70e2
        FFMA_F0          R7, R4, R11, R9   # 0x70e6
        MOVI48           R4, 8388607   # 0x70ea
        AND              R8, R11, R4, R0   # 0x70f0
        ADDI             R4, R6, -1   # 0x70f4
        SHL              R4, R10, R4, R0   # 0x70f8
        SHL              R9, R10, R6, R0   # 0x70fc
        ADDI             R9, R9, -1   # 0x7100
        MOVI48           R10, 8388608   # 0x7104
        OR               R10, R8, R10, R0   # 0x710a
        AND              R9, R10, R9, R0   # 0x710e
        SETP_LT_U_NP     P0, R0, R4, R9   # 0x7112
        ST_PRED_LOCAL    1, 200   # 0x7116
        SETP_EQ_NP       P0, R0, R9, R4   # 0x711a
        ST_PRED_LOCAL    1, 204   # 0x711e
        SHR              R4, R10, R6, R0   # 0x7122
        MOVI48           R10, 2147483647   # 0x7126
        ANDI             R6, R4, 1   # 0x712c
        SETP_NE_NPI      P0, R0, R6, 0   # 0x7130
        SETP_LT_F_NP     P1, R0, R14, R7   # 0x7134
        SETP_EQ_F_NPI    P2, R0, R7, 0   # 0x7138
        PAND             P0, 2, 0   # 0x713c
        POR              P0, 1, 0   # 0x713e
        LD_PRED_LOCAL    2, 200   # 0x7140
        PAND             P0, 1, 0   # 0x7144
        ADDI             R0, R0, -127   # 0x7146
        SHLI             R6, R0, 23   # 0x714a
        C_OR             R6, R8   # 0x714e
        MOVI48           R8, 1065353216   # 0x7150
        LD_PRED_LOCAL    2, 196   # 0x7156
        POR              P0, 1, 0   # 0x715a
        C_ADD            R6, R8   # 0x715c
        ADDI_P           R4, 0, R4, 1   # 0x715e
        LD_PRED_LOCAL    1, 32   # 0x7162
        MOV_P            R4, 0, R14, R0, R0   # 0x7166
        MOVI48           R7, 4294967169   # 0x716a
        SETP_LT_NP       P0, R0, R7, R0   # 0x7170
        MOV_P            R4, 0, R6, R0, R0   # 0x7174
        MOVI             R6, 127   # 0x7178
        SETP_LT_NP       P0, R0, R6, R0   # 0x717c
        MOVI48           R6, 2139095040   # 0x7180
        MOV_P            R4, 0, R6, R0, R0   # 0x7186
        SETP_EQ_NP       P0, R0, R1, R6   # 0x718a
        MOV_P            R4, 0, R14, R0, R0   # 0x718e
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x7192
        MOV_P            R4, 1, R14, R0, R0   # 0x7196
        XOR              R0, R2, R5, R0   # 0x719a
        MOVI48           R2, 2147483648   # 0x719e
        C_AND            R0, R2   # 0x71a4
        SETP_EQ_NPI      P1, R0, R1, 0   # 0x71a6
        MOV_P            R4, 1, R6, R0, R0   # 0x71aa
        SETP_EQ_NP       P1, R0, R3, R6   # 0x71ae
        MOV_P            R4, 1, R6, R0, R0   # 0x71b2
        OR               R5, R4, R0, R0   # 0x71b6
        C_MOV            R0, R5   # 0x71ba
        MOV_P            R0, 0, R10, R0, R0   # 0x71bc
        MOV_P            R5, 1, R0, R0, R0   # 0x71c0
        OR               R0, R3, R1, R0   # 0x71c4
        SETP_LT_U_NP     P0, R0, R6, R3   # 0x71c8
        SETP_LT_U_NP     P1, R0, R6, R1   # 0x71cc
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x71d0
        MOV_P            R5, 2, R10, R0, R0   # 0x71d4
        MOV_P            R5, 1, R10, R0, R0   # 0x71d8
        MOV_P            R5, 0, R10, R0, R0   # 0x71dc
        LD_LOCAL         R7, 144   # 0x71e0
        LD_LOCAL         R9, 148   # 0x71e4
        LD_LOCAL         R12, 152   # 0x71e8
        BRA              L74c0   # 0x71ec
L71f0:  MOVI48           R0, 953267991   # 0x71f0
        LD_LOCAL         R1, 68   # 0x71f6
        LD_LOCAL         R2, 48   # 0x71fa
        FFMA_ACC_F0      R1, R2, R0   # 0x71fe
        ST_LOCAL         R1, 12   # 0x7200
        LD_LOCAL         R1, 56   # 0x7204
        FFMA_ACC_F0      R1, R11, R0   # 0x7208
        ST_LOCAL         R1, 16   # 0x720a
        LD_LOCAL         R1, 52   # 0x720e
        LD_LOCAL         R2, 72   # 0x7212
        FFMA_F0          R0, R2, R0, R1   # 0x7216
        ST_LOCAL         R0, 20   # 0x721a
        MOVI             R11, 4   # 0x721e
        LD_LOCAL         R2, 104   # 0x7222
        LD_LOCAL         R3, 108   # 0x7226
        LD_LOCAL         R4, 112   # 0x722a
        LD_LOCAL         R1, 76   # 0x722e
        LD_LOCAL         R6, 116   # 0x7232
        LD_LOCAL         R7, 144   # 0x7236
        LD_LOCAL         R9, 148   # 0x723a
        LD_LOCAL         R12, 152   # 0x723e
        BRA              L74f6   # 0x7242
L7246:  MOVI48           R0, 3100751639   # 0x7246
        LD_LOCAL         R1, 68   # 0x724c
        LD_LOCAL         R3, 48   # 0x7250
        FFMA_ACC_F0      R1, R3, R0   # 0x7254
        ST_LOCAL         R1, 12   # 0x7256
        LD_LOCAL         R1, 56   # 0x725a
        LD_LOCAL         R3, 120   # 0x725e
        FFMA_ACC_F0      R1, R3, R0   # 0x7262
        ST_LOCAL         R1, 16   # 0x7264
        LD_LOCAL         R1, 52   # 0x7268
        LD_LOCAL         R3, 72   # 0x726c
        FFMA_F0          R0, R3, R0, R1   # 0x7270
        ST_LOCAL         R0, 20   # 0x7274
        FSUB             R1, R8, R5, R0   # 0x7278
        ST_LOCAL         R1, 48   # 0x727c
        FABS_F0          R0, R1, R0, R0   # 0x7280
        MOVI48           R6, 1266679808   # 0x7284
        C_FMUL           R0, R6   # 0x728a
        AND              R3, R1, R9, R0   # 0x728c
        MOVI48           R4, 8388608   # 0x7290
        SETP_LT_U_NP     P0, R0, R3, R4   # 0x7296
        ST_PRED_LOCAL    1, 32   # 0x729a
        C_MOV            R11, R3   # 0x729e
        MOV_P            R11, 0, R0, R0, R0   # 0x72a0
        MOVI48           R0, 8388607   # 0x72a4
        AND              R0, R11, R0, R0   # 0x72aa
        C_OR             R0, R8   # 0x72ae
        RCP_F32          R7, R0, R0, R0   # 0x72b0
        MOVI48           R14, 8388607   # 0x72b4
        MOVI48           R1, 2147483647   # 0x72ba
        FNEG_F0          R10, R0, R0, R0   # 0x72c0
        MOVI48           R5, 1065353216   # 0x72c4
        FFMA_F0          R8, R10, R7, R5   # 0x72ca
        FFMA_ACC_F0      R7, R7, R8   # 0x72ce
        FSUB             R9, R5, R2, R0   # 0x72d0
        FABS_F0          R8, R9, R0, R0   # 0x72d4
        C_FMUL           R8, R6   # 0x72d8
        FFMA_F0          R2, R10, R7, R5   # 0x72da
        FFMA_ACC_F0      R7, R7, R2   # 0x72de
        AND              R2, R9, R1, R0   # 0x72e0
        SETP_LT_U_NP     P2, R0, R2, R4   # 0x72e4
        MOVI48           R6, 1056964608   # 0x72e8
        C_MOV            R13, R2   # 0x72ee
        MOV_P            R13, 2, R8, R0, R0   # 0x72f0
        AND              R8, R13, R14, R0   # 0x72f4
        OR               R12, R8, R5, R0   # 0x72f8
        C_MOV            R8, R12   # 0x72fc
        C_FMUL           R8, R7   # 0x72fe
        FFMA_F0          R14, R10, R8, R12   # 0x7300
        FFMA_F0          R7, R14, R7, R8   # 0x7304
        ADDI             R8, R7, -1   # 0x7308
        FSUB             R14, R7, R8, R0   # 0x730c
        C_FMUL           R14, R6   # 0x7310
        FFMA_F0          R1, R10, R7, R12   # 0x7312
        FFMA_F0          R0, R0, R14, R1   # 0x7316
        ANDI             R14, R7, 1   # 0x731a
        SETP_NE_NPI      P1, R0, R14, 0   # 0x731e
        C_MOV            R14, R7   # 0x7322
        MOV_P            R14, 1, R8, R0, R0   # 0x7324
        SETP_EQ_F_NPI    P0, R0, R0, 0   # 0x7328
        C_MOV            R5, R7   # 0x732c
        MOV_P            R5, 0, R14, R0, R0   # 0x732e
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x7332
        MOV_P            R5, 0, R8, R0, R0   # 0x7336
        SETP_LT_F_NPI    P0, R0, R1, 0   # 0x733a
        C_MOV            R14, R7   # 0x733e
        MOV_P            R14, 0, R5, R0, R0   # 0x7340
        ADDI             R0, R7, 1   # 0x7344
        FSUB             R5, R0, R7, R0   # 0x7348
        C_FMUL           R5, R6   # 0x734c
        C_MOV            R7, R14   # 0x734e
        MOV_P            R7, 1, R0, R0, R0   # 0x7350
        FFMA_F0          R5, R10, R5, R1   # 0x7354
        SETP_EQ_F_NPI    P0, R0, R5, 0   # 0x7358
        C_MOV            R8, R14   # 0x735c
        MOV_P            R8, 0, R7, R0, R0   # 0x735e
        MOVI             R6, 0   # 0x7362
        SETP_LT_F_NP     P0, R0, R6, R5   # 0x7366
        MOV_P            R8, 0, R0, R0, R0   # 0x736a
        SETP_LT_F_NP     P0, R0, R6, R1   # 0x736e
        MOV_P            R14, 0, R8, R0, R0   # 0x7372
        SHRI             R0, R11, 23   # 0x7376
        MOVI             R1, 0   # 0x737a
        MOVI             R7, 24   # 0x737e
        LD_PRED_LOCAL    1, 32   # 0x7382
        MOV_P            R1, 0, R7, R0, R0   # 0x7386
        SUB              R0, R1, R0, R0   # 0x738a
        SHRI             R1, R13, 23   # 0x738e
        MOVI             R5, 0   # 0x7392
        MOV_P            R5, 2, R7, R0, R0   # 0x7396
        C_SUB            R1, R5   # 0x739a
        ADD              R0, R1, R0, R0   # 0x739c
        SHRI             R1, R14, 23   # 0x73a0
        ADD              R0, R1, R0, R0   # 0x73a4
        MOVI             R11, 1   # 0x73a8
        SUB              R1, R11, R0, R0   # 0x73ac
        SETP_LT_NP       P0, R0, R7, R1   # 0x73b0
        ST_PRED_LOCAL    1, 32   # 0x73b4
        MOV_P            R1, 0, R7, R0, R0   # 0x73b8
        FFMA_F0          R5, R10, R14, R12   # 0x73bc
        MOVI48           R7, 8388607   # 0x73c0
        AND              R7, R14, R7, R0   # 0x73c6
        ADDI             R8, R1, -1   # 0x73ca
        SHL              R8, R11, R8, R0   # 0x73ce
        SHL              R10, R11, R1, R0   # 0x73d2
        ADDI             R10, R10, -1   # 0x73d6
        OR               R11, R7, R4, R0   # 0x73da
        AND              R10, R11, R10, R0   # 0x73de
        SETP_LT_U_NP     P0, R0, R8, R10   # 0x73e2
        ST_PRED_LOCAL    1, 200   # 0x73e6
        SETP_EQ_NP       P0, R0, R10, R8   # 0x73ea
        ST_PRED_LOCAL    1, 204   # 0x73ee
        MOVI48           R8, 1065353216   # 0x73f2
        SHR              R10, R11, R1, R0   # 0x73f8
        ANDI             R1, R10, 1   # 0x73fc
        SETP_NE_NPI      P0, R0, R1, 0   # 0x7400
        SETP_LT_F_NP     P1, R0, R6, R5   # 0x7404
        SETP_EQ_F_NPI    P2, R0, R5, 0   # 0x7408
        PAND             P0, 2, 0   # 0x740c
        POR              P0, 1, 0   # 0x740e
        LD_PRED_LOCAL    2, 200   # 0x7410
        PAND             P0, 1, 0   # 0x7414
        ADDI             R0, R0, -127   # 0x7416
        SHLI             R1, R0, 23   # 0x741a
        C_OR             R1, R7   # 0x741e
        LD_PRED_LOCAL    2, 196   # 0x7420
        POR              P0, 1, 0   # 0x7424
        C_ADD            R1, R8   # 0x7426
        ADDI_P           R10, 0, R10, 1   # 0x7428
        LD_PRED_LOCAL    1, 32   # 0x742c
        MOV_P            R10, 0, R6, R0, R0   # 0x7430
        MOVI48           R4, 4294967169   # 0x7434
        SETP_LT_NP       P0, R0, R4, R0   # 0x743a
        MOV_P            R10, 0, R1, R0, R0   # 0x743e
        MOVI             R1, 127   # 0x7442
        SETP_LT_NP       P0, R0, R1, R0   # 0x7446
        MOVI48           R4, 2139095040   # 0x744a
        MOV_P            R10, 0, R4, R0, R0   # 0x7450
        SETP_EQ_NP       P0, R0, R3, R4   # 0x7454
        MOV_P            R10, 0, R6, R0, R0   # 0x7458
        SETP_EQ_NPI      P1, R0, R2, 0   # 0x745c
        MOV_P            R10, 1, R6, R0, R0   # 0x7460
        LD_LOCAL         R0, 48   # 0x7464
        XOR              R0, R9, R0, R0   # 0x7468
        MOVI48           R1, 2147483648   # 0x746c
        C_AND            R0, R1   # 0x7472
        SETP_EQ_NPI      P1, R0, R3, 0   # 0x7474
        MOV_P            R10, 1, R4, R0, R0   # 0x7478
        SETP_EQ_NP       P1, R0, R2, R4   # 0x747c
        MOV_P            R10, 1, R4, R0, R0   # 0x7480
        OR               R5, R10, R0, R0   # 0x7484
        MOVI48           R10, 2147483647   # 0x7488
        C_MOV            R0, R5   # 0x748e
        MOV_P            R0, 0, R10, R0, R0   # 0x7490
        MOV_P            R5, 1, R0, R0, R0   # 0x7494
        OR               R0, R2, R3, R0   # 0x7498
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x749c
        SETP_LT_U_NP     P1, R0, R4, R3   # 0x74a0
        SETP_EQ_NPI      P2, R0, R0, 0   # 0x74a4
        MOV_P            R5, 2, R10, R0, R0   # 0x74a8
        MOV_P            R5, 1, R10, R0, R0   # 0x74ac
        MOV_P            R5, 0, R10, R0, R0   # 0x74b0
        LD_LOCAL         R12, 36   # 0x74b4
        LD_LOCAL         R9, 28   # 0x74b8
        LD_LOCAL         R7, 24   # 0x74bc
L74c0:  LD_LOCAL         R0, 136   # 0x74c0
        C_FMUL           R0, R5   # 0x74c4
        ST_LOCAL         R0, 136   # 0x74c6
        LD_LOCAL         R0, 132   # 0x74ca
        C_FMUL           R0, R5   # 0x74ce
        ST_LOCAL         R0, 132   # 0x74d0
        LD_LOCAL         R0, 128   # 0x74d4
        C_FMUL           R0, R5   # 0x74d8
        ST_LOCAL         R0, 128   # 0x74da
        MOVI             R11, 0   # 0x74de
        LD_LOCAL         R2, 104   # 0x74e2
        LD_LOCAL         R3, 108   # 0x74e6
        LD_LOCAL         R4, 112   # 0x74ea
        LD_LOCAL         R1, 76   # 0x74ee
        LD_LOCAL         R6, 116   # 0x74f2
L74f6:  LD_LOCAL         R0, 124   # 0x74f6
        SETP_LT_F_NPI    P0, R0, R0, 0   # 0x74fa
        BRA_PRED         0, L7506   # 0x74fe
        MOVI             R11, 0   # 0x7502
L7506:  ST_LOCAL         R12, 24   # 0x7506
        C_MOV            R5, R9   # 0x750a
        ST_LOCAL         R7, 36   # 0x750c
L7510:  LD_LOCAL         R0, 40   # 0x7510
        C_FADD           R4, R0   # 0x7514
        C_FADD           R3, R1   # 0x7516
        C_FADD           R2, R6   # 0x7518
        ORI              R0, R11, 4   # 0x751a
        SETP_EQ_NPI      P0, R0, R0, 4   # 0x751e
        BRA_PRED         4, L3b86   # 0x7522
        LD_LOCAL         R0, 88   # 0x7526
        C_ADDI           R0, 1   # 0x752a
        ST_LOCAL         R0, 88   # 0x752c
        SETP_NE_NPI      P0, R0, R0, 8   # 0x7530
        BRA_PRED         0, L4442   # 0x7534
        BRA              L3b86   # 0x7538
L753c:  LD_LOCAL         R1, 188   # 0x753c
L7540:  C_SHLI           R1, 2   # 0x7540
        MOVI             R0, 2   # 0x7542
        LD_GLOBAL        R0, R0, 44   # 0x7546
        C_ADD            R0, R1   # 0x754a
        LD_LOCAL         R1, 60   # 0x754c
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x7550
        C_EXIT           0   # 0x7554

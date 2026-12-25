# transpose-n512: test/cuda/transpose32.cu -DROWS=1, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        PMOV_IMM         P3, 1   # 0x0000
        MOVI             R0, 2   # 0x0006
        LD_GLOBAL_P      R0, 3, R0, 48   # 0x000a
        SHFL_IDX         R0, 7, R0, 0   # 0x000e
        SHRI             R1, R0, 5   # 0x0012
        RCP_U32          R2, R1, R0, R0   # 0x0016
        MUL_LO           R3, R2, R1, R0   # 0x001a
        C_NEG            R3, R3   # 0x001e
        MUL_HI_U_P       R3, 3, R2, R3, R0   # 0x0020
        ADD_P            R2, 3, R2, R3, R0   # 0x0024
        SRD              R3, 1   # 0x0028
        MUL_HI_U_P       R2, 3, R3, R2, R0   # 0x002a
        SHFL_IDX         R2, 7, R2, 0   # 0x002e
        MUL_LO           R4, R2, R1, R0   # 0x0032
        SUB_P            R4, 3, R3, R4, R0   # 0x0036
        SHFL_IDX         R4, 7, R4, 0   # 0x003a
        SETP_LE_U_NP     P0, R0, R1, R4   # 0x003e
        ADDI_P           R5, 3, R2, 1   # 0x0042
        PAND             P0, 0, 3   # 0x0046
        MOV_P            R2, 0, R5, R0, R0   # 0x0048
        SUB_P            R5, 3, R4, R1, R0   # 0x004c
        MOV_P            R4, 0, R5, R0, R0   # 0x0050
        SHFL_IDX         R4, 7, R4, 0   # 0x0054
        SETP_LE_U_NP     P0, R0, R1, R4   # 0x0058
        ADDI_P           R4, 3, R2, 1   # 0x005c
        PAND             P0, 0, 3   # 0x0060
        MOV_P            R2, 0, R4, R0, R0   # 0x0062
        SHFL_IDX         R2, 7, R2, 0   # 0x0066
        C_MUL_LO         R1, R2   # 0x006a
        ST_LOCAL         R3, 16   # 0x006c
        ST_LOCAL         R1, 20   # 0x0070
        SUB_P            R6, 3, R3, R1, R0   # 0x0074
        SHFL_IDX         R6, 7, R6, 0   # 0x0078
        SRD              R7, 0   # 0x007c
        SHRI             R5, R7, 5   # 0x007e
        MOVI             R1, 1023   # 0x0082
        SETP_LT_U_NP     P0, R0, R1, R7   # 0x0086
        ANDI             R1, R7, 31   # 0x008a
        C_SHLI           R6, 5   # 0x008e
        C_SHLI           R2, 5   # 0x0090
        ANDI             R3, R7, 32   # 0x0092
        ST_LOCAL         R3, 12   # 0x0096
        BRA_PRED         0, L0144   # 0x009a
        LD_LOCAL         R3, 12   # 0x009e
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x00a2
        C_MOV            R10, R5   # 0x00a6
        BRA_PRED         0, L00d2   # 0x00a8
        OR               R8, R6, R1, R0   # 0x00ac
        OR               R10, R5, R2, R0   # 0x00b0
        MAD_ACC          R8, R10, R0   # 0x00b4
        C_SHLI           R8, 2   # 0x00b6
        MOVI             R10, 2   # 0x00b8
        LD_GLOBAL        R10, R10, 44   # 0x00bc
        C_ADD            R8, R10   # 0x00c0
        LD_GLOBAL_SLOT   R8, 1, R8, 0, 0   # 0x00c2
        MULI             R10, R5, 132   # 0x00c6
        ST_SHARED_IDX    R8, R10, R1, 1, 0   # 0x00ca
        ADDI             R10, R5, 1   # 0x00ce
L00d2:  SETP_EQ_NPI      P0, R0, R5, 31   # 0x00d2
        BRA_PRED         0, L0144   # 0x00d6
        LD_LOCAL         R3, 16   # 0x00da
        SHLI             R8, R3, 5   # 0x00de
        C_OR             R8, R1   # 0x00e2
        LD_LOCAL         R3, 20   # 0x00e4
        SHLI             R11, R3, 5   # 0x00e8
        SUB              R11, R8, R11, R0   # 0x00ec
        ADD              R8, R10, R2, R0   # 0x00f0
        MUL_LO           R12, R0, R8, R0   # 0x00f4
        C_ADDI           R8, 1   # 0x00f8
        MUL_LO           R13, R0, R8, R0   # 0x00fa
        SHLI             R14, R0, 1   # 0x00fe
        MOVI             R15, 2   # 0x0102
        MOVI             R8, 132   # 0x0106
L010a:  ADD              R9, R12, R11, R0   # 0x010a
        C_SHLI           R9, 2   # 0x010e
        LD_GLOBAL        R4, R15, 44   # 0x0110
        C_ADD            R9, R4   # 0x0114
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0116
        MULI             R3, R10, 132   # 0x011a
        ST_SHARED_IDX    R9, R3, R1, 1, 0   # 0x011e
        SHLI             R3, R1, 2   # 0x0122
        MAD_ACC          R3, R10, R8   # 0x0126
        ADD              R9, R13, R11, R0   # 0x0128
        C_SHLI           R9, 2   # 0x012c
        C_ADD            R4, R9   # 0x012e
        LD_GLOBAL_SLOT   R4, 1, R4, 0, 0   # 0x0130
        ST_SHARED        R4, R3, 132   # 0x0134
        C_ADD            R11, R14   # 0x0138
        C_ADDI           R10, 2   # 0x013a
        SETP_EQ_NPI      P0, R0, R10, 32   # 0x013c
        BRA_PRED         4, L010a   # 0x0140
L0144:  MOVI             R3, 1023   # 0x0144
        SETP_LT_U_NP     P0, R0, R3, R7   # 0x0148
        C_BAR_ARRIVE     0   # 0x014c
        C_BAR_WAIT       0   # 0x014e
        BRA_PRED         0, L01ec   # 0x0150
        LD_LOCAL         R3, 12   # 0x0154
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0158
        MULI             R7, R1, 132   # 0x015c
        C_MOV            R8, R5   # 0x0160
        BRA_PRED         0, L0188   # 0x0162
        OR               R8, R2, R1, R0   # 0x0166
        C_OR             R6, R5   # 0x016a
        MADLO            R6, R6, R0, R8   # 0x016c
        C_SHLI           R6, 2   # 0x0170
        MOVI             R8, 2   # 0x0172
        LD_GLOBAL        R8, R8, 36   # 0x0176
        C_ADD            R6, R8   # 0x017a
        LD_SHARED_IDX    R8, R7, R5, 1, 0   # 0x017c
        ST_GLOBAL_SLOT   R8, 0, R6, 0, 0   # 0x0180
        ADDI             R8, R5, 1   # 0x0184
L0188:  SETP_EQ_NPI      P0, R0, R5, 31   # 0x0188
        BRA_PRED         0, L01ec   # 0x018c
        LD_LOCAL         R3, 16   # 0x0190
        C_SHLI           R3, 5   # 0x0194
        C_ADD            R3, R8   # 0x0196
        LD_LOCAL         R4, 20   # 0x0198
        C_SHLI           R4, 5   # 0x019c
        SUB              R4, R3, R4, R0   # 0x019e
        C_ADD            R2, R1   # 0x01a2
        MUL_LO           R3, R0, R4, R0   # 0x01a4
        C_ADDI           R4, 1   # 0x01a8
        C_MUL_LO         R4, R0   # 0x01aa
        C_SHLI           R0, 1   # 0x01ac
        MOVI             R5, 2   # 0x01ae
        MOVI             R6, 132   # 0x01b2
L01b6:  LD_SHARED_IDX    R9, R7, R8, 1, 0   # 0x01b6
        ADD              R10, R3, R2, R0   # 0x01ba
        C_SHLI           R10, 2   # 0x01be
        LD_GLOBAL        R11, R5, 36   # 0x01c0
        C_ADD            R10, R11   # 0x01c4
        ST_GLOBAL_SLOT   R9, 0, R10, 0, 0   # 0x01c6
        SHLI             R9, R8, 2   # 0x01ca
        MAD_ACC          R9, R1, R6   # 0x01ce
        ADD              R10, R4, R2, R0   # 0x01d0
        C_SHLI           R10, 2   # 0x01d4
        C_ADD            R10, R11   # 0x01d6
        LD_SHARED        R9, R9, 4   # 0x01d8
        ST_GLOBAL_SLOT   R9, 0, R10, 0, 0   # 0x01dc
        C_ADD            R2, R0   # 0x01e0
        C_ADDI           R8, 2   # 0x01e2
        SETP_EQ_NPI      P0, R0, R8, 32   # 0x01e4
        BRA_PRED         4, L01b6   # 0x01e8
L01ec:  C_EXIT           0   # 0x01ec

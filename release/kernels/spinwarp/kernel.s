# spinwarp: test/cuda/spinwarp.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        SHRI             R3, R0, 5   # 0x0002
        SETP_EQ_NPI      P0, R0, R3, 7   # 0x0006
        SHLI             R4, R3, 8   # 0x000a
        MOVI             R1, 64   # 0x000e
        MOV_P            R4, 0, R1, R0, R0   # 0x0012
        MOVI             R1, 2   # 0x0016
        LD_GLOBAL        R1, R1, 36   # 0x001a
        SETP_LT_U_NPI    P0, R0, R0, 32   # 0x001e
        C_MOV            R2, R0   # 0x0022
        BRA_PRED         0, L0050   # 0x0024
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0028
        C_MOV            R2, R0   # 0x002c
        BRA_PRED         0, L0050   # 0x002e
        MOVI48           R5, 2748932008   # 0x0032
        MOVI48           R6, 3934847009   # 0x0038
        C_MOV            R2, R0   # 0x003e
L0040:  MADLO            R2, R2, R6, R5   # 0x0040
        ADDI             R4, R4, -8   # 0x0044
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0048
        BRA_PRED         4, L0040   # 0x004c
L0050:  SETP_EQ_NPI      P0, R0, R3, 7   # 0x0050
        BRA_PRED         4, L0072   # 0x0054
        C_SHLI           R0, 2   # 0x0058
        MOVI             R3, 2   # 0x005a
        LD_GLOBAL        R3, R3, 44   # 0x005e
        C_ADD            R0, R3   # 0x0062
        ST_GLOBAL_SLOT   R2, 1, R0, 0, 0   # 0x0064
        MOVI             R0, 1   # 0x0068
        ST_GLOBAL_SLOT   R0, 0, R1, 0, 0   # 0x006c
        C_EXIT           0   # 0x0070
L0072:  MOVI             R3, 1   # 0x0072
L0076:  ADDI             R3, R3, -1   # 0x0076
        LD_GLOBAL_SLOT   R4, 0, R1, 0, 0   # 0x007a
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x007e
        BRA_PRED         0, L0076   # 0x0082
        SETP_NE_NPI      P0, R0, R3, 0   # 0x0086
        MOVI             R1, 0   # 0x008a
        ADDI_P           R1, 0, R1, 1   # 0x008e
        MOVI             R3, 31   # 0x0092
        SETP_LT_U_NP     P0, R0, R3, R0   # 0x0096
        MOV_P            R1, 0, R2, R0, R0   # 0x009a
        C_SHLI           R0, 2   # 0x009e
        MOVI             R2, 2   # 0x00a0
        LD_GLOBAL        R2, R2, 44   # 0x00a4
        C_ADD            R0, R2   # 0x00a8
        ST_GLOBAL_SLOT   R1, 1, R0, 0, 0   # 0x00aa
        C_EXIT           0   # 0x00ae

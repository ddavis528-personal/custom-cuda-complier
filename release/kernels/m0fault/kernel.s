# m0fault: test/cuda/m0.cu -DM0_E, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R1, 1   # 0x0000
        C_SHLI           R1, 8   # 0x0002
        SRD              R0, 0   # 0x0004
        ADD              R2, R1, R0, R0   # 0x0006
        C_SHLI           R2, 2   # 0x000a
        MOVI             R3, 2   # 0x000c
        LD_GLOBAL        R4, R3, 36   # 0x0010
        C_ADD            R2, R4   # 0x0014
        ADDI             R4, R0, 1   # 0x0016
        ST_GLOBAL_SLOT   R4, 0, R2, 0, 0   # 0x001a
        LD_GLOBAL        R2, R3, 40   # 0x001e
        ANDI             R3, R0, -32   # 0x0022
        SETP_NE_NPI      P0, R0, R3, 32   # 0x0026
        BRA_PRED         0, L0032   # 0x002a
        C_ADD            R2, R0   # 0x002e
        C_BRA            L0040   # 0x0030
L0032:  MOVI             R2, 31   # 0x0032
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x0036
        C_MOV            R2, R0   # 0x003a
        BRA_PRED         0, L0046   # 0x003c
L0040:  C_SHLI           R2, 2   # 0x0040
        ST_SHARED        R0, R2, 0   # 0x0042
L0046:  C_ADD            R1, R0   # 0x0046
        C_SHLI           R1, 2   # 0x0048
        MOVI             R2, 2   # 0x004a
        LD_GLOBAL        R2, R2, 36   # 0x004e
        C_ADD            R1, R2   # 0x0052
        ADDI             R1, R1, 512   # 0x0054
        C_ADDI           R0, 2   # 0x0058
        ST_GLOBAL_SLOT   R0, 0, R1, 0, 0   # 0x005a
        C_EXIT           0   # 0x005e

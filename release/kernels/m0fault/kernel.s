# m0fault: test/cuda/m0.cu -DM0_E, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R1, 1   # 0x0000
        C_SHLI           R1, 8   # 0x0002
        SRD              R0, 0   # 0x0004
        ADD              R2, R1, R0, R1   # 0x0006
        C_SHLI           R2, 2   # 0x000a
        MOVI             R3, 2   # 0x000c
        LD_GLOBAL        R4, R3, 36   # 0x0010
        ADD              R2, R4, R2, R4   # 0x0014
        ADDI             R4, R0, 1   # 0x0018
        ST_GLOBAL_SLOT   R4, 0, R2, 0, 0   # 0x001c
        LD_GLOBAL        R2, R3, 40   # 0x0020
        ANDI             R3, R0, -32   # 0x0024
        SETP_NE_NPI      P0, R3, R3, 32   # 0x0028
        BRA_PRED         0, L0036   # 0x002c
        ADD              R2, R0, R2, R0   # 0x0030
        C_BRA            L0044   # 0x0034
L0036:  MOVI             R2, 31   # 0x0036
        SETP_LT_U_NP     P0, R2, R2, R0   # 0x003a
        C_MOV            R2, R0   # 0x003e
        BRA_PRED         0, L004a   # 0x0040
L0044:  C_SHLI           R2, 2   # 0x0044
        ST_SHARED        R0, R2, 0   # 0x0046
L004a:  ADD              R1, R0, R1, R0   # 0x004a
        C_SHLI           R1, 2   # 0x004e
        MOVI             R2, 2   # 0x0050
        LD_GLOBAL        R2, R2, 36   # 0x0054
        C_ADD            R1, R2   # 0x0058
        ADDI             R1, R1, 512   # 0x005a
        C_ADDI           R0, 2   # 0x005e
        ST_GLOBAL_SLOT   R0, 0, R1, 0, 0   # 0x0060
        C_EXIT           0   # 0x0064

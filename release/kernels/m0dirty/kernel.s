# m0dirty: test/cuda/m0.cu -DM0_F, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R2, 1   # 0x0000
        SHLI             R1, R2, 7   # 0x0002
        SRD              R0, 0   # 0x0006
        C_ADD            R1, R0   # 0x0008
        C_SHLI           R1, 2   # 0x000a
        MOVI             R3, 2   # 0x000c
        LD_GLOBAL        R3, R3, 36   # 0x0010
        C_ADD            R1, R3   # 0x0014
        SHLI             R3, R0, 7   # 0x0016
        LD_SHARED        R3, R3, 0   # 0x001a
        ST_GLOBAL_SLOT   R3, 0, R1, 0, 0   # 0x001e
        MOVI             R1, 0   # 0x0022
        C_SHLI           R0, 5   # 0x0026
        SHLI             R2, R2, 16   # 0x0028
        C_ADD            R2, R0   # 0x002c
        MOVI             R3, 4   # 0x002e
        MOVI             R4, 8   # 0x0032
        MOVI             R5, 12   # 0x0036
L003a:  ADD              R6, R2, R1, R0   # 0x003a
        ADD              R7, R0, R1, R0   # 0x003e
        SHLI             R8, R7, 2   # 0x0042
        ADDI             R9, R6, 1   # 0x0046
        ST_SHARED        R9, R8, 0   # 0x004a
        ADDI             R8, R6, 2   # 0x004e
        ST_SHARED_IDX    R8, R3, R7, 1, 0   # 0x0052
        ADDI             R8, R6, 3   # 0x0056
        ST_SHARED_IDX    R8, R4, R7, 1, 0   # 0x005a
        C_ADDI           R6, 4   # 0x005e
        ST_SHARED_IDX    R6, R5, R7, 1, 0   # 0x0060
        C_ADDI           R1, 4   # 0x0064
        SETP_EQ_NPI      P0, R0, R1, 32   # 0x0066
        BRA_PRED         4, L003a   # 0x006a
        C_EXIT           0   # 0x006e

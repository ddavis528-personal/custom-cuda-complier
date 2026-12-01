# m0dirty: test/cuda/m0.cu -DM0_F, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R2, 1   # 0x0000
        C_MOV            R1, R2   # 0x0002
        C_SHLI           R1, 7   # 0x0004
        SRD              R0, 0   # 0x0006
        C_ADD            R1, R0   # 0x0008
        C_SHLI           R1, 2   # 0x000a
        MOVI             R3, 2   # 0x000c
        LD_GLOBAL        R3, R3, 36   # 0x0010
        ADD              R1, R3, R1, R3   # 0x0014
        C_MOV            R3, R0   # 0x0018
        C_SHLI           R3, 7   # 0x001a
        LD_SHARED        R3, R3, 0   # 0x001c
        ST_GLOBAL_SLOT   R3, 0, R1, 0, 0   # 0x0020
        MOVI             R1, 0   # 0x0024
        C_SHLI           R0, 5   # 0x0028
        SHLI             R2, R2, 16   # 0x002a
        C_ADD            R2, R0   # 0x002e
        MOVI             R3, 4   # 0x0030
        MOVI             R4, 8   # 0x0034
        MOVI             R5, 12   # 0x0038
L003c:  ADD              R6, R2, R1, R2   # 0x003c
        ADD              R7, R0, R1, R0   # 0x0040
        C_MOV            R8, R7   # 0x0044
        C_SHLI           R8, 2   # 0x0046
        ADDI             R9, R6, 1   # 0x0048
        ST_SHARED        R9, R8, 0   # 0x004c
        ADDI             R8, R6, 2   # 0x0050
        ST_SHARED_IDX    R8, R3, R7, 1, 0   # 0x0054
        ADDI             R8, R6, 3   # 0x0058
        ST_SHARED_IDX    R8, R4, R7, 1, 0   # 0x005c
        C_ADDI           R6, 4   # 0x0060
        ST_SHARED_IDX    R6, R5, R7, 1, 0   # 0x0062
        C_ADDI           R1, 4   # 0x0066
        SETP_EQ_NPI      P0, R6, R1, 32   # 0x0068
        BRA_PRED         4, L003c   # 0x006c
        C_EXIT           0   # 0x0070

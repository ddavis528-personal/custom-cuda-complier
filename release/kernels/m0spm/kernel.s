# m0spm: test/cuda/m0.cu -DM0_A, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R2, 0   # 0x0000
        SRD              R0, 1   # 0x0004
        SHLI             R3, R0, 16   # 0x0006
        SRD              R1, 0   # 0x000a
        C_ADD            R3, R1   # 0x000c
        MOVI             R4, 512   # 0x000e
        MOVI             R5, 1024   # 0x0012
        MOVI             R6, 1536   # 0x0016
        MOVI             R7, 4096   # 0x001a
L001e:  ADD              R8, R1, R2, R0   # 0x001e
        ADD              R9, R3, R2, R0   # 0x0022
        ADDI             R10, R9, 128   # 0x0026
        ST_SHARED_IDX    R10, R4, R8, 1, 0   # 0x002a
        ADDI             R10, R9, 256   # 0x002e
        ST_SHARED_IDX    R10, R5, R8, 1, 0   # 0x0032
        ADDI             R10, R9, 384   # 0x0036
        ST_SHARED_IDX    R10, R6, R8, 1, 0   # 0x003a
        C_SHLI           R8, 2   # 0x003e
        ST_SHARED        R9, R8, 0   # 0x0040
        ADDI             R2, R2, 512   # 0x0044
        SETP_EQ_NP       P0, R0, R2, R7   # 0x0048
        BRA_PRED         4, L001e   # 0x004c
        MOVI             R2, 0   # 0x0050
        MOVI48           R3, 4294963200   # 0x0054
        C_NEG            R4, R1   # 0x005a
        C_BAR_ARRIVE     0   # 0x005c
        C_BAR_WAIT       0   # 0x005e
        MOVI             R5, 16892   # 0x0060
        MOVI             R6, 17404   # 0x0064
        MOVI             R7, 17916   # 0x0068
        MOVI             R8, 18428   # 0x006c
L0070:  ADD              R9, R4, R3, R0   # 0x0070
        LD_SHARED_IDX    R10, R5, R9, 1, 0   # 0x0074
        C_ADD            R2, R10   # 0x0078
        LD_SHARED_IDX    R10, R6, R9, 1, 0   # 0x007a
        C_ADD            R2, R10   # 0x007e
        LD_SHARED_IDX    R10, R7, R9, 1, 0   # 0x0080
        C_ADD            R2, R10   # 0x0084
        LD_SHARED_IDX    R9, R8, R9, 1, 0   # 0x0086
        C_ADD            R2, R9   # 0x008a
        ADDI             R3, R3, 512   # 0x008c
        SETP_EQ_NPI      P0, R0, R3, 0   # 0x0090
        BRA_PRED         4, L0070   # 0x0094
        C_SHLI           R0, 7   # 0x0098
        C_ADD            R0, R1   # 0x009a
        C_SHLI           R0, 2   # 0x009c
        MOVI             R1, 2   # 0x009e
        LD_GLOBAL        R1, R1, 36   # 0x00a2
        C_ADD            R0, R1   # 0x00a6
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x00a8
        C_EXIT           0   # 0x00ac

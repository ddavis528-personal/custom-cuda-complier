# m0spm: test/cuda/m0.cu -DM0_A, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R2, 0   # 0x0000
        SRD              R0, 1   # 0x0004
        SHLI             R3, R0, 16   # 0x0006
        SRD              R1, 0   # 0x000a
        ADD              R3, R1, R3, R1   # 0x000c
        MOVI             R4, 512   # 0x0010
        MOVI             R5, 1024   # 0x0014
        MOVI             R6, 1536   # 0x0018
        MOVI             R7, 4096   # 0x001c
L0020:  ADD              R8, R1, R2, R1   # 0x0020
        ADD              R9, R3, R2, R3   # 0x0024
        ADDI             R10, R9, 128   # 0x0028
        ST_SHARED_IDX    R10, R4, R8, 1, 0   # 0x002c
        ADDI             R10, R9, 256   # 0x0030
        ST_SHARED_IDX    R10, R5, R8, 1, 0   # 0x0034
        ADDI             R10, R9, 384   # 0x0038
        ST_SHARED_IDX    R10, R6, R8, 1, 0   # 0x003c
        C_SHLI           R8, 2   # 0x0040
        ST_SHARED        R9, R8, 0   # 0x0042
        ADDI             R2, R2, 512   # 0x0046
        SETP_EQ_NP       P0, R8, R2, R7   # 0x004a
        BRA_PRED         4, L0020   # 0x004e
        MOVI             R2, 0   # 0x0052
        MOVI48           R3, 4294963200   # 0x0056
        C_NEG            R4, R1   # 0x005c
        C_BAR_ARRIVE     0   # 0x005e
        C_BAR_WAIT       0   # 0x0060
        MOVI             R5, 16892   # 0x0062
        MOVI             R6, 17404   # 0x0066
        MOVI             R7, 17916   # 0x006a
        MOVI             R8, 18428   # 0x006e
L0072:  ADD              R9, R4, R3, R4   # 0x0072
        LD_SHARED_IDX    R10, R5, R9, 1, 0   # 0x0076
        ADD              R2, R10, R2, R10   # 0x007a
        LD_SHARED_IDX    R10, R6, R9, 1, 0   # 0x007e
        ADD              R2, R10, R2, R10   # 0x0082
        LD_SHARED_IDX    R10, R7, R9, 1, 0   # 0x0086
        ADD              R2, R10, R2, R10   # 0x008a
        LD_SHARED_IDX    R9, R8, R9, 1, 0   # 0x008e
        ADD              R2, R9, R2, R9   # 0x0092
        ADDI             R3, R3, 512   # 0x0096
        SETP_EQ_NPI      P0, R9, R3, 0   # 0x009a
        BRA_PRED         4, L0072   # 0x009e
        C_SHLI           R0, 7   # 0x00a2
        C_ADD            R0, R1   # 0x00a4
        C_SHLI           R0, 2   # 0x00a6
        MOVI             R1, 2   # 0x00a8
        LD_GLOBAL        R1, R1, 36   # 0x00ac
        ADD              R0, R1, R0, R1   # 0x00b0
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x00b4
        C_EXIT           0   # 0x00b8

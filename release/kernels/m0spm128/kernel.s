# m0spm128: test/cuda/m0.cu -DM0_B, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        MOVI             R2, 0   # 0x0000
        SRD              R0, 1   # 0x0004
        SRD              R1, 0   # 0x0006
        MULI             R3, R1, 3   # 0x0008
        MOVI             R4, 1024   # 0x000c
        MOVI             R5, 2048   # 0x0010
        MOVI             R6, 3072   # 0x0014
        MOVI             R7, 128   # 0x0018
        C_MOV            R8, R1   # 0x001c
L001e:  ADDI             R9, R2, 1   # 0x001e
        C_XOR            R9, R3   # 0x0022
        C_ADD            R9, R0   # 0x0024
        ST_SHARED_IDX    R9, R4, R8, 1, 0   # 0x0026
        ADDI             R9, R2, 2   # 0x002a
        C_XOR            R9, R3   # 0x002e
        C_ADD            R9, R0   # 0x0030
        ST_SHARED_IDX    R9, R5, R8, 1, 0   # 0x0032
        ADDI             R9, R2, 3   # 0x0036
        C_XOR            R9, R3   # 0x003a
        C_ADD            R9, R0   # 0x003c
        ST_SHARED_IDX    R9, R6, R8, 1, 0   # 0x003e
        XOR              R9, R2, R3, R2   # 0x0042
        C_ADD            R9, R0   # 0x0046
        C_MOV            R10, R8   # 0x0048
        C_SHLI           R10, 2   # 0x004a
        ST_SHARED        R9, R10, 0   # 0x004c
        C_ADDI           R2, 4   # 0x0050
        SETP_EQ_NP       P0, R9, R2, R7   # 0x0052
        ADDI             R8, R8, 1024   # 0x0056
        BRA_PRED         4, L001e   # 0x005a
        MOVI             R2, 0   # 0x005e
        MOVI48           R3, 4294934528   # 0x0062
        C_NEG            R4, R1   # 0x0068
        C_BAR_ARRIVE     0   # 0x006a
        C_BAR_WAIT       0   # 0x006c
        MOVI48           R5, 132092   # 0x006e
        MOVI48           R6, 133116   # 0x0074
        MOVI48           R7, 134140   # 0x007a
        MOVI48           R8, 135164   # 0x0080
L0086:  ADD              R9, R4, R3, R4   # 0x0086
        LD_SHARED_IDX    R10, R5, R9, 1, 0   # 0x008a
        ADD              R2, R10, R2, R10   # 0x008e
        LD_SHARED_IDX    R10, R6, R9, 1, 0   # 0x0092
        ADD              R2, R10, R2, R10   # 0x0096
        LD_SHARED_IDX    R10, R7, R9, 1, 0   # 0x009a
        ADD              R2, R10, R2, R10   # 0x009e
        LD_SHARED_IDX    R9, R8, R9, 1, 0   # 0x00a2
        ADD              R2, R9, R2, R9   # 0x00a6
        ADDI             R3, R3, 1024   # 0x00aa
        SETP_EQ_NPI      P0, R9, R3, 0   # 0x00ae
        BRA_PRED         4, L0086   # 0x00b2
        C_SHLI           R0, 8   # 0x00b6
        C_ADD            R0, R1   # 0x00b8
        C_SHLI           R0, 2   # 0x00ba
        MOVI             R1, 2   # 0x00bc
        LD_GLOBAL        R1, R1, 36   # 0x00c0
        ADD              R0, R1, R0, R1   # 0x00c4
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x00c8
        C_EXIT           0   # 0x00cc

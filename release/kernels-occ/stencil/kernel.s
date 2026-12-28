# stencil: test/bench/stencil.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 2   # 0x0002
        LD_GLOBAL        R2, R1, 48   # 0x0006
        SETP_LE_NP       P0, R0, R2, R0   # 0x000a
        C_LD_GLOBAL      R3, R1   # 0x000e
        BRA_PRED         0, L00b6   # 0x0010
        SRD              R4, 1   # 0x0014
        ADDI             R5, R4, -1   # 0x0016
        C_MUL_LO         R5, R2   # 0x001a
        MUL_LO           R6, R4, R2, R0   # 0x001c
        ADDI             R7, R4, 1   # 0x0020
        C_MUL_LO         R7, R2   # 0x0024
        ADDI             R8, R2, -1   # 0x0026
        LD_GLOBAL        R9, R1, 52   # 0x002a
        ADDI             R9, R9, -1   # 0x002e
        MOVI48           R11, 1056964608   # 0x0032
L0038:  ADD              R12, R6, R0, R0   # 0x0038
        LD_GLOBAL        R13, R1, 44   # 0x003c
        C_SHLI           R12, 2   # 0x0040
        C_ADD            R13, R12   # 0x0042
        LD_GLOBAL_SLOT   R13, 1, R13, 0, 0   # 0x0044
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0048
        BRA_PRED         0, L00a2   # 0x004c
        SETP_EQ_NPI      P0, R0, R0, 0   # 0x0050
        BRA_PRED         0, L00a2   # 0x0054
        SETP_EQ_NP       P0, R0, R8, R0   # 0x0058
        BRA_PRED         0, L00a2   # 0x005c
        SETP_EQ_NP       P0, R0, R4, R9   # 0x0060
        BRA_PRED         0, L00a2   # 0x0064
        LD_GLOBAL        R14, R1, 44   # 0x0068
        ADD              R15, R14, R12, R0   # 0x006c
        LD_GLOBAL_SLOT   R10, 1, R15, 0, 4   # 0x0070
        LD_GLOBAL_SLOT   R15, 1, R15, 0, -4   # 0x0074
        C_FADD           R15, R10   # 0x0078
        ADD              R10, R5, R0, R0   # 0x007a
        C_SHLI           R10, 2   # 0x007e
        C_ADD            R10, R14   # 0x0080
        LD_GLOBAL_SLOT   R10, 1, R10, 0, 0   # 0x0082
        C_FADD           R10, R15   # 0x0086
        ADD              R15, R7, R0, R0   # 0x0088
        C_SHLI           R15, 2   # 0x008c
        C_ADD            R14, R15   # 0x008e
        LD_GLOBAL_SLOT   R14, 1, R14, 0, 0   # 0x0090
        C_FADD           R14, R10   # 0x0094
        MOVI48           R10, 1040187392   # 0x0096
        C_FMUL           R14, R10   # 0x009c
        FFMA_F0          R13, R13, R11, R14   # 0x009e
L00a2:  LD_GLOBAL        R10, R1, 36   # 0x00a2
        C_ADD            R10, R12   # 0x00a6
        ST_GLOBAL_SLOT   R13, 0, R10, 0, 0   # 0x00a8
        C_ADD            R0, R3   # 0x00ac
        SETP_LT_NP       P0, R0, R0, R2   # 0x00ae
        BRA_PRED         0, L0038   # 0x00b2
L00b6:  C_EXIT           0   # 0x00b6

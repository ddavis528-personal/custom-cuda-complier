# layernorm-128: test/cuda/fusion/layernorm.cu -Itest/cuda/fusion -DNWARP_THREADS=128, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        PMOV_IMM         P3, 1   # 0x0000
        MOVI             R6, 0   # 0x0006
        SRD              R4, 1   # 0x000a
        MOVI             R7, 2   # 0x000c
        LD_GLOBAL_P      R0, 3, R7, 84   # 0x0010
        SHFL_IDX         R0, 7, R0, 0   # 0x0014
        MUL_LO           R1, R4, R0, R0   # 0x0018
        SRD              R2, 0   # 0x001c
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x001e
        LD_GLOBAL_P      R5, 3, R7, 80   # 0x0022
        SHFL_IDX         R5, 7, R5, 0   # 0x0026
        LD_GLOBAL_P      R3, 3, R7, 0   # 0x002a
        SHFL_IDX         R3, 7, R3, 0   # 0x002e
        MOVI             R8, 0   # 0x0032
        BRA_PRED         0, L005a   # 0x0036
        C_MOV            R9, R2   # 0x003a
L003c:  ADD              R10, R1, R9, R0   # 0x003c
        C_SHLI           R10, 2   # 0x0040
        LD_GLOBAL        R11, R7, 60   # 0x0042
        C_ADD            R10, R11   # 0x0046
        LD_GLOBAL_SLOT   R10, 3, R10, 0, 0   # 0x0048
        FFMA_ACC_F0      R6, R10, R10   # 0x004c
        C_FADD           R8, R10   # 0x004e
        C_ADD            R9, R3   # 0x0050
        SETP_LT_U_NP     P0, R0, R9, R0   # 0x0052
        BRA_PRED         0, L003c   # 0x0056
L005a:  MOVI             R7, 512   # 0x005a
        ST_SHARED_IDX    R6, R7, R2, 1, 0   # 0x005e
        SHLI             R6, R2, 2   # 0x0062
        ST_SHARED        R8, R6, 0   # 0x0066
        C_BAR_ARRIVE     0   # 0x006a
        C_BAR_WAIT       0   # 0x006c
        SETP_LT_U_NPI    P0, R0, R3, 2   # 0x006e
        BRA_PRED         0, L00ba   # 0x0072
        ADDI             R8, R6, 512   # 0x0076
        C_MOV            R9, R3   # 0x007a
L007c:  SHRI             R10, R9, 1   # 0x007c
        SETP_LE_U_NP     P0, R0, R10, R2   # 0x0080
        BRA_PRED         0, L00ac   # 0x0084
        ADD              R11, R10, R2, R0   # 0x0088
        SHLI             R12, R11, 2   # 0x008c
        LD_SHARED        R12, R12, 0   # 0x0090
        LD_SHARED        R13, R6, 0   # 0x0094
        C_FADD           R13, R12   # 0x0098
        ST_SHARED        R13, R6, 0   # 0x009a
        LD_SHARED_IDX    R11, R7, R11, 1, 0   # 0x009e
        LD_SHARED        R12, R8, 0   # 0x00a2
        C_FADD           R12, R11   # 0x00a6
        ST_SHARED        R12, R8, 0   # 0x00a8
L00ac:  C_BAR_ARRIVE     0   # 0x00ac
        C_BAR_WAIT       0   # 0x00ae
        SETP_LT_U_NPI    P0, R0, R9, 4   # 0x00b0
        C_MOV            R9, R10   # 0x00b4
        BRA_PRED         4, L007c   # 0x00b6
L00ba:  CVT_F32_S32_P    R6, 3, R0, R0, R0   # 0x00ba
        RCP_F32_P        R7, 3, R6, R0, R0   # 0x00be
        SHFL_IDX         R7, 7, R7, 0   # 0x00c4
        MOVI             R8, 0   # 0x00c8
        LD_SHARED        R6, R8, 0   # 0x00cc
        C_FMUL           R6, R7   # 0x00d0
        FMUL             R9, R6, R6, R0   # 0x00d2
        FNEG_F0          R9, R9, R0, R0   # 0x00d6
        LD_SHARED        R8, R8, 512   # 0x00da
        FFMA_F0          R7, R7, R8, R9   # 0x00de
        C_FADD           R7, R5   # 0x00e2
        RSQRT_F32        R5, R7, R0, R0   # 0x00e4
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x00e8
        BRA_PRED         0, L00fa   # 0x00ec
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x00f0
        BRA_PRED         4, L011c   # 0x00f4
        C_BRA            L0166   # 0x00f8
L00fa:  C_SHLI           R4, 2   # 0x00fa
        MOVI             R7, 2   # 0x00fc
        LD_GLOBAL        R8, R7, 44   # 0x0100
        C_ADD            R8, R4   # 0x0104
        ST_GLOBAL_SLOT   R6, 1, R8, 0, 0   # 0x0106
        LD_GLOBAL        R7, R7, 52   # 0x010a
        C_ADD            R4, R7   # 0x010e
        ST_GLOBAL_SLOT   R5, 2, R4, 0, 0   # 0x0110
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x0114
        BRA_PRED         0, L0166   # 0x0118
L011c:  MOVI             R4, 2   # 0x011c
L0120:  ADD              R7, R1, R2, R0   # 0x0120
        C_SHLI           R7, 2   # 0x0124
        LD_GLOBAL        R8, R4, 60   # 0x0126
        C_ADD            R8, R7   # 0x012a
        LD_GLOBAL_SLOT   R8, 3, R8, 0, 0   # 0x012c
        FSUB             R8, R8, R6, R0   # 0x0130
        C_FMUL           R8, R5   # 0x0134
        SHLI             R9, R2, 2   # 0x0136
        LD_GLOBAL        R10, R4, 68   # 0x013a
        C_ADD            R10, R9   # 0x013e
        LD_GLOBAL        R11, R4, 76   # 0x0140
        C_ADD            R9, R11   # 0x0144
        LD_GLOBAL_SLOT   R9, 5, R9, 0, 0   # 0x0146
        LD_GLOBAL_SLOT   R10, 4, R10, 0, 0   # 0x014a
        FFMA_F0          R8, R10, R8, R9   # 0x014e
        LD_GLOBAL        R9, R4, 36   # 0x0152
        C_ADD            R7, R9   # 0x0156
        ST_GLOBAL_SLOT   R8, 0, R7, 0, 0   # 0x0158
        C_ADD            R2, R3   # 0x015c
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x015e
        BRA_PRED         0, L0120   # 0x0162
L0166:  C_EXIT           0   # 0x0166

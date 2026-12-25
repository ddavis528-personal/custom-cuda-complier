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
        BRA_PRED         4, L00b6   # 0x0072
L0076:  MOVI             R6, 0   # 0x0076
        LD_SHARED        R6, R6, 0   # 0x007a
        CVT_F32_S32_P    R8, 3, R0, R0, R0   # 0x007e
        RCP_F32_P        R8, 3, R8, R0, R0   # 0x0082
        SHFL_IDX         R8, 7, R8, 0   # 0x0088
        C_FMUL           R6, R8   # 0x008c
        FMUL             R9, R6, R6, R0   # 0x008e
        FNEG_F0          R9, R9, R0, R0   # 0x0092
        LD_SHARED        R7, R7, 0   # 0x0096
        FFMA_F0          R7, R8, R7, R9   # 0x009a
        C_FADD           R7, R5   # 0x009e
        RSQRT_F32        R5, R7, R0, R0   # 0x00a0
        SETP_EQ_NPI      P0, R0, R2, 0   # 0x00a4
        BRA_PRED         0, L00fe   # 0x00a8
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x00ac
        BRA_PRED         4, L0120   # 0x00b0
        C_BRA            L016a   # 0x00b4
L00b6:  ADDI             R8, R6, 512   # 0x00b6
        C_MOV            R9, R3   # 0x00ba
        C_BRA            L00cc   # 0x00bc
L00be:  C_BAR_ARRIVE     0   # 0x00be
        C_BAR_WAIT       0   # 0x00c0
        SETP_LT_U_NPI    P0, R0, R9, 4   # 0x00c2
        C_MOV            R9, R10   # 0x00c6
        BRA_PRED         0, L0076   # 0x00c8
L00cc:  SHRI             R10, R9, 1   # 0x00cc
        SETP_LE_U_NP     P0, R0, R10, R2   # 0x00d0
        BRA_PRED         0, L00be   # 0x00d4
        ADD              R11, R10, R2, R0   # 0x00d8
        SHLI             R12, R11, 2   # 0x00dc
        LD_SHARED        R12, R12, 0   # 0x00e0
        LD_SHARED        R13, R6, 0   # 0x00e4
        C_FADD           R13, R12   # 0x00e8
        ST_SHARED        R13, R6, 0   # 0x00ea
        LD_SHARED_IDX    R11, R7, R11, 1, 0   # 0x00ee
        LD_SHARED        R12, R8, 0   # 0x00f2
        C_FADD           R12, R11   # 0x00f6
        ST_SHARED        R12, R8, 0   # 0x00f8
        C_BRA            L00be   # 0x00fc
L00fe:  C_SHLI           R4, 2   # 0x00fe
        MOVI             R7, 2   # 0x0100
        LD_GLOBAL        R8, R7, 44   # 0x0104
        C_ADD            R8, R4   # 0x0108
        ST_GLOBAL_SLOT   R6, 1, R8, 0, 0   # 0x010a
        LD_GLOBAL        R7, R7, 52   # 0x010e
        C_ADD            R4, R7   # 0x0112
        ST_GLOBAL_SLOT   R5, 2, R4, 0, 0   # 0x0114
        SETP_LE_U_NP     P0, R0, R0, R2   # 0x0118
        BRA_PRED         0, L016a   # 0x011c
L0120:  MOVI             R4, 2   # 0x0120
L0124:  ADD              R7, R1, R2, R0   # 0x0124
        C_SHLI           R7, 2   # 0x0128
        LD_GLOBAL        R8, R4, 60   # 0x012a
        C_ADD            R8, R7   # 0x012e
        LD_GLOBAL_SLOT   R8, 3, R8, 0, 0   # 0x0130
        FSUB             R8, R8, R6, R0   # 0x0134
        C_FMUL           R8, R5   # 0x0138
        SHLI             R9, R2, 2   # 0x013a
        LD_GLOBAL        R10, R4, 68   # 0x013e
        C_ADD            R10, R9   # 0x0142
        LD_GLOBAL        R11, R4, 76   # 0x0144
        C_ADD            R9, R11   # 0x0148
        LD_GLOBAL_SLOT   R9, 5, R9, 0, 0   # 0x014a
        LD_GLOBAL_SLOT   R10, 4, R10, 0, 0   # 0x014e
        FFMA_F0          R8, R10, R8, R9   # 0x0152
        LD_GLOBAL        R9, R4, 36   # 0x0156
        C_ADD            R7, R9   # 0x015a
        ST_GLOBAL_SLOT   R8, 0, R7, 0, 0   # 0x015c
        C_ADD            R2, R3   # 0x0160
        SETP_LT_U_NP     P0, R0, R2, R0   # 0x0162
        BRA_PRED         0, L0124   # 0x0166
L016a:  C_EXIT           0   # 0x016a

# histogram: test/bench/histogram.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 255   # 0x0002
        SETP_LT_NP       P0, R0, R1, R0   # 0x0006
        MOVI             R1, 2   # 0x000a
        LD_GLOBAL        R3, R1, 48   # 0x000e
        C_LD_GLOBAL      R1, R1   # 0x0012
        BRA_PRED         0, L0034   # 0x0014
        MOVI             R2, 0   # 0x0018
        MOVI             R4, 256   # 0x001c
        C_MOV            R5, R0   # 0x0020
L0022:  SHLI             R6, R5, 2   # 0x0022
        ST_SHARED        R2, R6, 0   # 0x0026
        C_ADD            R5, R1   # 0x002a
        SETP_LT_NP       P0, R0, R5, R4   # 0x002c
        BRA_PRED         0, L0022   # 0x0030
L0034:  SRD              R4, 1   # 0x0034
        MADLO            R2, R4, R3, R0   # 0x0036
        C_ADDI           R4, 1   # 0x003a
        C_MUL_LO         R3, R4   # 0x003c
        SETP_LE_NP       P0, R0, R3, R2   # 0x003e
        C_BAR_ARRIVE     0   # 0x0042
        C_BAR_WAIT       0   # 0x0044
        BRA_PRED         0, L0078   # 0x0046
        MOVI             R4, 2   # 0x004a
        MOVI             R5, 1   # 0x004e
        MOVI             R6, 0   # 0x0052
L0056:  SHLI             R7, R2, 2   # 0x0056
        LD_GLOBAL        R8, R4, 44   # 0x005a
        C_ADD            R7, R8   # 0x005e
        LD_GLOBAL        R8, R4, 40   # 0x0060
        SZ_GLOBAL_LD_U8  R7, R8, R7, 0, 0   # 0x0064
        C_SHLI           R7, 2   # 0x0068
        ATOM_ADD_S       R7, R7, R6, 0, 0, R5   # 0x006a
        C_ADD            R2, R1   # 0x006e
        SETP_LT_NP       P0, R0, R2, R3   # 0x0070
        BRA_PRED         0, L0056   # 0x0074
L0078:  MOVI             R2, 255   # 0x0078
        SETP_LT_NP       P0, R0, R2, R0   # 0x007c
        C_BAR_ARRIVE     0   # 0x0080
        C_BAR_WAIT       0   # 0x0082
        BRA_PRED         0, L00b8   # 0x0084
        MOVI             R2, 256   # 0x0088
        MOVI             R3, 2   # 0x008c
L0090:  SHLI             R5, R0, 2   # 0x0090
        LD_SHARED        R4, R5, 0   # 0x0094
        SETP_EQ_NPI      P0, R0, R4, 0   # 0x0098
        BRA_PRED         0, L00ae   # 0x009c
        LD_GLOBAL        R6, R3, 36   # 0x00a0
        C_ADD            R5, R6   # 0x00a4
        LD_GLOBAL        R6, R3, 32   # 0x00a6
        ATOM_ADD_G       R4, R6, R5, 0, 0, R4   # 0x00aa
L00ae:  C_ADD            R0, R1   # 0x00ae
        SETP_LT_NP       P0, R0, R0, R2   # 0x00b0
        BRA_PRED         0, L0090   # 0x00b4
L00b8:  C_EXIT           0   # 0x00b8

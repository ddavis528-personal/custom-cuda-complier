# cta-reduce: test/bench/cta-reduce-grid.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R1, 1   # 0x0000
        C_SHLI           R1, 7   # 0x0002
        SRD              R0, 0   # 0x0004
        C_ADD            R1, R0   # 0x0006
        MOVI             R2, 2   # 0x0008
        LD_GLOBAL        R2, R2, 36   # 0x000c
        C_SHLI           R1, 2   # 0x0010
        C_ADD            R2, R1   # 0x0012
        MOVI             R3, 0   # 0x0014
        LD_GLOBAL_SLOT   R2, 0, R2, 0, 0   # 0x0018
        SETP_LT_U_NPI    P0, R0, R2, 2   # 0x001c
        BRA_PRED         0, L0046   # 0x0020
        MOVI             R4, 1   # 0x0024
L0028:  MULI             R5, R2, 3   # 0x0028
        C_ADDI           R5, 1   # 0x002c
        ANDI             R6, R2, 1   # 0x002e
        C_SHRI           R2, 1   # 0x0032
        SETP_NE_NPI      P0, R0, R6, 0   # 0x0034
        MOV_P            R2, 0, R5, R0, R0   # 0x0038
        C_ADDI           R3, 1   # 0x003c
        SETP_LT_U_NP     P0, R0, R4, R2   # 0x003e
        BRA_PRED         0, L0028   # 0x0042
L0046:  SHLI             R2, R0, 2   # 0x0046
        ST_SHARED        R3, R2, 0   # 0x004a
        MOVI             R3, 63   # 0x004e
        SETP_LT_NP       P0, R0, R3, R0   # 0x0052
        C_BAR_ARRIVE     0   # 0x0056
        C_BAR_WAIT       0   # 0x0058
        BRA_PRED         0, L0070   # 0x005a
        MOVI             R3, 256   # 0x005e
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x0062
        LD_SHARED        R4, R2, 0   # 0x0066
        C_ADD            R3, R4   # 0x006a
        ST_SHARED        R3, R2, 0   # 0x006c
L0070:  MOVI             R3, 31   # 0x0070
        SETP_LT_NP       P0, R0, R3, R0   # 0x0074
        C_BAR_ARRIVE     0   # 0x0078
        C_BAR_WAIT       0   # 0x007a
        BRA_PRED         0, L0092   # 0x007c
        MOVI             R3, 128   # 0x0080
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x0084
        LD_SHARED        R4, R2, 0   # 0x0088
        C_ADD            R3, R4   # 0x008c
        ST_SHARED        R3, R2, 0   # 0x008e
L0092:  MOVI             R3, 15   # 0x0092
        SETP_LT_NP       P0, R0, R3, R0   # 0x0096
        C_BAR_ARRIVE     0   # 0x009a
        C_BAR_WAIT       0   # 0x009c
        BRA_PRED         0, L00b4   # 0x009e
        MOVI             R3, 64   # 0x00a2
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x00a6
        LD_SHARED        R4, R2, 0   # 0x00aa
        C_ADD            R3, R4   # 0x00ae
        ST_SHARED        R3, R2, 0   # 0x00b0
L00b4:  MOVI             R3, 7   # 0x00b4
        SETP_LT_NP       P0, R0, R3, R0   # 0x00b8
        C_BAR_ARRIVE     0   # 0x00bc
        C_BAR_WAIT       0   # 0x00be
        BRA_PRED         0, L00d6   # 0x00c0
        MOVI             R3, 32   # 0x00c4
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x00c8
        LD_SHARED        R4, R2, 0   # 0x00cc
        C_ADD            R3, R4   # 0x00d0
        ST_SHARED        R3, R2, 0   # 0x00d2
L00d6:  MOVI             R3, 3   # 0x00d6
        SETP_LT_NP       P0, R0, R3, R0   # 0x00da
        C_BAR_ARRIVE     0   # 0x00de
        C_BAR_WAIT       0   # 0x00e0
        BRA_PRED         0, L00f8   # 0x00e2
        MOVI             R3, 16   # 0x00e6
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x00ea
        LD_SHARED        R4, R2, 0   # 0x00ee
        C_ADD            R3, R4   # 0x00f2
        ST_SHARED        R3, R2, 0   # 0x00f4
L00f8:  MOVI             R3, 1   # 0x00f8
        SETP_LT_NP       P0, R0, R3, R0   # 0x00fc
        C_BAR_ARRIVE     0   # 0x0100
        C_BAR_WAIT       0   # 0x0102
        BRA_PRED         0, L011a   # 0x0104
        MOVI             R3, 8   # 0x0108
        LD_SHARED_IDX    R3, R3, R0, 1, 0   # 0x010c
        LD_SHARED        R4, R2, 0   # 0x0110
        C_ADD            R3, R4   # 0x0114
        ST_SHARED        R3, R2, 0   # 0x0116
L011a:  MOVI             R3, 0   # 0x011a
        SETP_LT_NP       P0, R0, R3, R0   # 0x011e
        C_BAR_ARRIVE     0   # 0x0122
        C_BAR_WAIT       0   # 0x0124
        BRA_PRED         0, L013c   # 0x0126
        MOVI             R4, 4   # 0x012a
        LD_SHARED_IDX    R4, R4, R0, 1, 0   # 0x012e
        LD_SHARED        R5, R2, 0   # 0x0132
        C_ADD            R4, R5   # 0x0136
        ST_SHARED        R4, R2, 0   # 0x0138
L013c:  C_BAR_ARRIVE     0   # 0x013c
        C_BAR_WAIT       0   # 0x013e
        MOVI             R2, 2   # 0x0140
        LD_GLOBAL        R2, R2, 44   # 0x0144
        C_ADD            R1, R2   # 0x0148
        LD_SHARED        R2, R3, 0   # 0x014a
        C_ADD            R0, R2   # 0x014e
        ST_GLOBAL_SLOT   R0, 1, R1, 0, 0   # 0x0150
        C_EXIT           0   # 0x0154

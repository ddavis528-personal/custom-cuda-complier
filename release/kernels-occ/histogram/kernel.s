# histogram: test/bench/histogram.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 1023   # 0x0002
        SETP_LT_NP       P0, R0, R1, R0   # 0x0006
        MOVI             R1, 2   # 0x000a
        LD_GLOBAL        R4, R1, 48   # 0x000e
        C_LD_GLOBAL      R1, R1   # 0x0012
        BRA_PRED         0, L0034   # 0x0014
        MOVI             R2, 0   # 0x0018
        MOVI             R3, 1024   # 0x001c
        C_MOV            R5, R0   # 0x0020
L0022:  SHLI             R6, R5, 2   # 0x0022
        ST_SHARED        R2, R6, 0   # 0x0026
        C_ADD            R5, R1   # 0x002a
        SETP_LT_NP       P0, R0, R5, R3   # 0x002c
        BRA_PRED         0, L0022   # 0x0030
L0034:  SRD              R2, 1   # 0x0034
        ADDI             R3, R2, 1   # 0x0036
        C_MUL_LO         R3, R4   # 0x003a
        MADLO            R4, R2, R4, R0   # 0x003c
        SETP_LE_NP       P0, R0, R3, R4   # 0x0040
        C_BAR_ARRIVE     0   # 0x0044
        C_BAR_WAIT       0   # 0x0046
        BRA_PRED         0, L007c   # 0x0048
        SHLI             R5, R0, 5   # 0x004c
        ANDI             R5, R5, -1024   # 0x0050
        MOVI             R6, 2   # 0x0054
        MOVI             R7, 1   # 0x0058
L005c:  SHLI             R8, R4, 2   # 0x005c
        LD_GLOBAL        R9, R6, 44   # 0x0060
        C_ADD            R8, R9   # 0x0064
        LD_GLOBAL        R9, R6, 40   # 0x0066
        SZ_GLOBAL_LD_U8  R8, R9, R8, 0, 0   # 0x006a
        ATOM_ADD_S       R8, R5, R8, 1, 0, R7   # 0x006e
        C_ADD            R4, R1   # 0x0072
        SETP_LT_NP       P0, R0, R4, R3   # 0x0074
        BRA_PRED         0, L005c   # 0x0078
L007c:  MOVI             R3, 255   # 0x007c
        SETP_LT_NP       P0, R0, R3, R0   # 0x0080
        C_BAR_ARRIVE     0   # 0x0084
        C_BAR_WAIT       0   # 0x0086
        BRA_PRED         0, L012e   # 0x0088
        SHRI             R5, R1, 5   # 0x008c
        MOVI48           R3, 134217724   # 0x0090
        C_AND            R3, R5   # 0x0096
        ANDI             R4, R5, 3   # 0x0098
        ADDI             R5, R5, -1   # 0x009c
        C_SHLI           R2, 8   # 0x00a0
        MOVI             R6, 2   # 0x00a2
        MOVI             R7, 256   # 0x00a6
L00aa:  MOVI             R9, 0   # 0x00aa
        SETP_LT_U_NPI    P0, R0, R1, 32   # 0x00ae
        BRA_PRED         0, L0114   # 0x00b2
        MOVI             R8, 0   # 0x00b6
        SETP_LT_U_NPI    P0, R0, R5, 3   # 0x00ba
        MOVI             R9, 0   # 0x00be
        BRA_PRED         0, L00f2   # 0x00c2
L00c6:  SHLI             R10, R8, 10   # 0x00c6
        LD_SHARED_IDX    R11, R10, R0, 1, 0   # 0x00ca
        C_ADD            R9, R11   # 0x00ce
        SHLI             R11, R0, 2   # 0x00d0
        C_ADD            R10, R11   # 0x00d4
        LD_SHARED        R11, R10, 1024   # 0x00d6
        C_ADD            R9, R11   # 0x00da
        LD_SHARED        R11, R10, 2048   # 0x00dc
        C_ADD            R9, R11   # 0x00e0
        LD_SHARED        R10, R10, 3072   # 0x00e2
        C_ADD            R9, R10   # 0x00e6
        C_ADDI           R8, 4   # 0x00e8
        SETP_EQ_NP       P0, R0, R3, R8   # 0x00ea
        BRA_PRED         4, L00c6   # 0x00ee
L00f2:  SETP_EQ_NPI      P0, R0, R4, 0   # 0x00f2
        BRA_PRED         0, L0114   # 0x00f6
        C_MOV            R10, R4   # 0x00fa
L00fc:  SHLI             R11, R8, 10   # 0x00fc
        LD_SHARED_IDX    R11, R11, R0, 1, 0   # 0x0100
        C_ADD            R9, R11   # 0x0104
        C_ADDI           R8, 1   # 0x0106
        ADDI             R10, R10, -1   # 0x0108
        SETP_NE_NPI      P0, R0, R10, 0   # 0x010c
        BRA_PRED         0, L00fc   # 0x0110
L0114:  ADD              R8, R0, R2, R0   # 0x0114
        C_SHLI           R8, 2   # 0x0118
        LD_GLOBAL        R10, R6, 36   # 0x011a
        C_ADD            R8, R10   # 0x011e
        ST_GLOBAL_SLOT   R9, 0, R8, 0, 0   # 0x0120
        C_ADD            R0, R1   # 0x0124
        SETP_LT_NP       P0, R0, R0, R7   # 0x0126
        BRA_PRED         0, L00aa   # 0x012a
L012e:  C_EXIT           0   # 0x012e

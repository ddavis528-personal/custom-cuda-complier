# histogram: test/bench/histogram.cu, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 255   # 0x0002
        SETP_LT_NP       P0, R0, R1, R0   # 0x0006
        MOVI             R1, 2   # 0x000a
        LD_GLOBAL        R4, R1, 48   # 0x000e
        C_LD_GLOBAL      R1, R1   # 0x0012
        BRA_PRED         0, L0034   # 0x0014
        MOVI             R2, 0   # 0x0018
        MOVI             R3, 256   # 0x001c
        C_MOV            R5, R0   # 0x0020
L0022:  SHLI             R6, R5, 2   # 0x0022
        ST_SHARED        R2, R6, 0   # 0x0026
        C_ADD            R5, R1   # 0x002a
        SETP_LT_NP       P0, R0, R5, R3   # 0x002c
        BRA_PRED         0, L0022   # 0x0030
L0034:  SRD              R2, 1   # 0x0034
        MADLO            R3, R2, R4, R0   # 0x0036
        ADDI             R5, R2, 1   # 0x003a
        C_MUL_LO         R4, R5   # 0x003e
        SETP_LE_NP       P0, R0, R4, R3   # 0x0040
        C_BAR_ARRIVE     0   # 0x0044
        C_BAR_WAIT       0   # 0x0046
        BRA_PRED         0, L007a   # 0x0048
        MOVI             R5, 2   # 0x004c
        MOVI             R6, 1   # 0x0050
        MOVI             R7, 0   # 0x0054
L0058:  SHLI             R8, R3, 2   # 0x0058
        LD_GLOBAL        R9, R5, 44   # 0x005c
        C_ADD            R8, R9   # 0x0060
        LD_GLOBAL        R9, R5, 40   # 0x0062
        SZ_GLOBAL_LD_U8  R8, R9, R8, 0, 0   # 0x0066
        C_SHLI           R8, 2   # 0x006a
        ATOM_ADD_S       R8, R8, R7, 0, 0, R6   # 0x006c
        C_ADD            R3, R1   # 0x0070
        SETP_LT_NP       P0, R0, R3, R4   # 0x0072
        BRA_PRED         0, L0058   # 0x0076
L007a:  MOVI             R3, 255   # 0x007a
        SETP_LT_NP       P0, R0, R3, R0   # 0x007e
        C_BAR_ARRIVE     0   # 0x0082
        C_BAR_WAIT       0   # 0x0084
        BRA_PRED         0, L00b6   # 0x0086
        C_SHLI           R2, 8   # 0x008a
        MOVI             R3, 2   # 0x008c
        MOVI             R4, 256   # 0x0090
L0094:  ADD              R5, R2, R0, R0   # 0x0094
        C_SHLI           R5, 2   # 0x0098
        LD_GLOBAL        R6, R3, 36   # 0x009a
        C_ADD            R5, R6   # 0x009e
        SHLI             R6, R0, 2   # 0x00a0
        LD_SHARED        R6, R6, 0   # 0x00a4
        ST_GLOBAL_SLOT   R6, 0, R5, 0, 0   # 0x00a8
        C_ADD            R0, R1   # 0x00ac
        SETP_LT_NP       P0, R0, R0, R4   # 0x00ae
        BRA_PRED         0, L0094   # 0x00b2
L00b6:  C_EXIT           0   # 0x00b6

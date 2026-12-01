# m0bar16: test/cuda/m0.cu -DM0_C, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        BAR_INIT         12, 64   # 0x0000
        BAR_INIT         5, 64   # 0x0004
        BAR_INIT         10, 64   # 0x0008
        BAR_INIT         3, 64   # 0x000c
        BAR_INIT         15, 64   # 0x0010
        BAR_INIT         8, 64   # 0x0014
        BAR_INIT         1, 64   # 0x0018
        BAR_INIT         13, 64   # 0x001c
        BAR_INIT         6, 64   # 0x0020
        BAR_INIT         11, 64   # 0x0024
        BAR_INIT         4, 64   # 0x0028
        BAR_INIT         9, 64   # 0x002c
        BAR_INIT         2, 64   # 0x0030
        BAR_INIT         14, 64   # 0x0034
        BAR_INIT         7, 64   # 0x0038
        BAR_INIT         0, 64   # 0x003c
        SRD              R0, 0   # 0x0040
        MOVI             R2, 100   # 0x0042
        SRD              R1, 1   # 0x0046
        MADLO            R7, R1, R2, R0   # 0x0048
        C_MOV            R4, R0   # 0x004c
        C_SHLI           R4, 2   # 0x004e
        ST_SHARED        R7, R4, 0   # 0x0050
        MOVI             R2, 63   # 0x0054
        SUB              R3, R2, R0, R2   # 0x0058
        MOVI             R2, 2   # 0x005c
        LD_GLOBAL        R2, R2, 36   # 0x0060
        C_BAR_ARRIVE     0   # 0x0064
        C_BAR_WAIT       0   # 0x0066
        C_MOV            R6, R3   # 0x0068
        C_SHLI           R6, 2   # 0x006a
        LD_SHARED        R8, R6, 0   # 0x006c
        MOVI             R5, 3   # 0x0070
        MAD_ACC          R8, R7, R5   # 0x0074
        MOVI             R7, 256   # 0x0076
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x007a
        C_BAR_ARRIVE     1   # 0x007e
        C_BAR_WAIT       1   # 0x0080
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x0082
        MADLO            R8, R8, R5, R9   # 0x0086
        ST_SHARED        R8, R4, 0   # 0x008a
        C_BAR_ARRIVE     2   # 0x008e
        C_BAR_WAIT       2   # 0x0090
        LD_SHARED        R9, R6, 0   # 0x0092
        MADLO            R8, R8, R5, R9   # 0x0096
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x009a
        C_BAR_ARRIVE     3   # 0x009e
        C_BAR_WAIT       3   # 0x00a0
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x00a2
        MADLO            R8, R8, R5, R9   # 0x00a6
        ST_SHARED        R8, R4, 0   # 0x00aa
        C_BAR_ARRIVE     4   # 0x00ae
        C_BAR_WAIT       4   # 0x00b0
        LD_SHARED        R9, R6, 0   # 0x00b2
        MADLO            R8, R8, R5, R9   # 0x00b6
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x00ba
        C_BAR_ARRIVE     5   # 0x00be
        C_BAR_WAIT       5   # 0x00c0
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x00c2
        MADLO            R8, R8, R5, R9   # 0x00c6
        ST_SHARED        R8, R4, 0   # 0x00ca
        C_BAR_ARRIVE     6   # 0x00ce
        C_BAR_WAIT       6   # 0x00d0
        LD_SHARED        R9, R6, 0   # 0x00d2
        MADLO            R8, R8, R5, R9   # 0x00d6
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x00da
        C_BAR_ARRIVE     7   # 0x00de
        C_BAR_WAIT       7   # 0x00e0
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x00e2
        MADLO            R8, R8, R5, R9   # 0x00e6
        ST_SHARED        R8, R4, 0   # 0x00ea
        C_BAR_ARRIVE     8   # 0x00ee
        C_BAR_WAIT       8   # 0x00f0
        LD_SHARED        R9, R6, 0   # 0x00f2
        MADLO            R8, R8, R5, R9   # 0x00f6
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x00fa
        C_BAR_ARRIVE     9   # 0x00fe
        C_BAR_WAIT       9   # 0x0100
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x0102
        MADLO            R8, R8, R5, R9   # 0x0106
        ST_SHARED        R8, R4, 0   # 0x010a
        C_BAR_ARRIVE     10   # 0x010e
        C_BAR_WAIT       10   # 0x0110
        LD_SHARED        R9, R6, 0   # 0x0112
        MADLO            R8, R8, R5, R9   # 0x0116
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x011a
        C_BAR_ARRIVE     11   # 0x011e
        C_BAR_WAIT       11   # 0x0120
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x0122
        MADLO            R8, R8, R5, R9   # 0x0126
        ST_SHARED        R8, R4, 0   # 0x012a
        C_BAR_ARRIVE     12   # 0x012e
        C_BAR_WAIT       12   # 0x0130
        LD_SHARED        R9, R6, 0   # 0x0132
        MADLO            R8, R8, R5, R9   # 0x0136
        ST_SHARED_IDX    R8, R7, R0, 1, 0   # 0x013a
        C_BAR_ARRIVE     13   # 0x013e
        C_BAR_WAIT       13   # 0x0140
        LD_SHARED_IDX    R9, R7, R3, 1, 0   # 0x0142
        MADLO            R8, R8, R5, R9   # 0x0146
        ST_SHARED        R8, R4, 0   # 0x014a
        C_BAR_ARRIVE     14   # 0x014e
        C_BAR_WAIT       14   # 0x0150
        LD_SHARED        R4, R6, 0   # 0x0152
        MAD_ACC          R4, R8, R5   # 0x0156
        ST_SHARED_IDX    R4, R7, R0, 1, 0   # 0x0158
        C_BAR_ARRIVE     15   # 0x015c
        C_BAR_WAIT       15   # 0x015e
        LD_SHARED_IDX    R3, R7, R3, 1, 0   # 0x0160
        MAD_ACC          R3, R4, R5   # 0x0164
        C_SHLI           R1, 6   # 0x0166
        ADD              R0, R1, R0, R1   # 0x0168
        C_SHLI           R0, 2   # 0x016c
        ADD              R0, R2, R0, R2   # 0x016e
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 0   # 0x0172
        C_EXIT           0   # 0x0176

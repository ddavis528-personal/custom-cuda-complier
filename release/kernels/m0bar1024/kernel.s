# m0bar1024: test/cuda/m0.cu -DM0_D, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 1   # 0x0000
        MOVI             R1, 7   # 0x0002
        SRD              R2, 0   # 0x0006
        MADLO            R1, R2, R1, R0   # 0x0008
        C_MOV            R3, R2   # 0x000c
        C_SHLI           R3, 2   # 0x000e
        ST_SHARED        R1, R3, 0   # 0x0010
        C_SHLI           R0, 10   # 0x0014
        C_ADD            R0, R2   # 0x0016
        C_SHLI           R0, 2   # 0x0018
        MOVI             R1, 2   # 0x001a
        LD_GLOBAL        R1, R1, 36   # 0x001e
        ADD              R0, R1, R0, R1   # 0x0022
        MOVI             R1, 1023   # 0x0026
        C_SUB            R1, R2   # 0x002a
        C_SHLI           R1, 2   # 0x002c
        C_BAR_ARRIVE     0   # 0x002e
        C_BAR_WAIT       0   # 0x0030
        LD_SHARED        R1, R1, 0   # 0x0032
        C_ADDI           R2, 1   # 0x0036
        ANDI             R2, R2, 1023   # 0x0038
        C_SHLI           R2, 2   # 0x003c
        LD_SHARED        R2, R2, 0   # 0x003e
        ADD              R1, R2, R1, R2   # 0x0042
        ST_GLOBAL_SLOT   R1, 0, R0, 0, 0   # 0x0046
        C_EXIT           0   # 0x004a

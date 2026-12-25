# m0last: test/cuda/m0.cu -DM0_G, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 1   # 0x0000
        C_SHLI           R0, 7   # 0x0002
        SRD              R1, 0   # 0x0004
        C_ADD            R0, R1   # 0x0006
        C_SHLI           R0, 2   # 0x0008
        MOVI             R2, 2   # 0x000a
        LD_GLOBAL        R2, R2, 36   # 0x000e
        C_ADD            R0, R2   # 0x0012
        ADDI             R2, R1, 1   # 0x0014
        ST_GLOBAL_SLOT   R2, 0, R0, 0, 0   # 0x0018
        SHLI             R0, R1, 2   # 0x001c
        ST_SHARED        R1, R0, 0   # 0x0020
        C_EXIT           0   # 0x0024

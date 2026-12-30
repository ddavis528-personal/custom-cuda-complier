# colwalk-p1k: test/cuda/colwalk.cu -DPITCH_KIB=1, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 2   # 0x0002
        LD_GLOBAL        R3, R1, 44   # 0x0006
        LD_GLOBAL        R2, R1, 48   # 0x000a
        SETP_LT_NPI      P0, R0, R2, 1   # 0x000e
        C_SHLI           R0, 2   # 0x0012
        BRA_PRED         0, L00a8   # 0x0014
        ADD              R4, R3, R0, R0   # 0x0018
        MOVI             R3, 0   # 0x001c
        MOVI             R8, 0   # 0x0020
        ADDI48           R4, R4, 7168   # 0x0024
L002a:  MOVI48           R5, 4294967288   # 0x002a
        MOVI             R6, 0   # 0x0030
        C_MOV            R7, R4   # 0x0034
L0036:  ADDI48           R9, R7, -7168   # 0x0036
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x003c
        C_FADD           R9, R8   # 0x0040
        ADDI48           R8, R7, -6144   # 0x0042
        LD_GLOBAL_SLOT   R8, 1, R8, 0, 0   # 0x0048
        C_FADD           R8, R9   # 0x004c
        ADDI48           R9, R7, -5120   # 0x004e
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0054
        C_FADD           R9, R8   # 0x0058
        ADDI             R8, R7, -4096   # 0x005a
        LD_GLOBAL_SLOT   R8, 1, R8, 0, 0   # 0x005e
        C_FADD           R8, R9   # 0x0062
        ADDI             R9, R7, -3072   # 0x0064
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0068
        C_FADD           R9, R8   # 0x006c
        ADDI             R8, R7, -2048   # 0x006e
        LD_GLOBAL_SLOT   R8, 1, R8, 0, 0   # 0x0072
        C_FADD           R8, R9   # 0x0076
        ADDI             R9, R7, -1024   # 0x0078
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x007c
        C_FADD           R9, R8   # 0x0080
        LD_GLOBAL_SLOT   R8, 1, R7, 0, 0   # 0x0082
        C_FADD           R8, R9   # 0x0086
        ADDI             R6, R6, 2048   # 0x0088
        ADDI48           R7, R7, 8192   # 0x008c
        C_ADDI           R5, 8   # 0x0092
        SETP_LT_U_NPI    P0, R0, R5, 56   # 0x0094
        BRA_PRED         0, L0036   # 0x0098
        C_ADDI           R3, 1   # 0x009c
        SETP_EQ_NP       P0, R0, R3, R2   # 0x009e
        BRA_PRED         4, L002a   # 0x00a2
        C_BRA            L00ac   # 0x00a6
L00a8:  MOVI             R8, 0   # 0x00a8
L00ac:  LD_GLOBAL        R1, R1, 36   # 0x00ac
        C_ADD            R0, R1   # 0x00b0
        ST_GLOBAL_SLOT   R8, 0, R0, 0, 0   # 0x00b2
        C_EXIT           0   # 0x00b6

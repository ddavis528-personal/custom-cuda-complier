# colwalk-p32k: test/cuda/colwalk.cu -DPITCH_KIB=32, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 2   # 0x0002
        LD_GLOBAL        R3, R1, 44   # 0x0006
        LD_GLOBAL        R2, R1, 48   # 0x000a
        SETP_LT_NPI      P0, R0, R2, 1   # 0x000e
        C_SHLI           R0, 2   # 0x0012
        BRA_PRED         0, L00b2   # 0x0014
        ADD              R5, R3, R0, R0   # 0x0018
        MOVI             R4, 0   # 0x001c
        MOVI             R3, 0   # 0x0020
        ADDI48           R5, R5, 229376   # 0x0024
L002a:  MOVI48           R6, 4294967288   # 0x002a
        MOVI             R7, 0   # 0x0030
        C_MOV            R8, R5   # 0x0034
L0036:  ADDI48           R9, R8, -229376   # 0x0036
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x003c
        C_FADD           R3, R9   # 0x0040
        ADDI48           R9, R8, -196608   # 0x0042
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0048
        C_FADD           R3, R9   # 0x004c
        ADDI48           R9, R8, -163840   # 0x004e
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0054
        C_FADD           R3, R9   # 0x0058
        ADDI48           R9, R8, -131072   # 0x005a
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0060
        C_FADD           R3, R9   # 0x0064
        ADDI48           R9, R8, -98304   # 0x0066
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x006c
        C_FADD           R3, R9   # 0x0070
        ADDI48           R9, R8, -65536   # 0x0072
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0078
        C_FADD           R3, R9   # 0x007c
        ADDI48           R9, R8, -32768   # 0x007e
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0084
        C_FADD           R3, R9   # 0x0088
        LD_GLOBAL_SLOT   R9, 1, R8, 0, 0   # 0x008a
        C_FADD           R3, R9   # 0x008e
        ADDI48           R7, R7, 65536   # 0x0090
        ADDI48           R8, R8, 262144   # 0x0096
        C_ADDI           R6, 8   # 0x009c
        SETP_LT_U_NPI    P0, R0, R6, 56   # 0x009e
        BRA_PRED         0, L0036   # 0x00a2
        C_ADDI           R4, 1   # 0x00a6
        SETP_EQ_NP       P0, R0, R4, R2   # 0x00a8
        BRA_PRED         4, L002a   # 0x00ac
        C_BRA            L00b6   # 0x00b0
L00b2:  MOVI             R3, 0   # 0x00b2
L00b6:  LD_GLOBAL        R1, R1, 36   # 0x00b6
        ADD              R0, R1, R0, R0   # 0x00ba
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 0   # 0x00be
        C_EXIT           0   # 0x00c2

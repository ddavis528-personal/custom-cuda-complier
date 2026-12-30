# colwalk-p2k: test/cuda/colwalk.cu -DPITCH_KIB=2, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 2   # 0x0002
        LD_GLOBAL        R3, R1, 44   # 0x0006
        LD_GLOBAL        R2, R1, 48   # 0x000a
        SETP_LT_NPI      P0, R0, R2, 1   # 0x000e
        C_SHLI           R0, 2   # 0x0012
        BRA_PRED         0, L00ae   # 0x0014
        ADD              R5, R3, R0, R0   # 0x0018
        MOVI             R4, 0   # 0x001c
        MOVI             R3, 0   # 0x0020
        ADDI48           R5, R5, 14336   # 0x0024
L002a:  MOVI48           R6, 4294967288   # 0x002a
        MOVI             R7, 0   # 0x0030
        C_MOV            R8, R5   # 0x0034
L0036:  ADDI48           R9, R8, -14336   # 0x0036
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x003c
        C_FADD           R3, R9   # 0x0040
        ADDI48           R9, R8, -12288   # 0x0042
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0048
        C_FADD           R3, R9   # 0x004c
        ADDI48           R9, R8, -10240   # 0x004e
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0054
        C_FADD           R3, R9   # 0x0058
        ADDI48           R9, R8, -8192   # 0x005a
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0060
        C_FADD           R3, R9   # 0x0064
        ADDI48           R9, R8, -6144   # 0x0066
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x006c
        C_FADD           R3, R9   # 0x0070
        ADDI             R9, R8, -4096   # 0x0072
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0076
        C_FADD           R3, R9   # 0x007a
        ADDI             R9, R8, -2048   # 0x007c
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0080
        C_FADD           R3, R9   # 0x0084
        LD_GLOBAL_SLOT   R9, 1, R8, 0, 0   # 0x0086
        C_FADD           R3, R9   # 0x008a
        ADDI48           R7, R7, 4096   # 0x008c
        ADDI48           R8, R8, 16384   # 0x0092
        C_ADDI           R6, 8   # 0x0098
        SETP_LT_U_NPI    P0, R0, R6, 56   # 0x009a
        BRA_PRED         0, L0036   # 0x009e
        C_ADDI           R4, 1   # 0x00a2
        SETP_EQ_NP       P0, R0, R4, R2   # 0x00a4
        BRA_PRED         4, L002a   # 0x00a8
        C_BRA            L00b2   # 0x00ac
L00ae:  MOVI             R3, 0   # 0x00ae
L00b2:  LD_GLOBAL        R1, R1, 36   # 0x00b2
        ADD              R0, R1, R0, R0   # 0x00b6
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 0   # 0x00ba
        C_EXIT           0   # 0x00be

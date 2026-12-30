# colwalk-p4k: test/cuda/colwalk.cu -DPITCH_KIB=4, compiled; ccv-as source,
# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's
# -code-base; entry at offset 0.
        SRD              R0, 0   # 0x0000
        MOVI             R1, 2   # 0x0002
        LD_GLOBAL        R3, R1, 44   # 0x0006
        LD_GLOBAL        R2, R1, 48   # 0x000a
        SETP_LT_NPI      P0, R0, R2, 1   # 0x000e
        C_SHLI           R0, 2   # 0x0012
        BRA_PRED         0, L00b0   # 0x0014
        ADD              R5, R3, R0, R0   # 0x0018
        MOVI             R4, 0   # 0x001c
        MOVI             R3, 0   # 0x0020
        ADDI48           R5, R5, 28672   # 0x0024
L002a:  MOVI48           R6, 4294967288   # 0x002a
        MOVI             R7, 0   # 0x0030
        C_MOV            R8, R5   # 0x0034
L0036:  ADDI48           R9, R8, -28672   # 0x0036
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x003c
        C_FADD           R3, R9   # 0x0040
        ADDI48           R9, R8, -24576   # 0x0042
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0048
        C_FADD           R3, R9   # 0x004c
        ADDI48           R9, R8, -20480   # 0x004e
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0054
        C_FADD           R3, R9   # 0x0058
        ADDI48           R9, R8, -16384   # 0x005a
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0060
        C_FADD           R3, R9   # 0x0064
        ADDI48           R9, R8, -12288   # 0x0066
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x006c
        C_FADD           R3, R9   # 0x0070
        ADDI48           R9, R8, -8192   # 0x0072
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0078
        C_FADD           R3, R9   # 0x007c
        ADDI             R9, R8, -4096   # 0x007e
        LD_GLOBAL_SLOT   R9, 1, R9, 0, 0   # 0x0082
        C_FADD           R3, R9   # 0x0086
        LD_GLOBAL_SLOT   R9, 1, R8, 0, 0   # 0x0088
        C_FADD           R3, R9   # 0x008c
        ADDI48           R7, R7, 8192   # 0x008e
        ADDI48           R8, R8, 32768   # 0x0094
        C_ADDI           R6, 8   # 0x009a
        SETP_LT_U_NPI    P0, R0, R6, 56   # 0x009c
        BRA_PRED         0, L0036   # 0x00a0
        C_ADDI           R4, 1   # 0x00a4
        SETP_EQ_NP       P0, R0, R4, R2   # 0x00a6
        BRA_PRED         4, L002a   # 0x00aa
        C_BRA            L00b4   # 0x00ae
L00b0:  MOVI             R3, 0   # 0x00b0
L00b4:  LD_GLOBAL        R1, R1, 36   # 0x00b4
        ADD              R0, R1, R0, R0   # 0x00b8
        ST_GLOBAL_SLOT   R3, 0, R0, 0, 0   # 0x00bc
        C_EXIT           0   # 0x00c0

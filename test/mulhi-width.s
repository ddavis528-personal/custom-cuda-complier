# O-104 (LI-8 (a)): mul.hi at operating width w returns bits 2w-1:w of the
# exact 2w-bit product of its w-bit sources. Guard 4 is !P0, every lane.
# mul.hi.u at 16 bits: the elements 0xFFFF * 0xFFFF = 0xFFFE0001, whose high
# half 0xFFFE (65534) lands at 0x90000. Bits 63:32 of a 32-bit product, the
# control, are 0.
# mul.hi.s.p at 8 bits: 0x80 (-128) * 3 = -384 = 0xFE80, whose high half 0xFE
# (254) lands at 0x90004. Bits 63:32 are all ones, whose element is 255.
        MOVI48     R9, 9               # result window
        MOVI48     R1, 305463295       # 0x1234FFFF
        MOVI48     R2, 65535           # 0x0000FFFF
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        MUL_HI_U   R3, R1, R2, R3
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 0
        MOVI48     R4, 128             # 0x80
        MOVI48     R5, 3
        MOVI       R6, 0
        C_CHWIDTH  R6, 2
        MUL_HI_S_P R6, 4, R4, R5, R6
        C_CHWIDTH  R6, 0
        ST_GLOBAL  R6, R9, 4
        C_EXIT     0

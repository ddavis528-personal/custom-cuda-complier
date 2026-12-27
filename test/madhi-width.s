# O-105 (IS-35): mad.hi.s and mad.hi.u compute rd = hi(rs0 * rs1) + rs2
# modulo 2^w, the high half O-104's bits 2w-1:w of the w-bit sources' exact
# product, signed or unsigned per suffix.
# mad.hi.u at 16 bits: 0xFFFF * 0xFFFF = 0xFFFE0001, high half 0xFFFE, plus 5
# wraps to 3 at 0x90000. The control (bits 63:32, as before O-104) gives 0 + 5.
# mad.hi.s at 8 bits: 0x80 (-128) * 3 = -384 = 0xFE80, high half 0xFE (-2),
# plus 7 is 5 at 0x90004. The control: bits 63:32 all ones, -1 + 7 = 6.
# mad.hi.u at 8 bits, the same sources: 128 * 3 = 0x180, high half 1, plus 7 is
# 8 at 0x90008: the suffix is what decides signedness. The control: 0 + 7 = 7.
        MOVI48     R9, 9               # result window
        MOVI48     R1, 305463295       # 0x1234FFFF
        MOVI48     R2, 65535           # 0x0000FFFF
        MOVI       R7, 5
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        MADHI_U    R3, R1, R2, R7
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 0
        MOVI48     R4, 128             # 0x80
        MOVI48     R5, 3
        MOVI       R8, 7
        MOVI       R6, 0
        C_CHWIDTH  R6, 2
        MADHI_S    R6, R4, R5, R8
        C_CHWIDTH  R6, 0
        ST_GLOBAL  R6, R9, 4
        MOVI       R10, 0
        C_CHWIDTH  R10, 2
        MADHI_U    R10, R4, R5, R8
        C_CHWIDTH  R10, 0
        ST_GLOBAL  R10, R9, 8
        C_EXIT     0

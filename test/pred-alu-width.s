# LI-8 (b): Format A' two-source integer ops follow O-67 as their unpredicated
# forms do. Guard 4 is !P0, every lane (P0 starts clear).
# add.p at 16 bits from an 8-bit source: R1 holds 0x1234F678 narrowed to 8,
# whose element 0x78 is zero-extended to 16, plus 0x00010002's element 0x0002:
# 0x007A (122) at 0x90000. Read whole, the sum's element is 0xF67A (63098).
# (Widening R3 back to 32 clears the bits above its element, so this is what
# a 32-bit read and write leave visible.)
# min.s.p at 16 bits: 0x00018000's element 0x8000 is -32768 against 1, so the
# result is 0x8000; read whole, 0x00018000 > 1 and the result is 1. R6 is
# zeroed first, so 0x90004 holds 32768.
        MOVI48     R9, 9               # result window
        MOVI48     R1, 305460856       # 0x1234F678
        MOVI48     R2, 65538           # 0x00010002
        C_CHWIDTH  R1, 2
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        ADD_P      R3, 4, R1, R2, R3
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 0
        MOVI48     R4, 98304           # 0x00018000
        MOVI48     R5, 1
        MOVI       R6, 0
        C_CHWIDTH  R6, 1
        MIN_S_P    R6, 4, R4, R5, R6
        C_CHWIDTH  R6, 0
        ST_GLOBAL  R6, R9, 4
        C_EXIT     0

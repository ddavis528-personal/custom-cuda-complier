# O-114 (DA rev 195; AR 716): mad.lo zero-extends a narrow source to rd's
# width, with no signed/unsigned split. A narrow negative source multiplies as
# its unsigned field.
#   0x90000 32-bit rd, 8-bit 0xFE * 3 + 0:            254*3 = 762    (ctl -6 = 4294967290)
#   0x90004 32-bit rd, 16-bit 0x8000 * 8-bit 0xFF + 1: 8355841       (ctl 32768+1 = 32769)
#   0x90008 mad.lo.p, as 0x90000:                       762           (ctl 4294967290)
#   0x9000c 16-bit rd, 4-bit 0xF * 2 + 0:               30            (ctl -2 = 65534)
        MOVI48     R9, 9               # result window
        MOVI       R14, 0
        SETP_EQ_NPI P1, R14, R0, 0     # P1: every lane
        MOVI48     R1, 254             # 0xFE
        C_CHWIDTH  R1, 2
        MOVI       R2, 3
        MOVI       R4, 0
        MOVI       R3, 0
        MADLO      R3, R1, R2, R4
        ST_GLOBAL  R3, R9, 0
        MOVI48     R5, 32768           # 0x8000
        C_CHWIDTH  R5, 1
        MOVI48     R6, 255             # 0xFF
        C_CHWIDTH  R6, 2
        MOVI       R7, 1
        MOVI       R3, 0
        MADLO      R3, R5, R6, R7
        ST_GLOBAL  R3, R9, 4
        MOVI       R3, 0
        MADLO_P    R3, 1, R1, R2, R4
        ST_GLOBAL  R3, R9, 8
        MOVI48     R10, 15             # 0xF
        C_CHWIDTH  R10, 3
        MOVI       R11, 2
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        MADLO      R3, R10, R11, R4
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 12
        C_CHWIDTH  R1, 0
        C_CHWIDTH  R5, 0
        C_CHWIDTH  R6, 0
        C_CHWIDTH  R10, 0
        C_EXIT     0

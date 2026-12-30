# LI-41 (rev 86): the rest of the integer lane ops at a narrow width, as ccv-sim
# answers them under O-67. Results go to 0x90000 upward, one word each, every
# register widened to 32 bits (O-38) before it is stored. "ctl" is the answer
# under -ccv-test-lane-width-raw, which reads and writes all 32 bits raw.
#
#   0x90000 shr at 8, 0x181 >> 1: the source truncated to 0x81, so 0x40  (ctl 0xC0)
#   0x90004 sra at 8, 0x80 >> 1: bit 7 is the sign, so 0xC0               (ctl 0x40)
#   0x90008 andn at 8, 0x1FF & ~0x0F: 0xF0
#   0x9000c sra.p at 8, 0x90 >> 2: 0xE4                                   (ctl 0x24)
#   0x90010 srai.p at 8, 0x80 >> 4: 0xF8
#   0x90014 sel at 16 of an 8-bit rs0 holding 0x1234 raw: 0x34           (ctl 0x1234)
#   0x90018 sel at 16, the guard inverted, of a 32-bit 0x12345: 0x2345
#   0x9001c mov.p at 16 of the same 8-bit rs0: 0x34                       (ctl 0x1234)
#   0x90020 mad.lo at 16, 8-bit 0xFF (raw 0x1FF) * 8-bit 0x03 (raw 0x103)
#           + 32-bit 0x10: the narrow sources zero-extended, 0x030D       (ctl 0x050D)
#   0x90024 mad.lo.p, the same: 0x030D                                    (ctl 0x050D)
#   0x90028 dp4.uu at 32 with a 16-bit rs0 holding 0xFFFF0101 raw: O-15 reads
#           it at 32, zero-extended, so bytes 1,1,0,0 times 2,2,2,2 + 100 = 104
#                                                                         (ctl 1124)
#   0x9002c dp4.ss at 32, 1,1,1,1 times 127 each: 508. Its rd at 8 was this
#           case (508 mod 256 = 0xFC) until it became F-WIDTH by
#           O-115 (LI-53, DA rev 196): test/faults/dp-width.s
#   0x90030 srd %privoff (3 * 4096 = 0x3000) at 16: 0x3000
#   0x90034 shl at 8, 0x81 << 1: 0x02
#   0x90038 setp.eq guarded, an 8-bit rs0 (raw 0x1FF) against -1: the
#           immediate truncated to 0xFF, true, 1 (LI-43)                  (ctl 0)
#   0x9003c setp.lt guarded, the same rs0 (-1 at 8 bits) against 0: signed,
#           true, 1                                                       (ctl 0)
#   0x90040 setp.ne unguarded (C"), the same rs0 against -1: false, 0     (ctl 1)
#   0x90044 Format K min.s at 4 bits, 5 against #15: #15 is -1 at 4 bits, so
#           0xF (IS, re LI-43 (2); O-101 with O-67)                      (ctl 5)
#   0x90048 Format K max.s at 4 bits, -3 (0xD) against #9 (-7): 0xD     (ctl 9)
        MOVI48     R9, 9               # the result window, 0x90000
        MOVI       R0, 0
        SETP_EQ_NPI P1, R14, R0, 0     # P1: every lane
        # shr, sra, andn by register at 8 bits
        MOVI48     R1, 385             # 0x181
        MOVI       R2, 1
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SHR        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 0
        MOVI48     R1, 128             # 0x80
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SRA        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 4
        MOVI48     R1, 511             # 0x1FF
        MOVI       R2, 15
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        ANDN       R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 8
        # the _P forms
        MOVI48     R1, 144             # 0x90
        MOVI       R2, 2
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SRA_P      R3, 1, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 12
        MOVI48     R1, 128
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SRAI_P     R3, 1, R1, 4
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 16
        # sel and mov.p: an 8-bit source into a 16-bit destination
        MOVI48     R1, 4660            # 0x1234
        C_CHWIDTH  R1, 2               # element 0x34; the raw word keeps 0x1234
        MOVI48     R2, 74565           # 0x12345
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        SEL        R3, 1, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 20
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        SEL        R3, 5, R1, R2, R2   # !P1: rs1
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 24
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        MOV_P      R3, 1, R1, R1, R1
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 28
        C_CHWIDTH  R1, 0
        # mad.lo: narrow sources, a 16-bit destination
        MOVI48     R1, 511             # 0x1FF
        C_CHWIDTH  R1, 2
        MOVI48     R2, 259             # 0x103
        C_CHWIDTH  R2, 2
        MOVI       R4, 16
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        MADLO      R3, R1, R2, R4
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 32
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        MADLO_P    R3, 1, R1, R2, R4
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 36
        C_CHWIDTH  R1, 0
        C_CHWIDTH  R2, 0
        # integer dot products
        MOVI48     R5, 4294902017      # 0xFFFF0101
        C_CHWIDTH  R5, 1
        MOVI48     R6, 33686018        # 0x02020202
        MOVI       R12, 100
        DP4_UU     R13, R5, R6, R12
        ST_GLOBAL  R13, R9, 40
        C_CHWIDTH  R5, 0
        MOVI48     R5, 16843009        # 0x01010101
        MOVI48     R6, 2139062143      # 0x7F7F7F7F
        MOVI       R12, 0
        MOVI       R13, 0
        DP4_SS     R13, R5, R6, R12
        ST_GLOBAL  R13, R9, 44
        # srd and shl
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        SRD        R3, 3
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 48
        MOVI48     R1, 129             # 0x81
        MOVI       R2, 1
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SHL        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 52
        # a guarded setp with an immediate (LI-43)
        MOVI48     R1, 511
        C_CHWIDTH  R1, 2               # element 0xFF, -1 as signed
        SETP_EQ_I  P2, R14, 1, R1, -1
        MOVI       R7, 1
        MOVI       R8, 0
        SEL        R3, 2, R7, R8, R8
        ST_GLOBAL  R3, R9, 56
        SETP_LT_I  P2, R14, 1, R1, 0
        SEL        R3, 2, R7, R8, R8
        ST_GLOBAL  R3, R9, 60
        SETP_NE_NPI P2, R14, R1, -1
        SEL        R3, 2, R7, R8, R8
        ST_GLOBAL  R3, R9, 64
        C_CHWIDTH  R1, 0
        # Format K min.s/max.s at 4 bits
        MOVI       R3, 5
        C_CHWIDTH  R3, 3
        C_MIN_SI   R3, 15
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 68
        MOVI       R3, 13
        C_CHWIDTH  R3, 3
        C_MAX_SI   R3, 9
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 72
        C_EXIT     0

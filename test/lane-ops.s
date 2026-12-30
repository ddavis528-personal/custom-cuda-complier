# LI-41: the lane ops LI's model prices, as ccv-sim answers them. Results go
# to 0x90000 upward, one word each, every register widened to 32 bits (which
# clears the bits above its element, O-38) before it is stored.
#
# One-source integer at the destination's width (O-67), 8 bits here:
#   0x90000 clz of a zero byte is 8           (32 under -ccv-test-unary-wide)
#   0x90004 brev of 0x01 is 0x80              (0 there: bit 31 truncated)
#   0x90008 neg of 0x05 is 0xFB
#   0x9000c abs of 0xFB reads bit 7 as sign: 5 (0xFB there)
#   0x90010 popc of the byte 0xFF is 8 (rs at 32 holds 0x1FF; truncated, O-67)
#   0x90014 not (Format K) of 0x0F is 0xF0
#   0x90018 abs (Format K) of 0x80 is 0x80, -128's own negation at 8 bits
# packi family:
#   0x9001c packi slot 2 of an 8-bit 0xAB into 0x11223344: 0x11AB3344
#   0x90020 packi.z slot 1: 0x0000AB00
#   0x90024 packi.z slot 7 of a 4-bit 0xB: 0xB0000000
#   0x90028 packi slot 5 of an 8-bit value into 32 bits is slot 5 mod 4 = 1
#           (O-111): 0x1122AB44 (rd unchanged, 0x11223344, under the control)
#   0x9002c unpacki slot 1 at 8 bits of 0x11223344: 0x33
#   0x90030 unpacki slot 1 at 16 bits: 0x1122
#   0x90034 unpacki slot 4 at 8 bits is slot 0 (O-111): 0x44 (0 under the control)
# Integer dot products, X = 0xFF02FF01, Y = 0x01FE0203, addend 100:
#   0x90038 dp4.ss  0x9003c dp4.su  0x90040 dp4.us  0x90044 dp4.uu
#   0x90048 dp8.ss  0x9004c dp8.su  0x90050 dp8.us  0x90054 dp8.uu
# prmt, rs0 = 0x44332211, rs1 = 0x88776655:
#   0x90058 selector 0x4567: 0x55667788
#   0x9005c selector 0xABCDF8C0, bits 31:16 ignored: nibble 0 picks byte 0
#           (0x11), C the sign of byte 4 0x55 (0x00), 8 the sign of byte 0
#           (0x00), F the sign of byte 7 0x88 (0xFF): 0xFF000011
# O-111 (DA rev 193), the slot modulo the width ratio:
#   0x90060 packi.z slot 3 at equal widths (ratio 1) names the whole lane:
#           0x12345678 (0 under -ccv-test-packi-nowrap: slot 3 past 32 bits)
#   0x90064 packi.z slot 6 of a 4-bit 0xB into a 16-bit rd: ratio 4, slot 2,
#           0x0B00 (0 under the control: bits 27:24 lie past rd's element)
        MOVI48     R9, 9               # the result window, 0x90000
        MOVI       R1, 0
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        CLZ        R2, R1, R1, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 0
        MOVI       R1, 1
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        BREV       R2, R1, R1, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 4
        MOVI       R1, 5
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        NEG        R2, R1, R1, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 8
        MOVI48     R1, 251
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        ABS        R2, R1, R1, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 12
        MOVI48     R1, 511
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        POPC       R2, R1, R1, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 16
        MOVI       R1, 15
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        C_NOT      R2, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 20
        MOVI48     R1, 128
        MOVI       R2, 0
        C_CHWIDTH  R2, 2
        C_ABS      R2, R1
        C_CHWIDTH  R2, 0
        ST_GLOBAL  R2, R9, 24
        # packi
        MOVI48     R3, 287454020       # 0x11223344
        MOVI48     R4, 171             # 0xAB
        C_CHWIDTH  R4, 2
        PACKI      R3, R4, 2
        ST_GLOBAL  R3, R9, 28
        MOVI48     R5, 4294967295
        PACKI_Z    R5, R4, 1
        ST_GLOBAL  R5, R9, 32
        MOVI48     R6, 11
        C_CHWIDTH  R6, 3
        MOVI48     R5, 4294967295
        PACKI_Z    R5, R6, 7
        ST_GLOBAL  R5, R9, 36
        MOVI48     R5, 287454020
        PACKI      R5, R4, 5
        ST_GLOBAL  R5, R9, 40
        MOVI48     R3, 287454020
        MOVI       R7, 0
        C_CHWIDTH  R7, 2
        UNPACKI    R7, R3, 1
        C_CHWIDTH  R7, 0
        ST_GLOBAL  R7, R9, 44
        MOVI       R7, 0
        C_CHWIDTH  R7, 1
        UNPACKI    R7, R3, 1
        C_CHWIDTH  R7, 0
        ST_GLOBAL  R7, R9, 48
        MOVI       R7, 0
        C_CHWIDTH  R7, 2
        UNPACKI    R7, R3, 4
        C_CHWIDTH  R7, 0
        ST_GLOBAL  R7, R9, 52
        # dot products
        MOVI48     R10, 4278386433     # 0xFF02FF01
        MOVI48     R11, 33423875       # 0x01FE0203
        MOVI       R12, 100
        DP4_SS     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 56
        DP4_SU     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 60
        DP4_US     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 64
        DP4_UU     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 68
        DP8_SS     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 72
        DP8_SU     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 76
        DP8_US     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 80
        DP8_UU     R13, R10, R11, R12
        ST_GLOBAL  R13, R9, 84
        # prmt
        MOVI48     R14, 1144201745     # 0x44332211
        MOVI48     R15, 2289526357     # 0x88776655
        MOVI48     R12, 17767          # 0x4567
        PRMT       R13, R14, R15, R12
        ST_GLOBAL  R13, R9, 88
        MOVI48     R12, 2882402496     # 0xABCDF8C0
        PRMT       R13, R14, R15, R12
        ST_GLOBAL  R13, R9, 92
        MOVI48     R3, 305419896       # 0x12345678, 32 bits
        MOVI48     R5, 4294967295
        PACKI_Z    R5, R3, 3
        ST_GLOBAL  R5, R9, 96
        MOVI48     R6, 11
        C_CHWIDTH  R6, 3
        MOVI48     R5, 4294967295
        C_CHWIDTH  R5, 1
        PACKI_Z    R5, R6, 6
        C_CHWIDTH  R5, 0
        ST_GLOBAL  R5, R9, 100
        C_EXIT     0

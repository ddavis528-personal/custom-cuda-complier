# O-110 and O-113 (DA revs 193-194, ISA 1.10 §4 and Formats B and K): a shift's
# count is unsigned -- rs1's element at the operating width w, or the
# immediate's whole value -- and a count of w or more gives 0 for shl and shr
# and w copies of the sign for sra. Results go to 0x90000 upward, one word
# each, widened to 32 bits (O-38) before the store. "ctl" is the answer under
# -ccv-test-shift-mod32, which takes the count modulo 32 as before.
#
#   0x90000 shl at 32 by register, 0x81 << 32: 0                 (ctl 0x81)
#   0x90004 shr at 32 by register, 0x80000000 >> 33: 0           (ctl 0x40000000)
#   0x90008 sra at 32 by register, 0x80000000 >> 40: 0xFFFFFFFF  (ctl 0xFF800000)
#   0x9000c sra at 8 by register, 0x40 >> 0x81: the count is unsigned, 129 >= 8,
#           so 0 (a signed read gave -127, modulo 32 is 1)       (ctl 0x20)
#   0x90010 sra at 8 by register, 0x80 >> 33: 0xFF               (ctl 0xC0)
#   0x90014 shl at 8 by register, 0x81 << 33: 0                  (ctl 0x02)
#   0x90018 shli at 32, the immediate's whole value, 0x81 << #33: 0 (ctl 0x102)
#   0x9001c srai.p at 32 (Format B'), 0x80000000 >> #40: 0xFFFFFFFF (ctl 0xFF800000)
#   0x90020 Format K shl at 32 by register, 0x3 << 32: 0         (ctl 3)
#   0x90024 shr.p at 16 (Format A'), 0x8000 >> 33: 0             (ctl 0x4000)
#   0x90028 Format K srai at 4, 0x8 >> #4: four copies of the sign, 0xF (ctl 0xF)
#   0x9002c shr at 16 by register, 0x8000 >> 15: 1, a count below w (ctl 1)
        MOVI48     R9, 9               # the result window, 0x90000
        MOVI       R0, 0
        SETP_EQ_NPI P1, R14, R0, 0     # P1: every lane
        MOVI48     R1, 129             # 0x81
        MOVI48     R2, 32
        SHL        R3, R1, R2, R2
        ST_GLOBAL  R3, R9, 0
        MOVI48     R1, 2147483648      # 0x80000000
        MOVI48     R2, 33
        SHR        R3, R1, R2, R2
        ST_GLOBAL  R3, R9, 4
        MOVI48     R2, 40
        SRA        R3, R1, R2, R2
        ST_GLOBAL  R3, R9, 8
        # at 8 bits
        MOVI48     R1, 64              # 0x40
        MOVI48     R2, 129             # 0x81
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SRA        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 12
        MOVI48     R1, 128             # 0x80
        MOVI48     R2, 33
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SRA        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 16
        MOVI48     R1, 129
        MOVI       R3, 0
        C_CHWIDTH  R3, 2
        SHL        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 20
        # immediates, Formats B and B'
        SHLI       R3, R1, 33
        ST_GLOBAL  R3, R9, 24
        MOVI48     R1, 2147483648
        SRAI_P     R3, 1, R1, 40
        ST_GLOBAL  R3, R9, 28
        # Format K by register at 32
        MOVI       R3, 3
        MOVI48     R2, 32
        C_SHL      R3, R2
        ST_GLOBAL  R3, R9, 32
        # Format A' at 16 bits
        MOVI48     R1, 32768           # 0x8000
        MOVI48     R2, 33
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        SHR_P      R3, 1, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 36
        # Format K immediate at 4 bits
        MOVI       R3, 8
        C_CHWIDTH  R3, 3
        C_SRAI     R3, 4
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 40
        # a count below w is an ordinary shift
        MOVI48     R2, 15
        MOVI       R3, 0
        C_CHWIDTH  R3, 1
        SHR        R3, R1, R2, R2
        C_CHWIDTH  R3, 0
        ST_GLOBAL  R3, R9, 44
        C_EXIT     0

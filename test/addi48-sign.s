# IS-39: add's 48-bit sibling (Format B48) takes a 29-bit SIGNED immediate,
# its MSB at bit 47 like every 48-bit form (ISA 1.10 §3). The .td had it
# uimm29. Results, from rs = 100:
#   0x90000 100 + (-2^28)    = 0xF0000064 (0x10000064 read unsigned)
#   0x90004 100 + (2^28 - 1) = 0x10000063 (the same either way)
#   0x90008 100 + (-5)       = 95         (0x1FFFFFFB + 100 = 0x2000005F unsigned)
        MOVI48        R9, 9               # the result window, 0x90000
        MOVI          R2, 100
        ADDI48        R3, R2, -268435456
        ADDI48        R4, R2, 268435455
        ADDI48        R5, R2, -5
        ST_GLOBAL     R3, R9, 0
        ST_GLOBAL     R4, R9, 4
        ST_GLOBAL     R5, R9, 8
        C_EXIT        0

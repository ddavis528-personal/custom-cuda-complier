# O-107: prmt is defined at 32 bits only; rd at 16 bits raises F-WIDTH at
# dispatch, whatever its sources hold.
        MOVI       R1, 1
        MOVI       R2, 2
        MOVI       R3, 0
        C_CHWIDTH  R4, 1
        PRMT       R4, R1, R2, R3
        C_EXIT     0

# O-115 (LI-53, DA rev 196): a dot product whose rd is not at chwidth 32 raises
# F-WIDTH at dispatch, as prmt does (O-107). This was lane-ops-narrow.s's
# 0x9002c: dp4.ss with rd at 8, 1,1,1,1 times 127 each. The control
# -ccv-test-dp-narrow-rd writes the sum's low bits, 508 mod 256 = 0xFC, to
# 0x90000. run-tests also swaps DP4_SS for each other dot product.
        MOVI48     R9, 9               # the result window, 0x90000
        MOVI48     R5, 16843009        # 0x01010101
        MOVI48     R6, 2139062143      # 0x7F7F7F7F
        MOVI       R12, 0
        MOVI       R13, 0
        C_CHWIDTH  R13, 2
        DP4_SS     R13, R5, R6, R12
        C_CHWIDTH  R13, 0
        ST_GLOBAL  R13, R9, 0
        C_EXIT     0

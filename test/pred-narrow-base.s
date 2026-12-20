# ld.pred / st.pred through a narrow rbase (MI-240; O-79): the base is only an
# address operand, so a narrow one contributes its element, zero-extended, as
# ld.global's does. R3 holds 0x109 narrowed to 8 bits and R4 0x10009 narrowed
# to 16; both address window 9. Expected:
#   0x90040  P0 stored through the 8-bit base:              0xff
#   0x90048  P0 reloaded through the 16-bit base, stored
#            through a 32-bit one after a clobber:          0xff
# Read at all 32 bits (-ccv-test-address-full-width), the bases address
# windows 0x109 and 0x10009 instead and neither word is written.
        SRD          R1, 0              # lane index
        MOVI48       R9, 9              # result window, 32-bit
        MOVI         R3, 265            # 0x109
        C_CHWIDTH    R3, 2              # 8-bit: element 0x09
        MOVI48       R4, 65545          # 0x10009
        C_CHWIDTH    R4, 1              # 16-bit: element 0x0009
        SETP_LT_NPI  P0, R14, R1, 8     # lanes 0-7
        ST_PRED_G    1, R3, 64          # P0 to 0x90040
        POR          P0, 4, 0           # P0 = !P0 | P0: all ones (clobbered)
        LD_PRED_G    1, R4, 64          # P0 back from 0x90040
        ST_PRED_G    1, R9, 72          # and out to 0x90048
        C_EXIT       0

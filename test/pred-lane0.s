# O-109 (ISA 1.10): ld.pred/st.pred take lane 0's rbase, to decide O-83's
# interleaving and to form the address, whether or not lane 0 issues. Run with
# -lane-contexts 1024 and -poke 0x20018=256, as test/priv.s: W = 3328 and
# warp context 0's region starts at 0xD010000.
#   Lane 0 holds W in R11 and lanes 1-31 hold window 10; lanes 1-31 alone
#   issue st.pred P1 at offset 16 and ld.pred it back into P2, then store P2.
#   Lane 0's rbase is in the run, so the store is interleaved: lane 0's cell
#   of byte 20 (word 1 of the frame at 16), 0xD010000 + 128*5. Window 10
#   (0xA0014) stays 0.
#   P1 is "lane < 5"; lanes 1-31 store it as 0x1E (lane 0 does not issue),
#   reload it into P2 and store P2 to 0x90000: 0x1E again.
#   The control, -ccv-test-pred-lane-d, decides on lane 1, finds window 10
#   ordinary, and forms the address from lane 0's W: F-ADDR (O-83).
        SRD          R1, 0              # lane
        MOVI         R2, 2              # the launch window
        LD_GLOBAL    R3, R2, 24         # local_base
        SRD          R4, 3              # %privoff
        ADD          R5, R3, R4, R3     # W
        MOVI48       R9, 9              # result window
        SETP_LT_NPI  P1, R14, R1, 5     # lane < 5
        MOVI         R11, 10
        SETP_EQ_NPI  P0, R14, R1, 0     # lane 0
        BRA_PRED     4, l1              # lanes 1-31 skip
        ADDI         R11, R5, 0         # lane 0: R11 = W
l1:     SETP_EQ_NPI  P3, R14, R1, 0
        BRA_PRED     3, done            # lane 0 skips
        ST_PRED_G    2, R11, 16
        LD_PRED_G    4, R11, 12         # word 2 of the frame at 12: P2
        ST_PRED_G    4, R9, -8          # P2 to window 9, offset 0 (R9 is
                                        # set in lane 0 too, whose it is)
done:   C_EXIT       0

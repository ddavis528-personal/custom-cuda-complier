# O-106 (DA rev 180): ld.pred / st.pred of two or more predicates need a
# 16-byte-aligned frame, else F-ALIGN on every word, so the first faults with
# nothing stored. The frame here is 0x4fffc (window 5, -4); the mask is
# {P1,P2}, so the record's address is the lowest masked word's, P1's: 0x50000.
# Every lane issued, so the record's lanes are all 32. Without the check
# (-ccv-test-pred-frame-any) P1 lands at 0x50000.
        MOVI         R3, 5              # window 5, warp-uniform
        ST_PRED_G    6, R3, -4          # {P1,P2}, frame 0x4fffc
        C_EXIT       0

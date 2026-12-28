# O-106 in the spill space: ld.pred.local of {P0,P1} at b = 4, a frame not
# 16-byte aligned, is F-ALIGN at P0's word, lane 0's cell of b = 4. A single
# predicate at the same b is one word and needs only 4 (test/local.s, b = 16
# for P1, and every compiled spill).
        LD_PRED_LOCAL 3, 4              # {P0,P1}, b = 4
        C_EXIT       0

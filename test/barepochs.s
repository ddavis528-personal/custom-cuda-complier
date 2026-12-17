# SA-22 (b), TI-859: ccv-sim -bar-epochs FILE writes each allocated barrier's
# final Epoch, one line '<ctaid> <id> <epoch>'. Two warps of one CTA
# (-threads 64 -cta) complete barrier 0 twice, barrier 3 three times and
# barrier 5 once (default rule), so with -barriers 8 -ctaid 2 the file is
#   2 0 2 / 2 1 0 / 2 2 0 / 2 3 3 / 2 4 0 / 2 5 1 / 2 6 0 / 2 7 0.
# Control: ccv-sim -ccv-test-bar-epochs-launch writes the epochs at launch,
# every one 0.
        C_BAR_ARRIVE   3
        C_BAR_WAIT     3
        C_BAR_ARRIVE   0
        C_BAR_WAIT     0
        C_BAR_ARRIVE   3
        C_BAR_WAIT     3
        C_BAR_ARRIVE   5
        C_BAR_WAIT     5
        C_BAR_ARRIVE   0
        C_BAR_WAIT     0
        C_BAR_ARRIVE   3
        C_BAR_WAIT     3
        C_EXIT         0

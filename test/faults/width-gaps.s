# IS-39 (ISA 1.10 §12.3): F-WIDTH also covers Format K's ld.shared/st.shared
# (points 26-27) and the atomics (Formats M and M'), whose rdata (rd) is at
# chwidth = 4. run-tests.sh swaps the marked line for each of them.
        SRD          R1, 0
        MOVI48       R3, 0
        C_CHWIDTH    R4, 3
        C_LD_SHARED  R4, R3   # GAP
        C_EXIT       0

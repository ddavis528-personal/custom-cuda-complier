# O-98 (§12.3): run-tests.sh keeps this image's first 6 bytes, so the second
# movi (4 bytes) starts 2 bytes before the image's end. Loaded so the image
# ends on a page boundary (0xfffa), its end page lies outside the code bounds:
# F-FETCH at its PC. Loaded at 0x1000, its end lies within the image's last
# page: it decodes from zero bytes, and the next fetch, past the image, faults.
        MOVI         R1, 5
        MOVI         R2, 6
        C_EXIT       0

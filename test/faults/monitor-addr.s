# F-ADDR (O-75, O-97): monitor forms (rbase << 16) + rindex from the lowest
# executing lane and faults where a load would. Window 0xFFFFFFFF plus 2^16 is
# 2^48, which maps nothing: expect FAULT F-ADDR, lanes ffffffff (the whole
# executing group's), at 0x1000000000000. The control guards the monitor off
# (qualifier 0, P0 false): nothing executes, so nothing faults.
        MOVI48        R3, 4294967295
        MOVI48        R5, 65536
        MONITOR       4, R3, R5
        C_EXIT        0

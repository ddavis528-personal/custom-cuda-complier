# The eleven Format K points ISA v1.9 section 3 defines and the compressor
# does not emit (F-223; IS rev 244, O-100): each runs once here, so the
# decoder, the disassembler and ccv-sim all meet it. Results are words in
# window 9 (0x90000), lane 0's unless noted; the predicates go to 0x90400 + 4P.
#   +0   fadd.f1 (19), E5M2 0.5 + 0.125            0x39
#   +4   fadd.f1 full-size, the same operands       0x39
#   +8   fmul.f1 (21), E5M2 0.5 x 0.125             0x2c
#   +12  fmul.f1 full-size                          0x2c
#   +16  st.shared (27) 0x1234, ld.shared full       0x1234
#   +20  st.shared full 0x5678, ld.shared (26)       0x5678
#   +24  min.s (40) -5, 15: imm4 unsigned, signed compare  0xfffffffb
#   +28  max.s (41) -5, 15                          15   (-ccv-test-k-signed-imm: 0xffffffff)
#   +32  mov imm4 (42) 11                           11
#   +36  call.short (50): what the callee added      7
#   +40  call.short's link in R14 == @back          1
#   +44  ballot (59) P0 (lanes 0-15)                0xffff
#   +48  ballot !P0                                 0xffff0000
#   0x90404 P1 = vote.any (57) !P0                  0xffffffff
#   0x90408 P2 = vote.all (58) P0                   0
#   0x9040c P3 = vote.all P1                        0xffffffff
        MOVI48     R9, 9               # result window
        SRD        R2, 0               # lane
        MOVI       R1, 56              # E5M2 0.5
        MOVI       R3, 48              # E5M2 0.125
        C_CHWIDTH  R1, 2
        C_CHWIDTH  R3, 2
        C_CHWIDTH  R4, 2
        C_CHWIDTH  R5, 2
        C_MOV      R4, R1
        C_FADD_F1  R4, R3              # point 19
        FADD_F1    R5, R1, R3, R1
        C_CHWIDTH  R4, 0
        C_CHWIDTH  R5, 0
        ST_GLOBAL  R4, R9, 0
        ST_GLOBAL  R5, R9, 4
        C_CHWIDTH  R4, 2
        C_CHWIDTH  R5, 2
        C_MOV      R4, R1
        C_FMUL_F1  R4, R3              # point 21
        FMUL_F1    R5, R1, R3, R1
        C_CHWIDTH  R4, 0
        C_CHWIDTH  R5, 0
        ST_GLOBAL  R4, R9, 8
        ST_GLOBAL  R5, R9, 12
        MOVI       R6, 16              # shared address
        MOVI       R7, 0x1234
        C_ST_SHARED R7, R6             # point 27
        LD_SHARED  R8, R6, 0
        ST_GLOBAL  R8, R9, 16
        MOVI       R7, 0x5678
        ST_SHARED  R7, R6, 0
        C_LD_SHARED R8, R6             # point 26
        ST_GLOBAL  R8, R9, 20
        MOVI       R7, 0
        C_SUBI     R7, 5               # -5
        C_MOV      R8, R7
        C_MIN_SI   R7, 15              # point 40
        C_MAX_SI   R8, 15              # point 41
        ST_GLOBAL  R7, R9, 24
        ST_GLOBAL  R8, R9, 28
        C_MOVI     R7, 11              # point 42
        ST_GLOBAL  R7, R9, 32
        MOVI       R7, 0
        C_CALL     callee              # point 50: link in R14
back:   ST_GLOBAL  R7, R9, 36
        MOVI       R8, @back
        SETP_EQ_NP P1, R10, R14, R8    # P1 = (link == @back)
        MOVI       R7, 0
        MOVI       R8, 1
        MOV_P      R7, 1, R8, R8, R8   # @P1 R7 = 1
        ST_GLOBAL  R7, R9, 40
        SETP_LT_NPI P0, R10, R2, 16    # lanes 0-15
        C_BALLOT   R7, 0               # point 59: ballot P0
        C_BALLOT   R8, 4               # ballot !P0
        ST_GLOBAL  R7, R9, 44
        ST_GLOBAL  R8, R9, 48
        C_VOTE_ANY P1, 4               # point 57: vote.any !P0
        C_VOTE_ALL P2, 0               # point 58: vote.all P0
        C_VOTE_ALL P3, 1               # vote.all P1
        ST_PRED_G  14, R9, 1024        # P1, P2, P3 to 0x90404..0x9040c
        C_EXIT     0
callee: C_ADDI     R7, 7
        C_RET      224                 # ret R14

# Operations by class (CP-146, AR 656): one of each weight, 32 lanes, then a
# predicated half warp. ccv-sim -op-classes must give (tools/run-tests.sh):
#   int-ops   mad.lo 2 + dp4.ss 8 + mad.acc 2 + dp4.acc 8 + add 1 + the setp 1,
#             each x 32 lanes, and add.p's 16 lanes: 22 x 32 + 16 = 720
#   fp32-ops  ffma 2 + fmul 1, x 32 = 96; fmin is fp-other (32); rcp.f32 and
#             rcp.u32 are sfu (64: AR 659, its unit is the SFU)
#   fp16-ops  dp2.f16 4 x 32 = 128
# Moves, srd, sel (AR 659), the store and exit are none of these. The control counts issue
# lanes at weight 1 and gives int-ops 7 x 32 = 224, fp32 64, fp16 32.
        MOVI48     R9, 9               # result window
        MOVI       R1, 3
        MOVI       R2, 5
        MOVI       R3, 7
        MADLO      R4, R1, R2, R3
        DP4_SS     R5, R1, R2, R3
        MAD_ACC    R4, R1, R2
        DP4_ACC    R5, R1, R2
        MOVI48     R6, 1065353216      # 1.0
        FFMA_F0    R7, R6, R6, R6
        FMUL       R7, R7, R6, R7
        FMIN       R7, R7, R6, R7
        RCP_F32    R8, R7, R7, R7
        RCP_U32    R13, R2, R2, R2
        SEL        R12, 0, R1, R2, R2
        DP2_F16    R10, R1, R2, R6
        SRD        R11, 0              # lane
        SETP_LT_NPI P0, R14, R11, 16   # lanes 0-15
        ADD_P      R4, 0, R4, R1, R4   # lanes 0-15 only
        ADD        R4, R4, R5, R4
        ST_GLOBAL_IDX R4, R9, R11, 1, 64
        C_EXIT     0

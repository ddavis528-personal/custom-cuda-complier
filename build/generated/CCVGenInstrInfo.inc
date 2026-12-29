/*===- TableGen'erated file -------------------------------------*- C++ -*-===*\
|*                                                                            *|
|* Target Instruction Enum Values and Descriptors                             *|
|*                                                                            *|
|* Automatically generated file, do not edit!                                 *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/

#ifdef GET_INSTRINFO_ENUM
#undef GET_INSTRINFO_ENUM
namespace llvm {

namespace CCV {
  enum {
    PHI	= 0,
    INLINEASM	= 1,
    INLINEASM_BR	= 2,
    CFI_INSTRUCTION	= 3,
    EH_LABEL	= 4,
    GC_LABEL	= 5,
    ANNOTATION_LABEL	= 6,
    KILL	= 7,
    EXTRACT_SUBREG	= 8,
    INSERT_SUBREG	= 9,
    IMPLICIT_DEF	= 10,
    SUBREG_TO_REG	= 11,
    COPY_TO_REGCLASS	= 12,
    DBG_VALUE	= 13,
    DBG_VALUE_LIST	= 14,
    DBG_INSTR_REF	= 15,
    DBG_PHI	= 16,
    DBG_LABEL	= 17,
    REG_SEQUENCE	= 18,
    COPY	= 19,
    BUNDLE	= 20,
    LIFETIME_START	= 21,
    LIFETIME_END	= 22,
    PSEUDO_PROBE	= 23,
    ARITH_FENCE	= 24,
    STACKMAP	= 25,
    FENTRY_CALL	= 26,
    PATCHPOINT	= 27,
    LOAD_STACK_GUARD	= 28,
    PREALLOCATED_SETUP	= 29,
    PREALLOCATED_ARG	= 30,
    STATEPOINT	= 31,
    LOCAL_ESCAPE	= 32,
    FAULTING_OP	= 33,
    PATCHABLE_OP	= 34,
    PATCHABLE_FUNCTION_ENTER	= 35,
    PATCHABLE_RET	= 36,
    PATCHABLE_FUNCTION_EXIT	= 37,
    PATCHABLE_TAIL_CALL	= 38,
    PATCHABLE_EVENT_CALL	= 39,
    PATCHABLE_TYPED_EVENT_CALL	= 40,
    ICALL_BRANCH_FUNNEL	= 41,
    MEMBARRIER	= 42,
    JUMP_TABLE_DEBUG_INFO	= 43,
    G_ASSERT_SEXT	= 44,
    G_ASSERT_ZEXT	= 45,
    G_ASSERT_ALIGN	= 46,
    G_ADD	= 47,
    G_SUB	= 48,
    G_MUL	= 49,
    G_SDIV	= 50,
    G_UDIV	= 51,
    G_SREM	= 52,
    G_UREM	= 53,
    G_SDIVREM	= 54,
    G_UDIVREM	= 55,
    G_AND	= 56,
    G_OR	= 57,
    G_XOR	= 58,
    G_IMPLICIT_DEF	= 59,
    G_PHI	= 60,
    G_FRAME_INDEX	= 61,
    G_GLOBAL_VALUE	= 62,
    G_CONSTANT_POOL	= 63,
    G_EXTRACT	= 64,
    G_UNMERGE_VALUES	= 65,
    G_INSERT	= 66,
    G_MERGE_VALUES	= 67,
    G_BUILD_VECTOR	= 68,
    G_BUILD_VECTOR_TRUNC	= 69,
    G_CONCAT_VECTORS	= 70,
    G_PTRTOINT	= 71,
    G_INTTOPTR	= 72,
    G_BITCAST	= 73,
    G_FREEZE	= 74,
    G_CONSTANT_FOLD_BARRIER	= 75,
    G_INTRINSIC_FPTRUNC_ROUND	= 76,
    G_INTRINSIC_TRUNC	= 77,
    G_INTRINSIC_ROUND	= 78,
    G_INTRINSIC_LRINT	= 79,
    G_INTRINSIC_ROUNDEVEN	= 80,
    G_READCYCLECOUNTER	= 81,
    G_LOAD	= 82,
    G_SEXTLOAD	= 83,
    G_ZEXTLOAD	= 84,
    G_INDEXED_LOAD	= 85,
    G_INDEXED_SEXTLOAD	= 86,
    G_INDEXED_ZEXTLOAD	= 87,
    G_STORE	= 88,
    G_INDEXED_STORE	= 89,
    G_ATOMIC_CMPXCHG_WITH_SUCCESS	= 90,
    G_ATOMIC_CMPXCHG	= 91,
    G_ATOMICRMW_XCHG	= 92,
    G_ATOMICRMW_ADD	= 93,
    G_ATOMICRMW_SUB	= 94,
    G_ATOMICRMW_AND	= 95,
    G_ATOMICRMW_NAND	= 96,
    G_ATOMICRMW_OR	= 97,
    G_ATOMICRMW_XOR	= 98,
    G_ATOMICRMW_MAX	= 99,
    G_ATOMICRMW_MIN	= 100,
    G_ATOMICRMW_UMAX	= 101,
    G_ATOMICRMW_UMIN	= 102,
    G_ATOMICRMW_FADD	= 103,
    G_ATOMICRMW_FSUB	= 104,
    G_ATOMICRMW_FMAX	= 105,
    G_ATOMICRMW_FMIN	= 106,
    G_ATOMICRMW_UINC_WRAP	= 107,
    G_ATOMICRMW_UDEC_WRAP	= 108,
    G_FENCE	= 109,
    G_PREFETCH	= 110,
    G_BRCOND	= 111,
    G_BRINDIRECT	= 112,
    G_INVOKE_REGION_START	= 113,
    G_INTRINSIC	= 114,
    G_INTRINSIC_W_SIDE_EFFECTS	= 115,
    G_INTRINSIC_CONVERGENT	= 116,
    G_INTRINSIC_CONVERGENT_W_SIDE_EFFECTS	= 117,
    G_ANYEXT	= 118,
    G_TRUNC	= 119,
    G_CONSTANT	= 120,
    G_FCONSTANT	= 121,
    G_VASTART	= 122,
    G_VAARG	= 123,
    G_SEXT	= 124,
    G_SEXT_INREG	= 125,
    G_ZEXT	= 126,
    G_SHL	= 127,
    G_LSHR	= 128,
    G_ASHR	= 129,
    G_FSHL	= 130,
    G_FSHR	= 131,
    G_ROTR	= 132,
    G_ROTL	= 133,
    G_ICMP	= 134,
    G_FCMP	= 135,
    G_SELECT	= 136,
    G_UADDO	= 137,
    G_UADDE	= 138,
    G_USUBO	= 139,
    G_USUBE	= 140,
    G_SADDO	= 141,
    G_SADDE	= 142,
    G_SSUBO	= 143,
    G_SSUBE	= 144,
    G_UMULO	= 145,
    G_SMULO	= 146,
    G_UMULH	= 147,
    G_SMULH	= 148,
    G_UADDSAT	= 149,
    G_SADDSAT	= 150,
    G_USUBSAT	= 151,
    G_SSUBSAT	= 152,
    G_USHLSAT	= 153,
    G_SSHLSAT	= 154,
    G_SMULFIX	= 155,
    G_UMULFIX	= 156,
    G_SMULFIXSAT	= 157,
    G_UMULFIXSAT	= 158,
    G_SDIVFIX	= 159,
    G_UDIVFIX	= 160,
    G_SDIVFIXSAT	= 161,
    G_UDIVFIXSAT	= 162,
    G_FADD	= 163,
    G_FSUB	= 164,
    G_FMUL	= 165,
    G_FMA	= 166,
    G_FMAD	= 167,
    G_FDIV	= 168,
    G_FREM	= 169,
    G_FPOW	= 170,
    G_FPOWI	= 171,
    G_FEXP	= 172,
    G_FEXP2	= 173,
    G_FEXP10	= 174,
    G_FLOG	= 175,
    G_FLOG2	= 176,
    G_FLOG10	= 177,
    G_FLDEXP	= 178,
    G_FFREXP	= 179,
    G_FNEG	= 180,
    G_FPEXT	= 181,
    G_FPTRUNC	= 182,
    G_FPTOSI	= 183,
    G_FPTOUI	= 184,
    G_SITOFP	= 185,
    G_UITOFP	= 186,
    G_FABS	= 187,
    G_FCOPYSIGN	= 188,
    G_IS_FPCLASS	= 189,
    G_FCANONICALIZE	= 190,
    G_FMINNUM	= 191,
    G_FMAXNUM	= 192,
    G_FMINNUM_IEEE	= 193,
    G_FMAXNUM_IEEE	= 194,
    G_FMINIMUM	= 195,
    G_FMAXIMUM	= 196,
    G_GET_FPENV	= 197,
    G_SET_FPENV	= 198,
    G_RESET_FPENV	= 199,
    G_GET_FPMODE	= 200,
    G_SET_FPMODE	= 201,
    G_RESET_FPMODE	= 202,
    G_PTR_ADD	= 203,
    G_PTRMASK	= 204,
    G_SMIN	= 205,
    G_SMAX	= 206,
    G_UMIN	= 207,
    G_UMAX	= 208,
    G_ABS	= 209,
    G_LROUND	= 210,
    G_LLROUND	= 211,
    G_BR	= 212,
    G_BRJT	= 213,
    G_INSERT_VECTOR_ELT	= 214,
    G_EXTRACT_VECTOR_ELT	= 215,
    G_SHUFFLE_VECTOR	= 216,
    G_CTTZ	= 217,
    G_CTTZ_ZERO_UNDEF	= 218,
    G_CTLZ	= 219,
    G_CTLZ_ZERO_UNDEF	= 220,
    G_CTPOP	= 221,
    G_BSWAP	= 222,
    G_BITREVERSE	= 223,
    G_FCEIL	= 224,
    G_FCOS	= 225,
    G_FSIN	= 226,
    G_FSQRT	= 227,
    G_FFLOOR	= 228,
    G_FRINT	= 229,
    G_FNEARBYINT	= 230,
    G_ADDRSPACE_CAST	= 231,
    G_BLOCK_ADDR	= 232,
    G_JUMP_TABLE	= 233,
    G_DYN_STACKALLOC	= 234,
    G_STACKSAVE	= 235,
    G_STACKRESTORE	= 236,
    G_STRICT_FADD	= 237,
    G_STRICT_FSUB	= 238,
    G_STRICT_FMUL	= 239,
    G_STRICT_FDIV	= 240,
    G_STRICT_FREM	= 241,
    G_STRICT_FMA	= 242,
    G_STRICT_FSQRT	= 243,
    G_STRICT_FLDEXP	= 244,
    G_READ_REGISTER	= 245,
    G_WRITE_REGISTER	= 246,
    G_MEMCPY	= 247,
    G_MEMCPY_INLINE	= 248,
    G_MEMMOVE	= 249,
    G_MEMSET	= 250,
    G_BZERO	= 251,
    G_VECREDUCE_SEQ_FADD	= 252,
    G_VECREDUCE_SEQ_FMUL	= 253,
    G_VECREDUCE_FADD	= 254,
    G_VECREDUCE_FMUL	= 255,
    G_VECREDUCE_FMAX	= 256,
    G_VECREDUCE_FMIN	= 257,
    G_VECREDUCE_FMAXIMUM	= 258,
    G_VECREDUCE_FMINIMUM	= 259,
    G_VECREDUCE_ADD	= 260,
    G_VECREDUCE_MUL	= 261,
    G_VECREDUCE_AND	= 262,
    G_VECREDUCE_OR	= 263,
    G_VECREDUCE_XOR	= 264,
    G_VECREDUCE_SMAX	= 265,
    G_VECREDUCE_SMIN	= 266,
    G_VECREDUCE_UMAX	= 267,
    G_VECREDUCE_UMIN	= 268,
    G_SBFX	= 269,
    G_UBFX	= 270,
    ADJCALLSTACKDOWN	= 271,
    ADJCALLSTACKUP	= 272,
    PSEUDO_BCAST	= 273,
    PSEUDO_BRA_PRED	= 274,
    PSEUDO_CALL	= 275,
    PSEUDO_CAS_G	= 276,
    PSEUDO_CAS_S	= 277,
    PSEUDO_LD_PRED	= 278,
    PSEUDO_NARROW	= 279,
    PSEUDO_PADDI	= 280,
    PSEUDO_PAND	= 281,
    PSEUDO_PMOV	= 282,
    PSEUDO_POR	= 283,
    PSEUDO_PRIVCHECK	= 284,
    PSEUDO_PRIVFLOOR	= 285,
    PSEUDO_PXOR	= 286,
    PSEUDO_RET	= 287,
    PSEUDO_SEL	= 288,
    PSEUDO_ST_PRED	= 289,
    PSEUDO_TRUNC16	= 290,
    ABS	= 291,
    ADD	= 292,
    ADDI	= 293,
    ADDI48	= 294,
    ADDI_P	= 295,
    ADDI_W16	= 296,
    ADD_P	= 297,
    ADD_W16	= 298,
    AND	= 299,
    ANDI	= 300,
    ANDI_P	= 301,
    ANDN	= 302,
    ANDNI	= 303,
    ANDNI_P	= 304,
    AND_P	= 305,
    AND_W16	= 306,
    ATOM_ADD_F_G	= 307,
    ATOM_ADD_F_S	= 308,
    ATOM_ADD_G	= 309,
    ATOM_ADD_S	= 310,
    ATOM_AND_G	= 311,
    ATOM_AND_S	= 312,
    ATOM_EXCH_G	= 313,
    ATOM_EXCH_S	= 314,
    ATOM_MAX_S_G	= 315,
    ATOM_MAX_S_S	= 316,
    ATOM_MAX_U_G	= 317,
    ATOM_MAX_U_S	= 318,
    ATOM_MIN_S_G	= 319,
    ATOM_MIN_S_S	= 320,
    ATOM_MIN_U_G	= 321,
    ATOM_MIN_U_S	= 322,
    ATOM_OR_G	= 323,
    ATOM_OR_S	= 324,
    ATOM_XOR_G	= 325,
    ATOM_XOR_S	= 326,
    BALLOT	= 327,
    BAR_INIT	= 328,
    BAR_WAIT_PHASE	= 329,
    BRA	= 330,
    BRA_PRED	= 331,
    BREV	= 332,
    CALL	= 333,
    CAS_G	= 334,
    CAS_S	= 335,
    CHWIDTH_MULTI	= 336,
    CLZ	= 337,
    COS_F32	= 338,
    CVT_D0_S0_R0	= 339,
    CVT_D0_S0_R0_P	= 340,
    CVT_D0_S0_R0_W16_32	= 341,
    CVT_D0_S0_R0_W16_8	= 342,
    CVT_D0_S0_R0_W32_16	= 343,
    CVT_D0_S0_R0_W32_4	= 344,
    CVT_D0_S0_R0_W32_8	= 345,
    CVT_D0_S0_R0_W4_32	= 346,
    CVT_D0_S0_R0_W8_32	= 347,
    CVT_D0_S0_R1	= 348,
    CVT_D0_S0_R1_P	= 349,
    CVT_D0_S0_R2	= 350,
    CVT_D0_S0_R2_P	= 351,
    CVT_D0_S0_R3	= 352,
    CVT_D0_S0_R3_P	= 353,
    CVT_D0_S1_R0	= 354,
    CVT_D0_S1_R0_P	= 355,
    CVT_D0_S1_R0_W16_8	= 356,
    CVT_D0_S1_R0_W32_8	= 357,
    CVT_D0_S1_R1	= 358,
    CVT_D0_S1_R1_P	= 359,
    CVT_D0_S1_R2	= 360,
    CVT_D0_S1_R2_P	= 361,
    CVT_D0_S1_R3	= 362,
    CVT_D0_S1_R3_P	= 363,
    CVT_D0_S2_R1	= 364,
    CVT_D0_S2_R1_P	= 365,
    CVT_D0_S2_R2	= 366,
    CVT_D0_S2_R2_P	= 367,
    CVT_D0_S2_R3	= 368,
    CVT_D0_S2_R3_P	= 369,
    CVT_D0_S3_R1	= 370,
    CVT_D0_S3_R1_P	= 371,
    CVT_D0_S3_R2	= 372,
    CVT_D0_S3_R2_P	= 373,
    CVT_D0_S3_R3	= 374,
    CVT_D0_S3_R3_P	= 375,
    CVT_D1_S0_R0	= 376,
    CVT_D1_S0_R0_P	= 377,
    CVT_D1_S0_R0_W8_32	= 378,
    CVT_D1_S0_R1	= 379,
    CVT_D1_S0_R1_P	= 380,
    CVT_D1_S0_R2	= 381,
    CVT_D1_S0_R2_P	= 382,
    CVT_D1_S0_R3	= 383,
    CVT_D1_S0_R3_P	= 384,
    CVT_D1_S1_R0	= 385,
    CVT_D1_S1_R0_P	= 386,
    CVT_D1_S1_R1	= 387,
    CVT_D1_S1_R1_P	= 388,
    CVT_D1_S1_R2	= 389,
    CVT_D1_S1_R2_P	= 390,
    CVT_D1_S1_R3	= 391,
    CVT_D1_S1_R3_P	= 392,
    CVT_D1_S2_R0	= 393,
    CVT_D1_S2_R0_P	= 394,
    CVT_D1_S2_R1	= 395,
    CVT_D1_S2_R1_P	= 396,
    CVT_D1_S2_R2	= 397,
    CVT_D1_S2_R2_P	= 398,
    CVT_D1_S2_R3	= 399,
    CVT_D1_S2_R3_P	= 400,
    CVT_D1_S3_R0	= 401,
    CVT_D1_S3_R0_P	= 402,
    CVT_D1_S3_R1	= 403,
    CVT_D1_S3_R1_P	= 404,
    CVT_D1_S3_R2	= 405,
    CVT_D1_S3_R2_P	= 406,
    CVT_D1_S3_R3	= 407,
    CVT_D1_S3_R3_P	= 408,
    CVT_D2_S0_R0	= 409,
    CVT_D2_S0_R0_P	= 410,
    CVT_D2_S0_R2	= 411,
    CVT_D2_S0_R2_P	= 412,
    CVT_D2_S0_R3	= 413,
    CVT_D2_S0_R3_P	= 414,
    CVT_D2_S1_R0	= 415,
    CVT_D2_S1_R0_P	= 416,
    CVT_D2_S1_R1	= 417,
    CVT_D2_S1_R1_P	= 418,
    CVT_D2_S1_R2	= 419,
    CVT_D2_S1_R2_P	= 420,
    CVT_D2_S1_R3	= 421,
    CVT_D2_S1_R3_P	= 422,
    CVT_D2_S3_R0	= 423,
    CVT_D2_S3_R0_P	= 424,
    CVT_D3_S0_R0	= 425,
    CVT_D3_S0_R0_P	= 426,
    CVT_D3_S0_R2	= 427,
    CVT_D3_S0_R2_P	= 428,
    CVT_D3_S0_R3	= 429,
    CVT_D3_S0_R3_P	= 430,
    CVT_D3_S1_R0	= 431,
    CVT_D3_S1_R0_P	= 432,
    CVT_D3_S1_R1	= 433,
    CVT_D3_S1_R1_P	= 434,
    CVT_D3_S1_R2	= 435,
    CVT_D3_S1_R2_P	= 436,
    CVT_D3_S1_R3	= 437,
    CVT_D3_S1_R3_P	= 438,
    CVT_D3_S2_R0	= 439,
    CVT_D3_S2_R0_P	= 440,
    CVT_D3_S3_R0	= 441,
    CVT_D3_S3_R0_P	= 442,
    CVT_F32_S32	= 443,
    CVT_F32_S32_P	= 444,
    CVT_F32_U32	= 445,
    CVT_F32_U32_P	= 446,
    CVT_S32_F32	= 447,
    CVT_S32_F32_P	= 448,
    CVT_SEXT	= 449,
    CVT_U32_F32	= 450,
    CVT_U32_F32_P	= 451,
    C_ABS	= 452,
    C_ADD	= 453,
    C_ADDI	= 454,
    C_AND	= 455,
    C_ANDI	= 456,
    C_ANDN	= 457,
    C_BALLOT	= 458,
    C_BAR_ARRIVE	= 459,
    C_BAR_WAIT	= 460,
    C_BRA	= 461,
    C_CALL	= 462,
    C_CHWIDTH	= 463,
    C_EXIT	= 464,
    C_FADD	= 465,
    C_FADD_F1	= 466,
    C_FENCE	= 467,
    C_FMAX	= 468,
    C_FMIN	= 469,
    C_FMUL	= 470,
    C_FMUL_F1	= 471,
    C_LD_GLOBAL	= 472,
    C_LD_SHARED	= 473,
    C_MAX_S	= 474,
    C_MAX_SI	= 475,
    C_MAX_U	= 476,
    C_MIN_S	= 477,
    C_MIN_SI	= 478,
    C_MIN_U	= 479,
    C_MOV	= 480,
    C_MOVI	= 481,
    C_MUL_LO	= 482,
    C_NEG	= 483,
    C_NOT	= 484,
    C_OR	= 485,
    C_ORI	= 486,
    C_RECONV	= 487,
    C_RET	= 488,
    C_SHL	= 489,
    C_SHLI	= 490,
    C_SHR	= 491,
    C_SHRI	= 492,
    C_SRA	= 493,
    C_SRAI	= 494,
    C_ST_GLOBAL	= 495,
    C_ST_SHARED	= 496,
    C_SUB	= 497,
    C_SUBI	= 498,
    C_VOTE_ALL	= 499,
    C_VOTE_ANY	= 500,
    C_XOR	= 501,
    C_XORI	= 502,
    DP2_BF16	= 503,
    DP2_F16	= 504,
    DP4_ACC	= 505,
    DP4_E4M3	= 506,
    DP4_E5M2	= 507,
    DP4_SS	= 508,
    DP4_SU	= 509,
    DP4_US	= 510,
    DP4_UU	= 511,
    DP8_SS	= 512,
    DP8_SU	= 513,
    DP8_US	= 514,
    DP8_UU	= 515,
    EX2_F32	= 516,
    FABS_F0	= 517,
    FABS_F1	= 518,
    FADD	= 519,
    FADD_F1	= 520,
    FADD_F1_W8	= 521,
    FADD_P	= 522,
    FADD_W8	= 523,
    FFMA_ACC_F0	= 524,
    FFMA_ACC_F1	= 525,
    FFMA_F0	= 526,
    FFMA_F1	= 527,
    FMAX	= 528,
    FMAX_F1	= 529,
    FMIN	= 530,
    FMIN_F1	= 531,
    FMUL	= 532,
    FMUL_F1	= 533,
    FMUL_F1_W8	= 534,
    FMUL_P	= 535,
    FMUL_W8	= 536,
    FNEG_F0	= 537,
    FNEG_F1	= 538,
    FSUB	= 539,
    FSUB_F1	= 540,
    FSUB_F1_W8	= 541,
    FSUB_P	= 542,
    FSUB_W8	= 543,
    LD_GLOBAL	= 544,
    LD_GLOBAL_IDX	= 545,
    LD_GLOBAL_IDX_W16	= 546,
    LD_GLOBAL_IDX_W8	= 547,
    LD_GLOBAL_P	= 548,
    LD_GLOBAL_SLOT	= 549,
    LD_GLOBAL_SLOT_W16	= 550,
    LD_GLOBAL_SLOT_W8	= 551,
    LD_GLOBAL_W16	= 552,
    LD_GLOBAL_W8	= 553,
    LD_LOCAL	= 554,
    LD_PRED_G	= 555,
    LD_PRED_LOCAL	= 556,
    LD_PRED_S	= 557,
    LD_SHARED	= 558,
    LD_SHARED_IDX	= 559,
    LD_SHARED_W16	= 560,
    LD_SHARED_W8	= 561,
    LG2_F32	= 562,
    MADHI_S	= 563,
    MADHI_U	= 564,
    MADLO	= 565,
    MADLO_P	= 566,
    MAD_ACC	= 567,
    MAX_S	= 568,
    MAX_S_P	= 569,
    MAX_S_W16	= 570,
    MAX_U	= 571,
    MAX_U_P	= 572,
    MIN_S	= 573,
    MIN_S_P	= 574,
    MIN_S_W16	= 575,
    MIN_U	= 576,
    MIN_U_P	= 577,
    MONITOR	= 578,
    MOVI	= 579,
    MOVI48	= 580,
    MOV_P	= 581,
    MULI	= 582,
    MULI_P	= 583,
    MUL_HI_S	= 584,
    MUL_HI_S_P	= 585,
    MUL_HI_U	= 586,
    MUL_HI_U_P	= 587,
    MUL_LO	= 588,
    MWAIT	= 589,
    NANOWAIT	= 590,
    NEG	= 591,
    OR	= 592,
    ORI	= 593,
    ORI_P	= 594,
    OR_P	= 595,
    OR_W16	= 596,
    PACKI	= 597,
    PACKI_Z	= 598,
    PAND	= 599,
    PMOV	= 600,
    PMOV_IMM	= 601,
    POPC	= 602,
    POR	= 603,
    PRMT	= 604,
    PXOR	= 605,
    RCP_F32	= 606,
    RCP_F32_P	= 607,
    RCP_U32	= 608,
    RSQRT_F32	= 609,
    SEL	= 610,
    SETP_EQ	= 611,
    SETP_EQ_F	= 612,
    SETP_EQ_F1	= 613,
    SETP_EQ_F1_NP	= 614,
    SETP_EQ_F_I	= 615,
    SETP_EQ_F_NP	= 616,
    SETP_EQ_F_NPI	= 617,
    SETP_EQ_I	= 618,
    SETP_EQ_NP	= 619,
    SETP_EQ_NPI	= 620,
    SETP_GE	= 621,
    SETP_GE_F	= 622,
    SETP_GE_F1	= 623,
    SETP_GE_F1_NP	= 624,
    SETP_GE_F_I	= 625,
    SETP_GE_F_NP	= 626,
    SETP_GE_F_NPI	= 627,
    SETP_GE_I	= 628,
    SETP_GE_NP	= 629,
    SETP_GE_NPI	= 630,
    SETP_GE_U	= 631,
    SETP_GE_U_I	= 632,
    SETP_GE_U_NP	= 633,
    SETP_GE_U_NPI	= 634,
    SETP_GT	= 635,
    SETP_GT_F	= 636,
    SETP_GT_F1	= 637,
    SETP_GT_F1_NP	= 638,
    SETP_GT_F_I	= 639,
    SETP_GT_F_NP	= 640,
    SETP_GT_F_NPI	= 641,
    SETP_GT_I	= 642,
    SETP_GT_NP	= 643,
    SETP_GT_NPI	= 644,
    SETP_GT_U	= 645,
    SETP_GT_U_I	= 646,
    SETP_GT_U_NP	= 647,
    SETP_GT_U_NPI	= 648,
    SETP_LE	= 649,
    SETP_LE_F	= 650,
    SETP_LE_F1	= 651,
    SETP_LE_F1_NP	= 652,
    SETP_LE_F_I	= 653,
    SETP_LE_F_NP	= 654,
    SETP_LE_F_NPI	= 655,
    SETP_LE_I	= 656,
    SETP_LE_NP	= 657,
    SETP_LE_NPI	= 658,
    SETP_LE_U	= 659,
    SETP_LE_U_I	= 660,
    SETP_LE_U_NP	= 661,
    SETP_LE_U_NPI	= 662,
    SETP_LT	= 663,
    SETP_LT_F	= 664,
    SETP_LT_F1	= 665,
    SETP_LT_F1_NP	= 666,
    SETP_LT_F_I	= 667,
    SETP_LT_F_NP	= 668,
    SETP_LT_F_NPI	= 669,
    SETP_LT_I	= 670,
    SETP_LT_NP	= 671,
    SETP_LT_NPI	= 672,
    SETP_LT_U	= 673,
    SETP_LT_U_I	= 674,
    SETP_LT_U_NP	= 675,
    SETP_LT_U_NPI	= 676,
    SETP_NE	= 677,
    SETP_NE_F	= 678,
    SETP_NE_F1	= 679,
    SETP_NE_F1_NP	= 680,
    SETP_NE_F_I	= 681,
    SETP_NE_F_NP	= 682,
    SETP_NE_F_NPI	= 683,
    SETP_NE_I	= 684,
    SETP_NE_NP	= 685,
    SETP_NE_NPI	= 686,
    SHFL_BFLY	= 687,
    SHFL_BFLY_R	= 688,
    SHFL_DOWN	= 689,
    SHFL_DOWN_R	= 690,
    SHFL_IDX	= 691,
    SHFL_IDX_R	= 692,
    SHFL_UP	= 693,
    SHFL_UP_R	= 694,
    SHL	= 695,
    SHLI	= 696,
    SHLI_P	= 697,
    SHL_P	= 698,
    SHR	= 699,
    SHRI	= 700,
    SHRI_P	= 701,
    SHR_P	= 702,
    SIN_F32	= 703,
    SQRT_F32	= 704,
    SRA	= 705,
    SRAI	= 706,
    SRAI_P	= 707,
    SRA_P	= 708,
    SRD	= 709,
    ST_GLOBAL	= 710,
    ST_GLOBAL_IDX	= 711,
    ST_GLOBAL_IDX_W16	= 712,
    ST_GLOBAL_IDX_W8	= 713,
    ST_GLOBAL_SLOT	= 714,
    ST_GLOBAL_SLOT_W16	= 715,
    ST_GLOBAL_SLOT_W8	= 716,
    ST_GLOBAL_W16	= 717,
    ST_GLOBAL_W8	= 718,
    ST_LOCAL	= 719,
    ST_PRED_G	= 720,
    ST_PRED_LOCAL	= 721,
    ST_PRED_S	= 722,
    ST_SHARED	= 723,
    ST_SHARED_IDX	= 724,
    ST_SHARED_W16	= 725,
    ST_SHARED_W8	= 726,
    SUB	= 727,
    SUBI	= 728,
    SUBI_P	= 729,
    SUB_P	= 730,
    SUB_W16	= 731,
    SZ_GLOBAL_LD_S16	= 732,
    SZ_GLOBAL_LD_S16_W16	= 733,
    SZ_GLOBAL_LD_S8	= 734,
    SZ_GLOBAL_LD_S8_W16	= 735,
    SZ_GLOBAL_LD_U16	= 736,
    SZ_GLOBAL_LD_U16_W16	= 737,
    SZ_GLOBAL_LD_U8	= 738,
    SZ_GLOBAL_LD_U8_W16	= 739,
    SZ_GLOBAL_ST_16	= 740,
    SZ_GLOBAL_ST_16_W16	= 741,
    SZ_GLOBAL_ST_8	= 742,
    SZ_GLOBAL_ST_8_W16	= 743,
    SZ_SHARED_LD_S16	= 744,
    SZ_SHARED_LD_S8	= 745,
    SZ_SHARED_LD_U16	= 746,
    SZ_SHARED_LD_U8	= 747,
    SZ_SHARED_ST_16	= 748,
    SZ_SHARED_ST_8	= 749,
    UNBALLOT	= 750,
    UNPACKI	= 751,
    VOTE_ALL	= 752,
    VOTE_ANY	= 753,
    XOR	= 754,
    XORI	= 755,
    XORI_P	= 756,
    XOR_P	= 757,
    XOR_W16	= 758,
    INSTRUCTION_LIST_END = 759
  };

} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_ENUM

#ifdef GET_INSTRINFO_SCHED_ENUM
#undef GET_INSTRINFO_SCHED_ENUM
namespace llvm {

namespace CCV {
namespace Sched {
  enum {
    NoInstrModel	= 0,
    WriteCCVLane	= 1,
    RCP_F32_RCP_F32_P_RCP_U32_RSQRT_F32_SQRT_F32_SIN_F32_COS_F32_EX2_F32_LG2_F32	= 2,
    POR_PAND_PXOR_PMOV_PMOV_IMM_PSEUDO_PAND_PSEUDO_PMOV_PSEUDO_POR_PSEUDO_PXOR_MOVI_MOVI48_C_MOVI_BRA_BRA_PRED_C_BRA_PSEUDO_BRA_PRED	= 3,
    SHFL_BFLY_SHFL_BFLY_R_SHFL_DOWN_SHFL_DOWN_R_SHFL_IDX_SHFL_IDX_R_SHFL_UP_SHFL_UP_R_VOTE_ALL_VOTE_ANY_C_VOTE_ALL_C_VOTE_ANY_BALLOT_C_BALLOT_UNBALLOT	= 4,
    LD_GLOBAL_LD_GLOBAL_IDX_LD_GLOBAL_IDX_W16_LD_GLOBAL_IDX_W8_LD_GLOBAL_P_LD_GLOBAL_SLOT_LD_GLOBAL_SLOT_W16_LD_GLOBAL_SLOT_W8_LD_GLOBAL_W16_LD_GLOBAL_W8_LD_LOCAL_LD_PRED_G_LD_PRED_LOCAL_LD_PRED_S_LD_SHARED_LD_SHARED_IDX_LD_SHARED_W16_LD_SHARED_W8_C_LD_GLOBAL_C_LD_SHARED_SZ_GLOBAL_LD_S16_SZ_GLOBAL_LD_S16_W16_SZ_GLOBAL_LD_S8_SZ_GLOBAL_LD_S8_W16_SZ_GLOBAL_LD_U16_SZ_GLOBAL_LD_U16_W16_SZ_GLOBAL_LD_U8_SZ_GLOBAL_LD_U8_W16_SZ_SHARED_LD_S16_SZ_SHARED_LD_S8_SZ_SHARED_LD_U16_SZ_SHARED_LD_U8_PSEUDO_LD_PRED	= 5,
    ST_GLOBAL_ST_GLOBAL_IDX_ST_GLOBAL_IDX_W16_ST_GLOBAL_IDX_W8_ST_GLOBAL_SLOT_ST_GLOBAL_SLOT_W16_ST_GLOBAL_SLOT_W8_ST_GLOBAL_W16_ST_GLOBAL_W8_ST_LOCAL_ST_PRED_G_ST_PRED_LOCAL_ST_PRED_S_ST_SHARED_ST_SHARED_IDX_ST_SHARED_W16_ST_SHARED_W8_C_ST_GLOBAL_C_ST_SHARED_SZ_GLOBAL_ST_16_SZ_GLOBAL_ST_16_W16_SZ_GLOBAL_ST_8_SZ_GLOBAL_ST_8_W16_SZ_SHARED_ST_16_SZ_SHARED_ST_8_PSEUDO_ST_PRED	= 6,
    ATOM_ADD_F_G_ATOM_ADD_F_S_ATOM_ADD_G_ATOM_ADD_S_ATOM_AND_G_ATOM_AND_S_ATOM_EXCH_G_ATOM_EXCH_S_ATOM_MAX_S_G_ATOM_MAX_S_S_ATOM_MAX_U_G_ATOM_MAX_U_S_ATOM_MIN_S_G_ATOM_MIN_S_S_ATOM_MIN_U_G_ATOM_MIN_U_S_ATOM_OR_G_ATOM_OR_S_ATOM_XOR_G_ATOM_XOR_S_CAS_G_CAS_S_PSEUDO_CAS_G_PSEUDO_CAS_S	= 7,
    SCHED_LIST_END = 8
  };
} // end namespace Sched
} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_SCHED_ENUM

#if defined(GET_INSTRINFO_MC_DESC) || defined(GET_INSTRINFO_CTOR_DTOR)
namespace llvm {

struct CCVInstrTable {
  MCInstrDesc Insts[759];
  static_assert(alignof(MCInstrDesc) >= alignof(MCOperandInfo), "Unwanted padding between Insts and OperandInfo");
  MCOperandInfo OperandInfo[364];
  static_assert(alignof(MCOperandInfo) >= alignof(MCPhysReg), "Unwanted padding between OperandInfo and ImplicitOps");
  MCPhysReg ImplicitOps[1];
};

} // end namespace llvm
#endif // defined(GET_INSTRINFO_MC_DESC) || defined(GET_INSTRINFO_CTOR_DTOR)

#ifdef GET_INSTRINFO_MC_DESC
#undef GET_INSTRINFO_MC_DESC
namespace llvm {

static_assert(sizeof(MCOperandInfo) % sizeof(MCPhysReg) == 0);
static constexpr unsigned CCVImpOpBase = sizeof CCVInstrTable::OperandInfo / (sizeof(MCPhysReg));

extern const CCVInstrTable CCVDescs = {
  {
    { 758,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #758 = XOR_W16
    { 757,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #757 = XOR_P
    { 756,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #756 = XORI_P
    { 755,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #755 = XORI
    { 754,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #754 = XOR
    { 753,	3,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	361,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #753 = VOTE_ANY
    { 752,	3,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	361,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #752 = VOTE_ALL
    { 751,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #751 = UNPACKI
    { 750,	3,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	358,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #750 = UNBALLOT
    { 749,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #749 = SZ_SHARED_ST_8
    { 748,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #748 = SZ_SHARED_ST_16
    { 747,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #747 = SZ_SHARED_LD_U8
    { 746,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #746 = SZ_SHARED_LD_U16
    { 745,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #745 = SZ_SHARED_LD_S8
    { 744,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #744 = SZ_SHARED_LD_S16
    { 743,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #743 = SZ_GLOBAL_ST_8_W16
    { 742,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #742 = SZ_GLOBAL_ST_8
    { 741,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #741 = SZ_GLOBAL_ST_16_W16
    { 740,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #740 = SZ_GLOBAL_ST_16
    { 739,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #739 = SZ_GLOBAL_LD_U8_W16
    { 738,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #738 = SZ_GLOBAL_LD_U8
    { 737,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #737 = SZ_GLOBAL_LD_U16_W16
    { 736,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #736 = SZ_GLOBAL_LD_U16
    { 735,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #735 = SZ_GLOBAL_LD_S8_W16
    { 734,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #734 = SZ_GLOBAL_LD_S8
    { 733,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #733 = SZ_GLOBAL_LD_S16_W16
    { 732,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #732 = SZ_GLOBAL_LD_S16
    { 731,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #731 = SUB_W16
    { 730,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #730 = SUB_P
    { 729,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #729 = SUBI_P
    { 728,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #728 = SUBI
    { 727,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #727 = SUB
    { 726,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	308,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #726 = ST_SHARED_W8
    { 725,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	305,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #725 = ST_SHARED_W16
    { 724,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #724 = ST_SHARED_IDX
    { 723,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #723 = ST_SHARED
    { 722,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	311,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #722 = ST_PRED_S
    { 721,	2,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	314,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #721 = ST_PRED_LOCAL
    { 720,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	311,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #720 = ST_PRED_G
    { 719,	2,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #719 = ST_LOCAL
    { 718,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	308,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #718 = ST_GLOBAL_W8
    { 717,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	305,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #717 = ST_GLOBAL_W16
    { 716,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	300,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #716 = ST_GLOBAL_SLOT_W8
    { 715,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	295,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #715 = ST_GLOBAL_SLOT_W16
    { 714,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	290,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #714 = ST_GLOBAL_SLOT
    { 713,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	285,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #713 = ST_GLOBAL_IDX_W8
    { 712,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #712 = ST_GLOBAL_IDX_W16
    { 711,	5,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #711 = ST_GLOBAL_IDX
    { 710,	3,	0,	4,	6,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #710 = ST_GLOBAL
    { 709,	2,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::Rematerializable)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #709 = SRD
    { 708,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #708 = SRA_P
    { 707,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #707 = SRAI_P
    { 706,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #706 = SRAI
    { 705,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #705 = SRA
    { 704,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #704 = SQRT_F32
    { 703,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #703 = SIN_F32
    { 702,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #702 = SHR_P
    { 701,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #701 = SHRI_P
    { 700,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #700 = SHRI
    { 699,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #699 = SHR
    { 698,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #698 = SHL_P
    { 697,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #697 = SHLI_P
    { 696,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #696 = SHLI
    { 695,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #695 = SHL
    { 694,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	354,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #694 = SHFL_UP_R
    { 693,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #693 = SHFL_UP
    { 692,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	354,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #692 = SHFL_IDX_R
    { 691,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #691 = SHFL_IDX
    { 690,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	354,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #690 = SHFL_DOWN_R
    { 689,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #689 = SHFL_DOWN
    { 688,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	354,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #688 = SHFL_BFLY_R
    { 687,	4,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #687 = SHFL_BFLY
    { 686,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #686 = SETP_NE_NPI
    { 685,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #685 = SETP_NE_NP
    { 684,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #684 = SETP_NE_I
    { 683,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #683 = SETP_NE_F_NPI
    { 682,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #682 = SETP_NE_F_NP
    { 681,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #681 = SETP_NE_F_I
    { 680,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #680 = SETP_NE_F1_NP
    { 679,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #679 = SETP_NE_F1
    { 678,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #678 = SETP_NE_F
    { 677,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #677 = SETP_NE
    { 676,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #676 = SETP_LT_U_NPI
    { 675,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #675 = SETP_LT_U_NP
    { 674,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #674 = SETP_LT_U_I
    { 673,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #673 = SETP_LT_U
    { 672,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #672 = SETP_LT_NPI
    { 671,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #671 = SETP_LT_NP
    { 670,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #670 = SETP_LT_I
    { 669,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #669 = SETP_LT_F_NPI
    { 668,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #668 = SETP_LT_F_NP
    { 667,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #667 = SETP_LT_F_I
    { 666,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #666 = SETP_LT_F1_NP
    { 665,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #665 = SETP_LT_F1
    { 664,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #664 = SETP_LT_F
    { 663,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #663 = SETP_LT
    { 662,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #662 = SETP_LE_U_NPI
    { 661,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #661 = SETP_LE_U_NP
    { 660,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #660 = SETP_LE_U_I
    { 659,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #659 = SETP_LE_U
    { 658,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #658 = SETP_LE_NPI
    { 657,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #657 = SETP_LE_NP
    { 656,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #656 = SETP_LE_I
    { 655,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #655 = SETP_LE_F_NPI
    { 654,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #654 = SETP_LE_F_NP
    { 653,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #653 = SETP_LE_F_I
    { 652,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #652 = SETP_LE_F1_NP
    { 651,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #651 = SETP_LE_F1
    { 650,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #650 = SETP_LE_F
    { 649,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #649 = SETP_LE
    { 648,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #648 = SETP_GT_U_NPI
    { 647,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #647 = SETP_GT_U_NP
    { 646,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #646 = SETP_GT_U_I
    { 645,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #645 = SETP_GT_U
    { 644,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #644 = SETP_GT_NPI
    { 643,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #643 = SETP_GT_NP
    { 642,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #642 = SETP_GT_I
    { 641,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #641 = SETP_GT_F_NPI
    { 640,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #640 = SETP_GT_F_NP
    { 639,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #639 = SETP_GT_F_I
    { 638,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #638 = SETP_GT_F1_NP
    { 637,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #637 = SETP_GT_F1
    { 636,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #636 = SETP_GT_F
    { 635,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #635 = SETP_GT
    { 634,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #634 = SETP_GE_U_NPI
    { 633,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #633 = SETP_GE_U_NP
    { 632,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #632 = SETP_GE_U_I
    { 631,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #631 = SETP_GE_U
    { 630,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #630 = SETP_GE_NPI
    { 629,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #629 = SETP_GE_NP
    { 628,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #628 = SETP_GE_I
    { 627,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #627 = SETP_GE_F_NPI
    { 626,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #626 = SETP_GE_F_NP
    { 625,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #625 = SETP_GE_F_I
    { 624,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #624 = SETP_GE_F1_NP
    { 623,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #623 = SETP_GE_F1
    { 622,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #622 = SETP_GE_F
    { 621,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #621 = SETP_GE
    { 620,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #620 = SETP_EQ_NPI
    { 619,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #619 = SETP_EQ_NP
    { 618,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #618 = SETP_EQ_I
    { 617,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	350,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #617 = SETP_EQ_F_NPI
    { 616,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #616 = SETP_EQ_F_NP
    { 615,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	345,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #615 = SETP_EQ_F_I
    { 614,	4,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	341,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #614 = SETP_EQ_F1_NP
    { 613,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #613 = SETP_EQ_F1
    { 612,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #612 = SETP_EQ_F
    { 611,	5,	2,	4,	1,	0,	0,	CCVImpOpBase + 0,	336,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #611 = SETP_EQ
    { 610,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #610 = SEL
    { 609,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #609 = RSQRT_F32
    { 608,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #608 = RCP_U32
    { 607,	5,	1,	6,	2,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #607 = RCP_F32_P
    { 606,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #606 = RCP_F32
    { 605,	3,	1,	2,	3,	0,	0,	CCVImpOpBase + 0,	331,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #605 = PXOR
    { 604,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #604 = PRMT
    { 603,	3,	1,	2,	3,	0,	0,	CCVImpOpBase + 0,	331,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #603 = POR
    { 602,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #602 = POPC
    { 601,	2,	1,	6,	3,	0,	0,	CCVImpOpBase + 0,	334,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #601 = PMOV_IMM
    { 600,	3,	1,	2,	3,	0,	0,	CCVImpOpBase + 0,	331,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #600 = PMOV
    { 599,	3,	1,	2,	3,	0,	0,	CCVImpOpBase + 0,	331,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #599 = PAND
    { 598,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #598 = PACKI_Z
    { 597,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	327,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #597 = PACKI
    { 596,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #596 = OR_W16
    { 595,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #595 = OR_P
    { 594,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #594 = ORI_P
    { 593,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #593 = ORI
    { 592,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #592 = OR
    { 591,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #591 = NEG
    { 590,	2,	0,	4,	1,	0,	0,	CCVImpOpBase + 0,	325,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #590 = NANOWAIT
    { 589,	2,	0,	4,	1,	0,	0,	CCVImpOpBase + 0,	325,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #589 = MWAIT
    { 588,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #588 = MUL_LO
    { 587,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #587 = MUL_HI_U_P
    { 586,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #586 = MUL_HI_U
    { 585,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #585 = MUL_HI_S_P
    { 584,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #584 = MUL_HI_S
    { 583,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #583 = MULI_P
    { 582,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #582 = MULI
    { 581,	6,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	319,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #581 = MOV_P
    { 580,	2,	1,	6,	3,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::Rematerializable)|(1ULL<<MCID::CheapAsAMove)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #580 = MOVI48
    { 579,	2,	1,	4,	3,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::Rematerializable)|(1ULL<<MCID::CheapAsAMove)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #579 = MOVI
    { 578,	3,	0,	4,	1,	0,	0,	CCVImpOpBase + 0,	316,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #578 = MONITOR
    { 577,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #577 = MIN_U_P
    { 576,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #576 = MIN_U
    { 575,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #575 = MIN_S_W16
    { 574,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #574 = MIN_S_P
    { 573,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #573 = MIN_S
    { 572,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #572 = MAX_U_P
    { 571,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #571 = MAX_U
    { 570,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #570 = MAX_S_W16
    { 569,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #569 = MAX_S_P
    { 568,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #568 = MAX_S
    { 567,	4,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	267,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #567 = MAD_ACC
    { 566,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #566 = MADLO_P
    { 565,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #565 = MADLO
    { 564,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #564 = MADHI_U
    { 563,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #563 = MADHI_S
    { 562,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #562 = LG2_F32
    { 561,	3,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	308,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #561 = LD_SHARED_W8
    { 560,	3,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	305,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #560 = LD_SHARED_W16
    { 559,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #559 = LD_SHARED_IDX
    { 558,	3,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #558 = LD_SHARED
    { 557,	3,	0,	4,	5,	0,	0,	CCVImpOpBase + 0,	311,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #557 = LD_PRED_S
    { 556,	2,	0,	4,	5,	0,	0,	CCVImpOpBase + 0,	314,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #556 = LD_PRED_LOCAL
    { 555,	3,	0,	4,	5,	0,	0,	CCVImpOpBase + 0,	311,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #555 = LD_PRED_G
    { 554,	2,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #554 = LD_LOCAL
    { 553,	3,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	308,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #553 = LD_GLOBAL_W8
    { 552,	3,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	305,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #552 = LD_GLOBAL_W16
    { 551,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	300,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #551 = LD_GLOBAL_SLOT_W8
    { 550,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	295,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #550 = LD_GLOBAL_SLOT_W16
    { 549,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	290,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #549 = LD_GLOBAL_SLOT
    { 548,	4,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #548 = LD_GLOBAL_P
    { 547,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	285,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #547 = LD_GLOBAL_IDX_W8
    { 546,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	280,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #546 = LD_GLOBAL_IDX_W16
    { 545,	5,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	275,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #545 = LD_GLOBAL_IDX
    { 544,	3,	1,	4,	5,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #544 = LD_GLOBAL
    { 543,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	271,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #543 = FSUB_W8
    { 542,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #542 = FSUB_P
    { 541,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	271,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #541 = FSUB_F1_W8
    { 540,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #540 = FSUB_F1
    { 539,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #539 = FSUB
    { 538,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #538 = FNEG_F1
    { 537,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #537 = FNEG_F0
    { 536,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	271,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #536 = FMUL_W8
    { 535,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #535 = FMUL_P
    { 534,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	271,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #534 = FMUL_F1_W8
    { 533,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #533 = FMUL_F1
    { 532,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #532 = FMUL
    { 531,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #531 = FMIN_F1
    { 530,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #530 = FMIN
    { 529,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #529 = FMAX_F1
    { 528,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #528 = FMAX
    { 527,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #527 = FFMA_F1
    { 526,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #526 = FFMA_F0
    { 525,	4,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	267,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #525 = FFMA_ACC_F1
    { 524,	4,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	267,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #524 = FFMA_ACC_F0
    { 523,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	271,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #523 = FADD_W8
    { 522,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #522 = FADD_P
    { 521,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	271,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #521 = FADD_F1_W8
    { 520,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #520 = FADD_F1
    { 519,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #519 = FADD
    { 518,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #518 = FABS_F1
    { 517,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #517 = FABS_F0
    { 516,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #516 = EX2_F32
    { 515,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #515 = DP8_UU
    { 514,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #514 = DP8_US
    { 513,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #513 = DP8_SU
    { 512,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #512 = DP8_SS
    { 511,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #511 = DP4_UU
    { 510,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #510 = DP4_US
    { 509,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #509 = DP4_SU
    { 508,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #508 = DP4_SS
    { 507,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #507 = DP4_E5M2
    { 506,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #506 = DP4_E4M3
    { 505,	4,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	267,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #505 = DP4_ACC
    { 504,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #504 = DP2_F16
    { 503,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #503 = DP2_BF16
    { 502,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #502 = C_XORI
    { 501,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #501 = C_XOR
    { 500,	2,	1,	2,	4,	0,	0,	CCVImpOpBase + 0,	265,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #500 = C_VOTE_ANY
    { 499,	2,	1,	2,	4,	0,	0,	CCVImpOpBase + 0,	265,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #499 = C_VOTE_ALL
    { 498,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #498 = C_SUBI
    { 497,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #497 = C_SUB
    { 496,	2,	0,	2,	6,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #496 = C_ST_SHARED
    { 495,	2,	0,	2,	6,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #495 = C_ST_GLOBAL
    { 494,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #494 = C_SRAI
    { 493,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #493 = C_SRA
    { 492,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #492 = C_SHRI
    { 491,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #491 = C_SHR
    { 490,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #490 = C_SHLI
    { 489,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #489 = C_SHL
    { 488,	1,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Return)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #488 = C_RET
    { 487,	1,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #487 = C_RECONV
    { 486,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #486 = C_ORI
    { 485,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #485 = C_OR
    { 484,	2,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #484 = C_NOT
    { 483,	2,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #483 = C_NEG
    { 482,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #482 = C_MUL_LO
    { 481,	2,	1,	2,	3,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #481 = C_MOVI
    { 480,	2,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #480 = C_MOV
    { 479,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #479 = C_MIN_U
    { 478,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #478 = C_MIN_SI
    { 477,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #477 = C_MIN_S
    { 476,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #476 = C_MAX_U
    { 475,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #475 = C_MAX_SI
    { 474,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #474 = C_MAX_S
    { 473,	2,	1,	2,	5,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #473 = C_LD_SHARED
    { 472,	2,	1,	2,	5,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #472 = C_LD_GLOBAL
    { 471,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #471 = C_FMUL_F1
    { 470,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #470 = C_FMUL
    { 469,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #469 = C_FMIN
    { 468,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #468 = C_FMAX
    { 467,	1,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #467 = C_FENCE
    { 466,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #466 = C_FADD_F1
    { 465,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #465 = C_FADD
    { 464,	1,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #464 = C_EXIT
    { 463,	2,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #463 = C_CHWIDTH
    { 462,	1,	0,	2,	1,	0,	1,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Call)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #462 = C_CALL
    { 461,	1,	0,	2,	3,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Branch)|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #461 = C_BRA
    { 460,	1,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #460 = C_BAR_WAIT
    { 459,	1,	0,	2,	1,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #459 = C_BAR_ARRIVE
    { 458,	2,	1,	2,	4,	0,	0,	CCVImpOpBase + 0,	263,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #458 = C_BALLOT
    { 457,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #457 = C_ANDN
    { 456,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #456 = C_ANDI
    { 455,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #455 = C_AND
    { 454,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	260,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #454 = C_ADDI
    { 453,	3,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	257,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #453 = C_ADD
    { 452,	2,	1,	2,	1,	0,	0,	CCVImpOpBase + 0,	255,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #452 = C_ABS
    { 451,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #451 = CVT_U32_F32_P
    { 450,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #450 = CVT_U32_F32
    { 449,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	235,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #449 = CVT_SEXT
    { 448,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #448 = CVT_S32_F32_P
    { 447,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #447 = CVT_S32_F32
    { 446,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #446 = CVT_F32_U32_P
    { 445,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #445 = CVT_F32_U32
    { 444,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #444 = CVT_F32_S32_P
    { 443,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #443 = CVT_F32_S32
    { 442,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #442 = CVT_D3_S3_R0_P
    { 441,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #441 = CVT_D3_S3_R0
    { 440,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #440 = CVT_D3_S2_R0_P
    { 439,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #439 = CVT_D3_S2_R0
    { 438,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #438 = CVT_D3_S1_R3_P
    { 437,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #437 = CVT_D3_S1_R3
    { 436,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #436 = CVT_D3_S1_R2_P
    { 435,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #435 = CVT_D3_S1_R2
    { 434,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #434 = CVT_D3_S1_R1_P
    { 433,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #433 = CVT_D3_S1_R1
    { 432,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #432 = CVT_D3_S1_R0_P
    { 431,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #431 = CVT_D3_S1_R0
    { 430,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #430 = CVT_D3_S0_R3_P
    { 429,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #429 = CVT_D3_S0_R3
    { 428,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #428 = CVT_D3_S0_R2_P
    { 427,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #427 = CVT_D3_S0_R2
    { 426,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #426 = CVT_D3_S0_R0_P
    { 425,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #425 = CVT_D3_S0_R0
    { 424,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #424 = CVT_D2_S3_R0_P
    { 423,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #423 = CVT_D2_S3_R0
    { 422,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #422 = CVT_D2_S1_R3_P
    { 421,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #421 = CVT_D2_S1_R3
    { 420,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #420 = CVT_D2_S1_R2_P
    { 419,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #419 = CVT_D2_S1_R2
    { 418,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #418 = CVT_D2_S1_R1_P
    { 417,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #417 = CVT_D2_S1_R1
    { 416,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #416 = CVT_D2_S1_R0_P
    { 415,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #415 = CVT_D2_S1_R0
    { 414,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #414 = CVT_D2_S0_R3_P
    { 413,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #413 = CVT_D2_S0_R3
    { 412,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #412 = CVT_D2_S0_R2_P
    { 411,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #411 = CVT_D2_S0_R2
    { 410,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #410 = CVT_D2_S0_R0_P
    { 409,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #409 = CVT_D2_S0_R0
    { 408,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #408 = CVT_D1_S3_R3_P
    { 407,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #407 = CVT_D1_S3_R3
    { 406,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #406 = CVT_D1_S3_R2_P
    { 405,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #405 = CVT_D1_S3_R2
    { 404,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #404 = CVT_D1_S3_R1_P
    { 403,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #403 = CVT_D1_S3_R1
    { 402,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #402 = CVT_D1_S3_R0_P
    { 401,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #401 = CVT_D1_S3_R0
    { 400,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #400 = CVT_D1_S2_R3_P
    { 399,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #399 = CVT_D1_S2_R3
    { 398,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #398 = CVT_D1_S2_R2_P
    { 397,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #397 = CVT_D1_S2_R2
    { 396,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #396 = CVT_D1_S2_R1_P
    { 395,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #395 = CVT_D1_S2_R1
    { 394,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #394 = CVT_D1_S2_R0_P
    { 393,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #393 = CVT_D1_S2_R0
    { 392,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #392 = CVT_D1_S1_R3_P
    { 391,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #391 = CVT_D1_S1_R3
    { 390,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #390 = CVT_D1_S1_R2_P
    { 389,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #389 = CVT_D1_S1_R2
    { 388,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #388 = CVT_D1_S1_R1_P
    { 387,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #387 = CVT_D1_S1_R1
    { 386,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #386 = CVT_D1_S1_R0_P
    { 385,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #385 = CVT_D1_S1_R0
    { 384,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #384 = CVT_D1_S0_R3_P
    { 383,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #383 = CVT_D1_S0_R3
    { 382,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #382 = CVT_D1_S0_R2_P
    { 381,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #381 = CVT_D1_S0_R2
    { 380,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #380 = CVT_D1_S0_R1_P
    { 379,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #379 = CVT_D1_S0_R1
    { 378,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	251,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #378 = CVT_D1_S0_R0_W8_32
    { 377,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #377 = CVT_D1_S0_R0_P
    { 376,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #376 = CVT_D1_S0_R0
    { 375,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #375 = CVT_D0_S3_R3_P
    { 374,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #374 = CVT_D0_S3_R3
    { 373,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #373 = CVT_D0_S3_R2_P
    { 372,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #372 = CVT_D0_S3_R2
    { 371,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #371 = CVT_D0_S3_R1_P
    { 370,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #370 = CVT_D0_S3_R1
    { 369,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #369 = CVT_D0_S2_R3_P
    { 368,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #368 = CVT_D0_S2_R3
    { 367,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #367 = CVT_D0_S2_R2_P
    { 366,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #366 = CVT_D0_S2_R2
    { 365,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #365 = CVT_D0_S2_R1_P
    { 364,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #364 = CVT_D0_S2_R1
    { 363,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #363 = CVT_D0_S1_R3_P
    { 362,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #362 = CVT_D0_S1_R3
    { 361,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #361 = CVT_D0_S1_R2_P
    { 360,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #360 = CVT_D0_S1_R2
    { 359,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #359 = CVT_D0_S1_R1_P
    { 358,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #358 = CVT_D0_S1_R1
    { 357,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	243,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #357 = CVT_D0_S1_R0_W32_8
    { 356,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	231,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #356 = CVT_D0_S1_R0_W16_8
    { 355,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #355 = CVT_D0_S1_R0_P
    { 354,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #354 = CVT_D0_S1_R0
    { 353,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #353 = CVT_D0_S0_R3_P
    { 352,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #352 = CVT_D0_S0_R3
    { 351,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #351 = CVT_D0_S0_R2_P
    { 350,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #350 = CVT_D0_S0_R2
    { 349,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #349 = CVT_D0_S0_R1_P
    { 348,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #348 = CVT_D0_S0_R1
    { 347,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	251,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #347 = CVT_D0_S0_R0_W8_32
    { 346,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	247,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #346 = CVT_D0_S0_R0_W4_32
    { 345,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	243,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #345 = CVT_D0_S0_R0_W32_8
    { 344,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	239,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #344 = CVT_D0_S0_R0_W32_4
    { 343,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	235,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #343 = CVT_D0_S0_R0_W32_16
    { 342,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	231,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #342 = CVT_D0_S0_R0_W16_8
    { 341,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	227,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #341 = CVT_D0_S0_R0_W16_32
    { 340,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #340 = CVT_D0_S0_R0_P
    { 339,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #339 = CVT_D0_S0_R0
    { 338,	4,	1,	4,	2,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #338 = COS_F32
    { 337,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #337 = CLZ
    { 336,	2,	0,	4,	1,	0,	0,	CCVImpOpBase + 0,	13,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #336 = CHWIDTH_MULTI
    { 335,	9,	2,	6,	7,	0,	0,	CCVImpOpBase + 0,	218,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #335 = CAS_S
    { 334,	9,	2,	6,	7,	0,	0,	CCVImpOpBase + 0,	218,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #334 = CAS_G
    { 333,	2,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	216,	0|(1ULL<<MCID::Call)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #333 = CALL
    { 332,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #332 = BREV
    { 331,	2,	0,	4,	3,	0,	0,	CCVImpOpBase + 0,	214,	0|(1ULL<<MCID::Branch)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #331 = BRA_PRED
    { 330,	1,	0,	4,	3,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Branch)|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #330 = BRA
    { 329,	3,	0,	4,	1,	0,	0,	CCVImpOpBase + 0,	211,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #329 = BAR_WAIT_PHASE
    { 328,	2,	0,	4,	1,	0,	0,	CCVImpOpBase + 0,	13,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #328 = BAR_INIT
    { 327,	3,	1,	4,	4,	0,	0,	CCVImpOpBase + 0,	208,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #327 = BALLOT
    { 326,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #326 = ATOM_XOR_S
    { 325,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #325 = ATOM_XOR_G
    { 324,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #324 = ATOM_OR_S
    { 323,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #323 = ATOM_OR_G
    { 322,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #322 = ATOM_MIN_U_S
    { 321,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #321 = ATOM_MIN_U_G
    { 320,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #320 = ATOM_MIN_S_S
    { 319,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #319 = ATOM_MIN_S_G
    { 318,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #318 = ATOM_MAX_U_S
    { 317,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #317 = ATOM_MAX_U_G
    { 316,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #316 = ATOM_MAX_S_S
    { 315,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #315 = ATOM_MAX_S_G
    { 314,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #314 = ATOM_EXCH_S
    { 313,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #313 = ATOM_EXCH_G
    { 312,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #312 = ATOM_AND_S
    { 311,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #311 = ATOM_AND_G
    { 310,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #310 = ATOM_ADD_S
    { 309,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #309 = ATOM_ADD_G
    { 308,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #308 = ATOM_ADD_F_S
    { 307,	6,	1,	4,	7,	0,	0,	CCVImpOpBase + 0,	202,	0|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #307 = ATOM_ADD_F_G
    { 306,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #306 = AND_W16
    { 305,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #305 = AND_P
    { 304,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #304 = ANDNI_P
    { 303,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #303 = ANDNI
    { 302,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #302 = ANDN
    { 301,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #301 = ANDI_P
    { 300,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #300 = ANDI
    { 299,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #299 = AND
    { 298,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	198,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #298 = ADD_W16
    { 297,	5,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	193,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #297 = ADD_P
    { 296,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	190,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #296 = ADDI_W16
    { 295,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	186,	0|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #295 = ADDI_P
    { 294,	3,	1,	6,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #294 = ADDI48
    { 293,	3,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	183,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #293 = ADDI
    { 292,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::Rematerializable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #292 = ADD
    { 291,	4,	1,	4,	1,	0,	0,	CCVImpOpBase + 0,	179,	0|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #291 = ABS
    { 290,	3,	1,	0,	1,	0,	0,	CCVImpOpBase + 0,	176,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #290 = PSEUDO_TRUNC16
    { 289,	3,	0,	0,	6,	0,	0,	CCVImpOpBase + 0,	154,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #289 = PSEUDO_ST_PRED
    { 288,	4,	1,	0,	1,	0,	0,	CCVImpOpBase + 0,	172,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #288 = PSEUDO_SEL
    { 287,	1,	0,	0,	1,	0,	0,	CCVImpOpBase + 0,	171,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Return)|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #287 = PSEUDO_RET
    { 286,	3,	1,	0,	3,	0,	0,	CCVImpOpBase + 0,	164,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #286 = PSEUDO_PXOR
    { 285,	1,	1,	0,	1,	0,	0,	CCVImpOpBase + 0,	171,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #285 = PSEUDO_PRIVFLOOR
    { 284,	1,	0,	0,	1,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #284 = PSEUDO_PRIVCHECK
    { 283,	3,	1,	0,	3,	0,	0,	CCVImpOpBase + 0,	164,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #283 = PSEUDO_POR
    { 282,	4,	1,	0,	3,	0,	0,	CCVImpOpBase + 0,	167,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ConvertibleTo3Addr)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #282 = PSEUDO_PMOV
    { 281,	3,	1,	0,	3,	0,	0,	CCVImpOpBase + 0,	164,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #281 = PSEUDO_PAND
    { 280,	4,	1,	0,	1,	0,	0,	CCVImpOpBase + 0,	160,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #280 = PSEUDO_PADDI
    { 279,	3,	1,	0,	1,	0,	0,	CCVImpOpBase + 0,	157,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #279 = PSEUDO_NARROW
    { 278,	3,	1,	0,	5,	0,	0,	CCVImpOpBase + 0,	154,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #278 = PSEUDO_LD_PRED
    { 277,	9,	2,	0,	7,	0,	0,	CCVImpOpBase + 0,	145,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #277 = PSEUDO_CAS_S
    { 276,	9,	2,	0,	7,	0,	0,	CCVImpOpBase + 0,	145,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #276 = PSEUDO_CAS_G
    { 275,	1,	0,	0,	1,	0,	1,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #275 = PSEUDO_CALL
    { 274,	3,	0,	0,	3,	0,	0,	CCVImpOpBase + 0,	142,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Branch)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #274 = PSEUDO_BRA_PRED
    { 273,	2,	1,	0,	1,	0,	0,	CCVImpOpBase + 0,	140,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #273 = PSEUDO_BCAST
    { 272,	2,	0,	0,	1,	0,	0,	CCVImpOpBase + 0,	21,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #272 = ADJCALLSTACKUP
    { 271,	2,	0,	0,	1,	0,	0,	CCVImpOpBase + 0,	21,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #271 = ADJCALLSTACKDOWN
    { 270,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	136,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #270 = G_UBFX
    { 269,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	136,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #269 = G_SBFX
    { 268,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #268 = G_VECREDUCE_UMIN
    { 267,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #267 = G_VECREDUCE_UMAX
    { 266,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #266 = G_VECREDUCE_SMIN
    { 265,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #265 = G_VECREDUCE_SMAX
    { 264,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #264 = G_VECREDUCE_XOR
    { 263,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #263 = G_VECREDUCE_OR
    { 262,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #262 = G_VECREDUCE_AND
    { 261,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #261 = G_VECREDUCE_MUL
    { 260,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #260 = G_VECREDUCE_ADD
    { 259,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #259 = G_VECREDUCE_FMINIMUM
    { 258,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #258 = G_VECREDUCE_FMAXIMUM
    { 257,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #257 = G_VECREDUCE_FMIN
    { 256,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #256 = G_VECREDUCE_FMAX
    { 255,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #255 = G_VECREDUCE_FMUL
    { 254,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #254 = G_VECREDUCE_FADD
    { 253,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	123,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #253 = G_VECREDUCE_SEQ_FMUL
    { 252,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	123,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #252 = G_VECREDUCE_SEQ_FADD
    { 251,	3,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	53,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #251 = G_BZERO
    { 250,	4,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	132,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #250 = G_MEMSET
    { 249,	4,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	132,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #249 = G_MEMMOVE
    { 248,	3,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	123,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #248 = G_MEMCPY_INLINE
    { 247,	4,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	132,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #247 = G_MEMCPY
    { 246,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	130,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq)|(1ULL<<MCID::Convergent), 0x0ULL },  // Inst #246 = G_WRITE_REGISTER
    { 245,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq)|(1ULL<<MCID::Convergent), 0x0ULL },  // Inst #245 = G_READ_REGISTER
    { 244,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #244 = G_STRICT_FLDEXP
    { 243,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #243 = G_STRICT_FSQRT
    { 242,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	46,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #242 = G_STRICT_FMA
    { 241,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #241 = G_STRICT_FREM
    { 240,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #240 = G_STRICT_FDIV
    { 239,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #239 = G_STRICT_FMUL
    { 238,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #238 = G_STRICT_FSUB
    { 237,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayRaiseFPException)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #237 = G_STRICT_FADD
    { 236,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #236 = G_STACKRESTORE
    { 235,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #235 = G_STACKSAVE
    { 234,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	64,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #234 = G_DYN_STACKALLOC
    { 233,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #233 = G_JUMP_TABLE
    { 232,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #232 = G_BLOCK_ADDR
    { 231,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #231 = G_ADDRSPACE_CAST
    { 230,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #230 = G_FNEARBYINT
    { 229,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #229 = G_FRINT
    { 228,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #228 = G_FFLOOR
    { 227,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #227 = G_FSQRT
    { 226,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #226 = G_FSIN
    { 225,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #225 = G_FCOS
    { 224,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #224 = G_FCEIL
    { 223,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #223 = G_BITREVERSE
    { 222,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #222 = G_BSWAP
    { 221,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #221 = G_CTPOP
    { 220,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #220 = G_CTLZ_ZERO_UNDEF
    { 219,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #219 = G_CTLZ
    { 218,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #218 = G_CTTZ_ZERO_UNDEF
    { 217,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #217 = G_CTTZ
    { 216,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	126,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #216 = G_SHUFFLE_VECTOR
    { 215,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	123,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #215 = G_EXTRACT_VECTOR_ELT
    { 214,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	119,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #214 = G_INSERT_VECTOR_ELT
    { 213,	3,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	116,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Branch)|(1ULL<<MCID::IndirectBranch)|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #213 = G_BRJT
    { 212,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Branch)|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #212 = G_BR
    { 211,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #211 = G_LLROUND
    { 210,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #210 = G_LROUND
    { 209,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #209 = G_ABS
    { 208,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #208 = G_UMAX
    { 207,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #207 = G_UMIN
    { 206,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #206 = G_SMAX
    { 205,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #205 = G_SMIN
    { 204,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #204 = G_PTRMASK
    { 203,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #203 = G_PTR_ADD
    { 202,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #202 = G_RESET_FPMODE
    { 201,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #201 = G_SET_FPMODE
    { 200,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #200 = G_GET_FPMODE
    { 199,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #199 = G_RESET_FPENV
    { 198,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #198 = G_SET_FPENV
    { 197,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #197 = G_GET_FPENV
    { 196,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #196 = G_FMAXIMUM
    { 195,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #195 = G_FMINIMUM
    { 194,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #194 = G_FMAXNUM_IEEE
    { 193,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #193 = G_FMINNUM_IEEE
    { 192,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #192 = G_FMAXNUM
    { 191,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #191 = G_FMINNUM
    { 190,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #190 = G_FCANONICALIZE
    { 189,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	93,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #189 = G_IS_FPCLASS
    { 188,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #188 = G_FCOPYSIGN
    { 187,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #187 = G_FABS
    { 186,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #186 = G_UITOFP
    { 185,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #185 = G_SITOFP
    { 184,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #184 = G_FPTOUI
    { 183,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #183 = G_FPTOSI
    { 182,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #182 = G_FPTRUNC
    { 181,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #181 = G_FPEXT
    { 180,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #180 = G_FNEG
    { 179,	3,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #179 = G_FFREXP
    { 178,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #178 = G_FLDEXP
    { 177,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #177 = G_FLOG10
    { 176,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #176 = G_FLOG2
    { 175,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #175 = G_FLOG
    { 174,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #174 = G_FEXP10
    { 173,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #173 = G_FEXP2
    { 172,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #172 = G_FEXP
    { 171,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #171 = G_FPOWI
    { 170,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #170 = G_FPOW
    { 169,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #169 = G_FREM
    { 168,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #168 = G_FDIV
    { 167,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	46,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #167 = G_FMAD
    { 166,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	46,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #166 = G_FMA
    { 165,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #165 = G_FMUL
    { 164,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #164 = G_FSUB
    { 163,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #163 = G_FADD
    { 162,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #162 = G_UDIVFIXSAT
    { 161,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #161 = G_SDIVFIXSAT
    { 160,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #160 = G_UDIVFIX
    { 159,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #159 = G_SDIVFIX
    { 158,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #158 = G_UMULFIXSAT
    { 157,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #157 = G_SMULFIXSAT
    { 156,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #156 = G_UMULFIX
    { 155,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	112,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #155 = G_SMULFIX
    { 154,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #154 = G_SSHLSAT
    { 153,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #153 = G_USHLSAT
    { 152,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #152 = G_SSUBSAT
    { 151,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #151 = G_USUBSAT
    { 150,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #150 = G_SADDSAT
    { 149,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #149 = G_UADDSAT
    { 148,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #148 = G_SMULH
    { 147,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #147 = G_UMULH
    { 146,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #146 = G_SMULO
    { 145,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #145 = G_UMULO
    { 144,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	107,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #144 = G_SSUBE
    { 143,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #143 = G_SSUBO
    { 142,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	107,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #142 = G_SADDE
    { 141,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #141 = G_SADDO
    { 140,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	107,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #140 = G_USUBE
    { 139,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #139 = G_USUBO
    { 138,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	107,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #138 = G_UADDE
    { 137,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #137 = G_UADDO
    { 136,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #136 = G_SELECT
    { 135,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	103,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #135 = G_FCMP
    { 134,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	103,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #134 = G_ICMP
    { 133,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #133 = G_ROTL
    { 132,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #132 = G_ROTR
    { 131,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	99,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #131 = G_FSHR
    { 130,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	99,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #130 = G_FSHL
    { 129,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #129 = G_ASHR
    { 128,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #128 = G_LSHR
    { 127,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	96,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #127 = G_SHL
    { 126,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #126 = G_ZEXT
    { 125,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	40,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #125 = G_SEXT_INREG
    { 124,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #124 = G_SEXT
    { 123,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	93,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #123 = G_VAARG
    { 122,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #122 = G_VASTART
    { 121,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #121 = G_FCONSTANT
    { 120,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #120 = G_CONSTANT
    { 119,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #119 = G_TRUNC
    { 118,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #118 = G_ANYEXT
    { 117,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq)|(1ULL<<MCID::Convergent), 0x0ULL },  // Inst #117 = G_INTRINSIC_CONVERGENT_W_SIDE_EFFECTS
    { 116,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq)|(1ULL<<MCID::Convergent), 0x0ULL },  // Inst #116 = G_INTRINSIC_CONVERGENT
    { 115,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #115 = G_INTRINSIC_W_SIDE_EFFECTS
    { 114,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #114 = G_INTRINSIC
    { 113,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #113 = G_INVOKE_REGION_START
    { 112,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Branch)|(1ULL<<MCID::IndirectBranch)|(1ULL<<MCID::Barrier)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #112 = G_BRINDIRECT
    { 111,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Branch)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #111 = G_BRCOND
    { 110,	4,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	89,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #110 = G_PREFETCH
    { 109,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	21,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #109 = G_FENCE
    { 108,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #108 = G_ATOMICRMW_UDEC_WRAP
    { 107,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #107 = G_ATOMICRMW_UINC_WRAP
    { 106,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #106 = G_ATOMICRMW_FMIN
    { 105,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #105 = G_ATOMICRMW_FMAX
    { 104,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #104 = G_ATOMICRMW_FSUB
    { 103,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #103 = G_ATOMICRMW_FADD
    { 102,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #102 = G_ATOMICRMW_UMIN
    { 101,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #101 = G_ATOMICRMW_UMAX
    { 100,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #100 = G_ATOMICRMW_MIN
    { 99,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #99 = G_ATOMICRMW_MAX
    { 98,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #98 = G_ATOMICRMW_XOR
    { 97,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #97 = G_ATOMICRMW_OR
    { 96,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #96 = G_ATOMICRMW_NAND
    { 95,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #95 = G_ATOMICRMW_AND
    { 94,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #94 = G_ATOMICRMW_SUB
    { 93,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #93 = G_ATOMICRMW_ADD
    { 92,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	86,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #92 = G_ATOMICRMW_XCHG
    { 91,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	82,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #91 = G_ATOMIC_CMPXCHG
    { 90,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	77,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #90 = G_ATOMIC_CMPXCHG_WITH_SUCCESS
    { 89,	5,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	72,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #89 = G_INDEXED_STORE
    { 88,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #88 = G_STORE
    { 87,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	67,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #87 = G_INDEXED_ZEXTLOAD
    { 86,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	67,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #86 = G_INDEXED_SEXTLOAD
    { 85,	5,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	67,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #85 = G_INDEXED_LOAD
    { 84,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #84 = G_ZEXTLOAD
    { 83,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #83 = G_SEXTLOAD
    { 82,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #82 = G_LOAD
    { 81,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #81 = G_READCYCLECOUNTER
    { 80,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #80 = G_INTRINSIC_ROUNDEVEN
    { 79,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #79 = G_INTRINSIC_LRINT
    { 78,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #78 = G_INTRINSIC_ROUND
    { 77,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #77 = G_INTRINSIC_TRUNC
    { 76,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	64,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #76 = G_INTRINSIC_FPTRUNC_ROUND
    { 75,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #75 = G_CONSTANT_FOLD_BARRIER
    { 74,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	62,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #74 = G_FREEZE
    { 73,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #73 = G_BITCAST
    { 72,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #72 = G_INTTOPTR
    { 71,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #71 = G_PTRTOINT
    { 70,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #70 = G_CONCAT_VECTORS
    { 69,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #69 = G_BUILD_VECTOR_TRUNC
    { 68,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #68 = G_BUILD_VECTOR
    { 67,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #67 = G_MERGE_VALUES
    { 66,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	58,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #66 = G_INSERT
    { 65,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	56,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #65 = G_UNMERGE_VALUES
    { 64,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	53,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #64 = G_EXTRACT
    { 63,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #63 = G_CONSTANT_POOL
    { 62,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #62 = G_GLOBAL_VALUE
    { 61,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	51,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #61 = G_FRAME_INDEX
    { 60,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #60 = G_PHI
    { 59,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	50,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #59 = G_IMPLICIT_DEF
    { 58,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #58 = G_XOR
    { 57,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #57 = G_OR
    { 56,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #56 = G_AND
    { 55,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	46,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #55 = G_UDIVREM
    { 54,	4,	2,	0,	0,	0,	0,	CCVImpOpBase + 0,	46,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #54 = G_SDIVREM
    { 53,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #53 = G_UREM
    { 52,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #52 = G_SREM
    { 51,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #51 = G_UDIV
    { 50,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #50 = G_SDIV
    { 49,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #49 = G_MUL
    { 48,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #48 = G_SUB
    { 47,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	43,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Commutable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #47 = G_ADD
    { 46,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	40,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #46 = G_ASSERT_ALIGN
    { 45,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	40,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #45 = G_ASSERT_ZEXT
    { 44,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	40,	0|(1ULL<<MCID::PreISelOpcode)|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #44 = G_ASSERT_SEXT
    { 43,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #43 = JUMP_TABLE_DEBUG_INFO
    { 42,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #42 = MEMBARRIER
    { 41,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #41 = ICALL_BRANCH_FUNNEL
    { 40,	3,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	37,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #40 = PATCHABLE_TYPED_EVENT_CALL
    { 39,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	35,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #39 = PATCHABLE_EVENT_CALL
    { 38,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Return)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #38 = PATCHABLE_TAIL_CALL
    { 37,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #37 = PATCHABLE_FUNCTION_EXIT
    { 36,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Return)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #36 = PATCHABLE_RET
    { 35,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #35 = PATCHABLE_FUNCTION_ENTER
    { 34,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #34 = PATCHABLE_OP
    { 33,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Branch)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::Terminator)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #33 = FAULTING_OP
    { 32,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	33,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #32 = LOCAL_ESCAPE
    { 31,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #31 = STATEPOINT
    { 30,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	30,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #30 = PREALLOCATED_ARG
    { 29,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #29 = PREALLOCATED_SETUP
    { 28,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	29,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::Rematerializable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #28 = LOAD_STACK_GUARD
    { 27,	6,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	23,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #27 = PATCHPOINT
    { 26,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::MayStore)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #26 = FENTRY_CALL
    { 25,	2,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	21,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Call)|(1ULL<<MCID::MayLoad)|(1ULL<<MCID::UsesCustomInserter)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #25 = STACKMAP
    { 24,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	19,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #24 = ARITH_FENCE
    { 23,	4,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	15,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #23 = PSEUDO_PROBE
    { 22,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #22 = LIFETIME_END
    { 21,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #21 = LIFETIME_START
    { 20,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #20 = BUNDLE
    { 19,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	13,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::CheapAsAMove)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #19 = COPY
    { 18,	2,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	13,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::CheapAsAMove)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #18 = REG_SEQUENCE
    { 17,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #17 = DBG_LABEL
    { 16,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #16 = DBG_PHI
    { 15,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #15 = DBG_INSTR_REF
    { 14,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #14 = DBG_VALUE_LIST
    { 13,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #13 = DBG_VALUE
    { 12,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	2,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::CheapAsAMove)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #12 = COPY_TO_REGCLASS
    { 11,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	9,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #11 = SUBREG_TO_REG
    { 10,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::Rematerializable)|(1ULL<<MCID::CheapAsAMove)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #10 = IMPLICIT_DEF
    { 9,	4,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	5,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #9 = INSERT_SUBREG
    { 8,	3,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	2,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #8 = EXTRACT_SUBREG
    { 7,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #7 = KILL
    { 6,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::NotDuplicable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #6 = ANNOTATION_LABEL
    { 5,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::NotDuplicable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #5 = GC_LABEL
    { 4,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::NotDuplicable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #4 = EH_LABEL
    { 3,	1,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Meta)|(1ULL<<MCID::NotDuplicable)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #3 = CFI_INSTRUCTION
    { 2,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::UnmodeledSideEffects)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #2 = INLINEASM_BR
    { 1,	0,	0,	0,	0,	0,	0,	CCVImpOpBase + 0,	1,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #1 = INLINEASM
    { 0,	1,	1,	0,	0,	0,	0,	CCVImpOpBase + 0,	0,	0|(1ULL<<MCID::Pseudo)|(1ULL<<MCID::Variadic)|(1ULL<<MCID::ExtraSrcRegAllocReq)|(1ULL<<MCID::ExtraDefRegAllocReq), 0x0ULL },  // Inst #0 = PHI
  }, {
    /* 0 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 1 */
    /* 1 */ { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 2 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 5 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, MCOI_TIED_TO(0) }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 9 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 13 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 15 */ { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 19 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, MCOI_TIED_TO(0) },
    /* 21 */ { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 23 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 29 */ { 0, 0|(1<<MCOI::LookupPtrRegClass), MCOI::OPERAND_UNKNOWN, 0 },
    /* 30 */ { 0, 0|(1<<MCOI::LookupPtrRegClass), MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 33 */ { 0, 0|(1<<MCOI::LookupPtrRegClass), MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 35 */ { 0, 0|(1<<MCOI::LookupPtrRegClass), MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 37 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { 0, 0|(1<<MCOI::LookupPtrRegClass), MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 40 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_IMM_0, 0 },
    /* 43 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 46 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 50 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 51 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 53 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_IMM_0, 0 },
    /* 56 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 58 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_IMM_0, 0 },
    /* 62 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 64 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 67 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_2, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 72 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_2, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 77 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_2, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 82 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 86 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 89 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 93 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 96 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 99 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 103 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 107 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 112 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_IMM_0, 0 },
    /* 116 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 119 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_2, 0 },
    /* 123 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_2, 0 },
    /* 126 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 130 */ { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 },
    /* 132 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_2, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_IMM_0, 0 },
    /* 136 */ { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_0, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 }, { -1, 0, MCOI::OPERAND_GENERIC_1, 0 },
    /* 140 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) },
    /* 142 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 145 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 154 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 157 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 160 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 164 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 167 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 171 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 172 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 176 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_IMMEDIATE, 0 },
    /* 179 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 183 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 186 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 190 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 193 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 198 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 202 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 208 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { -1, 0, CCVOp::OPERAND_PSRC, 0 },
    /* 211 */ { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 214 */ { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 216 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 218 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 227 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 231 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 235 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 239 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPR4RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR4RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR4RegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 243 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 247 */ { CCV::GPR4RegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 251 */ { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_EARLY_CLOBBER }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 255 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 257 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 260 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 263 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PSRC, 0 },
    /* 265 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PSRC, 0 },
    /* 267 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) },
    /* 271 */ { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 275 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 280 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 285 */ { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 290 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 295 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 300 */ { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 305 */ { CCV::GPR16RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 308 */ { CCV::GPR8RegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 311 */ { -1, 0, CCVOp::OPERAND_PMASK4, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 314 */ { -1, 0, CCVOp::OPERAND_PMASK4, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 316 */ { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 319 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 325 */ { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 327 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, MCOI_TIED_TO(0) }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 331 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PSRC, 0 }, { -1, 0, CCVOp::OPERAND_PSRC, 0 },
    /* 334 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 336 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 341 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 345 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 350 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, MCOI::OPERAND_UNKNOWN, 0 },
    /* 354 */ { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 358 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { CCV::GPRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 },
    /* 361 */ { CCV::PRRegClassID, 0, MCOI::OPERAND_REGISTER, 0 }, { -1, 0, CCVOp::OPERAND_PQUAL, 0 }, { -1, 0, CCVOp::OPERAND_PSRC, 0 },
  }, {
    /* 0 */
    /* 0 */ CCV::R14,
  }
};


#ifdef __GNUC__
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Woverlength-strings"
#endif
extern const char CCVInstrNameData[] = {
  /* 0 */ "G_FLOG10\0"
  /* 9 */ "G_FEXP10\0"
  /* 18 */ "FFMA_F0\0"
  /* 26 */ "FFMA_ACC_F0\0"
  /* 38 */ "FNEG_F0\0"
  /* 46 */ "FABS_F0\0"
  /* 54 */ "CVT_D0_S0_R0\0"
  /* 67 */ "CVT_D1_S0_R0\0"
  /* 80 */ "CVT_D2_S0_R0\0"
  /* 93 */ "CVT_D3_S0_R0\0"
  /* 106 */ "CVT_D0_S1_R0\0"
  /* 119 */ "CVT_D1_S1_R0\0"
  /* 132 */ "CVT_D2_S1_R0\0"
  /* 145 */ "CVT_D3_S1_R0\0"
  /* 158 */ "CVT_D1_S2_R0\0"
  /* 171 */ "CVT_D3_S2_R0\0"
  /* 184 */ "CVT_D1_S3_R0\0"
  /* 197 */ "CVT_D2_S3_R0\0"
  /* 210 */ "CVT_D3_S3_R0\0"
  /* 223 */ "FFMA_F1\0"
  /* 231 */ "FSUB_F1\0"
  /* 239 */ "FFMA_ACC_F1\0"
  /* 251 */ "C_FADD_F1\0"
  /* 261 */ "SETP_GE_F1\0"
  /* 272 */ "SETP_LE_F1\0"
  /* 283 */ "SETP_NE_F1\0"
  /* 294 */ "FNEG_F1\0"
  /* 302 */ "C_FMUL_F1\0"
  /* 312 */ "FMIN_F1\0"
  /* 320 */ "SETP_EQ_F1\0"
  /* 331 */ "FABS_F1\0"
  /* 339 */ "SETP_GT_F1\0"
  /* 350 */ "SETP_LT_F1\0"
  /* 361 */ "FMAX_F1\0"
  /* 369 */ "CVT_D0_S0_R1\0"
  /* 382 */ "CVT_D1_S0_R1\0"
  /* 395 */ "CVT_D0_S1_R1\0"
  /* 408 */ "CVT_D1_S1_R1\0"
  /* 421 */ "CVT_D2_S1_R1\0"
  /* 434 */ "CVT_D3_S1_R1\0"
  /* 447 */ "CVT_D0_S2_R1\0"
  /* 460 */ "CVT_D1_S2_R1\0"
  /* 473 */ "CVT_D0_S3_R1\0"
  /* 486 */ "CVT_D1_S3_R1\0"
  /* 499 */ "CVT_S32_F32\0"
  /* 511 */ "CVT_U32_F32\0"
  /* 523 */ "LG2_F32\0"
  /* 531 */ "EX2_F32\0"
  /* 539 */ "SIN_F32\0"
  /* 547 */ "RCP_F32\0"
  /* 555 */ "COS_F32\0"
  /* 563 */ "RSQRT_F32\0"
  /* 573 */ "CVT_F32_S32\0"
  /* 585 */ "CVT_F32_U32\0"
  /* 597 */ "RCP_U32\0"
  /* 605 */ "CVT_D0_S0_R0_W4_32\0"
  /* 624 */ "CVT_D0_S0_R0_W16_32\0"
  /* 644 */ "CVT_D0_S0_R0_W8_32\0"
  /* 663 */ "CVT_D1_S0_R0_W8_32\0"
  /* 682 */ "G_FLOG2\0"
  /* 690 */ "DP4_E5M2\0"
  /* 699 */ "G_FEXP2\0"
  /* 707 */ "CVT_D0_S0_R2\0"
  /* 720 */ "CVT_D1_S0_R2\0"
  /* 733 */ "CVT_D2_S0_R2\0"
  /* 746 */ "CVT_D3_S0_R2\0"
  /* 759 */ "CVT_D0_S1_R2\0"
  /* 772 */ "CVT_D1_S1_R2\0"
  /* 785 */ "CVT_D2_S1_R2\0"
  /* 798 */ "CVT_D3_S1_R2\0"
  /* 811 */ "CVT_D0_S2_R2\0"
  /* 824 */ "CVT_D1_S2_R2\0"
  /* 837 */ "CVT_D0_S3_R2\0"
  /* 850 */ "CVT_D1_S3_R2\0"
  /* 863 */ "DP4_E4M3\0"
  /* 872 */ "CVT_D0_S0_R3\0"
  /* 885 */ "CVT_D1_S0_R3\0"
  /* 898 */ "CVT_D2_S0_R3\0"
  /* 911 */ "CVT_D3_S0_R3\0"
  /* 924 */ "CVT_D0_S1_R3\0"
  /* 937 */ "CVT_D1_S1_R3\0"
  /* 950 */ "CVT_D2_S1_R3\0"
  /* 963 */ "CVT_D3_S1_R3\0"
  /* 976 */ "CVT_D0_S2_R3\0"
  /* 989 */ "CVT_D1_S2_R3\0"
  /* 1002 */ "CVT_D0_S3_R3\0"
  /* 1015 */ "CVT_D1_S3_R3\0"
  /* 1028 */ "CVT_D0_S0_R0_W32_4\0"
  /* 1047 */ "PSEUDO_TRUNC16\0"
  /* 1062 */ "DP2_BF16\0"
  /* 1071 */ "DP2_F16\0"
  /* 1079 */ "SZ_SHARED_LD_S16\0"
  /* 1096 */ "SZ_GLOBAL_LD_S16\0"
  /* 1113 */ "SZ_SHARED_LD_U16\0"
  /* 1130 */ "SZ_GLOBAL_LD_U16\0"
  /* 1147 */ "SZ_GLOBAL_LD_S16_W16\0"
  /* 1168 */ "SZ_GLOBAL_LD_U16_W16\0"
  /* 1189 */ "SZ_GLOBAL_ST_16_W16\0"
  /* 1209 */ "SZ_GLOBAL_LD_S8_W16\0"
  /* 1229 */ "SZ_GLOBAL_LD_U8_W16\0"
  /* 1249 */ "SZ_GLOBAL_ST_8_W16\0"
  /* 1268 */ "SUB_W16\0"
  /* 1276 */ "ADD_W16\0"
  /* 1284 */ "LD_SHARED_W16\0"
  /* 1298 */ "ST_SHARED_W16\0"
  /* 1312 */ "AND_W16\0"
  /* 1320 */ "ADDI_W16\0"
  /* 1329 */ "LD_GLOBAL_W16\0"
  /* 1343 */ "ST_GLOBAL_W16\0"
  /* 1357 */ "XOR_W16\0"
  /* 1365 */ "MIN_S_W16\0"
  /* 1375 */ "MAX_S_W16\0"
  /* 1385 */ "LD_GLOBAL_SLOT_W16\0"
  /* 1404 */ "ST_GLOBAL_SLOT_W16\0"
  /* 1423 */ "LD_GLOBAL_IDX_W16\0"
  /* 1441 */ "ST_GLOBAL_IDX_W16\0"
  /* 1459 */ "CVT_D0_S0_R0_W32_16\0"
  /* 1479 */ "SZ_SHARED_ST_16\0"
  /* 1495 */ "SZ_GLOBAL_ST_16\0"
  /* 1511 */ "ADDI48\0"
  /* 1518 */ "MOVI48\0"
  /* 1525 */ "SZ_SHARED_LD_S8\0"
  /* 1541 */ "SZ_GLOBAL_LD_S8\0"
  /* 1557 */ "SZ_SHARED_LD_U8\0"
  /* 1573 */ "SZ_GLOBAL_LD_U8\0"
  /* 1589 */ "FSUB_F1_W8\0"
  /* 1600 */ "FADD_F1_W8\0"
  /* 1611 */ "FMUL_F1_W8\0"
  /* 1622 */ "FSUB_W8\0"
  /* 1630 */ "FADD_W8\0"
  /* 1638 */ "LD_SHARED_W8\0"
  /* 1651 */ "ST_SHARED_W8\0"
  /* 1664 */ "LD_GLOBAL_W8\0"
  /* 1677 */ "ST_GLOBAL_W8\0"
  /* 1690 */ "FMUL_W8\0"
  /* 1698 */ "LD_GLOBAL_SLOT_W8\0"
  /* 1716 */ "ST_GLOBAL_SLOT_W8\0"
  /* 1734 */ "LD_GLOBAL_IDX_W8\0"
  /* 1751 */ "ST_GLOBAL_IDX_W8\0"
  /* 1768 */ "CVT_D0_S0_R0_W32_8\0"
  /* 1787 */ "CVT_D0_S1_R0_W32_8\0"
  /* 1806 */ "CVT_D0_S0_R0_W16_8\0"
  /* 1825 */ "CVT_D0_S1_R0_W16_8\0"
  /* 1844 */ "SZ_SHARED_ST_8\0"
  /* 1859 */ "SZ_GLOBAL_ST_8\0"
  /* 1874 */ "G_FMA\0"
  /* 1880 */ "G_STRICT_FMA\0"
  /* 1893 */ "C_BRA\0"
  /* 1899 */ "C_SRA\0"
  /* 1905 */ "G_FSUB\0"
  /* 1912 */ "G_STRICT_FSUB\0"
  /* 1926 */ "G_ATOMICRMW_FSUB\0"
  /* 1943 */ "C_SUB\0"
  /* 1949 */ "G_SUB\0"
  /* 1955 */ "G_ATOMICRMW_SUB\0"
  /* 1971 */ "DP4_ACC\0"
  /* 1979 */ "MAD_ACC\0"
  /* 1987 */ "G_INTRINSIC\0"
  /* 1999 */ "G_FPTRUNC\0"
  /* 2009 */ "G_INTRINSIC_TRUNC\0"
  /* 2027 */ "G_TRUNC\0"
  /* 2035 */ "G_BUILD_VECTOR_TRUNC\0"
  /* 2056 */ "G_DYN_STACKALLOC\0"
  /* 2073 */ "POPC\0"
  /* 2078 */ "G_FMAD\0"
  /* 2085 */ "G_INDEXED_SEXTLOAD\0"
  /* 2104 */ "G_SEXTLOAD\0"
  /* 2115 */ "G_INDEXED_ZEXTLOAD\0"
  /* 2134 */ "G_ZEXTLOAD\0"
  /* 2145 */ "G_INDEXED_LOAD\0"
  /* 2160 */ "G_LOAD\0"
  /* 2167 */ "C_FADD\0"
  /* 2174 */ "G_VECREDUCE_FADD\0"
  /* 2191 */ "G_FADD\0"
  /* 2198 */ "G_VECREDUCE_SEQ_FADD\0"
  /* 2219 */ "G_STRICT_FADD\0"
  /* 2233 */ "G_ATOMICRMW_FADD\0"
  /* 2250 */ "C_ADD\0"
  /* 2256 */ "G_VECREDUCE_ADD\0"
  /* 2272 */ "G_ADD\0"
  /* 2278 */ "G_PTR_ADD\0"
  /* 2288 */ "G_ATOMICRMW_ADD\0"
  /* 2304 */ "C_LD_SHARED\0"
  /* 2316 */ "C_ST_SHARED\0"
  /* 2328 */ "PSEUDO_BRA_PRED\0"
  /* 2344 */ "PSEUDO_LD_PRED\0"
  /* 2359 */ "PSEUDO_ST_PRED\0"
  /* 2374 */ "G_ATOMICRMW_NAND\0"
  /* 2391 */ "PSEUDO_PAND\0"
  /* 2403 */ "C_AND\0"
  /* 2409 */ "G_VECREDUCE_AND\0"
  /* 2425 */ "G_AND\0"
  /* 2431 */ "G_ATOMICRMW_AND\0"
  /* 2447 */ "LIFETIME_END\0"
  /* 2460 */ "G_BRCOND\0"
  /* 2469 */ "G_LLROUND\0"
  /* 2479 */ "G_LROUND\0"
  /* 2488 */ "G_INTRINSIC_ROUND\0"
  /* 2506 */ "G_INTRINSIC_FPTRUNC_ROUND\0"
  /* 2532 */ "LOAD_STACK_GUARD\0"
  /* 2549 */ "SRD\0"
  /* 2553 */ "PSEUDO_PROBE\0"
  /* 2566 */ "G_SSUBE\0"
  /* 2574 */ "G_USUBE\0"
  /* 2582 */ "C_FENCE\0"
  /* 2590 */ "G_FENCE\0"
  /* 2598 */ "ARITH_FENCE\0"
  /* 2610 */ "REG_SEQUENCE\0"
  /* 2623 */ "G_SADDE\0"
  /* 2631 */ "G_UADDE\0"
  /* 2639 */ "G_GET_FPMODE\0"
  /* 2652 */ "G_RESET_FPMODE\0"
  /* 2667 */ "G_SET_FPMODE\0"
  /* 2680 */ "G_FMINNUM_IEEE\0"
  /* 2695 */ "G_FMAXNUM_IEEE\0"
  /* 2710 */ "SETP_GE\0"
  /* 2718 */ "G_JUMP_TABLE\0"
  /* 2731 */ "BUNDLE\0"
  /* 2738 */ "SETP_LE\0"
  /* 2746 */ "G_MEMCPY_INLINE\0"
  /* 2762 */ "SETP_NE\0"
  /* 2770 */ "LOCAL_ESCAPE\0"
  /* 2783 */ "G_STACKRESTORE\0"
  /* 2798 */ "G_INDEXED_STORE\0"
  /* 2814 */ "G_STORE\0"
  /* 2822 */ "BAR_WAIT_PHASE\0"
  /* 2837 */ "G_BITREVERSE\0"
  /* 2850 */ "DBG_VALUE\0"
  /* 2860 */ "G_GLOBAL_VALUE\0"
  /* 2875 */ "G_STACKSAVE\0"
  /* 2887 */ "C_BAR_ARRIVE\0"
  /* 2900 */ "G_MEMMOVE\0"
  /* 2910 */ "G_FREEZE\0"
  /* 2919 */ "G_FCANONICALIZE\0"
  /* 2935 */ "G_CTLZ_ZERO_UNDEF\0"
  /* 2953 */ "G_CTTZ_ZERO_UNDEF\0"
  /* 2971 */ "G_IMPLICIT_DEF\0"
  /* 2986 */ "DBG_INSTR_REF\0"
  /* 3000 */ "SETP_GE_F\0"
  /* 3010 */ "SETP_LE_F\0"
  /* 3020 */ "SETP_NE_F\0"
  /* 3030 */ "SETP_EQ_F\0"
  /* 3040 */ "SETP_GT_F\0"
  /* 3050 */ "SETP_LT_F\0"
  /* 3060 */ "G_FNEG\0"
  /* 3067 */ "C_NEG\0"
  /* 3073 */ "EXTRACT_SUBREG\0"
  /* 3088 */ "INSERT_SUBREG\0"
  /* 3102 */ "G_SEXT_INREG\0"
  /* 3115 */ "SUBREG_TO_REG\0"
  /* 3129 */ "G_ATOMIC_CMPXCHG\0"
  /* 3146 */ "G_ATOMICRMW_XCHG\0"
  /* 3163 */ "G_FLOG\0"
  /* 3170 */ "G_VAARG\0"
  /* 3178 */ "PREALLOCATED_ARG\0"
  /* 3195 */ "ATOM_ADD_G\0"
  /* 3206 */ "LD_PRED_G\0"
  /* 3216 */ "ST_PRED_G\0"
  /* 3226 */ "ATOM_AND_G\0"
  /* 3237 */ "ATOM_ADD_F_G\0"
  /* 3250 */ "ATOM_EXCH_G\0"
  /* 3262 */ "ATOM_XOR_G\0"
  /* 3273 */ "ATOM_OR_G\0"
  /* 3283 */ "PSEUDO_CAS_G\0"
  /* 3296 */ "ATOM_MIN_S_G\0"
  /* 3309 */ "ATOM_MAX_S_G\0"
  /* 3322 */ "ATOM_MIN_U_G\0"
  /* 3335 */ "ATOM_MAX_U_G\0"
  /* 3348 */ "G_PREFETCH\0"
  /* 3359 */ "G_SMULH\0"
  /* 3367 */ "G_UMULH\0"
  /* 3375 */ "C_CHWIDTH\0"
  /* 3385 */ "C_SRAI\0"
  /* 3392 */ "C_SUBI\0"
  /* 3399 */ "PSEUDO_PADDI\0"
  /* 3412 */ "C_ADDI\0"
  /* 3419 */ "C_ANDI\0"
  /* 3426 */ "DBG_PHI\0"
  /* 3434 */ "UNPACKI\0"
  /* 3442 */ "C_SHLI\0"
  /* 3449 */ "MULI\0"
  /* 3454 */ "ANDNI\0"
  /* 3460 */ "SETP_GE_NPI\0"
  /* 3472 */ "SETP_LE_NPI\0"
  /* 3484 */ "SETP_NE_NPI\0"
  /* 3496 */ "SETP_GE_F_NPI\0"
  /* 3510 */ "SETP_LE_F_NPI\0"
  /* 3524 */ "SETP_NE_F_NPI\0"
  /* 3538 */ "SETP_EQ_F_NPI\0"
  /* 3552 */ "SETP_GT_F_NPI\0"
  /* 3566 */ "SETP_LT_F_NPI\0"
  /* 3580 */ "SETP_EQ_NPI\0"
  /* 3592 */ "SETP_GT_NPI\0"
  /* 3604 */ "SETP_LT_NPI\0"
  /* 3616 */ "SETP_GE_U_NPI\0"
  /* 3630 */ "SETP_LE_U_NPI\0"
  /* 3644 */ "SETP_GT_U_NPI\0"
  /* 3658 */ "SETP_LT_U_NPI\0"
  /* 3672 */ "C_SHRI\0"
  /* 3679 */ "C_XORI\0"
  /* 3686 */ "C_ORI\0"
  /* 3692 */ "G_FPTOSI\0"
  /* 3701 */ "C_MIN_SI\0"
  /* 3710 */ "C_MAX_SI\0"
  /* 3719 */ "CHWIDTH_MULTI\0"
  /* 3733 */ "G_FPTOUI\0"
  /* 3742 */ "C_MOVI\0"
  /* 3749 */ "G_FPOWI\0"
  /* 3757 */ "SETP_GE_I\0"
  /* 3767 */ "SETP_LE_I\0"
  /* 3777 */ "SETP_NE_I\0"
  /* 3787 */ "SETP_GE_F_I\0"
  /* 3799 */ "SETP_LE_F_I\0"
  /* 3811 */ "SETP_NE_F_I\0"
  /* 3823 */ "SETP_EQ_F_I\0"
  /* 3835 */ "SETP_GT_F_I\0"
  /* 3847 */ "SETP_LT_F_I\0"
  /* 3859 */ "SETP_EQ_I\0"
  /* 3869 */ "SETP_GT_I\0"
  /* 3879 */ "SETP_LT_I\0"
  /* 3889 */ "SETP_GE_U_I\0"
  /* 3901 */ "SETP_LE_U_I\0"
  /* 3913 */ "SETP_GT_U_I\0"
  /* 3925 */ "SETP_LT_U_I\0"
  /* 3937 */ "PSEUDO_PRIVCHECK\0"
  /* 3954 */ "G_PTRMASK\0"
  /* 3964 */ "C_LD_GLOBAL\0"
  /* 3976 */ "C_ST_GLOBAL\0"
  /* 3988 */ "LD_PRED_LOCAL\0"
  /* 4002 */ "ST_PRED_LOCAL\0"
  /* 4016 */ "LD_LOCAL\0"
  /* 4025 */ "ST_LOCAL\0"
  /* 4034 */ "GC_LABEL\0"
  /* 4043 */ "DBG_LABEL\0"
  /* 4053 */ "EH_LABEL\0"
  /* 4062 */ "ANNOTATION_LABEL\0"
  /* 4079 */ "ICALL_BRANCH_FUNNEL\0"
  /* 4099 */ "PSEUDO_SEL\0"
  /* 4110 */ "G_FSHL\0"
  /* 4117 */ "C_SHL\0"
  /* 4123 */ "G_SHL\0"
  /* 4129 */ "G_FCEIL\0"
  /* 4137 */ "C_CALL\0"
  /* 4144 */ "PATCHABLE_TAIL_CALL\0"
  /* 4164 */ "PSEUDO_CALL\0"
  /* 4176 */ "PATCHABLE_TYPED_EVENT_CALL\0"
  /* 4203 */ "PATCHABLE_EVENT_CALL\0"
  /* 4224 */ "FENTRY_CALL\0"
  /* 4236 */ "C_VOTE_ALL\0"
  /* 4247 */ "KILL\0"
  /* 4252 */ "G_CONSTANT_POOL\0"
  /* 4268 */ "G_ROTL\0"
  /* 4275 */ "C_FMUL\0"
  /* 4282 */ "G_VECREDUCE_FMUL\0"
  /* 4299 */ "G_FMUL\0"
  /* 4306 */ "G_VECREDUCE_SEQ_FMUL\0"
  /* 4327 */ "G_STRICT_FMUL\0"
  /* 4341 */ "G_VECREDUCE_MUL\0"
  /* 4357 */ "G_MUL\0"
  /* 4363 */ "G_FREM\0"
  /* 4370 */ "G_STRICT_FREM\0"
  /* 4384 */ "G_SREM\0"
  /* 4391 */ "G_UREM\0"
  /* 4398 */ "G_SDIVREM\0"
  /* 4408 */ "G_UDIVREM\0"
  /* 4418 */ "PMOV_IMM\0"
  /* 4427 */ "INLINEASM\0"
  /* 4437 */ "G_VECREDUCE_FMINIMUM\0"
  /* 4458 */ "G_FMINIMUM\0"
  /* 4469 */ "G_VECREDUCE_FMAXIMUM\0"
  /* 4490 */ "G_FMAXIMUM\0"
  /* 4501 */ "G_FMINNUM\0"
  /* 4511 */ "G_FMAXNUM\0"
  /* 4521 */ "C_ANDN\0"
  /* 4528 */ "G_INTRINSIC_ROUNDEVEN\0"
  /* 4550 */ "G_ASSERT_ALIGN\0"
  /* 4565 */ "G_FCOPYSIGN\0"
  /* 4577 */ "C_FMIN\0"
  /* 4584 */ "G_VECREDUCE_FMIN\0"
  /* 4601 */ "G_ATOMICRMW_FMIN\0"
  /* 4618 */ "G_VECREDUCE_SMIN\0"
  /* 4635 */ "G_SMIN\0"
  /* 4642 */ "G_VECREDUCE_UMIN\0"
  /* 4659 */ "G_UMIN\0"
  /* 4666 */ "G_ATOMICRMW_UMIN\0"
  /* 4683 */ "G_ATOMICRMW_MIN\0"
  /* 4699 */ "G_FSIN\0"
  /* 4706 */ "CFI_INSTRUCTION\0"
  /* 4722 */ "ADJCALLSTACKDOWN\0"
  /* 4739 */ "SHFL_DOWN\0"
  /* 4749 */ "G_SSUBO\0"
  /* 4757 */ "G_USUBO\0"
  /* 4765 */ "G_SADDO\0"
  /* 4773 */ "G_UADDO\0"
  /* 4781 */ "JUMP_TABLE_DEBUG_INFO\0"
  /* 4803 */ "MADLO\0"
  /* 4809 */ "G_SMULO\0"
  /* 4817 */ "G_UMULO\0"
  /* 4825 */ "C_MUL_LO\0"
  /* 4834 */ "G_BZERO\0"
  /* 4842 */ "STACKMAP\0"
  /* 4851 */ "G_ATOMICRMW_UDEC_WRAP\0"
  /* 4873 */ "G_ATOMICRMW_UINC_WRAP\0"
  /* 4895 */ "G_BSWAP\0"
  /* 4903 */ "G_SITOFP\0"
  /* 4912 */ "G_UITOFP\0"
  /* 4921 */ "G_FCMP\0"
  /* 4928 */ "G_ICMP\0"
  /* 4935 */ "SETP_GE_F1_NP\0"
  /* 4949 */ "SETP_LE_F1_NP\0"
  /* 4963 */ "SETP_NE_F1_NP\0"
  /* 4977 */ "SETP_EQ_F1_NP\0"
  /* 4991 */ "SETP_GT_F1_NP\0"
  /* 5005 */ "SETP_LT_F1_NP\0"
  /* 5019 */ "SETP_GE_NP\0"
  /* 5030 */ "SETP_LE_NP\0"
  /* 5041 */ "SETP_NE_NP\0"
  /* 5052 */ "SETP_GE_F_NP\0"
  /* 5065 */ "SETP_LE_F_NP\0"
  /* 5078 */ "SETP_NE_F_NP\0"
  /* 5091 */ "SETP_EQ_F_NP\0"
  /* 5104 */ "SETP_GT_F_NP\0"
  /* 5117 */ "SETP_LT_F_NP\0"
  /* 5130 */ "SETP_EQ_NP\0"
  /* 5141 */ "SETP_GT_NP\0"
  /* 5152 */ "SETP_LT_NP\0"
  /* 5163 */ "SETP_GE_U_NP\0"
  /* 5176 */ "SETP_LE_U_NP\0"
  /* 5189 */ "SETP_GT_U_NP\0"
  /* 5202 */ "SETP_LT_U_NP\0"
  /* 5215 */ "G_CTPOP\0"
  /* 5223 */ "PATCHABLE_OP\0"
  /* 5236 */ "FAULTING_OP\0"
  /* 5248 */ "ADJCALLSTACKUP\0"
  /* 5263 */ "PREALLOCATED_SETUP\0"
  /* 5282 */ "SHFL_UP\0"
  /* 5290 */ "G_FLDEXP\0"
  /* 5299 */ "G_STRICT_FLDEXP\0"
  /* 5315 */ "G_FEXP\0"
  /* 5322 */ "G_FFREXP\0"
  /* 5331 */ "CVT_D0_S0_R0_P\0"
  /* 5346 */ "CVT_D1_S0_R0_P\0"
  /* 5361 */ "CVT_D2_S0_R0_P\0"
  /* 5376 */ "CVT_D3_S0_R0_P\0"
  /* 5391 */ "CVT_D0_S1_R0_P\0"
  /* 5406 */ "CVT_D1_S1_R0_P\0"
  /* 5421 */ "CVT_D2_S1_R0_P\0"
  /* 5436 */ "CVT_D3_S1_R0_P\0"
  /* 5451 */ "CVT_D1_S2_R0_P\0"
  /* 5466 */ "CVT_D3_S2_R0_P\0"
  /* 5481 */ "CVT_D1_S3_R0_P\0"
  /* 5496 */ "CVT_D2_S3_R0_P\0"
  /* 5511 */ "CVT_D3_S3_R0_P\0"
  /* 5526 */ "CVT_D0_S0_R1_P\0"
  /* 5541 */ "CVT_D1_S0_R1_P\0"
  /* 5556 */ "CVT_D0_S1_R1_P\0"
  /* 5571 */ "CVT_D1_S1_R1_P\0"
  /* 5586 */ "CVT_D2_S1_R1_P\0"
  /* 5601 */ "CVT_D3_S1_R1_P\0"
  /* 5616 */ "CVT_D0_S2_R1_P\0"
  /* 5631 */ "CVT_D1_S2_R1_P\0"
  /* 5646 */ "CVT_D0_S3_R1_P\0"
  /* 5661 */ "CVT_D1_S3_R1_P\0"
  /* 5676 */ "CVT_S32_F32_P\0"
  /* 5690 */ "CVT_U32_F32_P\0"
  /* 5704 */ "RCP_F32_P\0"
  /* 5714 */ "CVT_F32_S32_P\0"
  /* 5728 */ "CVT_F32_U32_P\0"
  /* 5742 */ "CVT_D0_S0_R2_P\0"
  /* 5757 */ "CVT_D1_S0_R2_P\0"
  /* 5772 */ "CVT_D2_S0_R2_P\0"
  /* 5787 */ "CVT_D3_S0_R2_P\0"
  /* 5802 */ "CVT_D0_S1_R2_P\0"
  /* 5817 */ "CVT_D1_S1_R2_P\0"
  /* 5832 */ "CVT_D2_S1_R2_P\0"
  /* 5847 */ "CVT_D3_S1_R2_P\0"
  /* 5862 */ "CVT_D0_S2_R2_P\0"
  /* 5877 */ "CVT_D1_S2_R2_P\0"
  /* 5892 */ "CVT_D0_S3_R2_P\0"
  /* 5907 */ "CVT_D1_S3_R2_P\0"
  /* 5922 */ "CVT_D0_S0_R3_P\0"
  /* 5937 */ "CVT_D1_S0_R3_P\0"
  /* 5952 */ "CVT_D2_S0_R3_P\0"
  /* 5967 */ "CVT_D3_S0_R3_P\0"
  /* 5982 */ "CVT_D0_S1_R3_P\0"
  /* 5997 */ "CVT_D1_S1_R3_P\0"
  /* 6012 */ "CVT_D2_S1_R3_P\0"
  /* 6027 */ "CVT_D3_S1_R3_P\0"
  /* 6042 */ "CVT_D0_S2_R3_P\0"
  /* 6057 */ "CVT_D1_S2_R3_P\0"
  /* 6072 */ "CVT_D0_S3_R3_P\0"
  /* 6087 */ "CVT_D1_S3_R3_P\0"
  /* 6102 */ "SRA_P\0"
  /* 6108 */ "FSUB_P\0"
  /* 6115 */ "FADD_P\0"
  /* 6122 */ "AND_P\0"
  /* 6128 */ "SRAI_P\0"
  /* 6135 */ "SUBI_P\0"
  /* 6142 */ "ADDI_P\0"
  /* 6149 */ "ANDI_P\0"
  /* 6156 */ "SHLI_P\0"
  /* 6163 */ "MULI_P\0"
  /* 6170 */ "ANDNI_P\0"
  /* 6178 */ "SHRI_P\0"
  /* 6185 */ "XORI_P\0"
  /* 6192 */ "LD_GLOBAL_P\0"
  /* 6204 */ "SHL_P\0"
  /* 6210 */ "FMUL_P\0"
  /* 6217 */ "MADLO_P\0"
  /* 6225 */ "SHR_P\0"
  /* 6231 */ "XOR_P\0"
  /* 6237 */ "MUL_HI_S_P\0"
  /* 6248 */ "MIN_S_P\0"
  /* 6256 */ "MAX_S_P\0"
  /* 6264 */ "MUL_HI_U_P\0"
  /* 6275 */ "MIN_U_P\0"
  /* 6283 */ "MAX_U_P\0"
  /* 6291 */ "MOV_P\0"
  /* 6297 */ "SETP_EQ\0"
  /* 6305 */ "G_BR\0"
  /* 6310 */ "INLINEASM_BR\0"
  /* 6323 */ "G_BLOCK_ADDR\0"
  /* 6336 */ "MEMBARRIER\0"
  /* 6347 */ "G_CONSTANT_FOLD_BARRIER\0"
  /* 6371 */ "PATCHABLE_FUNCTION_ENTER\0"
  /* 6396 */ "G_READCYCLECOUNTER\0"
  /* 6415 */ "G_READ_REGISTER\0"
  /* 6431 */ "G_WRITE_REGISTER\0"
  /* 6448 */ "G_ASHR\0"
  /* 6455 */ "G_FSHR\0"
  /* 6462 */ "G_LSHR\0"
  /* 6469 */ "C_SHR\0"
  /* 6475 */ "G_FFLOOR\0"
  /* 6484 */ "PSEUDO_PRIVFLOOR\0"
  /* 6501 */ "PSEUDO_POR\0"
  /* 6512 */ "G_BUILD_VECTOR\0"
  /* 6527 */ "G_SHUFFLE_VECTOR\0"
  /* 6544 */ "MONITOR\0"
  /* 6552 */ "PSEUDO_PXOR\0"
  /* 6564 */ "C_XOR\0"
  /* 6570 */ "G_VECREDUCE_XOR\0"
  /* 6586 */ "G_XOR\0"
  /* 6592 */ "G_ATOMICRMW_XOR\0"
  /* 6608 */ "C_OR\0"
  /* 6613 */ "G_VECREDUCE_OR\0"
  /* 6628 */ "G_OR\0"
  /* 6633 */ "G_ATOMICRMW_OR\0"
  /* 6648 */ "G_ROTR\0"
  /* 6655 */ "G_INTTOPTR\0"
  /* 6666 */ "SHFL_DOWN_R\0"
  /* 6678 */ "SHFL_UP_R\0"
  /* 6688 */ "SHFL_IDX_R\0"
  /* 6699 */ "SHFL_BFLY_R\0"
  /* 6711 */ "G_FABS\0"
  /* 6718 */ "C_ABS\0"
  /* 6724 */ "G_ABS\0"
  /* 6730 */ "G_UNMERGE_VALUES\0"
  /* 6747 */ "G_MERGE_VALUES\0"
  /* 6762 */ "G_FCOS\0"
  /* 6769 */ "G_CONCAT_VECTORS\0"
  /* 6786 */ "COPY_TO_REGCLASS\0"
  /* 6803 */ "G_IS_FPCLASS\0"
  /* 6816 */ "G_ATOMIC_CMPXCHG_WITH_SUCCESS\0"
  /* 6846 */ "DP4_SS\0"
  /* 6853 */ "DP8_SS\0"
  /* 6860 */ "G_INTRINSIC_W_SIDE_EFFECTS\0"
  /* 6887 */ "G_INTRINSIC_CONVERGENT_W_SIDE_EFFECTS\0"
  /* 6925 */ "DP4_US\0"
  /* 6932 */ "DP8_US\0"
  /* 6939 */ "ATOM_ADD_S\0"
  /* 6950 */ "LD_PRED_S\0"
  /* 6960 */ "ST_PRED_S\0"
  /* 6970 */ "ATOM_AND_S\0"
  /* 6981 */ "ATOM_ADD_F_S\0"
  /* 6994 */ "ATOM_EXCH_S\0"
  /* 7006 */ "MADHI_S\0"
  /* 7014 */ "MUL_HI_S\0"
  /* 7023 */ "C_MIN_S\0"
  /* 7031 */ "ATOM_XOR_S\0"
  /* 7042 */ "ATOM_OR_S\0"
  /* 7052 */ "PSEUDO_CAS_S\0"
  /* 7065 */ "ATOM_MIN_S_S\0"
  /* 7078 */ "ATOM_MAX_S_S\0"
  /* 7091 */ "ATOM_MIN_U_S\0"
  /* 7104 */ "ATOM_MAX_U_S\0"
  /* 7117 */ "C_MAX_S\0"
  /* 7125 */ "G_SSUBSAT\0"
  /* 7135 */ "G_USUBSAT\0"
  /* 7145 */ "G_SADDSAT\0"
  /* 7155 */ "G_UADDSAT\0"
  /* 7165 */ "G_SSHLSAT\0"
  /* 7175 */ "G_USHLSAT\0"
  /* 7185 */ "G_SMULFIXSAT\0"
  /* 7198 */ "G_UMULFIXSAT\0"
  /* 7211 */ "G_SDIVFIXSAT\0"
  /* 7224 */ "G_UDIVFIXSAT\0"
  /* 7237 */ "G_EXTRACT\0"
  /* 7247 */ "G_SELECT\0"
  /* 7256 */ "G_BRINDIRECT\0"
  /* 7269 */ "C_RET\0"
  /* 7275 */ "PATCHABLE_RET\0"
  /* 7289 */ "PSEUDO_RET\0"
  /* 7300 */ "G_MEMSET\0"
  /* 7309 */ "SETP_GT\0"
  /* 7317 */ "MWAIT\0"
  /* 7323 */ "NANOWAIT\0"
  /* 7332 */ "C_BAR_WAIT\0"
  /* 7343 */ "BAR_INIT\0"
  /* 7352 */ "C_EXIT\0"
  /* 7359 */ "PATCHABLE_FUNCTION_EXIT\0"
  /* 7383 */ "G_BRJT\0"
  /* 7390 */ "G_EXTRACT_VECTOR_ELT\0"
  /* 7411 */ "G_INSERT_VECTOR_ELT\0"
  /* 7431 */ "SETP_LT\0"
  /* 7439 */ "PRMT\0"
  /* 7444 */ "G_FCONSTANT\0"
  /* 7456 */ "G_CONSTANT\0"
  /* 7467 */ "G_INTRINSIC_CONVERGENT\0"
  /* 7490 */ "STATEPOINT\0"
  /* 7501 */ "PATCHPOINT\0"
  /* 7512 */ "G_PTRTOINT\0"
  /* 7523 */ "G_FRINT\0"
  /* 7531 */ "G_INTRINSIC_LRINT\0"
  /* 7549 */ "G_FNEARBYINT\0"
  /* 7562 */ "UNBALLOT\0"
  /* 7571 */ "C_BALLOT\0"
  /* 7580 */ "LD_GLOBAL_SLOT\0"
  /* 7595 */ "ST_GLOBAL_SLOT\0"
  /* 7610 */ "C_NOT\0"
  /* 7616 */ "G_VASTART\0"
  /* 7626 */ "LIFETIME_START\0"
  /* 7641 */ "G_INVOKE_REGION_START\0"
  /* 7663 */ "G_INSERT\0"
  /* 7672 */ "G_FSQRT\0"
  /* 7680 */ "G_STRICT_FSQRT\0"
  /* 7695 */ "PSEUDO_BCAST\0"
  /* 7708 */ "G_BITCAST\0"
  /* 7718 */ "G_ADDRSPACE_CAST\0"
  /* 7735 */ "DBG_VALUE_LIST\0"
  /* 7750 */ "G_FPEXT\0"
  /* 7758 */ "G_SEXT\0"
  /* 7765 */ "G_ASSERT_SEXT\0"
  /* 7779 */ "CVT_SEXT\0"
  /* 7788 */ "G_ANYEXT\0"
  /* 7797 */ "G_ZEXT\0"
  /* 7804 */ "G_ASSERT_ZEXT\0"
  /* 7818 */ "DP4_SU\0"
  /* 7825 */ "DP8_SU\0"
  /* 7832 */ "DP4_UU\0"
  /* 7839 */ "DP8_UU\0"
  /* 7846 */ "SETP_GE_U\0"
  /* 7856 */ "SETP_LE_U\0"
  /* 7866 */ "MADHI_U\0"
  /* 7874 */ "MUL_HI_U\0"
  /* 7883 */ "C_MIN_U\0"
  /* 7891 */ "SETP_GT_U\0"
  /* 7901 */ "SETP_LT_U\0"
  /* 7911 */ "C_MAX_U\0"
  /* 7919 */ "BREV\0"
  /* 7924 */ "G_FDIV\0"
  /* 7931 */ "G_STRICT_FDIV\0"
  /* 7945 */ "G_SDIV\0"
  /* 7952 */ "G_UDIV\0"
  /* 7959 */ "G_GET_FPENV\0"
  /* 7971 */ "G_RESET_FPENV\0"
  /* 7985 */ "G_SET_FPENV\0"
  /* 7997 */ "C_RECONV\0"
  /* 8006 */ "PSEUDO_PMOV\0"
  /* 8018 */ "C_MOV\0"
  /* 8024 */ "G_FPOW\0"
  /* 8031 */ "PSEUDO_NARROW\0"
  /* 8045 */ "C_FMAX\0"
  /* 8052 */ "G_VECREDUCE_FMAX\0"
  /* 8069 */ "G_ATOMICRMW_FMAX\0"
  /* 8086 */ "G_VECREDUCE_SMAX\0"
  /* 8103 */ "G_SMAX\0"
  /* 8110 */ "G_VECREDUCE_UMAX\0"
  /* 8127 */ "G_UMAX\0"
  /* 8134 */ "G_ATOMICRMW_UMAX\0"
  /* 8151 */ "G_ATOMICRMW_MAX\0"
  /* 8167 */ "LD_SHARED_IDX\0"
  /* 8181 */ "ST_SHARED_IDX\0"
  /* 8195 */ "LD_GLOBAL_IDX\0"
  /* 8209 */ "ST_GLOBAL_IDX\0"
  /* 8223 */ "SHFL_IDX\0"
  /* 8232 */ "G_FRAME_INDEX\0"
  /* 8246 */ "G_SBFX\0"
  /* 8253 */ "G_UBFX\0"
  /* 8260 */ "G_SMULFIX\0"
  /* 8270 */ "G_UMULFIX\0"
  /* 8280 */ "G_SDIVFIX\0"
  /* 8290 */ "G_UDIVFIX\0"
  /* 8300 */ "SHFL_BFLY\0"
  /* 8310 */ "C_VOTE_ANY\0"
  /* 8321 */ "G_MEMCPY\0"
  /* 8330 */ "COPY\0"
  /* 8335 */ "CLZ\0"
  /* 8339 */ "G_CTLZ\0"
  /* 8346 */ "G_CTTZ\0"
  /* 8353 */ "PACKI_Z\0"
};
#ifdef __GNUC__
#pragma GCC diagnostic pop
#endif

extern const unsigned CCVInstrNameIndices[] = {
    3430U, 4427U, 6310U, 4706U, 4053U, 4034U, 4062U, 4247U, 
    3073U, 3088U, 2973U, 3115U, 6786U, 2850U, 7735U, 2986U, 
    3426U, 4043U, 2610U, 8330U, 2731U, 7626U, 2447U, 2553U, 
    2598U, 4842U, 4224U, 7501U, 2532U, 5263U, 3178U, 7490U, 
    2770U, 5236U, 5223U, 6371U, 7275U, 7359U, 4144U, 4203U, 
    4176U, 4079U, 6336U, 4781U, 7765U, 7804U, 4550U, 2272U, 
    1949U, 4357U, 7945U, 7952U, 4384U, 4391U, 4398U, 4408U, 
    2425U, 6628U, 6586U, 2971U, 3428U, 8232U, 2860U, 4252U, 
    7237U, 6730U, 7663U, 6747U, 6512U, 2035U, 6769U, 7512U, 
    6655U, 7708U, 2910U, 6347U, 2506U, 2009U, 2488U, 7531U, 
    4528U, 6396U, 2160U, 2104U, 2134U, 2145U, 2085U, 2115U, 
    2814U, 2798U, 6816U, 3129U, 3146U, 2288U, 1955U, 2431U, 
    2374U, 6633U, 6592U, 8151U, 4683U, 8134U, 4666U, 2233U, 
    1926U, 8069U, 4601U, 4873U, 4851U, 2590U, 3348U, 2460U, 
    7256U, 7641U, 1987U, 6860U, 7467U, 6887U, 7788U, 2027U, 
    7456U, 7444U, 7616U, 3170U, 7758U, 3102U, 7797U, 4123U, 
    6462U, 6448U, 4110U, 6455U, 6648U, 4268U, 4928U, 4921U, 
    7247U, 4773U, 2631U, 4757U, 2574U, 4765U, 2623U, 4749U, 
    2566U, 4817U, 4809U, 3367U, 3359U, 7155U, 7145U, 7135U, 
    7125U, 7175U, 7165U, 8260U, 8270U, 7185U, 7198U, 8280U, 
    8290U, 7211U, 7224U, 2191U, 1905U, 4299U, 1874U, 2078U, 
    7924U, 4363U, 8024U, 3749U, 5315U, 699U, 9U, 3163U, 
    682U, 0U, 5290U, 5322U, 3060U, 7750U, 1999U, 3692U, 
    3733U, 4903U, 4912U, 6711U, 4565U, 6803U, 2919U, 4501U, 
    4511U, 2680U, 2695U, 4458U, 4490U, 7959U, 7985U, 7971U, 
    2639U, 2667U, 2652U, 2278U, 3954U, 4635U, 8103U, 4659U, 
    8127U, 6724U, 2479U, 2469U, 6305U, 7383U, 7411U, 7390U, 
    6527U, 8346U, 2953U, 8339U, 2935U, 5215U, 4895U, 2837U, 
    4129U, 6762U, 4699U, 7672U, 6475U, 7523U, 7549U, 7718U, 
    6323U, 2718U, 2056U, 2875U, 2783U, 2219U, 1912U, 4327U, 
    7931U, 4370U, 1880U, 7680U, 5299U, 6415U, 6431U, 8321U, 
    2746U, 2900U, 7300U, 4834U, 2198U, 4306U, 2174U, 4282U, 
    8052U, 4584U, 4469U, 4437U, 2256U, 4341U, 2409U, 6613U, 
    6570U, 8086U, 4618U, 8110U, 4642U, 8246U, 8253U, 4722U, 
    5248U, 7695U, 2328U, 4164U, 3283U, 7052U, 2344U, 8031U, 
    3399U, 2391U, 8006U, 6501U, 3937U, 6484U, 6552U, 7289U, 
    4099U, 2359U, 1047U, 6714U, 2170U, 3407U, 1511U, 6142U, 
    1320U, 6116U, 1276U, 2387U, 3421U, 6149U, 4523U, 3454U, 
    6170U, 6122U, 1312U, 3237U, 6981U, 3195U, 6939U, 3226U, 
    6970U, 3250U, 6994U, 3309U, 7078U, 3335U, 7104U, 3296U, 
    7065U, 3322U, 7091U, 3273U, 7042U, 3262U, 7031U, 7564U, 
    7343U, 2822U, 1895U, 2335U, 7919U, 4139U, 3290U, 7059U, 
    3719U, 8335U, 555U, 54U, 5331U, 624U, 1806U, 1459U, 
    1028U, 1768U, 605U, 644U, 369U, 5526U, 707U, 5742U, 
    872U, 5922U, 106U, 5391U, 1825U, 1787U, 395U, 5556U, 
    759U, 5802U, 924U, 5982U, 447U, 5616U, 811U, 5862U, 
    976U, 6042U, 473U, 5646U, 837U, 5892U, 1002U, 6072U, 
    67U, 5346U, 663U, 382U, 5541U, 720U, 5757U, 885U, 
    5937U, 119U, 5406U, 408U, 5571U, 772U, 5817U, 937U, 
    5997U, 158U, 5451U, 460U, 5631U, 824U, 5877U, 989U, 
    6057U, 184U, 5481U, 486U, 5661U, 850U, 5907U, 1015U, 
    6087U, 80U, 5361U, 733U, 5772U, 898U, 5952U, 132U, 
    5421U, 421U, 5586U, 785U, 5832U, 950U, 6012U, 197U, 
    5496U, 93U, 5376U, 746U, 5787U, 911U, 5967U, 145U, 
    5436U, 434U, 5601U, 798U, 5847U, 963U, 6027U, 171U, 
    5466U, 210U, 5511U, 573U, 5714U, 585U, 5728U, 499U, 
    5676U, 7779U, 511U, 5690U, 6718U, 2250U, 3412U, 2403U, 
    3419U, 4521U, 7571U, 2887U, 7332U, 1893U, 4137U, 3375U, 
    7352U, 2167U, 251U, 2582U, 8045U, 4577U, 4275U, 302U, 
    3964U, 2304U, 7117U, 3710U, 7911U, 7023U, 3701U, 7883U, 
    8018U, 3742U, 4825U, 3067U, 7610U, 6608U, 3686U, 7997U, 
    7269U, 4117U, 3442U, 6469U, 3672U, 1899U, 3385U, 3976U, 
    2316U, 1943U, 3392U, 4236U, 8310U, 6564U, 3679U, 1062U, 
    1071U, 1971U, 863U, 690U, 6846U, 7818U, 6925U, 7832U, 
    6853U, 7825U, 6932U, 7839U, 531U, 46U, 331U, 2169U, 
    253U, 1600U, 6115U, 1630U, 26U, 239U, 18U, 223U, 
    8047U, 361U, 4579U, 312U, 4277U, 304U, 1611U, 6210U, 
    1690U, 38U, 294U, 1907U, 231U, 1589U, 6108U, 1622U, 
    3966U, 8195U, 1423U, 1734U, 6192U, 7580U, 1385U, 1698U, 
    1329U, 1664U, 4016U, 3206U, 3988U, 6950U, 2306U, 8167U, 
    1284U, 1638U, 523U, 7006U, 7866U, 4803U, 6217U, 1979U, 
    7119U, 6256U, 1375U, 7913U, 6283U, 7025U, 6248U, 1365U, 
    7885U, 6275U, 6544U, 3744U, 1518U, 6291U, 3449U, 6163U, 
    7014U, 6237U, 7874U, 6264U, 4827U, 7317U, 7323U, 3063U, 
    6481U, 3682U, 6186U, 6232U, 1358U, 3436U, 8353U, 2398U, 
    8013U, 4418U, 2073U, 6508U, 7439U, 6559U, 547U, 5704U, 
    597U, 563U, 4106U, 6297U, 3030U, 320U, 4977U, 3823U, 
    5091U, 3538U, 3859U, 5130U, 3580U, 2710U, 3000U, 261U, 
    4935U, 3787U, 5052U, 3496U, 3757U, 5019U, 3460U, 7846U, 
    3889U, 5163U, 3616U, 7309U, 3040U, 339U, 4991U, 3835U, 
    5104U, 3552U, 3869U, 5141U, 3592U, 7891U, 3913U, 5189U, 
    3644U, 2738U, 3010U, 272U, 4949U, 3799U, 5065U, 3510U, 
    3767U, 5030U, 3472U, 7856U, 3901U, 5176U, 3630U, 7431U, 
    3050U, 350U, 5005U, 3847U, 5117U, 3566U, 3879U, 5152U, 
    3604U, 7901U, 3925U, 5202U, 3658U, 2762U, 3020U, 283U, 
    4963U, 3811U, 5078U, 3524U, 3777U, 5041U, 3484U, 8300U, 
    6699U, 4739U, 6666U, 8223U, 6688U, 5282U, 6678U, 4113U, 
    3444U, 6156U, 6204U, 6451U, 3674U, 6178U, 6225U, 539U, 
    564U, 1901U, 3387U, 6128U, 6102U, 2549U, 3978U, 8209U, 
    1441U, 1751U, 7595U, 1404U, 1716U, 1343U, 1677U, 4025U, 
    3216U, 4002U, 6960U, 2318U, 8181U, 1298U, 1651U, 1908U, 
    3394U, 6135U, 6109U, 1268U, 1096U, 1147U, 1541U, 1209U, 
    1130U, 1168U, 1573U, 1229U, 1495U, 1189U, 1859U, 1249U, 
    1079U, 1525U, 1113U, 1557U, 1479U, 1844U, 7562U, 3434U, 
    4238U, 8312U, 6560U, 3681U, 6185U, 6231U, 1357U, 
};

static inline void InitCCVMCInstrInfo(MCInstrInfo *II) {
  II->InitMCInstrInfo(CCVDescs.Insts, CCVInstrNameIndices, CCVInstrNameData, nullptr, nullptr, 759);
}

} // end namespace llvm
#endif // GET_INSTRINFO_MC_DESC

#ifdef GET_INSTRINFO_HEADER
#undef GET_INSTRINFO_HEADER
namespace llvm {
struct CCVGenInstrInfo : public TargetInstrInfo {
  explicit CCVGenInstrInfo(unsigned CFSetupOpcode = ~0u, unsigned CFDestroyOpcode = ~0u, unsigned CatchRetOpcode = ~0u, unsigned ReturnOpcode = ~0u);
  ~CCVGenInstrInfo() override = default;

};
} // end namespace llvm
#endif // GET_INSTRINFO_HEADER

#ifdef GET_INSTRINFO_HELPER_DECLS
#undef GET_INSTRINFO_HELPER_DECLS


#endif // GET_INSTRINFO_HELPER_DECLS

#ifdef GET_INSTRINFO_HELPERS
#undef GET_INSTRINFO_HELPERS

#endif // GET_INSTRINFO_HELPERS

#ifdef GET_INSTRINFO_CTOR_DTOR
#undef GET_INSTRINFO_CTOR_DTOR
namespace llvm {
extern const CCVInstrTable CCVDescs;
extern const unsigned CCVInstrNameIndices[];
extern const char CCVInstrNameData[];
CCVGenInstrInfo::CCVGenInstrInfo(unsigned CFSetupOpcode, unsigned CFDestroyOpcode, unsigned CatchRetOpcode, unsigned ReturnOpcode)
  : TargetInstrInfo(CFSetupOpcode, CFDestroyOpcode, CatchRetOpcode, ReturnOpcode) {
  InitMCInstrInfo(CCVDescs.Insts, CCVInstrNameIndices, CCVInstrNameData, nullptr, nullptr, 759);
}
} // end namespace llvm
#endif // GET_INSTRINFO_CTOR_DTOR

#ifdef GET_INSTRINFO_OPERAND_ENUM
#undef GET_INSTRINFO_OPERAND_ENUM
namespace llvm {
namespace CCV {
namespace OpName {
enum {
  OPERAND_LAST
};
} // end namespace OpName
} // end namespace CCV
} // end namespace llvm
#endif //GET_INSTRINFO_OPERAND_ENUM

#ifdef GET_INSTRINFO_NAMED_OPS
#undef GET_INSTRINFO_NAMED_OPS
namespace llvm {
namespace CCV {
LLVM_READONLY
int16_t getNamedOperandIdx(uint16_t Opcode, uint16_t NamedIdx) {
  return -1;
}
} // end namespace CCV
} // end namespace llvm
#endif //GET_INSTRINFO_NAMED_OPS

#ifdef GET_INSTRINFO_OPERAND_TYPES_ENUM
#undef GET_INSTRINFO_OPERAND_TYPES_ENUM
namespace llvm {
namespace CCV {
namespace OpTypes {
enum OperandType {
  brtarget8 = 0,
  brtarget18 = 1,
  brtarget21 = 2,
  calltarget17 = 3,
  f32imm = 4,
  f64imm = 5,
  i1imm = 6,
  i8imm = 7,
  i16imm = 8,
  i32imm = 9,
  i64imm = 10,
  pidx2 = 11,
  pmask4 = 12,
  pqual = 13,
  psrc = 14,
  ptype0 = 15,
  ptype1 = 16,
  ptype2 = 17,
  ptype3 = 18,
  ptype4 = 19,
  ptype5 = 20,
  simm4 = 21,
  simm8 = 22,
  simm9 = 23,
  simm10 = 24,
  simm11 = 25,
  simm13 = 26,
  simm16 = 27,
  simm17 = 28,
  simm18 = 29,
  simm21 = 30,
  srdsel = 31,
  type0 = 32,
  type1 = 33,
  type2 = 34,
  type3 = 35,
  type4 = 36,
  type5 = 37,
  uimm2 = 38,
  uimm3 = 39,
  uimm4 = 40,
  uimm5 = 41,
  uimm6 = 42,
  uimm8 = 43,
  uimm10 = 44,
  uimm16 = 45,
  uimm17 = 46,
  uimm29 = 47,
  uimm32 = 48,
  uimm33 = 49,
  untyped_imm_0 = 50,
  GPR = 51,
  GPR4 = 52,
  GPR8 = 53,
  GPR16 = 54,
  PR = 55,
  OPERAND_TYPE_LIST_END
};
} // end namespace OpTypes
} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_OPERAND_TYPES_ENUM

#ifdef GET_INSTRINFO_OPERAND_TYPE
#undef GET_INSTRINFO_OPERAND_TYPE
namespace llvm {
namespace CCV {
LLVM_READONLY
static int getOperandType(uint16_t Opcode, uint16_t OpIdx) {
  static const uint16_t Offsets[] = {
    /* PHI */
    0,
    /* INLINEASM */
    1,
    /* INLINEASM_BR */
    1,
    /* CFI_INSTRUCTION */
    1,
    /* EH_LABEL */
    2,
    /* GC_LABEL */
    3,
    /* ANNOTATION_LABEL */
    4,
    /* KILL */
    5,
    /* EXTRACT_SUBREG */
    5,
    /* INSERT_SUBREG */
    8,
    /* IMPLICIT_DEF */
    12,
    /* SUBREG_TO_REG */
    13,
    /* COPY_TO_REGCLASS */
    17,
    /* DBG_VALUE */
    20,
    /* DBG_VALUE_LIST */
    20,
    /* DBG_INSTR_REF */
    20,
    /* DBG_PHI */
    20,
    /* DBG_LABEL */
    20,
    /* REG_SEQUENCE */
    21,
    /* COPY */
    23,
    /* BUNDLE */
    25,
    /* LIFETIME_START */
    25,
    /* LIFETIME_END */
    26,
    /* PSEUDO_PROBE */
    27,
    /* ARITH_FENCE */
    31,
    /* STACKMAP */
    33,
    /* FENTRY_CALL */
    35,
    /* PATCHPOINT */
    35,
    /* LOAD_STACK_GUARD */
    41,
    /* PREALLOCATED_SETUP */
    42,
    /* PREALLOCATED_ARG */
    43,
    /* STATEPOINT */
    46,
    /* LOCAL_ESCAPE */
    46,
    /* FAULTING_OP */
    48,
    /* PATCHABLE_OP */
    49,
    /* PATCHABLE_FUNCTION_ENTER */
    49,
    /* PATCHABLE_RET */
    49,
    /* PATCHABLE_FUNCTION_EXIT */
    49,
    /* PATCHABLE_TAIL_CALL */
    49,
    /* PATCHABLE_EVENT_CALL */
    49,
    /* PATCHABLE_TYPED_EVENT_CALL */
    51,
    /* ICALL_BRANCH_FUNNEL */
    54,
    /* MEMBARRIER */
    54,
    /* JUMP_TABLE_DEBUG_INFO */
    54,
    /* G_ASSERT_SEXT */
    55,
    /* G_ASSERT_ZEXT */
    58,
    /* G_ASSERT_ALIGN */
    61,
    /* G_ADD */
    64,
    /* G_SUB */
    67,
    /* G_MUL */
    70,
    /* G_SDIV */
    73,
    /* G_UDIV */
    76,
    /* G_SREM */
    79,
    /* G_UREM */
    82,
    /* G_SDIVREM */
    85,
    /* G_UDIVREM */
    89,
    /* G_AND */
    93,
    /* G_OR */
    96,
    /* G_XOR */
    99,
    /* G_IMPLICIT_DEF */
    102,
    /* G_PHI */
    103,
    /* G_FRAME_INDEX */
    104,
    /* G_GLOBAL_VALUE */
    106,
    /* G_CONSTANT_POOL */
    108,
    /* G_EXTRACT */
    110,
    /* G_UNMERGE_VALUES */
    113,
    /* G_INSERT */
    115,
    /* G_MERGE_VALUES */
    119,
    /* G_BUILD_VECTOR */
    121,
    /* G_BUILD_VECTOR_TRUNC */
    123,
    /* G_CONCAT_VECTORS */
    125,
    /* G_PTRTOINT */
    127,
    /* G_INTTOPTR */
    129,
    /* G_BITCAST */
    131,
    /* G_FREEZE */
    133,
    /* G_CONSTANT_FOLD_BARRIER */
    135,
    /* G_INTRINSIC_FPTRUNC_ROUND */
    137,
    /* G_INTRINSIC_TRUNC */
    140,
    /* G_INTRINSIC_ROUND */
    142,
    /* G_INTRINSIC_LRINT */
    144,
    /* G_INTRINSIC_ROUNDEVEN */
    146,
    /* G_READCYCLECOUNTER */
    148,
    /* G_LOAD */
    149,
    /* G_SEXTLOAD */
    151,
    /* G_ZEXTLOAD */
    153,
    /* G_INDEXED_LOAD */
    155,
    /* G_INDEXED_SEXTLOAD */
    160,
    /* G_INDEXED_ZEXTLOAD */
    165,
    /* G_STORE */
    170,
    /* G_INDEXED_STORE */
    172,
    /* G_ATOMIC_CMPXCHG_WITH_SUCCESS */
    177,
    /* G_ATOMIC_CMPXCHG */
    182,
    /* G_ATOMICRMW_XCHG */
    186,
    /* G_ATOMICRMW_ADD */
    189,
    /* G_ATOMICRMW_SUB */
    192,
    /* G_ATOMICRMW_AND */
    195,
    /* G_ATOMICRMW_NAND */
    198,
    /* G_ATOMICRMW_OR */
    201,
    /* G_ATOMICRMW_XOR */
    204,
    /* G_ATOMICRMW_MAX */
    207,
    /* G_ATOMICRMW_MIN */
    210,
    /* G_ATOMICRMW_UMAX */
    213,
    /* G_ATOMICRMW_UMIN */
    216,
    /* G_ATOMICRMW_FADD */
    219,
    /* G_ATOMICRMW_FSUB */
    222,
    /* G_ATOMICRMW_FMAX */
    225,
    /* G_ATOMICRMW_FMIN */
    228,
    /* G_ATOMICRMW_UINC_WRAP */
    231,
    /* G_ATOMICRMW_UDEC_WRAP */
    234,
    /* G_FENCE */
    237,
    /* G_PREFETCH */
    239,
    /* G_BRCOND */
    243,
    /* G_BRINDIRECT */
    245,
    /* G_INVOKE_REGION_START */
    246,
    /* G_INTRINSIC */
    246,
    /* G_INTRINSIC_W_SIDE_EFFECTS */
    247,
    /* G_INTRINSIC_CONVERGENT */
    248,
    /* G_INTRINSIC_CONVERGENT_W_SIDE_EFFECTS */
    249,
    /* G_ANYEXT */
    250,
    /* G_TRUNC */
    252,
    /* G_CONSTANT */
    254,
    /* G_FCONSTANT */
    256,
    /* G_VASTART */
    258,
    /* G_VAARG */
    259,
    /* G_SEXT */
    262,
    /* G_SEXT_INREG */
    264,
    /* G_ZEXT */
    267,
    /* G_SHL */
    269,
    /* G_LSHR */
    272,
    /* G_ASHR */
    275,
    /* G_FSHL */
    278,
    /* G_FSHR */
    282,
    /* G_ROTR */
    286,
    /* G_ROTL */
    289,
    /* G_ICMP */
    292,
    /* G_FCMP */
    296,
    /* G_SELECT */
    300,
    /* G_UADDO */
    304,
    /* G_UADDE */
    308,
    /* G_USUBO */
    313,
    /* G_USUBE */
    317,
    /* G_SADDO */
    322,
    /* G_SADDE */
    326,
    /* G_SSUBO */
    331,
    /* G_SSUBE */
    335,
    /* G_UMULO */
    340,
    /* G_SMULO */
    344,
    /* G_UMULH */
    348,
    /* G_SMULH */
    351,
    /* G_UADDSAT */
    354,
    /* G_SADDSAT */
    357,
    /* G_USUBSAT */
    360,
    /* G_SSUBSAT */
    363,
    /* G_USHLSAT */
    366,
    /* G_SSHLSAT */
    369,
    /* G_SMULFIX */
    372,
    /* G_UMULFIX */
    376,
    /* G_SMULFIXSAT */
    380,
    /* G_UMULFIXSAT */
    384,
    /* G_SDIVFIX */
    388,
    /* G_UDIVFIX */
    392,
    /* G_SDIVFIXSAT */
    396,
    /* G_UDIVFIXSAT */
    400,
    /* G_FADD */
    404,
    /* G_FSUB */
    407,
    /* G_FMUL */
    410,
    /* G_FMA */
    413,
    /* G_FMAD */
    417,
    /* G_FDIV */
    421,
    /* G_FREM */
    424,
    /* G_FPOW */
    427,
    /* G_FPOWI */
    430,
    /* G_FEXP */
    433,
    /* G_FEXP2 */
    435,
    /* G_FEXP10 */
    437,
    /* G_FLOG */
    439,
    /* G_FLOG2 */
    441,
    /* G_FLOG10 */
    443,
    /* G_FLDEXP */
    445,
    /* G_FFREXP */
    448,
    /* G_FNEG */
    451,
    /* G_FPEXT */
    453,
    /* G_FPTRUNC */
    455,
    /* G_FPTOSI */
    457,
    /* G_FPTOUI */
    459,
    /* G_SITOFP */
    461,
    /* G_UITOFP */
    463,
    /* G_FABS */
    465,
    /* G_FCOPYSIGN */
    467,
    /* G_IS_FPCLASS */
    470,
    /* G_FCANONICALIZE */
    473,
    /* G_FMINNUM */
    475,
    /* G_FMAXNUM */
    478,
    /* G_FMINNUM_IEEE */
    481,
    /* G_FMAXNUM_IEEE */
    484,
    /* G_FMINIMUM */
    487,
    /* G_FMAXIMUM */
    490,
    /* G_GET_FPENV */
    493,
    /* G_SET_FPENV */
    494,
    /* G_RESET_FPENV */
    495,
    /* G_GET_FPMODE */
    495,
    /* G_SET_FPMODE */
    496,
    /* G_RESET_FPMODE */
    497,
    /* G_PTR_ADD */
    497,
    /* G_PTRMASK */
    500,
    /* G_SMIN */
    503,
    /* G_SMAX */
    506,
    /* G_UMIN */
    509,
    /* G_UMAX */
    512,
    /* G_ABS */
    515,
    /* G_LROUND */
    517,
    /* G_LLROUND */
    519,
    /* G_BR */
    521,
    /* G_BRJT */
    522,
    /* G_INSERT_VECTOR_ELT */
    525,
    /* G_EXTRACT_VECTOR_ELT */
    529,
    /* G_SHUFFLE_VECTOR */
    532,
    /* G_CTTZ */
    536,
    /* G_CTTZ_ZERO_UNDEF */
    538,
    /* G_CTLZ */
    540,
    /* G_CTLZ_ZERO_UNDEF */
    542,
    /* G_CTPOP */
    544,
    /* G_BSWAP */
    546,
    /* G_BITREVERSE */
    548,
    /* G_FCEIL */
    550,
    /* G_FCOS */
    552,
    /* G_FSIN */
    554,
    /* G_FSQRT */
    556,
    /* G_FFLOOR */
    558,
    /* G_FRINT */
    560,
    /* G_FNEARBYINT */
    562,
    /* G_ADDRSPACE_CAST */
    564,
    /* G_BLOCK_ADDR */
    566,
    /* G_JUMP_TABLE */
    568,
    /* G_DYN_STACKALLOC */
    570,
    /* G_STACKSAVE */
    573,
    /* G_STACKRESTORE */
    574,
    /* G_STRICT_FADD */
    575,
    /* G_STRICT_FSUB */
    578,
    /* G_STRICT_FMUL */
    581,
    /* G_STRICT_FDIV */
    584,
    /* G_STRICT_FREM */
    587,
    /* G_STRICT_FMA */
    590,
    /* G_STRICT_FSQRT */
    594,
    /* G_STRICT_FLDEXP */
    596,
    /* G_READ_REGISTER */
    599,
    /* G_WRITE_REGISTER */
    601,
    /* G_MEMCPY */
    603,
    /* G_MEMCPY_INLINE */
    607,
    /* G_MEMMOVE */
    610,
    /* G_MEMSET */
    614,
    /* G_BZERO */
    618,
    /* G_VECREDUCE_SEQ_FADD */
    621,
    /* G_VECREDUCE_SEQ_FMUL */
    624,
    /* G_VECREDUCE_FADD */
    627,
    /* G_VECREDUCE_FMUL */
    629,
    /* G_VECREDUCE_FMAX */
    631,
    /* G_VECREDUCE_FMIN */
    633,
    /* G_VECREDUCE_FMAXIMUM */
    635,
    /* G_VECREDUCE_FMINIMUM */
    637,
    /* G_VECREDUCE_ADD */
    639,
    /* G_VECREDUCE_MUL */
    641,
    /* G_VECREDUCE_AND */
    643,
    /* G_VECREDUCE_OR */
    645,
    /* G_VECREDUCE_XOR */
    647,
    /* G_VECREDUCE_SMAX */
    649,
    /* G_VECREDUCE_SMIN */
    651,
    /* G_VECREDUCE_UMAX */
    653,
    /* G_VECREDUCE_UMIN */
    655,
    /* G_SBFX */
    657,
    /* G_UBFX */
    661,
    /* ADJCALLSTACKDOWN */
    665,
    /* ADJCALLSTACKUP */
    667,
    /* PSEUDO_BCAST */
    669,
    /* PSEUDO_BRA_PRED */
    671,
    /* PSEUDO_CALL */
    674,
    /* PSEUDO_CAS_G */
    675,
    /* PSEUDO_CAS_S */
    684,
    /* PSEUDO_LD_PRED */
    693,
    /* PSEUDO_NARROW */
    696,
    /* PSEUDO_PADDI */
    699,
    /* PSEUDO_PAND */
    703,
    /* PSEUDO_PMOV */
    706,
    /* PSEUDO_POR */
    710,
    /* PSEUDO_PRIVCHECK */
    713,
    /* PSEUDO_PRIVFLOOR */
    714,
    /* PSEUDO_PXOR */
    715,
    /* PSEUDO_RET */
    718,
    /* PSEUDO_SEL */
    719,
    /* PSEUDO_ST_PRED */
    723,
    /* PSEUDO_TRUNC16 */
    726,
    /* ABS */
    729,
    /* ADD */
    733,
    /* ADDI */
    737,
    /* ADDI48 */
    740,
    /* ADDI_P */
    743,
    /* ADDI_W16 */
    747,
    /* ADD_P */
    750,
    /* ADD_W16 */
    755,
    /* AND */
    759,
    /* ANDI */
    763,
    /* ANDI_P */
    766,
    /* ANDN */
    770,
    /* ANDNI */
    774,
    /* ANDNI_P */
    777,
    /* AND_P */
    781,
    /* AND_W16 */
    786,
    /* ATOM_ADD_F_G */
    790,
    /* ATOM_ADD_F_S */
    796,
    /* ATOM_ADD_G */
    802,
    /* ATOM_ADD_S */
    808,
    /* ATOM_AND_G */
    814,
    /* ATOM_AND_S */
    820,
    /* ATOM_EXCH_G */
    826,
    /* ATOM_EXCH_S */
    832,
    /* ATOM_MAX_S_G */
    838,
    /* ATOM_MAX_S_S */
    844,
    /* ATOM_MAX_U_G */
    850,
    /* ATOM_MAX_U_S */
    856,
    /* ATOM_MIN_S_G */
    862,
    /* ATOM_MIN_S_S */
    868,
    /* ATOM_MIN_U_G */
    874,
    /* ATOM_MIN_U_S */
    880,
    /* ATOM_OR_G */
    886,
    /* ATOM_OR_S */
    892,
    /* ATOM_XOR_G */
    898,
    /* ATOM_XOR_S */
    904,
    /* BALLOT */
    910,
    /* BAR_INIT */
    913,
    /* BAR_WAIT_PHASE */
    915,
    /* BRA */
    918,
    /* BRA_PRED */
    919,
    /* BREV */
    921,
    /* CALL */
    925,
    /* CAS_G */
    927,
    /* CAS_S */
    936,
    /* CHWIDTH_MULTI */
    945,
    /* CLZ */
    947,
    /* COS_F32 */
    951,
    /* CVT_D0_S0_R0 */
    955,
    /* CVT_D0_S0_R0_P */
    959,
    /* CVT_D0_S0_R0_W16_32 */
    964,
    /* CVT_D0_S0_R0_W16_8 */
    968,
    /* CVT_D0_S0_R0_W32_16 */
    972,
    /* CVT_D0_S0_R0_W32_4 */
    976,
    /* CVT_D0_S0_R0_W32_8 */
    980,
    /* CVT_D0_S0_R0_W4_32 */
    984,
    /* CVT_D0_S0_R0_W8_32 */
    988,
    /* CVT_D0_S0_R1 */
    992,
    /* CVT_D0_S0_R1_P */
    996,
    /* CVT_D0_S0_R2 */
    1001,
    /* CVT_D0_S0_R2_P */
    1005,
    /* CVT_D0_S0_R3 */
    1010,
    /* CVT_D0_S0_R3_P */
    1014,
    /* CVT_D0_S1_R0 */
    1019,
    /* CVT_D0_S1_R0_P */
    1023,
    /* CVT_D0_S1_R0_W16_8 */
    1028,
    /* CVT_D0_S1_R0_W32_8 */
    1032,
    /* CVT_D0_S1_R1 */
    1036,
    /* CVT_D0_S1_R1_P */
    1040,
    /* CVT_D0_S1_R2 */
    1045,
    /* CVT_D0_S1_R2_P */
    1049,
    /* CVT_D0_S1_R3 */
    1054,
    /* CVT_D0_S1_R3_P */
    1058,
    /* CVT_D0_S2_R1 */
    1063,
    /* CVT_D0_S2_R1_P */
    1067,
    /* CVT_D0_S2_R2 */
    1072,
    /* CVT_D0_S2_R2_P */
    1076,
    /* CVT_D0_S2_R3 */
    1081,
    /* CVT_D0_S2_R3_P */
    1085,
    /* CVT_D0_S3_R1 */
    1090,
    /* CVT_D0_S3_R1_P */
    1094,
    /* CVT_D0_S3_R2 */
    1099,
    /* CVT_D0_S3_R2_P */
    1103,
    /* CVT_D0_S3_R3 */
    1108,
    /* CVT_D0_S3_R3_P */
    1112,
    /* CVT_D1_S0_R0 */
    1117,
    /* CVT_D1_S0_R0_P */
    1121,
    /* CVT_D1_S0_R0_W8_32 */
    1126,
    /* CVT_D1_S0_R1 */
    1130,
    /* CVT_D1_S0_R1_P */
    1134,
    /* CVT_D1_S0_R2 */
    1139,
    /* CVT_D1_S0_R2_P */
    1143,
    /* CVT_D1_S0_R3 */
    1148,
    /* CVT_D1_S0_R3_P */
    1152,
    /* CVT_D1_S1_R0 */
    1157,
    /* CVT_D1_S1_R0_P */
    1161,
    /* CVT_D1_S1_R1 */
    1166,
    /* CVT_D1_S1_R1_P */
    1170,
    /* CVT_D1_S1_R2 */
    1175,
    /* CVT_D1_S1_R2_P */
    1179,
    /* CVT_D1_S1_R3 */
    1184,
    /* CVT_D1_S1_R3_P */
    1188,
    /* CVT_D1_S2_R0 */
    1193,
    /* CVT_D1_S2_R0_P */
    1197,
    /* CVT_D1_S2_R1 */
    1202,
    /* CVT_D1_S2_R1_P */
    1206,
    /* CVT_D1_S2_R2 */
    1211,
    /* CVT_D1_S2_R2_P */
    1215,
    /* CVT_D1_S2_R3 */
    1220,
    /* CVT_D1_S2_R3_P */
    1224,
    /* CVT_D1_S3_R0 */
    1229,
    /* CVT_D1_S3_R0_P */
    1233,
    /* CVT_D1_S3_R1 */
    1238,
    /* CVT_D1_S3_R1_P */
    1242,
    /* CVT_D1_S3_R2 */
    1247,
    /* CVT_D1_S3_R2_P */
    1251,
    /* CVT_D1_S3_R3 */
    1256,
    /* CVT_D1_S3_R3_P */
    1260,
    /* CVT_D2_S0_R0 */
    1265,
    /* CVT_D2_S0_R0_P */
    1269,
    /* CVT_D2_S0_R2 */
    1274,
    /* CVT_D2_S0_R2_P */
    1278,
    /* CVT_D2_S0_R3 */
    1283,
    /* CVT_D2_S0_R3_P */
    1287,
    /* CVT_D2_S1_R0 */
    1292,
    /* CVT_D2_S1_R0_P */
    1296,
    /* CVT_D2_S1_R1 */
    1301,
    /* CVT_D2_S1_R1_P */
    1305,
    /* CVT_D2_S1_R2 */
    1310,
    /* CVT_D2_S1_R2_P */
    1314,
    /* CVT_D2_S1_R3 */
    1319,
    /* CVT_D2_S1_R3_P */
    1323,
    /* CVT_D2_S3_R0 */
    1328,
    /* CVT_D2_S3_R0_P */
    1332,
    /* CVT_D3_S0_R0 */
    1337,
    /* CVT_D3_S0_R0_P */
    1341,
    /* CVT_D3_S0_R2 */
    1346,
    /* CVT_D3_S0_R2_P */
    1350,
    /* CVT_D3_S0_R3 */
    1355,
    /* CVT_D3_S0_R3_P */
    1359,
    /* CVT_D3_S1_R0 */
    1364,
    /* CVT_D3_S1_R0_P */
    1368,
    /* CVT_D3_S1_R1 */
    1373,
    /* CVT_D3_S1_R1_P */
    1377,
    /* CVT_D3_S1_R2 */
    1382,
    /* CVT_D3_S1_R2_P */
    1386,
    /* CVT_D3_S1_R3 */
    1391,
    /* CVT_D3_S1_R3_P */
    1395,
    /* CVT_D3_S2_R0 */
    1400,
    /* CVT_D3_S2_R0_P */
    1404,
    /* CVT_D3_S3_R0 */
    1409,
    /* CVT_D3_S3_R0_P */
    1413,
    /* CVT_F32_S32 */
    1418,
    /* CVT_F32_S32_P */
    1422,
    /* CVT_F32_U32 */
    1427,
    /* CVT_F32_U32_P */
    1431,
    /* CVT_S32_F32 */
    1436,
    /* CVT_S32_F32_P */
    1440,
    /* CVT_SEXT */
    1445,
    /* CVT_U32_F32 */
    1449,
    /* CVT_U32_F32_P */
    1453,
    /* C_ABS */
    1458,
    /* C_ADD */
    1460,
    /* C_ADDI */
    1463,
    /* C_AND */
    1466,
    /* C_ANDI */
    1469,
    /* C_ANDN */
    1472,
    /* C_BALLOT */
    1475,
    /* C_BAR_ARRIVE */
    1477,
    /* C_BAR_WAIT */
    1478,
    /* C_BRA */
    1479,
    /* C_CALL */
    1480,
    /* C_CHWIDTH */
    1481,
    /* C_EXIT */
    1483,
    /* C_FADD */
    1484,
    /* C_FADD_F1 */
    1487,
    /* C_FENCE */
    1490,
    /* C_FMAX */
    1491,
    /* C_FMIN */
    1494,
    /* C_FMUL */
    1497,
    /* C_FMUL_F1 */
    1500,
    /* C_LD_GLOBAL */
    1503,
    /* C_LD_SHARED */
    1505,
    /* C_MAX_S */
    1507,
    /* C_MAX_SI */
    1510,
    /* C_MAX_U */
    1513,
    /* C_MIN_S */
    1516,
    /* C_MIN_SI */
    1519,
    /* C_MIN_U */
    1522,
    /* C_MOV */
    1525,
    /* C_MOVI */
    1527,
    /* C_MUL_LO */
    1529,
    /* C_NEG */
    1532,
    /* C_NOT */
    1534,
    /* C_OR */
    1536,
    /* C_ORI */
    1539,
    /* C_RECONV */
    1542,
    /* C_RET */
    1543,
    /* C_SHL */
    1544,
    /* C_SHLI */
    1547,
    /* C_SHR */
    1550,
    /* C_SHRI */
    1553,
    /* C_SRA */
    1556,
    /* C_SRAI */
    1559,
    /* C_ST_GLOBAL */
    1562,
    /* C_ST_SHARED */
    1564,
    /* C_SUB */
    1566,
    /* C_SUBI */
    1569,
    /* C_VOTE_ALL */
    1572,
    /* C_VOTE_ANY */
    1574,
    /* C_XOR */
    1576,
    /* C_XORI */
    1579,
    /* DP2_BF16 */
    1582,
    /* DP2_F16 */
    1586,
    /* DP4_ACC */
    1590,
    /* DP4_E4M3 */
    1594,
    /* DP4_E5M2 */
    1598,
    /* DP4_SS */
    1602,
    /* DP4_SU */
    1606,
    /* DP4_US */
    1610,
    /* DP4_UU */
    1614,
    /* DP8_SS */
    1618,
    /* DP8_SU */
    1622,
    /* DP8_US */
    1626,
    /* DP8_UU */
    1630,
    /* EX2_F32 */
    1634,
    /* FABS_F0 */
    1638,
    /* FABS_F1 */
    1642,
    /* FADD */
    1646,
    /* FADD_F1 */
    1650,
    /* FADD_F1_W8 */
    1654,
    /* FADD_P */
    1658,
    /* FADD_W8 */
    1663,
    /* FFMA_ACC_F0 */
    1667,
    /* FFMA_ACC_F1 */
    1671,
    /* FFMA_F0 */
    1675,
    /* FFMA_F1 */
    1679,
    /* FMAX */
    1683,
    /* FMAX_F1 */
    1687,
    /* FMIN */
    1691,
    /* FMIN_F1 */
    1695,
    /* FMUL */
    1699,
    /* FMUL_F1 */
    1703,
    /* FMUL_F1_W8 */
    1707,
    /* FMUL_P */
    1711,
    /* FMUL_W8 */
    1716,
    /* FNEG_F0 */
    1720,
    /* FNEG_F1 */
    1724,
    /* FSUB */
    1728,
    /* FSUB_F1 */
    1732,
    /* FSUB_F1_W8 */
    1736,
    /* FSUB_P */
    1740,
    /* FSUB_W8 */
    1745,
    /* LD_GLOBAL */
    1749,
    /* LD_GLOBAL_IDX */
    1752,
    /* LD_GLOBAL_IDX_W16 */
    1757,
    /* LD_GLOBAL_IDX_W8 */
    1762,
    /* LD_GLOBAL_P */
    1767,
    /* LD_GLOBAL_SLOT */
    1771,
    /* LD_GLOBAL_SLOT_W16 */
    1776,
    /* LD_GLOBAL_SLOT_W8 */
    1781,
    /* LD_GLOBAL_W16 */
    1786,
    /* LD_GLOBAL_W8 */
    1789,
    /* LD_LOCAL */
    1792,
    /* LD_PRED_G */
    1794,
    /* LD_PRED_LOCAL */
    1797,
    /* LD_PRED_S */
    1799,
    /* LD_SHARED */
    1802,
    /* LD_SHARED_IDX */
    1805,
    /* LD_SHARED_W16 */
    1810,
    /* LD_SHARED_W8 */
    1813,
    /* LG2_F32 */
    1816,
    /* MADHI_S */
    1820,
    /* MADHI_U */
    1824,
    /* MADLO */
    1828,
    /* MADLO_P */
    1832,
    /* MAD_ACC */
    1837,
    /* MAX_S */
    1841,
    /* MAX_S_P */
    1845,
    /* MAX_S_W16 */
    1850,
    /* MAX_U */
    1854,
    /* MAX_U_P */
    1858,
    /* MIN_S */
    1863,
    /* MIN_S_P */
    1867,
    /* MIN_S_W16 */
    1872,
    /* MIN_U */
    1876,
    /* MIN_U_P */
    1880,
    /* MONITOR */
    1885,
    /* MOVI */
    1888,
    /* MOVI48 */
    1890,
    /* MOV_P */
    1892,
    /* MULI */
    1898,
    /* MULI_P */
    1901,
    /* MUL_HI_S */
    1905,
    /* MUL_HI_S_P */
    1909,
    /* MUL_HI_U */
    1914,
    /* MUL_HI_U_P */
    1918,
    /* MUL_LO */
    1923,
    /* MWAIT */
    1927,
    /* NANOWAIT */
    1929,
    /* NEG */
    1931,
    /* OR */
    1935,
    /* ORI */
    1939,
    /* ORI_P */
    1942,
    /* OR_P */
    1946,
    /* OR_W16 */
    1951,
    /* PACKI */
    1955,
    /* PACKI_Z */
    1959,
    /* PAND */
    1962,
    /* PMOV */
    1965,
    /* PMOV_IMM */
    1968,
    /* POPC */
    1970,
    /* POR */
    1974,
    /* PRMT */
    1977,
    /* PXOR */
    1981,
    /* RCP_F32 */
    1984,
    /* RCP_F32_P */
    1988,
    /* RCP_U32 */
    1993,
    /* RSQRT_F32 */
    1997,
    /* SEL */
    2001,
    /* SETP_EQ */
    2006,
    /* SETP_EQ_F */
    2011,
    /* SETP_EQ_F1 */
    2016,
    /* SETP_EQ_F1_NP */
    2021,
    /* SETP_EQ_F_I */
    2025,
    /* SETP_EQ_F_NP */
    2030,
    /* SETP_EQ_F_NPI */
    2034,
    /* SETP_EQ_I */
    2038,
    /* SETP_EQ_NP */
    2043,
    /* SETP_EQ_NPI */
    2047,
    /* SETP_GE */
    2051,
    /* SETP_GE_F */
    2056,
    /* SETP_GE_F1 */
    2061,
    /* SETP_GE_F1_NP */
    2066,
    /* SETP_GE_F_I */
    2070,
    /* SETP_GE_F_NP */
    2075,
    /* SETP_GE_F_NPI */
    2079,
    /* SETP_GE_I */
    2083,
    /* SETP_GE_NP */
    2088,
    /* SETP_GE_NPI */
    2092,
    /* SETP_GE_U */
    2096,
    /* SETP_GE_U_I */
    2101,
    /* SETP_GE_U_NP */
    2106,
    /* SETP_GE_U_NPI */
    2110,
    /* SETP_GT */
    2114,
    /* SETP_GT_F */
    2119,
    /* SETP_GT_F1 */
    2124,
    /* SETP_GT_F1_NP */
    2129,
    /* SETP_GT_F_I */
    2133,
    /* SETP_GT_F_NP */
    2138,
    /* SETP_GT_F_NPI */
    2142,
    /* SETP_GT_I */
    2146,
    /* SETP_GT_NP */
    2151,
    /* SETP_GT_NPI */
    2155,
    /* SETP_GT_U */
    2159,
    /* SETP_GT_U_I */
    2164,
    /* SETP_GT_U_NP */
    2169,
    /* SETP_GT_U_NPI */
    2173,
    /* SETP_LE */
    2177,
    /* SETP_LE_F */
    2182,
    /* SETP_LE_F1 */
    2187,
    /* SETP_LE_F1_NP */
    2192,
    /* SETP_LE_F_I */
    2196,
    /* SETP_LE_F_NP */
    2201,
    /* SETP_LE_F_NPI */
    2205,
    /* SETP_LE_I */
    2209,
    /* SETP_LE_NP */
    2214,
    /* SETP_LE_NPI */
    2218,
    /* SETP_LE_U */
    2222,
    /* SETP_LE_U_I */
    2227,
    /* SETP_LE_U_NP */
    2232,
    /* SETP_LE_U_NPI */
    2236,
    /* SETP_LT */
    2240,
    /* SETP_LT_F */
    2245,
    /* SETP_LT_F1 */
    2250,
    /* SETP_LT_F1_NP */
    2255,
    /* SETP_LT_F_I */
    2259,
    /* SETP_LT_F_NP */
    2264,
    /* SETP_LT_F_NPI */
    2268,
    /* SETP_LT_I */
    2272,
    /* SETP_LT_NP */
    2277,
    /* SETP_LT_NPI */
    2281,
    /* SETP_LT_U */
    2285,
    /* SETP_LT_U_I */
    2290,
    /* SETP_LT_U_NP */
    2295,
    /* SETP_LT_U_NPI */
    2299,
    /* SETP_NE */
    2303,
    /* SETP_NE_F */
    2308,
    /* SETP_NE_F1 */
    2313,
    /* SETP_NE_F1_NP */
    2318,
    /* SETP_NE_F_I */
    2322,
    /* SETP_NE_F_NP */
    2327,
    /* SETP_NE_F_NPI */
    2331,
    /* SETP_NE_I */
    2335,
    /* SETP_NE_NP */
    2340,
    /* SETP_NE_NPI */
    2344,
    /* SHFL_BFLY */
    2348,
    /* SHFL_BFLY_R */
    2352,
    /* SHFL_DOWN */
    2356,
    /* SHFL_DOWN_R */
    2360,
    /* SHFL_IDX */
    2364,
    /* SHFL_IDX_R */
    2368,
    /* SHFL_UP */
    2372,
    /* SHFL_UP_R */
    2376,
    /* SHL */
    2380,
    /* SHLI */
    2384,
    /* SHLI_P */
    2387,
    /* SHL_P */
    2391,
    /* SHR */
    2396,
    /* SHRI */
    2400,
    /* SHRI_P */
    2403,
    /* SHR_P */
    2407,
    /* SIN_F32 */
    2412,
    /* SQRT_F32 */
    2416,
    /* SRA */
    2420,
    /* SRAI */
    2424,
    /* SRAI_P */
    2427,
    /* SRA_P */
    2431,
    /* SRD */
    2436,
    /* ST_GLOBAL */
    2438,
    /* ST_GLOBAL_IDX */
    2441,
    /* ST_GLOBAL_IDX_W16 */
    2446,
    /* ST_GLOBAL_IDX_W8 */
    2451,
    /* ST_GLOBAL_SLOT */
    2456,
    /* ST_GLOBAL_SLOT_W16 */
    2461,
    /* ST_GLOBAL_SLOT_W8 */
    2466,
    /* ST_GLOBAL_W16 */
    2471,
    /* ST_GLOBAL_W8 */
    2474,
    /* ST_LOCAL */
    2477,
    /* ST_PRED_G */
    2479,
    /* ST_PRED_LOCAL */
    2482,
    /* ST_PRED_S */
    2484,
    /* ST_SHARED */
    2487,
    /* ST_SHARED_IDX */
    2490,
    /* ST_SHARED_W16 */
    2495,
    /* ST_SHARED_W8 */
    2498,
    /* SUB */
    2501,
    /* SUBI */
    2505,
    /* SUBI_P */
    2508,
    /* SUB_P */
    2512,
    /* SUB_W16 */
    2517,
    /* SZ_GLOBAL_LD_S16 */
    2521,
    /* SZ_GLOBAL_LD_S16_W16 */
    2526,
    /* SZ_GLOBAL_LD_S8 */
    2531,
    /* SZ_GLOBAL_LD_S8_W16 */
    2536,
    /* SZ_GLOBAL_LD_U16 */
    2541,
    /* SZ_GLOBAL_LD_U16_W16 */
    2546,
    /* SZ_GLOBAL_LD_U8 */
    2551,
    /* SZ_GLOBAL_LD_U8_W16 */
    2556,
    /* SZ_GLOBAL_ST_16 */
    2561,
    /* SZ_GLOBAL_ST_16_W16 */
    2566,
    /* SZ_GLOBAL_ST_8 */
    2571,
    /* SZ_GLOBAL_ST_8_W16 */
    2576,
    /* SZ_SHARED_LD_S16 */
    2581,
    /* SZ_SHARED_LD_S8 */
    2586,
    /* SZ_SHARED_LD_U16 */
    2591,
    /* SZ_SHARED_LD_U8 */
    2596,
    /* SZ_SHARED_ST_16 */
    2601,
    /* SZ_SHARED_ST_8 */
    2606,
    /* UNBALLOT */
    2611,
    /* UNPACKI */
    2614,
    /* VOTE_ALL */
    2617,
    /* VOTE_ANY */
    2620,
    /* XOR */
    2623,
    /* XORI */
    2627,
    /* XORI_P */
    2630,
    /* XOR_P */
    2634,
    /* XOR_W16 */
    2639,
  };

  using namespace OpTypes;
  static const int8_t OpcodeOperandTypes[] = {
    
    /* PHI */
    -1, 
    /* INLINEASM */
    /* INLINEASM_BR */
    /* CFI_INSTRUCTION */
    i32imm, 
    /* EH_LABEL */
    i32imm, 
    /* GC_LABEL */
    i32imm, 
    /* ANNOTATION_LABEL */
    i32imm, 
    /* KILL */
    /* EXTRACT_SUBREG */
    -1, -1, i32imm, 
    /* INSERT_SUBREG */
    -1, -1, -1, i32imm, 
    /* IMPLICIT_DEF */
    -1, 
    /* SUBREG_TO_REG */
    -1, -1, -1, i32imm, 
    /* COPY_TO_REGCLASS */
    -1, -1, i32imm, 
    /* DBG_VALUE */
    /* DBG_VALUE_LIST */
    /* DBG_INSTR_REF */
    /* DBG_PHI */
    /* DBG_LABEL */
    -1, 
    /* REG_SEQUENCE */
    -1, -1, 
    /* COPY */
    -1, -1, 
    /* BUNDLE */
    /* LIFETIME_START */
    i32imm, 
    /* LIFETIME_END */
    i32imm, 
    /* PSEUDO_PROBE */
    i64imm, i64imm, i8imm, i32imm, 
    /* ARITH_FENCE */
    -1, -1, 
    /* STACKMAP */
    i64imm, i32imm, 
    /* FENTRY_CALL */
    /* PATCHPOINT */
    -1, i64imm, i32imm, -1, i32imm, i32imm, 
    /* LOAD_STACK_GUARD */
    -1, 
    /* PREALLOCATED_SETUP */
    i32imm, 
    /* PREALLOCATED_ARG */
    -1, i32imm, i32imm, 
    /* STATEPOINT */
    /* LOCAL_ESCAPE */
    -1, i32imm, 
    /* FAULTING_OP */
    -1, 
    /* PATCHABLE_OP */
    /* PATCHABLE_FUNCTION_ENTER */
    /* PATCHABLE_RET */
    /* PATCHABLE_FUNCTION_EXIT */
    /* PATCHABLE_TAIL_CALL */
    /* PATCHABLE_EVENT_CALL */
    -1, -1, 
    /* PATCHABLE_TYPED_EVENT_CALL */
    -1, -1, -1, 
    /* ICALL_BRANCH_FUNNEL */
    /* MEMBARRIER */
    /* JUMP_TABLE_DEBUG_INFO */
    i64imm, 
    /* G_ASSERT_SEXT */
    type0, type0, untyped_imm_0, 
    /* G_ASSERT_ZEXT */
    type0, type0, untyped_imm_0, 
    /* G_ASSERT_ALIGN */
    type0, type0, untyped_imm_0, 
    /* G_ADD */
    type0, type0, type0, 
    /* G_SUB */
    type0, type0, type0, 
    /* G_MUL */
    type0, type0, type0, 
    /* G_SDIV */
    type0, type0, type0, 
    /* G_UDIV */
    type0, type0, type0, 
    /* G_SREM */
    type0, type0, type0, 
    /* G_UREM */
    type0, type0, type0, 
    /* G_SDIVREM */
    type0, type0, type0, type0, 
    /* G_UDIVREM */
    type0, type0, type0, type0, 
    /* G_AND */
    type0, type0, type0, 
    /* G_OR */
    type0, type0, type0, 
    /* G_XOR */
    type0, type0, type0, 
    /* G_IMPLICIT_DEF */
    type0, 
    /* G_PHI */
    type0, 
    /* G_FRAME_INDEX */
    type0, -1, 
    /* G_GLOBAL_VALUE */
    type0, -1, 
    /* G_CONSTANT_POOL */
    type0, -1, 
    /* G_EXTRACT */
    type0, type1, untyped_imm_0, 
    /* G_UNMERGE_VALUES */
    type0, type1, 
    /* G_INSERT */
    type0, type0, type1, untyped_imm_0, 
    /* G_MERGE_VALUES */
    type0, type1, 
    /* G_BUILD_VECTOR */
    type0, type1, 
    /* G_BUILD_VECTOR_TRUNC */
    type0, type1, 
    /* G_CONCAT_VECTORS */
    type0, type1, 
    /* G_PTRTOINT */
    type0, type1, 
    /* G_INTTOPTR */
    type0, type1, 
    /* G_BITCAST */
    type0, type1, 
    /* G_FREEZE */
    type0, type0, 
    /* G_CONSTANT_FOLD_BARRIER */
    type0, type0, 
    /* G_INTRINSIC_FPTRUNC_ROUND */
    type0, type1, i32imm, 
    /* G_INTRINSIC_TRUNC */
    type0, type0, 
    /* G_INTRINSIC_ROUND */
    type0, type0, 
    /* G_INTRINSIC_LRINT */
    type0, type1, 
    /* G_INTRINSIC_ROUNDEVEN */
    type0, type0, 
    /* G_READCYCLECOUNTER */
    type0, 
    /* G_LOAD */
    type0, ptype1, 
    /* G_SEXTLOAD */
    type0, ptype1, 
    /* G_ZEXTLOAD */
    type0, ptype1, 
    /* G_INDEXED_LOAD */
    type0, ptype1, ptype1, type2, -1, 
    /* G_INDEXED_SEXTLOAD */
    type0, ptype1, ptype1, type2, -1, 
    /* G_INDEXED_ZEXTLOAD */
    type0, ptype1, ptype1, type2, -1, 
    /* G_STORE */
    type0, ptype1, 
    /* G_INDEXED_STORE */
    ptype0, type1, ptype0, ptype2, -1, 
    /* G_ATOMIC_CMPXCHG_WITH_SUCCESS */
    type0, type1, type2, type0, type0, 
    /* G_ATOMIC_CMPXCHG */
    type0, ptype1, type0, type0, 
    /* G_ATOMICRMW_XCHG */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_ADD */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_SUB */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_AND */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_NAND */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_OR */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_XOR */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_MAX */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_MIN */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_UMAX */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_UMIN */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_FADD */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_FSUB */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_FMAX */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_FMIN */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_UINC_WRAP */
    type0, ptype1, type0, 
    /* G_ATOMICRMW_UDEC_WRAP */
    type0, ptype1, type0, 
    /* G_FENCE */
    i32imm, i32imm, 
    /* G_PREFETCH */
    ptype0, i32imm, i32imm, i32imm, 
    /* G_BRCOND */
    type0, -1, 
    /* G_BRINDIRECT */
    type0, 
    /* G_INVOKE_REGION_START */
    /* G_INTRINSIC */
    -1, 
    /* G_INTRINSIC_W_SIDE_EFFECTS */
    -1, 
    /* G_INTRINSIC_CONVERGENT */
    -1, 
    /* G_INTRINSIC_CONVERGENT_W_SIDE_EFFECTS */
    -1, 
    /* G_ANYEXT */
    type0, type1, 
    /* G_TRUNC */
    type0, type1, 
    /* G_CONSTANT */
    type0, -1, 
    /* G_FCONSTANT */
    type0, -1, 
    /* G_VASTART */
    type0, 
    /* G_VAARG */
    type0, type1, -1, 
    /* G_SEXT */
    type0, type1, 
    /* G_SEXT_INREG */
    type0, type0, untyped_imm_0, 
    /* G_ZEXT */
    type0, type1, 
    /* G_SHL */
    type0, type0, type1, 
    /* G_LSHR */
    type0, type0, type1, 
    /* G_ASHR */
    type0, type0, type1, 
    /* G_FSHL */
    type0, type0, type0, type1, 
    /* G_FSHR */
    type0, type0, type0, type1, 
    /* G_ROTR */
    type0, type0, type1, 
    /* G_ROTL */
    type0, type0, type1, 
    /* G_ICMP */
    type0, -1, type1, type1, 
    /* G_FCMP */
    type0, -1, type1, type1, 
    /* G_SELECT */
    type0, type1, type0, type0, 
    /* G_UADDO */
    type0, type1, type0, type0, 
    /* G_UADDE */
    type0, type1, type0, type0, type1, 
    /* G_USUBO */
    type0, type1, type0, type0, 
    /* G_USUBE */
    type0, type1, type0, type0, type1, 
    /* G_SADDO */
    type0, type1, type0, type0, 
    /* G_SADDE */
    type0, type1, type0, type0, type1, 
    /* G_SSUBO */
    type0, type1, type0, type0, 
    /* G_SSUBE */
    type0, type1, type0, type0, type1, 
    /* G_UMULO */
    type0, type1, type0, type0, 
    /* G_SMULO */
    type0, type1, type0, type0, 
    /* G_UMULH */
    type0, type0, type0, 
    /* G_SMULH */
    type0, type0, type0, 
    /* G_UADDSAT */
    type0, type0, type0, 
    /* G_SADDSAT */
    type0, type0, type0, 
    /* G_USUBSAT */
    type0, type0, type0, 
    /* G_SSUBSAT */
    type0, type0, type0, 
    /* G_USHLSAT */
    type0, type0, type1, 
    /* G_SSHLSAT */
    type0, type0, type1, 
    /* G_SMULFIX */
    type0, type0, type0, untyped_imm_0, 
    /* G_UMULFIX */
    type0, type0, type0, untyped_imm_0, 
    /* G_SMULFIXSAT */
    type0, type0, type0, untyped_imm_0, 
    /* G_UMULFIXSAT */
    type0, type0, type0, untyped_imm_0, 
    /* G_SDIVFIX */
    type0, type0, type0, untyped_imm_0, 
    /* G_UDIVFIX */
    type0, type0, type0, untyped_imm_0, 
    /* G_SDIVFIXSAT */
    type0, type0, type0, untyped_imm_0, 
    /* G_UDIVFIXSAT */
    type0, type0, type0, untyped_imm_0, 
    /* G_FADD */
    type0, type0, type0, 
    /* G_FSUB */
    type0, type0, type0, 
    /* G_FMUL */
    type0, type0, type0, 
    /* G_FMA */
    type0, type0, type0, type0, 
    /* G_FMAD */
    type0, type0, type0, type0, 
    /* G_FDIV */
    type0, type0, type0, 
    /* G_FREM */
    type0, type0, type0, 
    /* G_FPOW */
    type0, type0, type0, 
    /* G_FPOWI */
    type0, type0, type1, 
    /* G_FEXP */
    type0, type0, 
    /* G_FEXP2 */
    type0, type0, 
    /* G_FEXP10 */
    type0, type0, 
    /* G_FLOG */
    type0, type0, 
    /* G_FLOG2 */
    type0, type0, 
    /* G_FLOG10 */
    type0, type0, 
    /* G_FLDEXP */
    type0, type0, type1, 
    /* G_FFREXP */
    type0, type1, type0, 
    /* G_FNEG */
    type0, type0, 
    /* G_FPEXT */
    type0, type1, 
    /* G_FPTRUNC */
    type0, type1, 
    /* G_FPTOSI */
    type0, type1, 
    /* G_FPTOUI */
    type0, type1, 
    /* G_SITOFP */
    type0, type1, 
    /* G_UITOFP */
    type0, type1, 
    /* G_FABS */
    type0, type0, 
    /* G_FCOPYSIGN */
    type0, type0, type1, 
    /* G_IS_FPCLASS */
    type0, type1, -1, 
    /* G_FCANONICALIZE */
    type0, type0, 
    /* G_FMINNUM */
    type0, type0, type0, 
    /* G_FMAXNUM */
    type0, type0, type0, 
    /* G_FMINNUM_IEEE */
    type0, type0, type0, 
    /* G_FMAXNUM_IEEE */
    type0, type0, type0, 
    /* G_FMINIMUM */
    type0, type0, type0, 
    /* G_FMAXIMUM */
    type0, type0, type0, 
    /* G_GET_FPENV */
    type0, 
    /* G_SET_FPENV */
    type0, 
    /* G_RESET_FPENV */
    /* G_GET_FPMODE */
    type0, 
    /* G_SET_FPMODE */
    type0, 
    /* G_RESET_FPMODE */
    /* G_PTR_ADD */
    ptype0, ptype0, type1, 
    /* G_PTRMASK */
    ptype0, ptype0, type1, 
    /* G_SMIN */
    type0, type0, type0, 
    /* G_SMAX */
    type0, type0, type0, 
    /* G_UMIN */
    type0, type0, type0, 
    /* G_UMAX */
    type0, type0, type0, 
    /* G_ABS */
    type0, type0, 
    /* G_LROUND */
    type0, type1, 
    /* G_LLROUND */
    type0, type1, 
    /* G_BR */
    -1, 
    /* G_BRJT */
    ptype0, -1, type1, 
    /* G_INSERT_VECTOR_ELT */
    type0, type0, type1, type2, 
    /* G_EXTRACT_VECTOR_ELT */
    type0, type1, type2, 
    /* G_SHUFFLE_VECTOR */
    type0, type1, type1, -1, 
    /* G_CTTZ */
    type0, type1, 
    /* G_CTTZ_ZERO_UNDEF */
    type0, type1, 
    /* G_CTLZ */
    type0, type1, 
    /* G_CTLZ_ZERO_UNDEF */
    type0, type1, 
    /* G_CTPOP */
    type0, type1, 
    /* G_BSWAP */
    type0, type0, 
    /* G_BITREVERSE */
    type0, type0, 
    /* G_FCEIL */
    type0, type0, 
    /* G_FCOS */
    type0, type0, 
    /* G_FSIN */
    type0, type0, 
    /* G_FSQRT */
    type0, type0, 
    /* G_FFLOOR */
    type0, type0, 
    /* G_FRINT */
    type0, type0, 
    /* G_FNEARBYINT */
    type0, type0, 
    /* G_ADDRSPACE_CAST */
    type0, type1, 
    /* G_BLOCK_ADDR */
    type0, -1, 
    /* G_JUMP_TABLE */
    type0, -1, 
    /* G_DYN_STACKALLOC */
    ptype0, type1, i32imm, 
    /* G_STACKSAVE */
    ptype0, 
    /* G_STACKRESTORE */
    ptype0, 
    /* G_STRICT_FADD */
    type0, type0, type0, 
    /* G_STRICT_FSUB */
    type0, type0, type0, 
    /* G_STRICT_FMUL */
    type0, type0, type0, 
    /* G_STRICT_FDIV */
    type0, type0, type0, 
    /* G_STRICT_FREM */
    type0, type0, type0, 
    /* G_STRICT_FMA */
    type0, type0, type0, type0, 
    /* G_STRICT_FSQRT */
    type0, type0, 
    /* G_STRICT_FLDEXP */
    type0, type0, type1, 
    /* G_READ_REGISTER */
    type0, -1, 
    /* G_WRITE_REGISTER */
    -1, type0, 
    /* G_MEMCPY */
    ptype0, ptype1, type2, untyped_imm_0, 
    /* G_MEMCPY_INLINE */
    ptype0, ptype1, type2, 
    /* G_MEMMOVE */
    ptype0, ptype1, type2, untyped_imm_0, 
    /* G_MEMSET */
    ptype0, type1, type2, untyped_imm_0, 
    /* G_BZERO */
    ptype0, type1, untyped_imm_0, 
    /* G_VECREDUCE_SEQ_FADD */
    type0, type1, type2, 
    /* G_VECREDUCE_SEQ_FMUL */
    type0, type1, type2, 
    /* G_VECREDUCE_FADD */
    type0, type1, 
    /* G_VECREDUCE_FMUL */
    type0, type1, 
    /* G_VECREDUCE_FMAX */
    type0, type1, 
    /* G_VECREDUCE_FMIN */
    type0, type1, 
    /* G_VECREDUCE_FMAXIMUM */
    type0, type1, 
    /* G_VECREDUCE_FMINIMUM */
    type0, type1, 
    /* G_VECREDUCE_ADD */
    type0, type1, 
    /* G_VECREDUCE_MUL */
    type0, type1, 
    /* G_VECREDUCE_AND */
    type0, type1, 
    /* G_VECREDUCE_OR */
    type0, type1, 
    /* G_VECREDUCE_XOR */
    type0, type1, 
    /* G_VECREDUCE_SMAX */
    type0, type1, 
    /* G_VECREDUCE_SMIN */
    type0, type1, 
    /* G_VECREDUCE_UMAX */
    type0, type1, 
    /* G_VECREDUCE_UMIN */
    type0, type1, 
    /* G_SBFX */
    type0, type0, type1, type1, 
    /* G_UBFX */
    type0, type0, type1, type1, 
    /* ADJCALLSTACKDOWN */
    i32imm, i32imm, 
    /* ADJCALLSTACKUP */
    i32imm, i32imm, 
    /* PSEUDO_BCAST */
    GPR, GPR, 
    /* PSEUDO_BRA_PRED */
    PR, i32imm, brtarget18, 
    /* PSEUDO_CALL */
    calltarget17, 
    /* PSEUDO_CAS_G */
    GPR, PR, PR, GPR, GPR, uimm2, simm11, GPR, GPR, 
    /* PSEUDO_CAS_S */
    GPR, PR, PR, GPR, GPR, uimm2, simm11, GPR, GPR, 
    /* PSEUDO_LD_PRED */
    PR, GPR, simm13, 
    /* PSEUDO_NARROW */
    GPR, GPR, i32imm, 
    /* PSEUDO_PADDI */
    GPR, GPR, PR, simm10, 
    /* PSEUDO_PAND */
    PR, PR, PR, 
    /* PSEUDO_PMOV */
    GPR, GPR, PR, GPR, 
    /* PSEUDO_POR */
    PR, PR, PR, 
    /* PSEUDO_PRIVCHECK */
    i32imm, 
    /* PSEUDO_PRIVFLOOR */
    GPR, 
    /* PSEUDO_PXOR */
    PR, PR, PR, 
    /* PSEUDO_RET */
    GPR, 
    /* PSEUDO_SEL */
    GPR, PR, GPR, GPR, 
    /* PSEUDO_ST_PRED */
    PR, GPR, simm13, 
    /* PSEUDO_TRUNC16 */
    GPR16, GPR, i32imm, 
    /* ABS */
    GPR, GPR, GPR, GPR, 
    /* ADD */
    GPR, GPR, GPR, GPR, 
    /* ADDI */
    GPR, GPR, simm13, 
    /* ADDI48 */
    GPR, GPR, uimm29, 
    /* ADDI_P */
    GPR, pqual, GPR, simm10, 
    /* ADDI_W16 */
    GPR16, GPR16, simm13, 
    /* ADD_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* ADD_W16 */
    GPR16, GPR16, GPR16, GPR16, 
    /* AND */
    GPR, GPR, GPR, GPR, 
    /* ANDI */
    GPR, GPR, simm13, 
    /* ANDI_P */
    GPR, pqual, GPR, simm10, 
    /* ANDN */
    GPR, GPR, GPR, GPR, 
    /* ANDNI */
    GPR, GPR, simm13, 
    /* ANDNI_P */
    GPR, pqual, GPR, simm10, 
    /* AND_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* AND_W16 */
    GPR16, GPR16, GPR16, GPR16, 
    /* ATOM_ADD_F_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_ADD_F_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_ADD_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_ADD_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_AND_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_AND_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_EXCH_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_EXCH_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MAX_S_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MAX_S_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MAX_U_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MAX_U_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MIN_S_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MIN_S_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MIN_U_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_MIN_U_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_OR_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_OR_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_XOR_G */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* ATOM_XOR_S */
    GPR, GPR, GPR, uimm2, simm4, GPR, 
    /* BALLOT */
    GPR, pqual, psrc, 
    /* BAR_INIT */
    uimm6, uimm10, 
    /* BAR_WAIT_PHASE */
    pqual, uimm6, pidx2, 
    /* BRA */
    brtarget21, 
    /* BRA_PRED */
    pqual, brtarget18, 
    /* BREV */
    GPR, GPR, GPR, GPR, 
    /* CALL */
    GPR, calltarget17, 
    /* CAS_G */
    GPR, PR, pqual, GPR, GPR, uimm2, simm11, GPR, GPR, 
    /* CAS_S */
    GPR, PR, pqual, GPR, GPR, uimm2, simm11, GPR, GPR, 
    /* CHWIDTH_MULTI */
    uimm16, uimm2, 
    /* CLZ */
    GPR, GPR, GPR, GPR, 
    /* COS_F32 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S0_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S0_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S0_R0_W16_32 */
    GPR16, GPR, GPR, GPR, 
    /* CVT_D0_S0_R0_W16_8 */
    GPR16, GPR8, GPR8, GPR8, 
    /* CVT_D0_S0_R0_W32_16 */
    GPR, GPR16, GPR16, GPR16, 
    /* CVT_D0_S0_R0_W32_4 */
    GPR, GPR4, GPR4, GPR4, 
    /* CVT_D0_S0_R0_W32_8 */
    GPR, GPR8, GPR8, GPR8, 
    /* CVT_D0_S0_R0_W4_32 */
    GPR4, GPR, GPR, GPR, 
    /* CVT_D0_S0_R0_W8_32 */
    GPR8, GPR, GPR, GPR, 
    /* CVT_D0_S0_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S0_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S0_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S0_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S0_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S0_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S1_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S1_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S1_R0_W16_8 */
    GPR16, GPR8, GPR8, GPR8, 
    /* CVT_D0_S1_R0_W32_8 */
    GPR, GPR8, GPR8, GPR8, 
    /* CVT_D0_S1_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S1_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S1_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S1_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S1_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S1_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S2_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S2_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S2_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S2_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S2_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S2_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S3_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S3_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S3_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S3_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D0_S3_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D0_S3_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S0_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S0_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S0_R0_W8_32 */
    GPR8, GPR, GPR, GPR, 
    /* CVT_D1_S0_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S0_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S0_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S0_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S0_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S0_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S1_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S1_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S1_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S1_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S1_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S1_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S1_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S1_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S2_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S2_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S2_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S2_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S2_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S2_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S2_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S2_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S3_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S3_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S3_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S3_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S3_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S3_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D1_S3_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D1_S3_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S0_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S0_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S0_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S0_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S0_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S0_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S1_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S1_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S1_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S1_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S1_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S1_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S1_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S1_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D2_S3_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D2_S3_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S0_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S0_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S0_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S0_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S0_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S0_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S1_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S1_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S1_R1 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S1_R1_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S1_R2 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S1_R2_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S1_R3 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S1_R3_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S2_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S2_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_D3_S3_R0 */
    GPR, GPR, GPR, GPR, 
    /* CVT_D3_S3_R0_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_F32_S32 */
    GPR, GPR, GPR, GPR, 
    /* CVT_F32_S32_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_F32_U32 */
    GPR, GPR, GPR, GPR, 
    /* CVT_F32_U32_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_S32_F32 */
    GPR, GPR, GPR, GPR, 
    /* CVT_S32_F32_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* CVT_SEXT */
    GPR, GPR16, GPR16, GPR16, 
    /* CVT_U32_F32 */
    GPR, GPR, GPR, GPR, 
    /* CVT_U32_F32_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* C_ABS */
    GPR, GPR, 
    /* C_ADD */
    GPR, GPR, GPR, 
    /* C_ADDI */
    GPR, GPR, uimm4, 
    /* C_AND */
    GPR, GPR, GPR, 
    /* C_ANDI */
    GPR, GPR, uimm4, 
    /* C_ANDN */
    GPR, GPR, GPR, 
    /* C_BALLOT */
    GPR, psrc, 
    /* C_BAR_ARRIVE */
    uimm8, 
    /* C_BAR_WAIT */
    uimm8, 
    /* C_BRA */
    brtarget8, 
    /* C_CALL */
    brtarget8, 
    /* C_CHWIDTH */
    GPR, uimm2, 
    /* C_EXIT */
    uimm8, 
    /* C_FADD */
    GPR, GPR, GPR, 
    /* C_FADD_F1 */
    GPR, GPR, GPR, 
    /* C_FENCE */
    uimm8, 
    /* C_FMAX */
    GPR, GPR, GPR, 
    /* C_FMIN */
    GPR, GPR, GPR, 
    /* C_FMUL */
    GPR, GPR, GPR, 
    /* C_FMUL_F1 */
    GPR, GPR, GPR, 
    /* C_LD_GLOBAL */
    GPR, GPR, 
    /* C_LD_SHARED */
    GPR, GPR, 
    /* C_MAX_S */
    GPR, GPR, GPR, 
    /* C_MAX_SI */
    GPR, GPR, uimm4, 
    /* C_MAX_U */
    GPR, GPR, GPR, 
    /* C_MIN_S */
    GPR, GPR, GPR, 
    /* C_MIN_SI */
    GPR, GPR, uimm4, 
    /* C_MIN_U */
    GPR, GPR, GPR, 
    /* C_MOV */
    GPR, GPR, 
    /* C_MOVI */
    GPR, uimm4, 
    /* C_MUL_LO */
    GPR, GPR, GPR, 
    /* C_NEG */
    GPR, GPR, 
    /* C_NOT */
    GPR, GPR, 
    /* C_OR */
    GPR, GPR, GPR, 
    /* C_ORI */
    GPR, GPR, uimm4, 
    /* C_RECONV */
    uimm8, 
    /* C_RET */
    uimm8, 
    /* C_SHL */
    GPR, GPR, GPR, 
    /* C_SHLI */
    GPR, GPR, uimm4, 
    /* C_SHR */
    GPR, GPR, GPR, 
    /* C_SHRI */
    GPR, GPR, uimm4, 
    /* C_SRA */
    GPR, GPR, GPR, 
    /* C_SRAI */
    GPR, GPR, uimm4, 
    /* C_ST_GLOBAL */
    GPR, GPR, 
    /* C_ST_SHARED */
    GPR, GPR, 
    /* C_SUB */
    GPR, GPR, GPR, 
    /* C_SUBI */
    GPR, GPR, uimm4, 
    /* C_VOTE_ALL */
    PR, psrc, 
    /* C_VOTE_ANY */
    PR, psrc, 
    /* C_XOR */
    GPR, GPR, GPR, 
    /* C_XORI */
    GPR, GPR, uimm4, 
    /* DP2_BF16 */
    GPR, GPR, GPR, GPR, 
    /* DP2_F16 */
    GPR, GPR, GPR, GPR, 
    /* DP4_ACC */
    GPR, GPR, GPR, GPR, 
    /* DP4_E4M3 */
    GPR, GPR, GPR, GPR, 
    /* DP4_E5M2 */
    GPR, GPR, GPR, GPR, 
    /* DP4_SS */
    GPR, GPR, GPR, GPR, 
    /* DP4_SU */
    GPR, GPR, GPR, GPR, 
    /* DP4_US */
    GPR, GPR, GPR, GPR, 
    /* DP4_UU */
    GPR, GPR, GPR, GPR, 
    /* DP8_SS */
    GPR, GPR, GPR, GPR, 
    /* DP8_SU */
    GPR, GPR, GPR, GPR, 
    /* DP8_US */
    GPR, GPR, GPR, GPR, 
    /* DP8_UU */
    GPR, GPR, GPR, GPR, 
    /* EX2_F32 */
    GPR, GPR, GPR, GPR, 
    /* FABS_F0 */
    GPR, GPR, GPR, GPR, 
    /* FABS_F1 */
    GPR, GPR, GPR, GPR, 
    /* FADD */
    GPR, GPR, GPR, GPR, 
    /* FADD_F1 */
    GPR, GPR, GPR, GPR, 
    /* FADD_F1_W8 */
    GPR8, GPR8, GPR8, GPR8, 
    /* FADD_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* FADD_W8 */
    GPR8, GPR8, GPR8, GPR8, 
    /* FFMA_ACC_F0 */
    GPR, GPR, GPR, GPR, 
    /* FFMA_ACC_F1 */
    GPR, GPR, GPR, GPR, 
    /* FFMA_F0 */
    GPR, GPR, GPR, GPR, 
    /* FFMA_F1 */
    GPR, GPR, GPR, GPR, 
    /* FMAX */
    GPR, GPR, GPR, GPR, 
    /* FMAX_F1 */
    GPR, GPR, GPR, GPR, 
    /* FMIN */
    GPR, GPR, GPR, GPR, 
    /* FMIN_F1 */
    GPR, GPR, GPR, GPR, 
    /* FMUL */
    GPR, GPR, GPR, GPR, 
    /* FMUL_F1 */
    GPR, GPR, GPR, GPR, 
    /* FMUL_F1_W8 */
    GPR8, GPR8, GPR8, GPR8, 
    /* FMUL_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* FMUL_W8 */
    GPR8, GPR8, GPR8, GPR8, 
    /* FNEG_F0 */
    GPR, GPR, GPR, GPR, 
    /* FNEG_F1 */
    GPR, GPR, GPR, GPR, 
    /* FSUB */
    GPR, GPR, GPR, GPR, 
    /* FSUB_F1 */
    GPR, GPR, GPR, GPR, 
    /* FSUB_F1_W8 */
    GPR8, GPR8, GPR8, GPR8, 
    /* FSUB_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* FSUB_W8 */
    GPR8, GPR8, GPR8, GPR8, 
    /* LD_GLOBAL */
    GPR, GPR, simm13, 
    /* LD_GLOBAL_IDX */
    GPR, GPR, GPR, uimm2, simm8, 
    /* LD_GLOBAL_IDX_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* LD_GLOBAL_IDX_W8 */
    GPR8, GPR, GPR, uimm2, simm8, 
    /* LD_GLOBAL_P */
    GPR, pqual, GPR, simm10, 
    /* LD_GLOBAL_SLOT */
    GPR, uimm4, GPR, uimm2, simm8, 
    /* LD_GLOBAL_SLOT_W16 */
    GPR16, uimm4, GPR, uimm2, simm8, 
    /* LD_GLOBAL_SLOT_W8 */
    GPR8, uimm4, GPR, uimm2, simm8, 
    /* LD_GLOBAL_W16 */
    GPR16, GPR, simm13, 
    /* LD_GLOBAL_W8 */
    GPR8, GPR, simm13, 
    /* LD_LOCAL */
    GPR, uimm17, 
    /* LD_PRED_G */
    pmask4, GPR, simm13, 
    /* LD_PRED_LOCAL */
    pmask4, uimm17, 
    /* LD_PRED_S */
    pmask4, GPR, simm13, 
    /* LD_SHARED */
    GPR, GPR, simm13, 
    /* LD_SHARED_IDX */
    GPR, GPR, GPR, uimm2, simm8, 
    /* LD_SHARED_W16 */
    GPR16, GPR, simm13, 
    /* LD_SHARED_W8 */
    GPR8, GPR, simm13, 
    /* LG2_F32 */
    GPR, GPR, GPR, GPR, 
    /* MADHI_S */
    GPR, GPR, GPR, GPR, 
    /* MADHI_U */
    GPR, GPR, GPR, GPR, 
    /* MADLO */
    GPR, GPR, GPR, GPR, 
    /* MADLO_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MAD_ACC */
    GPR, GPR, GPR, GPR, 
    /* MAX_S */
    GPR, GPR, GPR, GPR, 
    /* MAX_S_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MAX_S_W16 */
    GPR16, GPR16, GPR16, GPR16, 
    /* MAX_U */
    GPR, GPR, GPR, GPR, 
    /* MAX_U_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MIN_S */
    GPR, GPR, GPR, GPR, 
    /* MIN_S_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MIN_S_W16 */
    GPR16, GPR16, GPR16, GPR16, 
    /* MIN_U */
    GPR, GPR, GPR, GPR, 
    /* MIN_U_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MONITOR */
    pqual, GPR, GPR, 
    /* MOVI */
    GPR, uimm17, 
    /* MOVI48 */
    GPR, uimm33, 
    /* MOV_P */
    GPR, GPR, pqual, GPR, GPR, GPR, 
    /* MULI */
    GPR, GPR, simm13, 
    /* MULI_P */
    GPR, pqual, GPR, simm10, 
    /* MUL_HI_S */
    GPR, GPR, GPR, GPR, 
    /* MUL_HI_S_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MUL_HI_U */
    GPR, GPR, GPR, GPR, 
    /* MUL_HI_U_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* MUL_LO */
    GPR, GPR, GPR, GPR, 
    /* MWAIT */
    pqual, GPR, 
    /* NANOWAIT */
    pqual, GPR, 
    /* NEG */
    GPR, GPR, GPR, GPR, 
    /* OR */
    GPR, GPR, GPR, GPR, 
    /* ORI */
    GPR, GPR, simm13, 
    /* ORI_P */
    GPR, pqual, GPR, simm10, 
    /* OR_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* OR_W16 */
    GPR16, GPR16, GPR16, GPR16, 
    /* PACKI */
    GPR, GPR, GPR, uimm3, 
    /* PACKI_Z */
    GPR, GPR, uimm3, 
    /* PAND */
    PR, psrc, psrc, 
    /* PMOV */
    PR, psrc, psrc, 
    /* PMOV_IMM */
    PR, uimm32, 
    /* POPC */
    GPR, GPR, GPR, GPR, 
    /* POR */
    PR, psrc, psrc, 
    /* PRMT */
    GPR, GPR, GPR, GPR, 
    /* PXOR */
    PR, psrc, psrc, 
    /* RCP_F32 */
    GPR, GPR, GPR, GPR, 
    /* RCP_F32_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* RCP_U32 */
    GPR, GPR, GPR, GPR, 
    /* RSQRT_F32 */
    GPR, GPR, GPR, GPR, 
    /* SEL */
    GPR, pqual, GPR, GPR, GPR, 
    /* SETP_EQ */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_EQ_F */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_EQ_F1 */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_EQ_F1_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_EQ_F_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_EQ_F_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_EQ_F_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_EQ_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_EQ_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_EQ_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_GE */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GE_F */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GE_F1 */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GE_F1_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GE_F_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_GE_F_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GE_F_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_GE_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_GE_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GE_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_GE_U */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GE_U_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_GE_U_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GE_U_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_GT */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GT_F */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GT_F1 */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GT_F1_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GT_F_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_GT_F_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GT_F_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_GT_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_GT_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GT_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_GT_U */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_GT_U_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_GT_U_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_GT_U_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_LE */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LE_F */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LE_F1 */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LE_F1_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LE_F_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_LE_F_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LE_F_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_LE_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_LE_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LE_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_LE_U */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LE_U_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_LE_U_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LE_U_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_LT */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LT_F */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LT_F1 */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LT_F1_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LT_F_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_LT_F_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LT_F_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_LT_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_LT_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LT_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_LT_U */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_LT_U_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_LT_U_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_LT_U_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_NE */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_NE_F */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_NE_F1 */
    PR, GPR, pqual, GPR, GPR, 
    /* SETP_NE_F1_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_NE_F_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_NE_F_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_NE_F_NPI */
    PR, GPR, GPR, simm8, 
    /* SETP_NE_I */
    PR, GPR, pqual, GPR, simm8, 
    /* SETP_NE_NP */
    PR, GPR, GPR, GPR, 
    /* SETP_NE_NPI */
    PR, GPR, GPR, simm8, 
    /* SHFL_BFLY */
    GPR, pqual, GPR, uimm5, 
    /* SHFL_BFLY_R */
    GPR, pqual, GPR, GPR, 
    /* SHFL_DOWN */
    GPR, pqual, GPR, uimm5, 
    /* SHFL_DOWN_R */
    GPR, pqual, GPR, GPR, 
    /* SHFL_IDX */
    GPR, pqual, GPR, uimm5, 
    /* SHFL_IDX_R */
    GPR, pqual, GPR, GPR, 
    /* SHFL_UP */
    GPR, pqual, GPR, uimm5, 
    /* SHFL_UP_R */
    GPR, pqual, GPR, GPR, 
    /* SHL */
    GPR, GPR, GPR, GPR, 
    /* SHLI */
    GPR, GPR, uimm5, 
    /* SHLI_P */
    GPR, pqual, GPR, uimm5, 
    /* SHL_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* SHR */
    GPR, GPR, GPR, GPR, 
    /* SHRI */
    GPR, GPR, uimm5, 
    /* SHRI_P */
    GPR, pqual, GPR, uimm5, 
    /* SHR_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* SIN_F32 */
    GPR, GPR, GPR, GPR, 
    /* SQRT_F32 */
    GPR, GPR, GPR, GPR, 
    /* SRA */
    GPR, GPR, GPR, GPR, 
    /* SRAI */
    GPR, GPR, uimm5, 
    /* SRAI_P */
    GPR, pqual, GPR, uimm5, 
    /* SRA_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* SRD */
    GPR, srdsel, 
    /* ST_GLOBAL */
    GPR, GPR, simm13, 
    /* ST_GLOBAL_IDX */
    GPR, GPR, GPR, uimm2, simm8, 
    /* ST_GLOBAL_IDX_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* ST_GLOBAL_IDX_W8 */
    GPR8, GPR, GPR, uimm2, simm8, 
    /* ST_GLOBAL_SLOT */
    GPR, uimm4, GPR, uimm2, simm8, 
    /* ST_GLOBAL_SLOT_W16 */
    GPR16, uimm4, GPR, uimm2, simm8, 
    /* ST_GLOBAL_SLOT_W8 */
    GPR8, uimm4, GPR, uimm2, simm8, 
    /* ST_GLOBAL_W16 */
    GPR16, GPR, simm13, 
    /* ST_GLOBAL_W8 */
    GPR8, GPR, simm13, 
    /* ST_LOCAL */
    GPR, uimm17, 
    /* ST_PRED_G */
    pmask4, GPR, simm13, 
    /* ST_PRED_LOCAL */
    pmask4, uimm17, 
    /* ST_PRED_S */
    pmask4, GPR, simm13, 
    /* ST_SHARED */
    GPR, GPR, simm13, 
    /* ST_SHARED_IDX */
    GPR, GPR, GPR, uimm2, simm8, 
    /* ST_SHARED_W16 */
    GPR16, GPR, simm13, 
    /* ST_SHARED_W8 */
    GPR8, GPR, simm13, 
    /* SUB */
    GPR, GPR, GPR, GPR, 
    /* SUBI */
    GPR, GPR, simm13, 
    /* SUBI_P */
    GPR, pqual, GPR, simm10, 
    /* SUB_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* SUB_W16 */
    GPR16, GPR16, GPR16, GPR16, 
    /* SZ_GLOBAL_LD_S16 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_S16_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_S8 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_S8_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_U16 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_U16_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_U8 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_LD_U8_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_ST_16 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_ST_16_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_ST_8 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_GLOBAL_ST_8_W16 */
    GPR16, GPR, GPR, uimm2, simm8, 
    /* SZ_SHARED_LD_S16 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_SHARED_LD_S8 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_SHARED_LD_U16 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_SHARED_LD_U8 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_SHARED_ST_16 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* SZ_SHARED_ST_8 */
    GPR, GPR, GPR, uimm2, simm8, 
    /* UNBALLOT */
    PR, pqual, GPR, 
    /* UNPACKI */
    GPR, GPR, uimm3, 
    /* VOTE_ALL */
    PR, pqual, psrc, 
    /* VOTE_ANY */
    PR, pqual, psrc, 
    /* XOR */
    GPR, GPR, GPR, GPR, 
    /* XORI */
    GPR, GPR, simm13, 
    /* XORI_P */
    GPR, pqual, GPR, simm10, 
    /* XOR_P */
    GPR, pqual, GPR, GPR, GPR, 
    /* XOR_W16 */
    GPR16, GPR16, GPR16, GPR16, 
  };
  return OpcodeOperandTypes[Offsets[Opcode] + OpIdx];
}
} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_OPERAND_TYPE

#ifdef GET_INSTRINFO_MEM_OPERAND_SIZE
#undef GET_INSTRINFO_MEM_OPERAND_SIZE
namespace llvm {
namespace CCV {
LLVM_READONLY
static int getMemOperandSize(int OpType) {
  switch (OpType) {
  default: return 0;
  }
}
} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_MEM_OPERAND_SIZE

#ifdef GET_INSTRINFO_LOGICAL_OPERAND_SIZE_MAP
#undef GET_INSTRINFO_LOGICAL_OPERAND_SIZE_MAP
namespace llvm {
namespace CCV {
LLVM_READONLY static unsigned
getLogicalOperandSize(uint16_t Opcode, uint16_t LogicalOpIdx) {
  return LogicalOpIdx;
}
LLVM_READONLY static inline unsigned
getLogicalOperandIdx(uint16_t Opcode, uint16_t LogicalOpIdx) {
  auto S = 0U;
  for (auto i = 0U; i < LogicalOpIdx; ++i)
    S += getLogicalOperandSize(Opcode, i);
  return S;
}
} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_LOGICAL_OPERAND_SIZE_MAP

#ifdef GET_INSTRINFO_LOGICAL_OPERAND_TYPE_MAP
#undef GET_INSTRINFO_LOGICAL_OPERAND_TYPE_MAP
namespace llvm {
namespace CCV {
LLVM_READONLY static int
getLogicalOperandType(uint16_t Opcode, uint16_t LogicalOpIdx) {
  return -1;
}
} // end namespace CCV
} // end namespace llvm
#endif // GET_INSTRINFO_LOGICAL_OPERAND_TYPE_MAP

#ifdef GET_INSTRINFO_MC_HELPER_DECLS
#undef GET_INSTRINFO_MC_HELPER_DECLS

namespace llvm {
class MCInst;
class FeatureBitset;

namespace CCV_MC {

void verifyInstructionPredicates(unsigned Opcode, const FeatureBitset &Features);

} // end namespace CCV_MC
} // end namespace llvm

#endif // GET_INSTRINFO_MC_HELPER_DECLS

#ifdef GET_INSTRINFO_MC_HELPERS
#undef GET_INSTRINFO_MC_HELPERS

namespace llvm {
namespace CCV_MC {

} // end namespace CCV_MC
} // end namespace llvm

#endif // GET_GENISTRINFO_MC_HELPERS

#if (defined(ENABLE_INSTR_PREDICATE_VERIFIER) && !defined(NDEBUG)) ||\
    defined(GET_AVAILABLE_OPCODE_CHECKER)
#define GET_COMPUTE_FEATURES
#endif
#ifdef GET_COMPUTE_FEATURES
#undef GET_COMPUTE_FEATURES
namespace llvm {
namespace CCV_MC {

// Bits for subtarget features that participate in instruction matching.
enum SubtargetFeatureBits : uint8_t {
};

inline FeatureBitset computeAvailableFeatures(const FeatureBitset &FB) {
  FeatureBitset Features;
  return Features;
}

inline FeatureBitset computeRequiredFeatures(unsigned Opcode) {
  enum : uint8_t {
    CEFBS_None,
  };

  static constexpr FeatureBitset FeatureBitsets[] = {
    {}, // CEFBS_None
  };
  static constexpr uint8_t RequiredFeaturesRefs[] = {
    CEFBS_None, // PHI = 0
    CEFBS_None, // INLINEASM = 1
    CEFBS_None, // INLINEASM_BR = 2
    CEFBS_None, // CFI_INSTRUCTION = 3
    CEFBS_None, // EH_LABEL = 4
    CEFBS_None, // GC_LABEL = 5
    CEFBS_None, // ANNOTATION_LABEL = 6
    CEFBS_None, // KILL = 7
    CEFBS_None, // EXTRACT_SUBREG = 8
    CEFBS_None, // INSERT_SUBREG = 9
    CEFBS_None, // IMPLICIT_DEF = 10
    CEFBS_None, // SUBREG_TO_REG = 11
    CEFBS_None, // COPY_TO_REGCLASS = 12
    CEFBS_None, // DBG_VALUE = 13
    CEFBS_None, // DBG_VALUE_LIST = 14
    CEFBS_None, // DBG_INSTR_REF = 15
    CEFBS_None, // DBG_PHI = 16
    CEFBS_None, // DBG_LABEL = 17
    CEFBS_None, // REG_SEQUENCE = 18
    CEFBS_None, // COPY = 19
    CEFBS_None, // BUNDLE = 20
    CEFBS_None, // LIFETIME_START = 21
    CEFBS_None, // LIFETIME_END = 22
    CEFBS_None, // PSEUDO_PROBE = 23
    CEFBS_None, // ARITH_FENCE = 24
    CEFBS_None, // STACKMAP = 25
    CEFBS_None, // FENTRY_CALL = 26
    CEFBS_None, // PATCHPOINT = 27
    CEFBS_None, // LOAD_STACK_GUARD = 28
    CEFBS_None, // PREALLOCATED_SETUP = 29
    CEFBS_None, // PREALLOCATED_ARG = 30
    CEFBS_None, // STATEPOINT = 31
    CEFBS_None, // LOCAL_ESCAPE = 32
    CEFBS_None, // FAULTING_OP = 33
    CEFBS_None, // PATCHABLE_OP = 34
    CEFBS_None, // PATCHABLE_FUNCTION_ENTER = 35
    CEFBS_None, // PATCHABLE_RET = 36
    CEFBS_None, // PATCHABLE_FUNCTION_EXIT = 37
    CEFBS_None, // PATCHABLE_TAIL_CALL = 38
    CEFBS_None, // PATCHABLE_EVENT_CALL = 39
    CEFBS_None, // PATCHABLE_TYPED_EVENT_CALL = 40
    CEFBS_None, // ICALL_BRANCH_FUNNEL = 41
    CEFBS_None, // MEMBARRIER = 42
    CEFBS_None, // JUMP_TABLE_DEBUG_INFO = 43
    CEFBS_None, // G_ASSERT_SEXT = 44
    CEFBS_None, // G_ASSERT_ZEXT = 45
    CEFBS_None, // G_ASSERT_ALIGN = 46
    CEFBS_None, // G_ADD = 47
    CEFBS_None, // G_SUB = 48
    CEFBS_None, // G_MUL = 49
    CEFBS_None, // G_SDIV = 50
    CEFBS_None, // G_UDIV = 51
    CEFBS_None, // G_SREM = 52
    CEFBS_None, // G_UREM = 53
    CEFBS_None, // G_SDIVREM = 54
    CEFBS_None, // G_UDIVREM = 55
    CEFBS_None, // G_AND = 56
    CEFBS_None, // G_OR = 57
    CEFBS_None, // G_XOR = 58
    CEFBS_None, // G_IMPLICIT_DEF = 59
    CEFBS_None, // G_PHI = 60
    CEFBS_None, // G_FRAME_INDEX = 61
    CEFBS_None, // G_GLOBAL_VALUE = 62
    CEFBS_None, // G_CONSTANT_POOL = 63
    CEFBS_None, // G_EXTRACT = 64
    CEFBS_None, // G_UNMERGE_VALUES = 65
    CEFBS_None, // G_INSERT = 66
    CEFBS_None, // G_MERGE_VALUES = 67
    CEFBS_None, // G_BUILD_VECTOR = 68
    CEFBS_None, // G_BUILD_VECTOR_TRUNC = 69
    CEFBS_None, // G_CONCAT_VECTORS = 70
    CEFBS_None, // G_PTRTOINT = 71
    CEFBS_None, // G_INTTOPTR = 72
    CEFBS_None, // G_BITCAST = 73
    CEFBS_None, // G_FREEZE = 74
    CEFBS_None, // G_CONSTANT_FOLD_BARRIER = 75
    CEFBS_None, // G_INTRINSIC_FPTRUNC_ROUND = 76
    CEFBS_None, // G_INTRINSIC_TRUNC = 77
    CEFBS_None, // G_INTRINSIC_ROUND = 78
    CEFBS_None, // G_INTRINSIC_LRINT = 79
    CEFBS_None, // G_INTRINSIC_ROUNDEVEN = 80
    CEFBS_None, // G_READCYCLECOUNTER = 81
    CEFBS_None, // G_LOAD = 82
    CEFBS_None, // G_SEXTLOAD = 83
    CEFBS_None, // G_ZEXTLOAD = 84
    CEFBS_None, // G_INDEXED_LOAD = 85
    CEFBS_None, // G_INDEXED_SEXTLOAD = 86
    CEFBS_None, // G_INDEXED_ZEXTLOAD = 87
    CEFBS_None, // G_STORE = 88
    CEFBS_None, // G_INDEXED_STORE = 89
    CEFBS_None, // G_ATOMIC_CMPXCHG_WITH_SUCCESS = 90
    CEFBS_None, // G_ATOMIC_CMPXCHG = 91
    CEFBS_None, // G_ATOMICRMW_XCHG = 92
    CEFBS_None, // G_ATOMICRMW_ADD = 93
    CEFBS_None, // G_ATOMICRMW_SUB = 94
    CEFBS_None, // G_ATOMICRMW_AND = 95
    CEFBS_None, // G_ATOMICRMW_NAND = 96
    CEFBS_None, // G_ATOMICRMW_OR = 97
    CEFBS_None, // G_ATOMICRMW_XOR = 98
    CEFBS_None, // G_ATOMICRMW_MAX = 99
    CEFBS_None, // G_ATOMICRMW_MIN = 100
    CEFBS_None, // G_ATOMICRMW_UMAX = 101
    CEFBS_None, // G_ATOMICRMW_UMIN = 102
    CEFBS_None, // G_ATOMICRMW_FADD = 103
    CEFBS_None, // G_ATOMICRMW_FSUB = 104
    CEFBS_None, // G_ATOMICRMW_FMAX = 105
    CEFBS_None, // G_ATOMICRMW_FMIN = 106
    CEFBS_None, // G_ATOMICRMW_UINC_WRAP = 107
    CEFBS_None, // G_ATOMICRMW_UDEC_WRAP = 108
    CEFBS_None, // G_FENCE = 109
    CEFBS_None, // G_PREFETCH = 110
    CEFBS_None, // G_BRCOND = 111
    CEFBS_None, // G_BRINDIRECT = 112
    CEFBS_None, // G_INVOKE_REGION_START = 113
    CEFBS_None, // G_INTRINSIC = 114
    CEFBS_None, // G_INTRINSIC_W_SIDE_EFFECTS = 115
    CEFBS_None, // G_INTRINSIC_CONVERGENT = 116
    CEFBS_None, // G_INTRINSIC_CONVERGENT_W_SIDE_EFFECTS = 117
    CEFBS_None, // G_ANYEXT = 118
    CEFBS_None, // G_TRUNC = 119
    CEFBS_None, // G_CONSTANT = 120
    CEFBS_None, // G_FCONSTANT = 121
    CEFBS_None, // G_VASTART = 122
    CEFBS_None, // G_VAARG = 123
    CEFBS_None, // G_SEXT = 124
    CEFBS_None, // G_SEXT_INREG = 125
    CEFBS_None, // G_ZEXT = 126
    CEFBS_None, // G_SHL = 127
    CEFBS_None, // G_LSHR = 128
    CEFBS_None, // G_ASHR = 129
    CEFBS_None, // G_FSHL = 130
    CEFBS_None, // G_FSHR = 131
    CEFBS_None, // G_ROTR = 132
    CEFBS_None, // G_ROTL = 133
    CEFBS_None, // G_ICMP = 134
    CEFBS_None, // G_FCMP = 135
    CEFBS_None, // G_SELECT = 136
    CEFBS_None, // G_UADDO = 137
    CEFBS_None, // G_UADDE = 138
    CEFBS_None, // G_USUBO = 139
    CEFBS_None, // G_USUBE = 140
    CEFBS_None, // G_SADDO = 141
    CEFBS_None, // G_SADDE = 142
    CEFBS_None, // G_SSUBO = 143
    CEFBS_None, // G_SSUBE = 144
    CEFBS_None, // G_UMULO = 145
    CEFBS_None, // G_SMULO = 146
    CEFBS_None, // G_UMULH = 147
    CEFBS_None, // G_SMULH = 148
    CEFBS_None, // G_UADDSAT = 149
    CEFBS_None, // G_SADDSAT = 150
    CEFBS_None, // G_USUBSAT = 151
    CEFBS_None, // G_SSUBSAT = 152
    CEFBS_None, // G_USHLSAT = 153
    CEFBS_None, // G_SSHLSAT = 154
    CEFBS_None, // G_SMULFIX = 155
    CEFBS_None, // G_UMULFIX = 156
    CEFBS_None, // G_SMULFIXSAT = 157
    CEFBS_None, // G_UMULFIXSAT = 158
    CEFBS_None, // G_SDIVFIX = 159
    CEFBS_None, // G_UDIVFIX = 160
    CEFBS_None, // G_SDIVFIXSAT = 161
    CEFBS_None, // G_UDIVFIXSAT = 162
    CEFBS_None, // G_FADD = 163
    CEFBS_None, // G_FSUB = 164
    CEFBS_None, // G_FMUL = 165
    CEFBS_None, // G_FMA = 166
    CEFBS_None, // G_FMAD = 167
    CEFBS_None, // G_FDIV = 168
    CEFBS_None, // G_FREM = 169
    CEFBS_None, // G_FPOW = 170
    CEFBS_None, // G_FPOWI = 171
    CEFBS_None, // G_FEXP = 172
    CEFBS_None, // G_FEXP2 = 173
    CEFBS_None, // G_FEXP10 = 174
    CEFBS_None, // G_FLOG = 175
    CEFBS_None, // G_FLOG2 = 176
    CEFBS_None, // G_FLOG10 = 177
    CEFBS_None, // G_FLDEXP = 178
    CEFBS_None, // G_FFREXP = 179
    CEFBS_None, // G_FNEG = 180
    CEFBS_None, // G_FPEXT = 181
    CEFBS_None, // G_FPTRUNC = 182
    CEFBS_None, // G_FPTOSI = 183
    CEFBS_None, // G_FPTOUI = 184
    CEFBS_None, // G_SITOFP = 185
    CEFBS_None, // G_UITOFP = 186
    CEFBS_None, // G_FABS = 187
    CEFBS_None, // G_FCOPYSIGN = 188
    CEFBS_None, // G_IS_FPCLASS = 189
    CEFBS_None, // G_FCANONICALIZE = 190
    CEFBS_None, // G_FMINNUM = 191
    CEFBS_None, // G_FMAXNUM = 192
    CEFBS_None, // G_FMINNUM_IEEE = 193
    CEFBS_None, // G_FMAXNUM_IEEE = 194
    CEFBS_None, // G_FMINIMUM = 195
    CEFBS_None, // G_FMAXIMUM = 196
    CEFBS_None, // G_GET_FPENV = 197
    CEFBS_None, // G_SET_FPENV = 198
    CEFBS_None, // G_RESET_FPENV = 199
    CEFBS_None, // G_GET_FPMODE = 200
    CEFBS_None, // G_SET_FPMODE = 201
    CEFBS_None, // G_RESET_FPMODE = 202
    CEFBS_None, // G_PTR_ADD = 203
    CEFBS_None, // G_PTRMASK = 204
    CEFBS_None, // G_SMIN = 205
    CEFBS_None, // G_SMAX = 206
    CEFBS_None, // G_UMIN = 207
    CEFBS_None, // G_UMAX = 208
    CEFBS_None, // G_ABS = 209
    CEFBS_None, // G_LROUND = 210
    CEFBS_None, // G_LLROUND = 211
    CEFBS_None, // G_BR = 212
    CEFBS_None, // G_BRJT = 213
    CEFBS_None, // G_INSERT_VECTOR_ELT = 214
    CEFBS_None, // G_EXTRACT_VECTOR_ELT = 215
    CEFBS_None, // G_SHUFFLE_VECTOR = 216
    CEFBS_None, // G_CTTZ = 217
    CEFBS_None, // G_CTTZ_ZERO_UNDEF = 218
    CEFBS_None, // G_CTLZ = 219
    CEFBS_None, // G_CTLZ_ZERO_UNDEF = 220
    CEFBS_None, // G_CTPOP = 221
    CEFBS_None, // G_BSWAP = 222
    CEFBS_None, // G_BITREVERSE = 223
    CEFBS_None, // G_FCEIL = 224
    CEFBS_None, // G_FCOS = 225
    CEFBS_None, // G_FSIN = 226
    CEFBS_None, // G_FSQRT = 227
    CEFBS_None, // G_FFLOOR = 228
    CEFBS_None, // G_FRINT = 229
    CEFBS_None, // G_FNEARBYINT = 230
    CEFBS_None, // G_ADDRSPACE_CAST = 231
    CEFBS_None, // G_BLOCK_ADDR = 232
    CEFBS_None, // G_JUMP_TABLE = 233
    CEFBS_None, // G_DYN_STACKALLOC = 234
    CEFBS_None, // G_STACKSAVE = 235
    CEFBS_None, // G_STACKRESTORE = 236
    CEFBS_None, // G_STRICT_FADD = 237
    CEFBS_None, // G_STRICT_FSUB = 238
    CEFBS_None, // G_STRICT_FMUL = 239
    CEFBS_None, // G_STRICT_FDIV = 240
    CEFBS_None, // G_STRICT_FREM = 241
    CEFBS_None, // G_STRICT_FMA = 242
    CEFBS_None, // G_STRICT_FSQRT = 243
    CEFBS_None, // G_STRICT_FLDEXP = 244
    CEFBS_None, // G_READ_REGISTER = 245
    CEFBS_None, // G_WRITE_REGISTER = 246
    CEFBS_None, // G_MEMCPY = 247
    CEFBS_None, // G_MEMCPY_INLINE = 248
    CEFBS_None, // G_MEMMOVE = 249
    CEFBS_None, // G_MEMSET = 250
    CEFBS_None, // G_BZERO = 251
    CEFBS_None, // G_VECREDUCE_SEQ_FADD = 252
    CEFBS_None, // G_VECREDUCE_SEQ_FMUL = 253
    CEFBS_None, // G_VECREDUCE_FADD = 254
    CEFBS_None, // G_VECREDUCE_FMUL = 255
    CEFBS_None, // G_VECREDUCE_FMAX = 256
    CEFBS_None, // G_VECREDUCE_FMIN = 257
    CEFBS_None, // G_VECREDUCE_FMAXIMUM = 258
    CEFBS_None, // G_VECREDUCE_FMINIMUM = 259
    CEFBS_None, // G_VECREDUCE_ADD = 260
    CEFBS_None, // G_VECREDUCE_MUL = 261
    CEFBS_None, // G_VECREDUCE_AND = 262
    CEFBS_None, // G_VECREDUCE_OR = 263
    CEFBS_None, // G_VECREDUCE_XOR = 264
    CEFBS_None, // G_VECREDUCE_SMAX = 265
    CEFBS_None, // G_VECREDUCE_SMIN = 266
    CEFBS_None, // G_VECREDUCE_UMAX = 267
    CEFBS_None, // G_VECREDUCE_UMIN = 268
    CEFBS_None, // G_SBFX = 269
    CEFBS_None, // G_UBFX = 270
    CEFBS_None, // ADJCALLSTACKDOWN = 271
    CEFBS_None, // ADJCALLSTACKUP = 272
    CEFBS_None, // PSEUDO_BCAST = 273
    CEFBS_None, // PSEUDO_BRA_PRED = 274
    CEFBS_None, // PSEUDO_CALL = 275
    CEFBS_None, // PSEUDO_CAS_G = 276
    CEFBS_None, // PSEUDO_CAS_S = 277
    CEFBS_None, // PSEUDO_LD_PRED = 278
    CEFBS_None, // PSEUDO_NARROW = 279
    CEFBS_None, // PSEUDO_PADDI = 280
    CEFBS_None, // PSEUDO_PAND = 281
    CEFBS_None, // PSEUDO_PMOV = 282
    CEFBS_None, // PSEUDO_POR = 283
    CEFBS_None, // PSEUDO_PRIVCHECK = 284
    CEFBS_None, // PSEUDO_PRIVFLOOR = 285
    CEFBS_None, // PSEUDO_PXOR = 286
    CEFBS_None, // PSEUDO_RET = 287
    CEFBS_None, // PSEUDO_SEL = 288
    CEFBS_None, // PSEUDO_ST_PRED = 289
    CEFBS_None, // PSEUDO_TRUNC16 = 290
    CEFBS_None, // ABS = 291
    CEFBS_None, // ADD = 292
    CEFBS_None, // ADDI = 293
    CEFBS_None, // ADDI48 = 294
    CEFBS_None, // ADDI_P = 295
    CEFBS_None, // ADDI_W16 = 296
    CEFBS_None, // ADD_P = 297
    CEFBS_None, // ADD_W16 = 298
    CEFBS_None, // AND = 299
    CEFBS_None, // ANDI = 300
    CEFBS_None, // ANDI_P = 301
    CEFBS_None, // ANDN = 302
    CEFBS_None, // ANDNI = 303
    CEFBS_None, // ANDNI_P = 304
    CEFBS_None, // AND_P = 305
    CEFBS_None, // AND_W16 = 306
    CEFBS_None, // ATOM_ADD_F_G = 307
    CEFBS_None, // ATOM_ADD_F_S = 308
    CEFBS_None, // ATOM_ADD_G = 309
    CEFBS_None, // ATOM_ADD_S = 310
    CEFBS_None, // ATOM_AND_G = 311
    CEFBS_None, // ATOM_AND_S = 312
    CEFBS_None, // ATOM_EXCH_G = 313
    CEFBS_None, // ATOM_EXCH_S = 314
    CEFBS_None, // ATOM_MAX_S_G = 315
    CEFBS_None, // ATOM_MAX_S_S = 316
    CEFBS_None, // ATOM_MAX_U_G = 317
    CEFBS_None, // ATOM_MAX_U_S = 318
    CEFBS_None, // ATOM_MIN_S_G = 319
    CEFBS_None, // ATOM_MIN_S_S = 320
    CEFBS_None, // ATOM_MIN_U_G = 321
    CEFBS_None, // ATOM_MIN_U_S = 322
    CEFBS_None, // ATOM_OR_G = 323
    CEFBS_None, // ATOM_OR_S = 324
    CEFBS_None, // ATOM_XOR_G = 325
    CEFBS_None, // ATOM_XOR_S = 326
    CEFBS_None, // BALLOT = 327
    CEFBS_None, // BAR_INIT = 328
    CEFBS_None, // BAR_WAIT_PHASE = 329
    CEFBS_None, // BRA = 330
    CEFBS_None, // BRA_PRED = 331
    CEFBS_None, // BREV = 332
    CEFBS_None, // CALL = 333
    CEFBS_None, // CAS_G = 334
    CEFBS_None, // CAS_S = 335
    CEFBS_None, // CHWIDTH_MULTI = 336
    CEFBS_None, // CLZ = 337
    CEFBS_None, // COS_F32 = 338
    CEFBS_None, // CVT_D0_S0_R0 = 339
    CEFBS_None, // CVT_D0_S0_R0_P = 340
    CEFBS_None, // CVT_D0_S0_R0_W16_32 = 341
    CEFBS_None, // CVT_D0_S0_R0_W16_8 = 342
    CEFBS_None, // CVT_D0_S0_R0_W32_16 = 343
    CEFBS_None, // CVT_D0_S0_R0_W32_4 = 344
    CEFBS_None, // CVT_D0_S0_R0_W32_8 = 345
    CEFBS_None, // CVT_D0_S0_R0_W4_32 = 346
    CEFBS_None, // CVT_D0_S0_R0_W8_32 = 347
    CEFBS_None, // CVT_D0_S0_R1 = 348
    CEFBS_None, // CVT_D0_S0_R1_P = 349
    CEFBS_None, // CVT_D0_S0_R2 = 350
    CEFBS_None, // CVT_D0_S0_R2_P = 351
    CEFBS_None, // CVT_D0_S0_R3 = 352
    CEFBS_None, // CVT_D0_S0_R3_P = 353
    CEFBS_None, // CVT_D0_S1_R0 = 354
    CEFBS_None, // CVT_D0_S1_R0_P = 355
    CEFBS_None, // CVT_D0_S1_R0_W16_8 = 356
    CEFBS_None, // CVT_D0_S1_R0_W32_8 = 357
    CEFBS_None, // CVT_D0_S1_R1 = 358
    CEFBS_None, // CVT_D0_S1_R1_P = 359
    CEFBS_None, // CVT_D0_S1_R2 = 360
    CEFBS_None, // CVT_D0_S1_R2_P = 361
    CEFBS_None, // CVT_D0_S1_R3 = 362
    CEFBS_None, // CVT_D0_S1_R3_P = 363
    CEFBS_None, // CVT_D0_S2_R1 = 364
    CEFBS_None, // CVT_D0_S2_R1_P = 365
    CEFBS_None, // CVT_D0_S2_R2 = 366
    CEFBS_None, // CVT_D0_S2_R2_P = 367
    CEFBS_None, // CVT_D0_S2_R3 = 368
    CEFBS_None, // CVT_D0_S2_R3_P = 369
    CEFBS_None, // CVT_D0_S3_R1 = 370
    CEFBS_None, // CVT_D0_S3_R1_P = 371
    CEFBS_None, // CVT_D0_S3_R2 = 372
    CEFBS_None, // CVT_D0_S3_R2_P = 373
    CEFBS_None, // CVT_D0_S3_R3 = 374
    CEFBS_None, // CVT_D0_S3_R3_P = 375
    CEFBS_None, // CVT_D1_S0_R0 = 376
    CEFBS_None, // CVT_D1_S0_R0_P = 377
    CEFBS_None, // CVT_D1_S0_R0_W8_32 = 378
    CEFBS_None, // CVT_D1_S0_R1 = 379
    CEFBS_None, // CVT_D1_S0_R1_P = 380
    CEFBS_None, // CVT_D1_S0_R2 = 381
    CEFBS_None, // CVT_D1_S0_R2_P = 382
    CEFBS_None, // CVT_D1_S0_R3 = 383
    CEFBS_None, // CVT_D1_S0_R3_P = 384
    CEFBS_None, // CVT_D1_S1_R0 = 385
    CEFBS_None, // CVT_D1_S1_R0_P = 386
    CEFBS_None, // CVT_D1_S1_R1 = 387
    CEFBS_None, // CVT_D1_S1_R1_P = 388
    CEFBS_None, // CVT_D1_S1_R2 = 389
    CEFBS_None, // CVT_D1_S1_R2_P = 390
    CEFBS_None, // CVT_D1_S1_R3 = 391
    CEFBS_None, // CVT_D1_S1_R3_P = 392
    CEFBS_None, // CVT_D1_S2_R0 = 393
    CEFBS_None, // CVT_D1_S2_R0_P = 394
    CEFBS_None, // CVT_D1_S2_R1 = 395
    CEFBS_None, // CVT_D1_S2_R1_P = 396
    CEFBS_None, // CVT_D1_S2_R2 = 397
    CEFBS_None, // CVT_D1_S2_R2_P = 398
    CEFBS_None, // CVT_D1_S2_R3 = 399
    CEFBS_None, // CVT_D1_S2_R3_P = 400
    CEFBS_None, // CVT_D1_S3_R0 = 401
    CEFBS_None, // CVT_D1_S3_R0_P = 402
    CEFBS_None, // CVT_D1_S3_R1 = 403
    CEFBS_None, // CVT_D1_S3_R1_P = 404
    CEFBS_None, // CVT_D1_S3_R2 = 405
    CEFBS_None, // CVT_D1_S3_R2_P = 406
    CEFBS_None, // CVT_D1_S3_R3 = 407
    CEFBS_None, // CVT_D1_S3_R3_P = 408
    CEFBS_None, // CVT_D2_S0_R0 = 409
    CEFBS_None, // CVT_D2_S0_R0_P = 410
    CEFBS_None, // CVT_D2_S0_R2 = 411
    CEFBS_None, // CVT_D2_S0_R2_P = 412
    CEFBS_None, // CVT_D2_S0_R3 = 413
    CEFBS_None, // CVT_D2_S0_R3_P = 414
    CEFBS_None, // CVT_D2_S1_R0 = 415
    CEFBS_None, // CVT_D2_S1_R0_P = 416
    CEFBS_None, // CVT_D2_S1_R1 = 417
    CEFBS_None, // CVT_D2_S1_R1_P = 418
    CEFBS_None, // CVT_D2_S1_R2 = 419
    CEFBS_None, // CVT_D2_S1_R2_P = 420
    CEFBS_None, // CVT_D2_S1_R3 = 421
    CEFBS_None, // CVT_D2_S1_R3_P = 422
    CEFBS_None, // CVT_D2_S3_R0 = 423
    CEFBS_None, // CVT_D2_S3_R0_P = 424
    CEFBS_None, // CVT_D3_S0_R0 = 425
    CEFBS_None, // CVT_D3_S0_R0_P = 426
    CEFBS_None, // CVT_D3_S0_R2 = 427
    CEFBS_None, // CVT_D3_S0_R2_P = 428
    CEFBS_None, // CVT_D3_S0_R3 = 429
    CEFBS_None, // CVT_D3_S0_R3_P = 430
    CEFBS_None, // CVT_D3_S1_R0 = 431
    CEFBS_None, // CVT_D3_S1_R0_P = 432
    CEFBS_None, // CVT_D3_S1_R1 = 433
    CEFBS_None, // CVT_D3_S1_R1_P = 434
    CEFBS_None, // CVT_D3_S1_R2 = 435
    CEFBS_None, // CVT_D3_S1_R2_P = 436
    CEFBS_None, // CVT_D3_S1_R3 = 437
    CEFBS_None, // CVT_D3_S1_R3_P = 438
    CEFBS_None, // CVT_D3_S2_R0 = 439
    CEFBS_None, // CVT_D3_S2_R0_P = 440
    CEFBS_None, // CVT_D3_S3_R0 = 441
    CEFBS_None, // CVT_D3_S3_R0_P = 442
    CEFBS_None, // CVT_F32_S32 = 443
    CEFBS_None, // CVT_F32_S32_P = 444
    CEFBS_None, // CVT_F32_U32 = 445
    CEFBS_None, // CVT_F32_U32_P = 446
    CEFBS_None, // CVT_S32_F32 = 447
    CEFBS_None, // CVT_S32_F32_P = 448
    CEFBS_None, // CVT_SEXT = 449
    CEFBS_None, // CVT_U32_F32 = 450
    CEFBS_None, // CVT_U32_F32_P = 451
    CEFBS_None, // C_ABS = 452
    CEFBS_None, // C_ADD = 453
    CEFBS_None, // C_ADDI = 454
    CEFBS_None, // C_AND = 455
    CEFBS_None, // C_ANDI = 456
    CEFBS_None, // C_ANDN = 457
    CEFBS_None, // C_BALLOT = 458
    CEFBS_None, // C_BAR_ARRIVE = 459
    CEFBS_None, // C_BAR_WAIT = 460
    CEFBS_None, // C_BRA = 461
    CEFBS_None, // C_CALL = 462
    CEFBS_None, // C_CHWIDTH = 463
    CEFBS_None, // C_EXIT = 464
    CEFBS_None, // C_FADD = 465
    CEFBS_None, // C_FADD_F1 = 466
    CEFBS_None, // C_FENCE = 467
    CEFBS_None, // C_FMAX = 468
    CEFBS_None, // C_FMIN = 469
    CEFBS_None, // C_FMUL = 470
    CEFBS_None, // C_FMUL_F1 = 471
    CEFBS_None, // C_LD_GLOBAL = 472
    CEFBS_None, // C_LD_SHARED = 473
    CEFBS_None, // C_MAX_S = 474
    CEFBS_None, // C_MAX_SI = 475
    CEFBS_None, // C_MAX_U = 476
    CEFBS_None, // C_MIN_S = 477
    CEFBS_None, // C_MIN_SI = 478
    CEFBS_None, // C_MIN_U = 479
    CEFBS_None, // C_MOV = 480
    CEFBS_None, // C_MOVI = 481
    CEFBS_None, // C_MUL_LO = 482
    CEFBS_None, // C_NEG = 483
    CEFBS_None, // C_NOT = 484
    CEFBS_None, // C_OR = 485
    CEFBS_None, // C_ORI = 486
    CEFBS_None, // C_RECONV = 487
    CEFBS_None, // C_RET = 488
    CEFBS_None, // C_SHL = 489
    CEFBS_None, // C_SHLI = 490
    CEFBS_None, // C_SHR = 491
    CEFBS_None, // C_SHRI = 492
    CEFBS_None, // C_SRA = 493
    CEFBS_None, // C_SRAI = 494
    CEFBS_None, // C_ST_GLOBAL = 495
    CEFBS_None, // C_ST_SHARED = 496
    CEFBS_None, // C_SUB = 497
    CEFBS_None, // C_SUBI = 498
    CEFBS_None, // C_VOTE_ALL = 499
    CEFBS_None, // C_VOTE_ANY = 500
    CEFBS_None, // C_XOR = 501
    CEFBS_None, // C_XORI = 502
    CEFBS_None, // DP2_BF16 = 503
    CEFBS_None, // DP2_F16 = 504
    CEFBS_None, // DP4_ACC = 505
    CEFBS_None, // DP4_E4M3 = 506
    CEFBS_None, // DP4_E5M2 = 507
    CEFBS_None, // DP4_SS = 508
    CEFBS_None, // DP4_SU = 509
    CEFBS_None, // DP4_US = 510
    CEFBS_None, // DP4_UU = 511
    CEFBS_None, // DP8_SS = 512
    CEFBS_None, // DP8_SU = 513
    CEFBS_None, // DP8_US = 514
    CEFBS_None, // DP8_UU = 515
    CEFBS_None, // EX2_F32 = 516
    CEFBS_None, // FABS_F0 = 517
    CEFBS_None, // FABS_F1 = 518
    CEFBS_None, // FADD = 519
    CEFBS_None, // FADD_F1 = 520
    CEFBS_None, // FADD_F1_W8 = 521
    CEFBS_None, // FADD_P = 522
    CEFBS_None, // FADD_W8 = 523
    CEFBS_None, // FFMA_ACC_F0 = 524
    CEFBS_None, // FFMA_ACC_F1 = 525
    CEFBS_None, // FFMA_F0 = 526
    CEFBS_None, // FFMA_F1 = 527
    CEFBS_None, // FMAX = 528
    CEFBS_None, // FMAX_F1 = 529
    CEFBS_None, // FMIN = 530
    CEFBS_None, // FMIN_F1 = 531
    CEFBS_None, // FMUL = 532
    CEFBS_None, // FMUL_F1 = 533
    CEFBS_None, // FMUL_F1_W8 = 534
    CEFBS_None, // FMUL_P = 535
    CEFBS_None, // FMUL_W8 = 536
    CEFBS_None, // FNEG_F0 = 537
    CEFBS_None, // FNEG_F1 = 538
    CEFBS_None, // FSUB = 539
    CEFBS_None, // FSUB_F1 = 540
    CEFBS_None, // FSUB_F1_W8 = 541
    CEFBS_None, // FSUB_P = 542
    CEFBS_None, // FSUB_W8 = 543
    CEFBS_None, // LD_GLOBAL = 544
    CEFBS_None, // LD_GLOBAL_IDX = 545
    CEFBS_None, // LD_GLOBAL_IDX_W16 = 546
    CEFBS_None, // LD_GLOBAL_IDX_W8 = 547
    CEFBS_None, // LD_GLOBAL_P = 548
    CEFBS_None, // LD_GLOBAL_SLOT = 549
    CEFBS_None, // LD_GLOBAL_SLOT_W16 = 550
    CEFBS_None, // LD_GLOBAL_SLOT_W8 = 551
    CEFBS_None, // LD_GLOBAL_W16 = 552
    CEFBS_None, // LD_GLOBAL_W8 = 553
    CEFBS_None, // LD_LOCAL = 554
    CEFBS_None, // LD_PRED_G = 555
    CEFBS_None, // LD_PRED_LOCAL = 556
    CEFBS_None, // LD_PRED_S = 557
    CEFBS_None, // LD_SHARED = 558
    CEFBS_None, // LD_SHARED_IDX = 559
    CEFBS_None, // LD_SHARED_W16 = 560
    CEFBS_None, // LD_SHARED_W8 = 561
    CEFBS_None, // LG2_F32 = 562
    CEFBS_None, // MADHI_S = 563
    CEFBS_None, // MADHI_U = 564
    CEFBS_None, // MADLO = 565
    CEFBS_None, // MADLO_P = 566
    CEFBS_None, // MAD_ACC = 567
    CEFBS_None, // MAX_S = 568
    CEFBS_None, // MAX_S_P = 569
    CEFBS_None, // MAX_S_W16 = 570
    CEFBS_None, // MAX_U = 571
    CEFBS_None, // MAX_U_P = 572
    CEFBS_None, // MIN_S = 573
    CEFBS_None, // MIN_S_P = 574
    CEFBS_None, // MIN_S_W16 = 575
    CEFBS_None, // MIN_U = 576
    CEFBS_None, // MIN_U_P = 577
    CEFBS_None, // MONITOR = 578
    CEFBS_None, // MOVI = 579
    CEFBS_None, // MOVI48 = 580
    CEFBS_None, // MOV_P = 581
    CEFBS_None, // MULI = 582
    CEFBS_None, // MULI_P = 583
    CEFBS_None, // MUL_HI_S = 584
    CEFBS_None, // MUL_HI_S_P = 585
    CEFBS_None, // MUL_HI_U = 586
    CEFBS_None, // MUL_HI_U_P = 587
    CEFBS_None, // MUL_LO = 588
    CEFBS_None, // MWAIT = 589
    CEFBS_None, // NANOWAIT = 590
    CEFBS_None, // NEG = 591
    CEFBS_None, // OR = 592
    CEFBS_None, // ORI = 593
    CEFBS_None, // ORI_P = 594
    CEFBS_None, // OR_P = 595
    CEFBS_None, // OR_W16 = 596
    CEFBS_None, // PACKI = 597
    CEFBS_None, // PACKI_Z = 598
    CEFBS_None, // PAND = 599
    CEFBS_None, // PMOV = 600
    CEFBS_None, // PMOV_IMM = 601
    CEFBS_None, // POPC = 602
    CEFBS_None, // POR = 603
    CEFBS_None, // PRMT = 604
    CEFBS_None, // PXOR = 605
    CEFBS_None, // RCP_F32 = 606
    CEFBS_None, // RCP_F32_P = 607
    CEFBS_None, // RCP_U32 = 608
    CEFBS_None, // RSQRT_F32 = 609
    CEFBS_None, // SEL = 610
    CEFBS_None, // SETP_EQ = 611
    CEFBS_None, // SETP_EQ_F = 612
    CEFBS_None, // SETP_EQ_F1 = 613
    CEFBS_None, // SETP_EQ_F1_NP = 614
    CEFBS_None, // SETP_EQ_F_I = 615
    CEFBS_None, // SETP_EQ_F_NP = 616
    CEFBS_None, // SETP_EQ_F_NPI = 617
    CEFBS_None, // SETP_EQ_I = 618
    CEFBS_None, // SETP_EQ_NP = 619
    CEFBS_None, // SETP_EQ_NPI = 620
    CEFBS_None, // SETP_GE = 621
    CEFBS_None, // SETP_GE_F = 622
    CEFBS_None, // SETP_GE_F1 = 623
    CEFBS_None, // SETP_GE_F1_NP = 624
    CEFBS_None, // SETP_GE_F_I = 625
    CEFBS_None, // SETP_GE_F_NP = 626
    CEFBS_None, // SETP_GE_F_NPI = 627
    CEFBS_None, // SETP_GE_I = 628
    CEFBS_None, // SETP_GE_NP = 629
    CEFBS_None, // SETP_GE_NPI = 630
    CEFBS_None, // SETP_GE_U = 631
    CEFBS_None, // SETP_GE_U_I = 632
    CEFBS_None, // SETP_GE_U_NP = 633
    CEFBS_None, // SETP_GE_U_NPI = 634
    CEFBS_None, // SETP_GT = 635
    CEFBS_None, // SETP_GT_F = 636
    CEFBS_None, // SETP_GT_F1 = 637
    CEFBS_None, // SETP_GT_F1_NP = 638
    CEFBS_None, // SETP_GT_F_I = 639
    CEFBS_None, // SETP_GT_F_NP = 640
    CEFBS_None, // SETP_GT_F_NPI = 641
    CEFBS_None, // SETP_GT_I = 642
    CEFBS_None, // SETP_GT_NP = 643
    CEFBS_None, // SETP_GT_NPI = 644
    CEFBS_None, // SETP_GT_U = 645
    CEFBS_None, // SETP_GT_U_I = 646
    CEFBS_None, // SETP_GT_U_NP = 647
    CEFBS_None, // SETP_GT_U_NPI = 648
    CEFBS_None, // SETP_LE = 649
    CEFBS_None, // SETP_LE_F = 650
    CEFBS_None, // SETP_LE_F1 = 651
    CEFBS_None, // SETP_LE_F1_NP = 652
    CEFBS_None, // SETP_LE_F_I = 653
    CEFBS_None, // SETP_LE_F_NP = 654
    CEFBS_None, // SETP_LE_F_NPI = 655
    CEFBS_None, // SETP_LE_I = 656
    CEFBS_None, // SETP_LE_NP = 657
    CEFBS_None, // SETP_LE_NPI = 658
    CEFBS_None, // SETP_LE_U = 659
    CEFBS_None, // SETP_LE_U_I = 660
    CEFBS_None, // SETP_LE_U_NP = 661
    CEFBS_None, // SETP_LE_U_NPI = 662
    CEFBS_None, // SETP_LT = 663
    CEFBS_None, // SETP_LT_F = 664
    CEFBS_None, // SETP_LT_F1 = 665
    CEFBS_None, // SETP_LT_F1_NP = 666
    CEFBS_None, // SETP_LT_F_I = 667
    CEFBS_None, // SETP_LT_F_NP = 668
    CEFBS_None, // SETP_LT_F_NPI = 669
    CEFBS_None, // SETP_LT_I = 670
    CEFBS_None, // SETP_LT_NP = 671
    CEFBS_None, // SETP_LT_NPI = 672
    CEFBS_None, // SETP_LT_U = 673
    CEFBS_None, // SETP_LT_U_I = 674
    CEFBS_None, // SETP_LT_U_NP = 675
    CEFBS_None, // SETP_LT_U_NPI = 676
    CEFBS_None, // SETP_NE = 677
    CEFBS_None, // SETP_NE_F = 678
    CEFBS_None, // SETP_NE_F1 = 679
    CEFBS_None, // SETP_NE_F1_NP = 680
    CEFBS_None, // SETP_NE_F_I = 681
    CEFBS_None, // SETP_NE_F_NP = 682
    CEFBS_None, // SETP_NE_F_NPI = 683
    CEFBS_None, // SETP_NE_I = 684
    CEFBS_None, // SETP_NE_NP = 685
    CEFBS_None, // SETP_NE_NPI = 686
    CEFBS_None, // SHFL_BFLY = 687
    CEFBS_None, // SHFL_BFLY_R = 688
    CEFBS_None, // SHFL_DOWN = 689
    CEFBS_None, // SHFL_DOWN_R = 690
    CEFBS_None, // SHFL_IDX = 691
    CEFBS_None, // SHFL_IDX_R = 692
    CEFBS_None, // SHFL_UP = 693
    CEFBS_None, // SHFL_UP_R = 694
    CEFBS_None, // SHL = 695
    CEFBS_None, // SHLI = 696
    CEFBS_None, // SHLI_P = 697
    CEFBS_None, // SHL_P = 698
    CEFBS_None, // SHR = 699
    CEFBS_None, // SHRI = 700
    CEFBS_None, // SHRI_P = 701
    CEFBS_None, // SHR_P = 702
    CEFBS_None, // SIN_F32 = 703
    CEFBS_None, // SQRT_F32 = 704
    CEFBS_None, // SRA = 705
    CEFBS_None, // SRAI = 706
    CEFBS_None, // SRAI_P = 707
    CEFBS_None, // SRA_P = 708
    CEFBS_None, // SRD = 709
    CEFBS_None, // ST_GLOBAL = 710
    CEFBS_None, // ST_GLOBAL_IDX = 711
    CEFBS_None, // ST_GLOBAL_IDX_W16 = 712
    CEFBS_None, // ST_GLOBAL_IDX_W8 = 713
    CEFBS_None, // ST_GLOBAL_SLOT = 714
    CEFBS_None, // ST_GLOBAL_SLOT_W16 = 715
    CEFBS_None, // ST_GLOBAL_SLOT_W8 = 716
    CEFBS_None, // ST_GLOBAL_W16 = 717
    CEFBS_None, // ST_GLOBAL_W8 = 718
    CEFBS_None, // ST_LOCAL = 719
    CEFBS_None, // ST_PRED_G = 720
    CEFBS_None, // ST_PRED_LOCAL = 721
    CEFBS_None, // ST_PRED_S = 722
    CEFBS_None, // ST_SHARED = 723
    CEFBS_None, // ST_SHARED_IDX = 724
    CEFBS_None, // ST_SHARED_W16 = 725
    CEFBS_None, // ST_SHARED_W8 = 726
    CEFBS_None, // SUB = 727
    CEFBS_None, // SUBI = 728
    CEFBS_None, // SUBI_P = 729
    CEFBS_None, // SUB_P = 730
    CEFBS_None, // SUB_W16 = 731
    CEFBS_None, // SZ_GLOBAL_LD_S16 = 732
    CEFBS_None, // SZ_GLOBAL_LD_S16_W16 = 733
    CEFBS_None, // SZ_GLOBAL_LD_S8 = 734
    CEFBS_None, // SZ_GLOBAL_LD_S8_W16 = 735
    CEFBS_None, // SZ_GLOBAL_LD_U16 = 736
    CEFBS_None, // SZ_GLOBAL_LD_U16_W16 = 737
    CEFBS_None, // SZ_GLOBAL_LD_U8 = 738
    CEFBS_None, // SZ_GLOBAL_LD_U8_W16 = 739
    CEFBS_None, // SZ_GLOBAL_ST_16 = 740
    CEFBS_None, // SZ_GLOBAL_ST_16_W16 = 741
    CEFBS_None, // SZ_GLOBAL_ST_8 = 742
    CEFBS_None, // SZ_GLOBAL_ST_8_W16 = 743
    CEFBS_None, // SZ_SHARED_LD_S16 = 744
    CEFBS_None, // SZ_SHARED_LD_S8 = 745
    CEFBS_None, // SZ_SHARED_LD_U16 = 746
    CEFBS_None, // SZ_SHARED_LD_U8 = 747
    CEFBS_None, // SZ_SHARED_ST_16 = 748
    CEFBS_None, // SZ_SHARED_ST_8 = 749
    CEFBS_None, // UNBALLOT = 750
    CEFBS_None, // UNPACKI = 751
    CEFBS_None, // VOTE_ALL = 752
    CEFBS_None, // VOTE_ANY = 753
    CEFBS_None, // XOR = 754
    CEFBS_None, // XORI = 755
    CEFBS_None, // XORI_P = 756
    CEFBS_None, // XOR_P = 757
    CEFBS_None, // XOR_W16 = 758
  };

  assert(Opcode < 759);
  return FeatureBitsets[RequiredFeaturesRefs[Opcode]];
}

} // end namespace CCV_MC
} // end namespace llvm
#endif // GET_COMPUTE_FEATURES

#ifdef GET_AVAILABLE_OPCODE_CHECKER
#undef GET_AVAILABLE_OPCODE_CHECKER
namespace llvm {
namespace CCV_MC {
bool isOpcodeAvailable(unsigned Opcode, const FeatureBitset &Features) {
  FeatureBitset AvailableFeatures = computeAvailableFeatures(Features);
  FeatureBitset RequiredFeatures = computeRequiredFeatures(Opcode);
  FeatureBitset MissingFeatures =
      (AvailableFeatures & RequiredFeatures) ^
      RequiredFeatures;
  return !MissingFeatures.any();
}
} // end namespace CCV_MC
} // end namespace llvm
#endif // GET_AVAILABLE_OPCODE_CHECKER

#ifdef ENABLE_INSTR_PREDICATE_VERIFIER
#undef ENABLE_INSTR_PREDICATE_VERIFIER
#include <sstream>

namespace llvm {
namespace CCV_MC {

#ifndef NDEBUG
static const char *SubtargetFeatureNames[] = {
  nullptr
};

#endif // NDEBUG

void verifyInstructionPredicates(
    unsigned Opcode, const FeatureBitset &Features) {
#ifndef NDEBUG
  FeatureBitset AvailableFeatures = computeAvailableFeatures(Features);
  FeatureBitset RequiredFeatures = computeRequiredFeatures(Opcode);
  FeatureBitset MissingFeatures =
      (AvailableFeatures & RequiredFeatures) ^
      RequiredFeatures;
  if (MissingFeatures.any()) {
    std::ostringstream Msg;
    Msg << "Attempting to emit " << &CCVInstrNameData[CCVInstrNameIndices[Opcode]]
        << " instruction but the ";
    for (unsigned i = 0, e = MissingFeatures.size(); i != e; ++i)
      if (MissingFeatures.test(i))
        Msg << SubtargetFeatureNames[i] << " ";
    Msg << "predicate(s) are not met";
    report_fatal_error(Msg.str().c_str());
  }
#endif // NDEBUG
}
} // end namespace CCV_MC
} // end namespace llvm
#endif // ENABLE_INSTR_PREDICATE_VERIFIER


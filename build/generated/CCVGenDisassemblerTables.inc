/*===- TableGen'erated file -------------------------------------*- C++ -*-===*\
|*                                                                            *|
|*  * CCV Disassembler                                                        *|
|*                                                                            *|
|* Automatically generated file, do not edit!                                 *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/

#include "llvm/MC/MCInst.h"
#include "llvm/MC/MCSubtargetInfo.h"
#include "llvm/Support/DataTypes.h"
#include "llvm/Support/Debug.h"
#include "llvm/Support/LEB128.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/TargetParser/SubtargetFeature.h"
#include <assert.h>

namespace llvm {

// Helper functions for extracting fields from encoded instructions.
// InsnType must either be integral or an APInt-like object that must:
// * be default-constructible and copy-constructible
// * be constructible from an APInt (this can be private)
// * Support insertBits(bits, startBit, numBits)
// * Support extractBitsAsZExtValue(numBits, startBit)
// * Support the ~, &, ==, and != operators with other objects of the same type
// * Support the != and bitwise & with uint64_t
// * Support put (<<) to raw_ostream&
template <typename InsnType>
#if defined(_MSC_VER) && !defined(__clang__)
__declspec(noinline)
#endif
static std::enable_if_t<std::is_integral<InsnType>::value, InsnType>
fieldFromInstruction(const InsnType &insn, unsigned startBit,
                     unsigned numBits) {
  assert(startBit + numBits <= 64 && "Cannot support >64-bit extractions!");
  assert(startBit + numBits <= (sizeof(InsnType) * 8) &&
         "Instruction field out of bounds!");
  InsnType fieldMask;
  if (numBits == sizeof(InsnType) * 8)
    fieldMask = (InsnType)(-1LL);
  else
    fieldMask = (((InsnType)1 << numBits) - 1) << startBit;
  return (insn & fieldMask) >> startBit;
}

template <typename InsnType>
static std::enable_if_t<!std::is_integral<InsnType>::value, uint64_t>
fieldFromInstruction(const InsnType &insn, unsigned startBit,
                     unsigned numBits) {
  return insn.extractBitsAsZExtValue(numBits, startBit);
}

// Helper function for inserting bits extracted from an encoded instruction into
// a field.
template <typename InsnType>
static std::enable_if_t<std::is_integral<InsnType>::value>
insertBits(InsnType &field, InsnType bits, unsigned startBit, unsigned numBits) {
  assert(startBit + numBits <= sizeof field * 8);
  field |= (InsnType)bits << startBit;
}

template <typename InsnType>
static std::enable_if_t<!std::is_integral<InsnType>::value>
insertBits(InsnType &field, uint64_t bits, unsigned startBit, unsigned numBits) {
  field.insertBits(bits, startBit, numBits);
}

static bool Check(DecodeStatus &Out, DecodeStatus In) {
  Out = static_cast<DecodeStatus>(Out & In);
  return Out != MCDisassembler::Fail;
}

static const uint8_t DecoderTable16[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 4,  // Inst{3-0} ...
/* 3 */       MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 12
/* 8 */       MCD::OPC_Decode, 140, 4, 0, // Opcode: FFMA_ACC_F0
/* 12 */      MCD::OPC_FilterValue, 2, 145, 0, 0, // Skip to: 162
/* 17 */      MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 20 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 29
/* 25 */      MCD::OPC_Decode, 197, 3, 1, // Opcode: C_ADD
/* 29 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 38
/* 34 */      MCD::OPC_Decode, 229, 3, 1, // Opcode: C_OR
/* 38 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 47
/* 43 */      MCD::OPC_Decode, 235, 3, 1, // Opcode: C_SHR
/* 47 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 56
/* 52 */      MCD::OPC_Decode, 218, 3, 1, // Opcode: C_MAX_S
/* 56 */      MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 65
/* 61 */      MCD::OPC_Decode, 228, 3, 2, // Opcode: C_NOT
/* 65 */      MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 74
/* 70 */      MCD::OPC_Decode, 214, 3, 1, // Opcode: C_FMUL
/* 74 */      MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 83
/* 79 */      MCD::OPC_Decode, 216, 3, 2, // Opcode: C_LD_GLOBAL
/* 83 */      MCD::OPC_FilterValue, 7, 4, 0, 0, // Skip to: 92
/* 88 */      MCD::OPC_Decode, 197, 5, 3, // Opcode: SRD
/* 92 */      MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 101
/* 97 */      MCD::OPC_Decode, 198, 3, 4, // Opcode: C_ADDI
/* 101 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 110
/* 106 */     MCD::OPC_Decode, 246, 3, 4, // Opcode: C_XORI
/* 110 */     MCD::OPC_FilterValue, 10, 4, 0, 0, // Skip to: 119
/* 115 */     MCD::OPC_Decode, 222, 3, 4, // Opcode: C_MIN_SI
/* 119 */     MCD::OPC_FilterValue, 12, 11, 0, 0, // Skip to: 135
/* 124 */     MCD::OPC_CheckField, 14, 2, 0, 216, 1, 0, // Skip to: 603
/* 131 */     MCD::OPC_Decode, 207, 3, 5, // Opcode: C_CHWIDTH
/* 135 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 144
/* 140 */     MCD::OPC_Decode, 204, 3, 6, // Opcode: C_BAR_WAIT
/* 144 */     MCD::OPC_FilterValue, 14, 4, 0, 0, // Skip to: 153
/* 149 */     MCD::OPC_Decode, 211, 3, 6, // Opcode: C_FENCE
/* 153 */     MCD::OPC_FilterValue, 15, 189, 1, 0, // Skip to: 603
/* 158 */     MCD::OPC_Decode, 215, 4, 7, // Opcode: PAND
/* 162 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 171
/* 167 */     MCD::OPC_Decode, 141, 4, 0, // Opcode: FFMA_ACC_F1
/* 171 */     MCD::OPC_FilterValue, 6, 136, 0, 0, // Skip to: 312
/* 176 */     MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 179 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 188
/* 184 */     MCD::OPC_Decode, 241, 3, 1, // Opcode: C_SUB
/* 188 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 197
/* 193 */     MCD::OPC_Decode, 245, 3, 1, // Opcode: C_XOR
/* 197 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 206
/* 202 */     MCD::OPC_Decode, 237, 3, 1, // Opcode: C_SRA
/* 206 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 215
/* 211 */     MCD::OPC_Decode, 220, 3, 1, // Opcode: C_MAX_U
/* 215 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 224
/* 220 */     MCD::OPC_Decode, 196, 3, 2, // Opcode: C_ABS
/* 224 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 233
/* 229 */     MCD::OPC_Decode, 215, 3, 1, // Opcode: C_FMUL_F1
/* 233 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 242
/* 238 */     MCD::OPC_Decode, 239, 3, 2, // Opcode: C_ST_GLOBAL
/* 242 */     MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 251
/* 247 */     MCD::OPC_Decode, 242, 3, 4, // Opcode: C_SUBI
/* 251 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 260
/* 256 */     MCD::OPC_Decode, 234, 3, 4, // Opcode: C_SHLI
/* 260 */     MCD::OPC_FilterValue, 10, 4, 0, 0, // Skip to: 269
/* 265 */     MCD::OPC_Decode, 219, 3, 4, // Opcode: C_MAX_SI
/* 269 */     MCD::OPC_FilterValue, 12, 4, 0, 0, // Skip to: 278
/* 274 */     MCD::OPC_Decode, 205, 3, 8, // Opcode: C_BRA
/* 278 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 287
/* 283 */     MCD::OPC_Decode, 232, 3, 6, // Opcode: C_RET
/* 287 */     MCD::OPC_FilterValue, 14, 11, 0, 0, // Skip to: 303
/* 292 */     MCD::OPC_CheckField, 13, 3, 0, 48, 1, 0, // Skip to: 603
/* 299 */     MCD::OPC_Decode, 244, 3, 9, // Opcode: C_VOTE_ANY
/* 303 */     MCD::OPC_FilterValue, 15, 39, 1, 0, // Skip to: 603
/* 308 */     MCD::OPC_Decode, 219, 4, 7, // Opcode: POR
/* 312 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 321
/* 317 */     MCD::OPC_Decode, 249, 3, 0, // Opcode: DP4_ACC
/* 321 */     MCD::OPC_FilterValue, 10, 136, 0, 0, // Skip to: 462
/* 326 */     MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 329 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 338
/* 334 */     MCD::OPC_Decode, 226, 3, 1, // Opcode: C_MUL_LO
/* 338 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 347
/* 343 */     MCD::OPC_Decode, 201, 3, 1, // Opcode: C_ANDN
/* 347 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 356
/* 352 */     MCD::OPC_Decode, 221, 3, 1, // Opcode: C_MIN_S
/* 356 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 365
/* 361 */     MCD::OPC_Decode, 224, 3, 2, // Opcode: C_MOV
/* 365 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 374
/* 370 */     MCD::OPC_Decode, 209, 3, 1, // Opcode: C_FADD
/* 374 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 383
/* 379 */     MCD::OPC_Decode, 213, 3, 1, // Opcode: C_FMIN
/* 383 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 392
/* 388 */     MCD::OPC_Decode, 217, 3, 2, // Opcode: C_LD_SHARED
/* 392 */     MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 401
/* 397 */     MCD::OPC_Decode, 200, 3, 4, // Opcode: C_ANDI
/* 401 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 410
/* 406 */     MCD::OPC_Decode, 236, 3, 4, // Opcode: C_SHRI
/* 410 */     MCD::OPC_FilterValue, 10, 4, 0, 0, // Skip to: 419
/* 415 */     MCD::OPC_Decode, 225, 3, 3, // Opcode: C_MOVI
/* 419 */     MCD::OPC_FilterValue, 12, 4, 0, 0, // Skip to: 428
/* 424 */     MCD::OPC_Decode, 206, 3, 8, // Opcode: C_CALL
/* 428 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 437
/* 433 */     MCD::OPC_Decode, 208, 3, 6, // Opcode: C_EXIT
/* 437 */     MCD::OPC_FilterValue, 14, 11, 0, 0, // Skip to: 453
/* 442 */     MCD::OPC_CheckField, 13, 3, 0, 154, 0, 0, // Skip to: 603
/* 449 */     MCD::OPC_Decode, 243, 3, 9, // Opcode: C_VOTE_ALL
/* 453 */     MCD::OPC_FilterValue, 15, 145, 0, 0, // Skip to: 603
/* 458 */     MCD::OPC_Decode, 221, 4, 7, // Opcode: PXOR
/* 462 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 471
/* 467 */     MCD::OPC_Decode, 183, 4, 0, // Opcode: MAD_ACC
/* 471 */     MCD::OPC_FilterValue, 14, 127, 0, 0, // Skip to: 603
/* 476 */     MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 479 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 488
/* 484 */     MCD::OPC_Decode, 199, 3, 1, // Opcode: C_AND
/* 488 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 497
/* 493 */     MCD::OPC_Decode, 233, 3, 1, // Opcode: C_SHL
/* 497 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 506
/* 502 */     MCD::OPC_Decode, 223, 3, 1, // Opcode: C_MIN_U
/* 506 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 515
/* 511 */     MCD::OPC_Decode, 227, 3, 2, // Opcode: C_NEG
/* 515 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 524
/* 520 */     MCD::OPC_Decode, 210, 3, 1, // Opcode: C_FADD_F1
/* 524 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 533
/* 529 */     MCD::OPC_Decode, 212, 3, 1, // Opcode: C_FMAX
/* 533 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 542
/* 538 */     MCD::OPC_Decode, 240, 3, 2, // Opcode: C_ST_SHARED
/* 542 */     MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 551
/* 547 */     MCD::OPC_Decode, 230, 3, 4, // Opcode: C_ORI
/* 551 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 560
/* 556 */     MCD::OPC_Decode, 238, 3, 4, // Opcode: C_SRAI
/* 560 */     MCD::OPC_FilterValue, 12, 4, 0, 0, // Skip to: 569
/* 565 */     MCD::OPC_Decode, 203, 3, 6, // Opcode: C_BAR_ARRIVE
/* 569 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 578
/* 574 */     MCD::OPC_Decode, 231, 3, 6, // Opcode: C_RECONV
/* 578 */     MCD::OPC_FilterValue, 14, 11, 0, 0, // Skip to: 594
/* 583 */     MCD::OPC_CheckField, 11, 1, 0, 13, 0, 0, // Skip to: 603
/* 590 */     MCD::OPC_Decode, 202, 3, 10, // Opcode: C_BALLOT
/* 594 */     MCD::OPC_FilterValue, 15, 4, 0, 0, // Skip to: 603
/* 599 */     MCD::OPC_Decode, 216, 4, 7, // Opcode: PMOV
/* 603 */     MCD::OPC_Fail,
  0
};

static const uint8_t DecoderTable32[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 8,  // Inst{7-0} ...
/* 3 */       MCD::OPC_FilterValue, 0, 99, 1, 0, // Skip to: 363
/* 8 */       MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 11 */      MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 64
/* 16 */      MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 19 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 28
/* 24 */      MCD::OPC_Decode, 164, 2, 11, // Opcode: ADD
/* 28 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 37
/* 33 */      MCD::OPC_Decode, 135, 4, 11, // Opcode: FADD
/* 37 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 46
/* 42 */      MCD::OPC_Decode, 211, 2, 11, // Opcode: CVT_D0_S0_R0
/* 46 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 55
/* 51 */      MCD::OPC_Decode, 153, 3, 11, // Opcode: CVT_D2_S0_R0
/* 55 */      MCD::OPC_FilterValue, 8, 38, 18, 0, // Skip to: 4706
/* 60 */      MCD::OPC_Decode, 222, 4, 11, // Opcode: RCP_F32
/* 64 */      MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 117
/* 69 */      MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 72 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 81
/* 77 */      MCD::OPC_Decode, 202, 4, 11, // Opcode: MUL_HI_U
/* 81 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 90
/* 86 */      MCD::OPC_Decode, 146, 4, 11, // Opcode: FMIN
/* 90 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 99
/* 95 */      MCD::OPC_Decode, 226, 2, 11, // Opcode: CVT_D0_S1_R0
/* 99 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 108
/* 104 */     MCD::OPC_Decode, 159, 3, 11, // Opcode: CVT_D2_S1_R0
/* 108 */     MCD::OPC_FilterValue, 8, 241, 17, 0, // Skip to: 4706
/* 113 */     MCD::OPC_Decode, 178, 4, 11, // Opcode: LG2_F32
/* 117 */     MCD::OPC_FilterValue, 2, 39, 0, 0, // Skip to: 161
/* 122 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 125 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 134
/* 130 */     MCD::OPC_Decode, 208, 4, 11, // Opcode: OR
/* 134 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 143
/* 139 */     MCD::OPC_Decode, 136, 4, 11, // Opcode: FADD_F1
/* 143 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 152
/* 148 */     MCD::OPC_Decode, 187, 3, 11, // Opcode: CVT_F32_S32
/* 152 */     MCD::OPC_FilterValue, 3, 197, 17, 0, // Skip to: 4706
/* 157 */     MCD::OPC_Decode, 193, 3, 12, // Opcode: CVT_SEXT
/* 161 */     MCD::OPC_FilterValue, 3, 39, 0, 0, // Skip to: 205
/* 166 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 169 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 178
/* 174 */     MCD::OPC_Decode, 187, 5, 11, // Opcode: SHR
/* 178 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 187
/* 183 */     MCD::OPC_Decode, 147, 4, 11, // Opcode: FMIN_F1
/* 187 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 196
/* 192 */     MCD::OPC_Decode, 189, 3, 11, // Opcode: CVT_F32_U32
/* 196 */     MCD::OPC_FilterValue, 3, 153, 17, 0, // Skip to: 4706
/* 201 */     MCD::OPC_Decode, 167, 3, 11, // Opcode: CVT_D2_S3_R0
/* 205 */     MCD::OPC_FilterValue, 4, 39, 0, 0, // Skip to: 249
/* 210 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 213 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 222
/* 218 */     MCD::OPC_Decode, 184, 4, 11, // Opcode: MAX_S
/* 222 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 231
/* 227 */     MCD::OPC_Decode, 252, 3, 11, // Opcode: DP4_SS
/* 231 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 240
/* 236 */     MCD::OPC_Decode, 248, 2, 11, // Opcode: CVT_D1_S0_R0
/* 240 */     MCD::OPC_FilterValue, 3, 109, 17, 0, // Skip to: 4706
/* 245 */     MCD::OPC_Decode, 169, 3, 11, // Opcode: CVT_D3_S0_R0
/* 249 */     MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 293
/* 254 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 257 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 266
/* 262 */     MCD::OPC_Decode, 163, 2, 11, // Opcode: ABS
/* 266 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 275
/* 271 */     MCD::OPC_Decode, 247, 3, 11, // Opcode: DP2_BF16
/* 275 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 284
/* 280 */     MCD::OPC_Decode, 129, 3, 11, // Opcode: CVT_D1_S1_R0
/* 284 */     MCD::OPC_FilterValue, 3, 65, 17, 0, // Skip to: 4706
/* 289 */     MCD::OPC_Decode, 175, 3, 11, // Opcode: CVT_D3_S1_R0
/* 293 */     MCD::OPC_FilterValue, 6, 39, 0, 0, // Skip to: 337
/* 298 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 301 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 310
/* 306 */     MCD::OPC_Decode, 204, 2, 11, // Opcode: BREV
/* 310 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 319
/* 315 */     MCD::OPC_Decode, 128, 4, 11, // Opcode: DP8_SS
/* 319 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 328
/* 324 */     MCD::OPC_Decode, 137, 3, 11, // Opcode: CVT_D1_S2_R0
/* 328 */     MCD::OPC_FilterValue, 3, 21, 17, 0, // Skip to: 4706
/* 333 */     MCD::OPC_Decode, 183, 3, 11, // Opcode: CVT_D3_S2_R0
/* 337 */     MCD::OPC_FilterValue, 7, 12, 17, 0, // Skip to: 4706
/* 342 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 345 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 354
/* 350 */     MCD::OPC_Decode, 145, 3, 11, // Opcode: CVT_D1_S3_R0
/* 354 */     MCD::OPC_FilterValue, 3, 251, 16, 0, // Skip to: 4706
/* 359 */     MCD::OPC_Decode, 185, 3, 11, // Opcode: CVT_D3_S3_R0
/* 363 */     MCD::OPC_FilterValue, 4, 0, 1, 0, // Skip to: 624
/* 368 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 371 */     MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 415
/* 376 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 379 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 388
/* 384 */     MCD::OPC_Decode, 169, 2, 13, // Opcode: ADD_P
/* 388 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 397
/* 393 */     MCD::OPC_Decode, 138, 4, 13, // Opcode: FADD_P
/* 397 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 406
/* 402 */     MCD::OPC_Decode, 212, 2, 13, // Opcode: CVT_D0_S0_R0_P
/* 406 */     MCD::OPC_FilterValue, 3, 199, 16, 0, // Skip to: 4706
/* 411 */     MCD::OPC_Decode, 154, 3, 13, // Opcode: CVT_D2_S0_R0_P
/* 415 */     MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 450
/* 420 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 423 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 432
/* 428 */     MCD::OPC_Decode, 203, 4, 13, // Opcode: MUL_HI_U_P
/* 432 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 441
/* 437 */     MCD::OPC_Decode, 227, 2, 13, // Opcode: CVT_D0_S1_R0_P
/* 441 */     MCD::OPC_FilterValue, 3, 164, 16, 0, // Skip to: 4706
/* 446 */     MCD::OPC_Decode, 160, 3, 13, // Opcode: CVT_D2_S1_R0_P
/* 450 */     MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 476
/* 455 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 458 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 467
/* 463 */     MCD::OPC_Decode, 211, 4, 13, // Opcode: OR_P
/* 467 */     MCD::OPC_FilterValue, 2, 138, 16, 0, // Skip to: 4706
/* 472 */     MCD::OPC_Decode, 188, 3, 13, // Opcode: CVT_F32_S32_P
/* 476 */     MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 511
/* 481 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 484 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 493
/* 489 */     MCD::OPC_Decode, 190, 5, 13, // Opcode: SHR_P
/* 493 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 502
/* 498 */     MCD::OPC_Decode, 190, 3, 13, // Opcode: CVT_F32_U32_P
/* 502 */     MCD::OPC_FilterValue, 3, 103, 16, 0, // Skip to: 4706
/* 507 */     MCD::OPC_Decode, 168, 3, 13, // Opcode: CVT_D2_S3_R0_P
/* 511 */     MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 546
/* 516 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 519 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 528
/* 524 */     MCD::OPC_Decode, 185, 4, 13, // Opcode: MAX_S_P
/* 528 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 537
/* 533 */     MCD::OPC_Decode, 249, 2, 13, // Opcode: CVT_D1_S0_R0_P
/* 537 */     MCD::OPC_FilterValue, 3, 68, 16, 0, // Skip to: 4706
/* 542 */     MCD::OPC_Decode, 170, 3, 13, // Opcode: CVT_D3_S0_R0_P
/* 546 */     MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 572
/* 551 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 554 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 563
/* 559 */     MCD::OPC_Decode, 130, 3, 13, // Opcode: CVT_D1_S1_R0_P
/* 563 */     MCD::OPC_FilterValue, 3, 42, 16, 0, // Skip to: 4706
/* 568 */     MCD::OPC_Decode, 176, 3, 13, // Opcode: CVT_D3_S1_R0_P
/* 572 */     MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 598
/* 577 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 580 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 589
/* 585 */     MCD::OPC_Decode, 138, 3, 13, // Opcode: CVT_D1_S2_R0_P
/* 589 */     MCD::OPC_FilterValue, 3, 16, 16, 0, // Skip to: 4706
/* 594 */     MCD::OPC_Decode, 184, 3, 13, // Opcode: CVT_D3_S2_R0_P
/* 598 */     MCD::OPC_FilterValue, 7, 7, 16, 0, // Skip to: 4706
/* 603 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 606 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 615
/* 611 */     MCD::OPC_Decode, 146, 3, 13, // Opcode: CVT_D1_S3_R0_P
/* 615 */     MCD::OPC_FilterValue, 3, 246, 15, 0, // Skip to: 4706
/* 620 */     MCD::OPC_Decode, 186, 3, 13, // Opcode: CVT_D3_S3_R0_P
/* 624 */     MCD::OPC_FilterValue, 12, 39, 0, 0, // Skip to: 668
/* 629 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 632 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 641
/* 637 */     MCD::OPC_Decode, 165, 2, 14, // Opcode: ADDI
/* 641 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 650
/* 646 */     MCD::OPC_Decode, 209, 4, 14, // Opcode: ORI
/* 650 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 659
/* 655 */     MCD::OPC_Decode, 188, 5, 15, // Opcode: SHRI
/* 659 */     MCD::OPC_FilterValue, 5, 202, 15, 0, // Skip to: 4706
/* 664 */     MCD::OPC_Decode, 213, 4, 16, // Opcode: PACKI
/* 668 */     MCD::OPC_FilterValue, 16, 30, 0, 0, // Skip to: 703
/* 673 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 676 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 685
/* 681 */     MCD::OPC_Decode, 167, 2, 17, // Opcode: ADDI_P
/* 685 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 694
/* 690 */     MCD::OPC_Decode, 210, 4, 17, // Opcode: ORI_P
/* 694 */     MCD::OPC_FilterValue, 3, 167, 15, 0, // Skip to: 4706
/* 699 */     MCD::OPC_Decode, 189, 5, 18, // Opcode: SHRI_P
/* 703 */     MCD::OPC_FilterValue, 24, 77, 0, 0, // Skip to: 785
/* 708 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 711 */     MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 727
/* 716 */     MCD::OPC_CheckField, 23, 4, 0, 143, 15, 0, // Skip to: 4706
/* 723 */     MCD::OPC_Decode, 151, 5, 19, // Opcode: SETP_LT
/* 727 */     MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 743
/* 732 */     MCD::OPC_CheckField, 23, 4, 0, 127, 15, 0, // Skip to: 4706
/* 739 */     MCD::OPC_Decode, 251, 4, 19, // Opcode: SETP_GT
/* 743 */     MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 759
/* 748 */     MCD::OPC_CheckField, 23, 4, 0, 111, 15, 0, // Skip to: 4706
/* 755 */     MCD::OPC_Decode, 133, 5, 19, // Opcode: SETP_GT_U
/* 759 */     MCD::OPC_FilterValue, 3, 102, 15, 0, // Skip to: 4706
/* 764 */     MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 767 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 776
/* 772 */     MCD::OPC_Decode, 228, 4, 19, // Opcode: SETP_EQ_F
/* 776 */     MCD::OPC_FilterValue, 1, 85, 15, 0, // Skip to: 4706
/* 781 */     MCD::OPC_Decode, 229, 4, 19, // Opcode: SETP_EQ_F1
/* 785 */     MCD::OPC_FilterValue, 28, 39, 0, 0, // Skip to: 829
/* 790 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 793 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 802
/* 798 */     MCD::OPC_Decode, 158, 5, 20, // Opcode: SETP_LT_I
/* 802 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 811
/* 807 */     MCD::OPC_Decode, 130, 5, 20, // Opcode: SETP_GT_I
/* 811 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 820
/* 816 */     MCD::OPC_Decode, 134, 5, 20, // Opcode: SETP_GT_U_I
/* 820 */     MCD::OPC_FilterValue, 3, 41, 15, 0, // Skip to: 4706
/* 825 */     MCD::OPC_Decode, 231, 4, 20, // Opcode: SETP_EQ_F_I
/* 829 */     MCD::OPC_FilterValue, 32, 75, 0, 0, // Skip to: 909
/* 834 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 837 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 846
/* 842 */     MCD::OPC_Decode, 160, 4, 14, // Opcode: LD_GLOBAL
/* 846 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 855
/* 851 */     MCD::OPC_Decode, 161, 4, 21, // Opcode: LD_GLOBAL_IDX
/* 855 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 864
/* 860 */     MCD::OPC_Decode, 171, 4, 22, // Opcode: LD_PRED_G
/* 864 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 873
/* 869 */     MCD::OPC_Decode, 165, 4, 23, // Opcode: LD_GLOBAL_SLOT
/* 873 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 882
/* 878 */     MCD::OPC_Decode, 170, 4, 24, // Opcode: LD_LOCAL
/* 882 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 891
/* 887 */     MCD::OPC_Decode, 226, 5, 21, // Opcode: SZ_GLOBAL_LD_U8
/* 891 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 900
/* 896 */     MCD::OPC_Decode, 230, 5, 21, // Opcode: SZ_GLOBAL_ST_8
/* 900 */     MCD::OPC_FilterValue, 7, 217, 14, 0, // Skip to: 4706
/* 905 */     MCD::OPC_Decode, 234, 5, 21, // Opcode: SZ_SHARED_LD_U16
/* 909 */     MCD::OPC_FilterValue, 36, 57, 0, 0, // Skip to: 971
/* 914 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 917 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 926
/* 922 */     MCD::OPC_Decode, 181, 2, 25, // Opcode: ATOM_ADD_G
/* 926 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 935
/* 931 */     MCD::OPC_Decode, 189, 2, 25, // Opcode: ATOM_MAX_U_G
/* 935 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 944
/* 940 */     MCD::OPC_Decode, 185, 2, 25, // Opcode: ATOM_EXCH_G
/* 944 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 953
/* 949 */     MCD::OPC_Decode, 182, 2, 25, // Opcode: ATOM_ADD_S
/* 953 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 962
/* 958 */     MCD::OPC_Decode, 190, 2, 25, // Opcode: ATOM_MAX_U_S
/* 962 */     MCD::OPC_FilterValue, 6, 155, 14, 0, // Skip to: 4706
/* 967 */     MCD::OPC_Decode, 186, 2, 25, // Opcode: ATOM_EXCH_S
/* 971 */     MCD::OPC_FilterValue, 40, 35, 0, 0, // Skip to: 1011
/* 976 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 979 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 988
/* 984 */     MCD::OPC_Decode, 202, 2, 26, // Opcode: BRA
/* 988 */     MCD::OPC_FilterValue, 1, 129, 14, 0, // Skip to: 4706
/* 993 */     MCD::OPC_CheckField, 30, 2, 0, 122, 14, 0, // Skip to: 4706
/* 1000 */    MCD::OPC_CheckField, 19, 8, 0, 115, 14, 0, // Skip to: 4706
/* 1007 */    MCD::OPC_Decode, 201, 2, 27, // Opcode: BAR_WAIT_PHASE
/* 1011 */    MCD::OPC_FilterValue, 44, 11, 0, 0, // Skip to: 1027
/* 1016 */    MCD::OPC_CheckField, 8, 3, 0, 99, 14, 0, // Skip to: 4706
/* 1023 */    MCD::OPC_Decode, 195, 4, 24, // Opcode: MOVI
/* 1027 */    MCD::OPC_FilterValue, 48, 102, 0, 0, // Skip to: 1134
/* 1032 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1035 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 1058
/* 1040 */    MCD::OPC_CheckField, 30, 2, 0, 75, 14, 0, // Skip to: 4706
/* 1047 */    MCD::OPC_CheckField, 24, 3, 0, 68, 14, 0, // Skip to: 4706
/* 1054 */    MCD::OPC_Decode, 179, 5, 28, // Opcode: SHFL_IDX
/* 1058 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 1081
/* 1063 */    MCD::OPC_CheckField, 22, 5, 0, 52, 14, 0, // Skip to: 4706
/* 1070 */    MCD::OPC_CheckField, 11, 8, 0, 45, 14, 0, // Skip to: 4706
/* 1077 */    MCD::OPC_Decode, 241, 5, 29, // Opcode: VOTE_ANY
/* 1081 */    MCD::OPC_FilterValue, 2, 25, 0, 0, // Skip to: 1111
/* 1086 */    MCD::OPC_CheckField, 30, 2, 0, 29, 14, 0, // Skip to: 4706
/* 1093 */    MCD::OPC_CheckField, 22, 5, 0, 22, 14, 0, // Skip to: 4706
/* 1100 */    MCD::OPC_CheckField, 15, 4, 0, 15, 14, 0, // Skip to: 4706
/* 1107 */    MCD::OPC_Decode, 199, 2, 30, // Opcode: BALLOT
/* 1111 */    MCD::OPC_FilterValue, 4, 6, 14, 0, // Skip to: 4706
/* 1116 */    MCD::OPC_CheckField, 30, 2, 0, 255, 13, 0, // Skip to: 4706
/* 1123 */    MCD::OPC_CheckField, 23, 4, 0, 248, 13, 0, // Skip to: 4706
/* 1130 */    MCD::OPC_Decode, 180, 5, 31, // Opcode: SHFL_IDX_R
/* 1134 */    MCD::OPC_FilterValue, 52, 11, 0, 0, // Skip to: 1150
/* 1139 */    MCD::OPC_CheckField, 8, 3, 0, 232, 13, 0, // Skip to: 4706
/* 1146 */    MCD::OPC_Decode, 164, 4, 17, // Opcode: LD_GLOBAL_P
/* 1150 */    MCD::OPC_FilterValue, 56, 11, 0, 0, // Skip to: 1166
/* 1155 */    MCD::OPC_CheckField, 26, 6, 0, 216, 13, 0, // Skip to: 4706
/* 1162 */    MCD::OPC_Decode, 208, 2, 32, // Opcode: CHWIDTH_MULTI
/* 1166 */    MCD::OPC_FilterValue, 60, 145, 0, 0, // Skip to: 1316
/* 1171 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1174 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 1207
/* 1179 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1182 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1198
/* 1187 */    MCD::OPC_CheckField, 23, 4, 0, 184, 13, 0, // Skip to: 4706
/* 1194 */    MCD::OPC_Decode, 159, 5, 33, // Opcode: SETP_LT_NP
/* 1198 */    MCD::OPC_FilterValue, 1, 175, 13, 0, // Skip to: 4706
/* 1203 */    MCD::OPC_Decode, 160, 5, 34, // Opcode: SETP_LT_NPI
/* 1207 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 1240
/* 1212 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1215 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1231
/* 1220 */    MCD::OPC_CheckField, 23, 4, 0, 151, 13, 0, // Skip to: 4706
/* 1227 */    MCD::OPC_Decode, 131, 5, 33, // Opcode: SETP_GT_NP
/* 1231 */    MCD::OPC_FilterValue, 1, 142, 13, 0, // Skip to: 4706
/* 1236 */    MCD::OPC_Decode, 132, 5, 34, // Opcode: SETP_GT_NPI
/* 1240 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 1273
/* 1245 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1248 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1264
/* 1253 */    MCD::OPC_CheckField, 23, 4, 0, 118, 13, 0, // Skip to: 4706
/* 1260 */    MCD::OPC_Decode, 135, 5, 33, // Opcode: SETP_GT_U_NP
/* 1264 */    MCD::OPC_FilterValue, 1, 109, 13, 0, // Skip to: 4706
/* 1269 */    MCD::OPC_Decode, 136, 5, 34, // Opcode: SETP_GT_U_NPI
/* 1273 */    MCD::OPC_FilterValue, 3, 100, 13, 0, // Skip to: 4706
/* 1278 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1281 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 1307
/* 1286 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 1289 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1298
/* 1294 */    MCD::OPC_Decode, 232, 4, 33, // Opcode: SETP_EQ_F_NP
/* 1298 */    MCD::OPC_FilterValue, 1, 75, 13, 0, // Skip to: 4706
/* 1303 */    MCD::OPC_Decode, 230, 4, 33, // Opcode: SETP_EQ_F1_NP
/* 1307 */    MCD::OPC_FilterValue, 1, 66, 13, 0, // Skip to: 4706
/* 1312 */    MCD::OPC_Decode, 233, 4, 34, // Opcode: SETP_EQ_F_NPI
/* 1316 */    MCD::OPC_FilterValue, 64, 62, 1, 0, // Skip to: 1639
/* 1321 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1324 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 1377
/* 1329 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1332 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1341
/* 1337 */    MCD::OPC_Decode, 215, 5, 11, // Opcode: SUB
/* 1341 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1350
/* 1346 */    MCD::OPC_Decode, 155, 4, 11, // Opcode: FSUB
/* 1350 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1359
/* 1355 */    MCD::OPC_Decode, 220, 2, 11, // Opcode: CVT_D0_S0_R1
/* 1359 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1368
/* 1364 */    MCD::OPC_Decode, 191, 3, 11, // Opcode: CVT_S32_F32
/* 1368 */    MCD::OPC_FilterValue, 8, 5, 13, 0, // Skip to: 4706
/* 1373 */    MCD::OPC_Decode, 225, 4, 11, // Opcode: RSQRT_F32
/* 1377 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 1430
/* 1382 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1385 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1394
/* 1390 */    MCD::OPC_Decode, 181, 4, 11, // Opcode: MADLO
/* 1394 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1403
/* 1399 */    MCD::OPC_Decode, 144, 4, 11, // Opcode: FMAX
/* 1403 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1412
/* 1408 */    MCD::OPC_Decode, 230, 2, 11, // Opcode: CVT_D0_S1_R1
/* 1412 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1421
/* 1417 */    MCD::OPC_Decode, 161, 3, 11, // Opcode: CVT_D2_S1_R1
/* 1421 */    MCD::OPC_FilterValue, 8, 208, 12, 0, // Skip to: 4706
/* 1426 */    MCD::OPC_Decode, 191, 5, 11, // Opcode: SIN_F32
/* 1430 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 1465
/* 1435 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1438 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1447
/* 1443 */    MCD::OPC_Decode, 242, 5, 11, // Opcode: XOR
/* 1447 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1456
/* 1452 */    MCD::OPC_Decode, 156, 4, 11, // Opcode: FSUB_F1
/* 1456 */    MCD::OPC_FilterValue, 2, 173, 12, 0, // Skip to: 4706
/* 1461 */    MCD::OPC_Decode, 236, 2, 11, // Opcode: CVT_D0_S2_R1
/* 1465 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 1500
/* 1470 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1473 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1482
/* 1478 */    MCD::OPC_Decode, 193, 5, 11, // Opcode: SRA
/* 1482 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1491
/* 1487 */    MCD::OPC_Decode, 145, 4, 11, // Opcode: FMAX_F1
/* 1491 */    MCD::OPC_FilterValue, 2, 138, 12, 0, // Skip to: 4706
/* 1496 */    MCD::OPC_Decode, 242, 2, 11, // Opcode: CVT_D0_S3_R1
/* 1500 */    MCD::OPC_FilterValue, 4, 39, 0, 0, // Skip to: 1544
/* 1505 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1508 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1517
/* 1513 */    MCD::OPC_Decode, 187, 4, 11, // Opcode: MAX_U
/* 1517 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1526
/* 1522 */    MCD::OPC_Decode, 253, 3, 11, // Opcode: DP4_SU
/* 1526 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1535
/* 1531 */    MCD::OPC_Decode, 251, 2, 11, // Opcode: CVT_D1_S0_R1
/* 1535 */    MCD::OPC_FilterValue, 3, 94, 12, 0, // Skip to: 4706
/* 1540 */    MCD::OPC_Decode, 194, 3, 11, // Opcode: CVT_U32_F32
/* 1544 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 1588
/* 1549 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1552 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1561
/* 1557 */    MCD::OPC_Decode, 207, 4, 11, // Opcode: NEG
/* 1561 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1570
/* 1566 */    MCD::OPC_Decode, 248, 3, 11, // Opcode: DP2_F16
/* 1570 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1579
/* 1575 */    MCD::OPC_Decode, 131, 3, 11, // Opcode: CVT_D1_S1_R1
/* 1579 */    MCD::OPC_FilterValue, 3, 50, 12, 0, // Skip to: 4706
/* 1584 */    MCD::OPC_Decode, 177, 3, 11, // Opcode: CVT_D3_S1_R1
/* 1588 */    MCD::OPC_FilterValue, 6, 30, 0, 0, // Skip to: 1623
/* 1593 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1596 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1605
/* 1601 */    MCD::OPC_Decode, 220, 4, 11, // Opcode: PRMT
/* 1605 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1614
/* 1610 */    MCD::OPC_Decode, 129, 4, 11, // Opcode: DP8_SU
/* 1614 */    MCD::OPC_FilterValue, 2, 15, 12, 0, // Skip to: 4706
/* 1619 */    MCD::OPC_Decode, 139, 3, 11, // Opcode: CVT_D1_S2_R1
/* 1623 */    MCD::OPC_FilterValue, 7, 6, 12, 0, // Skip to: 4706
/* 1628 */    MCD::OPC_CheckField, 27, 5, 2, 255, 11, 0, // Skip to: 4706
/* 1635 */    MCD::OPC_Decode, 147, 3, 11, // Opcode: CVT_D1_S3_R1
/* 1639 */    MCD::OPC_FilterValue, 68, 227, 0, 0, // Skip to: 1871
/* 1644 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1647 */    MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 1691
/* 1652 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1655 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1664
/* 1660 */    MCD::OPC_Decode, 218, 5, 13, // Opcode: SUB_P
/* 1664 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1673
/* 1669 */    MCD::OPC_Decode, 158, 4, 13, // Opcode: FSUB_P
/* 1673 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1682
/* 1678 */    MCD::OPC_Decode, 221, 2, 13, // Opcode: CVT_D0_S0_R1_P
/* 1682 */    MCD::OPC_FilterValue, 3, 203, 11, 0, // Skip to: 4706
/* 1687 */    MCD::OPC_Decode, 192, 3, 13, // Opcode: CVT_S32_F32_P
/* 1691 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 1726
/* 1696 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1699 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1708
/* 1704 */    MCD::OPC_Decode, 182, 4, 13, // Opcode: MADLO_P
/* 1708 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1717
/* 1713 */    MCD::OPC_Decode, 231, 2, 13, // Opcode: CVT_D0_S1_R1_P
/* 1717 */    MCD::OPC_FilterValue, 3, 168, 11, 0, // Skip to: 4706
/* 1722 */    MCD::OPC_Decode, 162, 3, 13, // Opcode: CVT_D2_S1_R1_P
/* 1726 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 1752
/* 1731 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1734 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1743
/* 1739 */    MCD::OPC_Decode, 245, 5, 13, // Opcode: XOR_P
/* 1743 */    MCD::OPC_FilterValue, 2, 142, 11, 0, // Skip to: 4706
/* 1748 */    MCD::OPC_Decode, 237, 2, 13, // Opcode: CVT_D0_S2_R1_P
/* 1752 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 1778
/* 1757 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1760 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1769
/* 1765 */    MCD::OPC_Decode, 196, 5, 13, // Opcode: SRA_P
/* 1769 */    MCD::OPC_FilterValue, 2, 116, 11, 0, // Skip to: 4706
/* 1774 */    MCD::OPC_Decode, 243, 2, 13, // Opcode: CVT_D0_S3_R1_P
/* 1778 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 1813
/* 1783 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1786 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1795
/* 1791 */    MCD::OPC_Decode, 188, 4, 13, // Opcode: MAX_U_P
/* 1795 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1804
/* 1800 */    MCD::OPC_Decode, 252, 2, 13, // Opcode: CVT_D1_S0_R1_P
/* 1804 */    MCD::OPC_FilterValue, 3, 81, 11, 0, // Skip to: 4706
/* 1809 */    MCD::OPC_Decode, 195, 3, 13, // Opcode: CVT_U32_F32_P
/* 1813 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 1839
/* 1818 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1821 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1830
/* 1826 */    MCD::OPC_Decode, 132, 3, 13, // Opcode: CVT_D1_S1_R1_P
/* 1830 */    MCD::OPC_FilterValue, 3, 55, 11, 0, // Skip to: 4706
/* 1835 */    MCD::OPC_Decode, 178, 3, 13, // Opcode: CVT_D3_S1_R1_P
/* 1839 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 1855
/* 1844 */    MCD::OPC_CheckField, 30, 2, 2, 39, 11, 0, // Skip to: 4706
/* 1851 */    MCD::OPC_Decode, 140, 3, 13, // Opcode: CVT_D1_S2_R1_P
/* 1855 */    MCD::OPC_FilterValue, 7, 30, 11, 0, // Skip to: 4706
/* 1860 */    MCD::OPC_CheckField, 30, 2, 2, 23, 11, 0, // Skip to: 4706
/* 1867 */    MCD::OPC_Decode, 148, 3, 13, // Opcode: CVT_D1_S3_R1_P
/* 1871 */    MCD::OPC_FilterValue, 76, 39, 0, 0, // Skip to: 1915
/* 1876 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1879 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1888
/* 1884 */    MCD::OPC_Decode, 216, 5, 14, // Opcode: SUBI
/* 1888 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1897
/* 1893 */    MCD::OPC_Decode, 243, 5, 14, // Opcode: XORI
/* 1897 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1906
/* 1902 */    MCD::OPC_Decode, 194, 5, 15, // Opcode: SRAI
/* 1906 */    MCD::OPC_FilterValue, 5, 235, 10, 0, // Skip to: 4706
/* 1911 */    MCD::OPC_Decode, 214, 4, 15, // Opcode: PACKI_Z
/* 1915 */    MCD::OPC_FilterValue, 80, 30, 0, 0, // Skip to: 1950
/* 1920 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1923 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1932
/* 1928 */    MCD::OPC_Decode, 217, 5, 17, // Opcode: SUBI_P
/* 1932 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1941
/* 1937 */    MCD::OPC_Decode, 244, 5, 17, // Opcode: XORI_P
/* 1941 */    MCD::OPC_FilterValue, 3, 200, 10, 0, // Skip to: 4706
/* 1946 */    MCD::OPC_Decode, 195, 5, 18, // Opcode: SRAI_P
/* 1950 */    MCD::OPC_FilterValue, 88, 77, 0, 0, // Skip to: 2032
/* 1955 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1958 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1974
/* 1963 */    MCD::OPC_CheckField, 23, 4, 0, 176, 10, 0, // Skip to: 4706
/* 1970 */    MCD::OPC_Decode, 137, 5, 19, // Opcode: SETP_LE
/* 1974 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 1990
/* 1979 */    MCD::OPC_CheckField, 23, 4, 0, 160, 10, 0, // Skip to: 4706
/* 1986 */    MCD::OPC_Decode, 237, 4, 19, // Opcode: SETP_GE
/* 1990 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2006
/* 1995 */    MCD::OPC_CheckField, 23, 4, 0, 144, 10, 0, // Skip to: 4706
/* 2002 */    MCD::OPC_Decode, 247, 4, 19, // Opcode: SETP_GE_U
/* 2006 */    MCD::OPC_FilterValue, 3, 135, 10, 0, // Skip to: 4706
/* 2011 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2014 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2023
/* 2019 */    MCD::OPC_Decode, 166, 5, 19, // Opcode: SETP_NE_F
/* 2023 */    MCD::OPC_FilterValue, 1, 118, 10, 0, // Skip to: 4706
/* 2028 */    MCD::OPC_Decode, 167, 5, 19, // Opcode: SETP_NE_F1
/* 2032 */    MCD::OPC_FilterValue, 92, 39, 0, 0, // Skip to: 2076
/* 2037 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2040 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2049
/* 2045 */    MCD::OPC_Decode, 144, 5, 20, // Opcode: SETP_LE_I
/* 2049 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2058
/* 2054 */    MCD::OPC_Decode, 244, 4, 20, // Opcode: SETP_GE_I
/* 2058 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2067
/* 2063 */    MCD::OPC_Decode, 248, 4, 20, // Opcode: SETP_GE_U_I
/* 2067 */    MCD::OPC_FilterValue, 3, 74, 10, 0, // Skip to: 4706
/* 2072 */    MCD::OPC_Decode, 169, 5, 20, // Opcode: SETP_NE_F_I
/* 2076 */    MCD::OPC_FilterValue, 96, 75, 0, 0, // Skip to: 2156
/* 2081 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2084 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2093
/* 2089 */    MCD::OPC_Decode, 198, 5, 14, // Opcode: ST_GLOBAL
/* 2093 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2102
/* 2098 */    MCD::OPC_Decode, 199, 5, 21, // Opcode: ST_GLOBAL_IDX
/* 2102 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2111
/* 2107 */    MCD::OPC_Decode, 208, 5, 22, // Opcode: ST_PRED_G
/* 2111 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2120
/* 2116 */    MCD::OPC_Decode, 202, 5, 23, // Opcode: ST_GLOBAL_SLOT
/* 2120 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2129
/* 2125 */    MCD::OPC_Decode, 207, 5, 24, // Opcode: ST_LOCAL
/* 2129 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2138
/* 2134 */    MCD::OPC_Decode, 222, 5, 21, // Opcode: SZ_GLOBAL_LD_S8
/* 2138 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 2147
/* 2143 */    MCD::OPC_Decode, 228, 5, 21, // Opcode: SZ_GLOBAL_ST_16
/* 2147 */    MCD::OPC_FilterValue, 7, 250, 9, 0, // Skip to: 4706
/* 2152 */    MCD::OPC_Decode, 232, 5, 21, // Opcode: SZ_SHARED_LD_S16
/* 2156 */    MCD::OPC_FilterValue, 100, 57, 0, 0, // Skip to: 2218
/* 2161 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2164 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2173
/* 2169 */    MCD::OPC_Decode, 191, 2, 25, // Opcode: ATOM_MIN_S_G
/* 2173 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2182
/* 2178 */    MCD::OPC_Decode, 183, 2, 25, // Opcode: ATOM_AND_G
/* 2182 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2191
/* 2187 */    MCD::OPC_Decode, 179, 2, 25, // Opcode: ATOM_ADD_F_G
/* 2191 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2200
/* 2196 */    MCD::OPC_Decode, 192, 2, 25, // Opcode: ATOM_MIN_S_S
/* 2200 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2209
/* 2205 */    MCD::OPC_Decode, 184, 2, 25, // Opcode: ATOM_AND_S
/* 2209 */    MCD::OPC_FilterValue, 6, 188, 9, 0, // Skip to: 4706
/* 2214 */    MCD::OPC_Decode, 180, 2, 25, // Opcode: ATOM_ADD_F_S
/* 2218 */    MCD::OPC_FilterValue, 104, 35, 0, 0, // Skip to: 2258
/* 2223 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2226 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2235
/* 2231 */    MCD::OPC_Decode, 203, 2, 35, // Opcode: BRA_PRED
/* 2235 */    MCD::OPC_FilterValue, 1, 162, 9, 0, // Skip to: 4706
/* 2240 */    MCD::OPC_CheckField, 30, 2, 0, 155, 9, 0, // Skip to: 4706
/* 2247 */    MCD::OPC_CheckField, 15, 12, 0, 148, 9, 0, // Skip to: 4706
/* 2254 */    MCD::OPC_Decode, 206, 4, 36, // Opcode: NANOWAIT
/* 2258 */    MCD::OPC_FilterValue, 112, 95, 0, 0, // Skip to: 2358
/* 2263 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2266 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 2289
/* 2271 */    MCD::OPC_CheckField, 30, 2, 0, 124, 9, 0, // Skip to: 4706
/* 2278 */    MCD::OPC_CheckField, 24, 3, 0, 117, 9, 0, // Skip to: 4706
/* 2285 */    MCD::OPC_Decode, 181, 5, 28, // Opcode: SHFL_UP
/* 2289 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 2312
/* 2294 */    MCD::OPC_CheckField, 22, 5, 0, 101, 9, 0, // Skip to: 4706
/* 2301 */    MCD::OPC_CheckField, 11, 8, 0, 94, 9, 0, // Skip to: 4706
/* 2308 */    MCD::OPC_Decode, 240, 5, 29, // Opcode: VOTE_ALL
/* 2312 */    MCD::OPC_FilterValue, 2, 18, 0, 0, // Skip to: 2335
/* 2317 */    MCD::OPC_CheckField, 19, 8, 0, 78, 9, 0, // Skip to: 4706
/* 2324 */    MCD::OPC_CheckField, 11, 4, 0, 71, 9, 0, // Skip to: 4706
/* 2331 */    MCD::OPC_Decode, 238, 5, 37, // Opcode: UNBALLOT
/* 2335 */    MCD::OPC_FilterValue, 4, 62, 9, 0, // Skip to: 4706
/* 2340 */    MCD::OPC_CheckField, 30, 2, 0, 55, 9, 0, // Skip to: 4706
/* 2347 */    MCD::OPC_CheckField, 23, 4, 0, 48, 9, 0, // Skip to: 4706
/* 2354 */    MCD::OPC_Decode, 182, 5, 31, // Opcode: SHFL_UP_R
/* 2358 */    MCD::OPC_FilterValue, 124, 145, 0, 0, // Skip to: 2508
/* 2363 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2366 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 2399
/* 2371 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2374 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2390
/* 2379 */    MCD::OPC_CheckField, 23, 4, 0, 16, 9, 0, // Skip to: 4706
/* 2386 */    MCD::OPC_Decode, 145, 5, 33, // Opcode: SETP_LE_NP
/* 2390 */    MCD::OPC_FilterValue, 1, 7, 9, 0, // Skip to: 4706
/* 2395 */    MCD::OPC_Decode, 146, 5, 34, // Opcode: SETP_LE_NPI
/* 2399 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 2432
/* 2404 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2407 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2423
/* 2412 */    MCD::OPC_CheckField, 23, 4, 0, 239, 8, 0, // Skip to: 4706
/* 2419 */    MCD::OPC_Decode, 245, 4, 33, // Opcode: SETP_GE_NP
/* 2423 */    MCD::OPC_FilterValue, 1, 230, 8, 0, // Skip to: 4706
/* 2428 */    MCD::OPC_Decode, 246, 4, 34, // Opcode: SETP_GE_NPI
/* 2432 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 2465
/* 2437 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2440 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2456
/* 2445 */    MCD::OPC_CheckField, 23, 4, 0, 206, 8, 0, // Skip to: 4706
/* 2452 */    MCD::OPC_Decode, 249, 4, 33, // Opcode: SETP_GE_U_NP
/* 2456 */    MCD::OPC_FilterValue, 1, 197, 8, 0, // Skip to: 4706
/* 2461 */    MCD::OPC_Decode, 250, 4, 34, // Opcode: SETP_GE_U_NPI
/* 2465 */    MCD::OPC_FilterValue, 3, 188, 8, 0, // Skip to: 4706
/* 2470 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2473 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 2499
/* 2478 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2481 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2490
/* 2486 */    MCD::OPC_Decode, 170, 5, 33, // Opcode: SETP_NE_F_NP
/* 2490 */    MCD::OPC_FilterValue, 1, 163, 8, 0, // Skip to: 4706
/* 2495 */    MCD::OPC_Decode, 168, 5, 33, // Opcode: SETP_NE_F1_NP
/* 2499 */    MCD::OPC_FilterValue, 1, 154, 8, 0, // Skip to: 4706
/* 2504 */    MCD::OPC_Decode, 171, 5, 34, // Opcode: SETP_NE_F_NPI
/* 2508 */    MCD::OPC_FilterValue, 128, 1, 53, 1, 0, // Skip to: 2823
/* 2514 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2517 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 2570
/* 2522 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2525 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2534
/* 2530 */    MCD::OPC_Decode, 204, 4, 11, // Opcode: MUL_LO
/* 2534 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2543
/* 2539 */    MCD::OPC_Decode, 148, 4, 11, // Opcode: FMUL
/* 2543 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2552
/* 2548 */    MCD::OPC_Decode, 222, 2, 11, // Opcode: CVT_D0_S0_R2
/* 2552 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2561
/* 2557 */    MCD::OPC_Decode, 155, 3, 11, // Opcode: CVT_D2_S0_R2
/* 2561 */    MCD::OPC_FilterValue, 8, 92, 8, 0, // Skip to: 4706
/* 2566 */    MCD::OPC_Decode, 192, 5, 11, // Opcode: SQRT_F32
/* 2570 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 2623
/* 2575 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2578 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2587
/* 2583 */    MCD::OPC_Decode, 179, 4, 11, // Opcode: MADHI_S
/* 2587 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2596
/* 2592 */    MCD::OPC_Decode, 153, 4, 11, // Opcode: FNEG_F0
/* 2596 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2605
/* 2601 */    MCD::OPC_Decode, 232, 2, 11, // Opcode: CVT_D0_S1_R2
/* 2605 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2614
/* 2610 */    MCD::OPC_Decode, 163, 3, 11, // Opcode: CVT_D2_S1_R2
/* 2614 */    MCD::OPC_FilterValue, 8, 39, 8, 0, // Skip to: 4706
/* 2619 */    MCD::OPC_Decode, 210, 2, 11, // Opcode: COS_F32
/* 2623 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 2658
/* 2628 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2631 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2640
/* 2636 */    MCD::OPC_Decode, 174, 2, 11, // Opcode: ANDN
/* 2640 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2649
/* 2645 */    MCD::OPC_Decode, 149, 4, 11, // Opcode: FMUL_F1
/* 2649 */    MCD::OPC_FilterValue, 2, 4, 8, 0, // Skip to: 4706
/* 2654 */    MCD::OPC_Decode, 238, 2, 11, // Opcode: CVT_D0_S2_R2
/* 2658 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 2693
/* 2663 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2666 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2675
/* 2671 */    MCD::OPC_Decode, 189, 4, 11, // Opcode: MIN_S
/* 2675 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2684
/* 2680 */    MCD::OPC_Decode, 154, 4, 11, // Opcode: FNEG_F1
/* 2684 */    MCD::OPC_FilterValue, 2, 225, 7, 0, // Skip to: 4706
/* 2689 */    MCD::OPC_Decode, 244, 2, 11, // Opcode: CVT_D0_S3_R2
/* 2693 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 2728
/* 2698 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2701 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2710
/* 2706 */    MCD::OPC_Decode, 254, 3, 11, // Opcode: DP4_US
/* 2710 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2719
/* 2715 */    MCD::OPC_Decode, 253, 2, 11, // Opcode: CVT_D1_S0_R2
/* 2719 */    MCD::OPC_FilterValue, 3, 190, 7, 0, // Skip to: 4706
/* 2724 */    MCD::OPC_Decode, 171, 3, 11, // Opcode: CVT_D3_S0_R2
/* 2728 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 2772
/* 2733 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2736 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2745
/* 2741 */    MCD::OPC_Decode, 218, 4, 11, // Opcode: POPC
/* 2745 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2754
/* 2750 */    MCD::OPC_Decode, 250, 3, 11, // Opcode: DP4_E4M3
/* 2754 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2763
/* 2759 */    MCD::OPC_Decode, 133, 3, 11, // Opcode: CVT_D1_S1_R2
/* 2763 */    MCD::OPC_FilterValue, 3, 146, 7, 0, // Skip to: 4706
/* 2768 */    MCD::OPC_Decode, 179, 3, 11, // Opcode: CVT_D3_S1_R2
/* 2772 */    MCD::OPC_FilterValue, 6, 30, 0, 0, // Skip to: 2807
/* 2777 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2780 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2789
/* 2785 */    MCD::OPC_Decode, 180, 4, 11, // Opcode: MADHI_U
/* 2789 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2798
/* 2794 */    MCD::OPC_Decode, 130, 4, 11, // Opcode: DP8_US
/* 2798 */    MCD::OPC_FilterValue, 2, 111, 7, 0, // Skip to: 4706
/* 2803 */    MCD::OPC_Decode, 141, 3, 11, // Opcode: CVT_D1_S2_R2
/* 2807 */    MCD::OPC_FilterValue, 7, 102, 7, 0, // Skip to: 4706
/* 2812 */    MCD::OPC_CheckField, 27, 5, 2, 95, 7, 0, // Skip to: 4706
/* 2819 */    MCD::OPC_Decode, 149, 3, 11, // Opcode: CVT_D1_S3_R2
/* 2823 */    MCD::OPC_FilterValue, 132, 1, 199, 0, 0, // Skip to: 3028
/* 2829 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2832 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 2867
/* 2837 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2840 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2849
/* 2845 */    MCD::OPC_Decode, 151, 4, 13, // Opcode: FMUL_P
/* 2849 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2858
/* 2854 */    MCD::OPC_Decode, 223, 2, 13, // Opcode: CVT_D0_S0_R2_P
/* 2858 */    MCD::OPC_FilterValue, 3, 51, 7, 0, // Skip to: 4706
/* 2863 */    MCD::OPC_Decode, 156, 3, 13, // Opcode: CVT_D2_S0_R2_P
/* 2867 */    MCD::OPC_FilterValue, 1, 21, 0, 0, // Skip to: 2893
/* 2872 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2875 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2884
/* 2880 */    MCD::OPC_Decode, 233, 2, 13, // Opcode: CVT_D0_S1_R2_P
/* 2884 */    MCD::OPC_FilterValue, 3, 25, 7, 0, // Skip to: 4706
/* 2889 */    MCD::OPC_Decode, 164, 3, 13, // Opcode: CVT_D2_S1_R2_P
/* 2893 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2909
/* 2898 */    MCD::OPC_CheckField, 30, 2, 2, 9, 7, 0, // Skip to: 4706
/* 2905 */    MCD::OPC_Decode, 239, 2, 13, // Opcode: CVT_D0_S2_R2_P
/* 2909 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 2935
/* 2914 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2917 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2926
/* 2922 */    MCD::OPC_Decode, 190, 4, 13, // Opcode: MIN_S_P
/* 2926 */    MCD::OPC_FilterValue, 2, 239, 6, 0, // Skip to: 4706
/* 2931 */    MCD::OPC_Decode, 245, 2, 13, // Opcode: CVT_D0_S3_R2_P
/* 2935 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 2970
/* 2940 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2943 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2952
/* 2948 */    MCD::OPC_Decode, 197, 4, 38, // Opcode: MOV_P
/* 2952 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2961
/* 2957 */    MCD::OPC_Decode, 254, 2, 13, // Opcode: CVT_D1_S0_R2_P
/* 2961 */    MCD::OPC_FilterValue, 3, 204, 6, 0, // Skip to: 4706
/* 2966 */    MCD::OPC_Decode, 172, 3, 13, // Opcode: CVT_D3_S0_R2_P
/* 2970 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 2996
/* 2975 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2978 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2987
/* 2983 */    MCD::OPC_Decode, 134, 3, 13, // Opcode: CVT_D1_S1_R2_P
/* 2987 */    MCD::OPC_FilterValue, 3, 178, 6, 0, // Skip to: 4706
/* 2992 */    MCD::OPC_Decode, 180, 3, 13, // Opcode: CVT_D3_S1_R2_P
/* 2996 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 3012
/* 3001 */    MCD::OPC_CheckField, 30, 2, 2, 162, 6, 0, // Skip to: 4706
/* 3008 */    MCD::OPC_Decode, 142, 3, 13, // Opcode: CVT_D1_S2_R2_P
/* 3012 */    MCD::OPC_FilterValue, 7, 153, 6, 0, // Skip to: 4706
/* 3017 */    MCD::OPC_CheckField, 30, 2, 2, 146, 6, 0, // Skip to: 4706
/* 3024 */    MCD::OPC_Decode, 150, 3, 13, // Opcode: CVT_D1_S3_R2_P
/* 3028 */    MCD::OPC_FilterValue, 140, 1, 30, 0, 0, // Skip to: 3064
/* 3034 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3037 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3046
/* 3042 */    MCD::OPC_Decode, 198, 4, 14, // Opcode: MULI
/* 3046 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3055
/* 3051 */    MCD::OPC_Decode, 175, 2, 14, // Opcode: ANDNI
/* 3055 */    MCD::OPC_FilterValue, 5, 110, 6, 0, // Skip to: 4706
/* 3060 */    MCD::OPC_Decode, 239, 5, 15, // Opcode: UNPACKI
/* 3064 */    MCD::OPC_FilterValue, 144, 1, 21, 0, 0, // Skip to: 3091
/* 3070 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3073 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3082
/* 3078 */    MCD::OPC_Decode, 199, 4, 17, // Opcode: MULI_P
/* 3082 */    MCD::OPC_FilterValue, 2, 83, 6, 0, // Skip to: 4706
/* 3087 */    MCD::OPC_Decode, 176, 2, 17, // Opcode: ANDNI_P
/* 3091 */    MCD::OPC_FilterValue, 152, 1, 87, 0, 0, // Skip to: 3184
/* 3097 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3100 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3116
/* 3105 */    MCD::OPC_CheckField, 23, 4, 0, 58, 6, 0, // Skip to: 4706
/* 3112 */    MCD::OPC_Decode, 227, 4, 19, // Opcode: SETP_EQ
/* 3116 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 3132
/* 3121 */    MCD::OPC_CheckField, 23, 4, 0, 42, 6, 0, // Skip to: 4706
/* 3128 */    MCD::OPC_Decode, 161, 5, 19, // Opcode: SETP_LT_U
/* 3132 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 3158
/* 3137 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3140 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3149
/* 3145 */    MCD::OPC_Decode, 152, 5, 19, // Opcode: SETP_LT_F
/* 3149 */    MCD::OPC_FilterValue, 1, 16, 6, 0, // Skip to: 4706
/* 3154 */    MCD::OPC_Decode, 153, 5, 19, // Opcode: SETP_LT_F1
/* 3158 */    MCD::OPC_FilterValue, 3, 7, 6, 0, // Skip to: 4706
/* 3163 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3166 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3175
/* 3171 */    MCD::OPC_Decode, 252, 4, 19, // Opcode: SETP_GT_F
/* 3175 */    MCD::OPC_FilterValue, 1, 246, 5, 0, // Skip to: 4706
/* 3180 */    MCD::OPC_Decode, 253, 4, 19, // Opcode: SETP_GT_F1
/* 3184 */    MCD::OPC_FilterValue, 156, 1, 39, 0, 0, // Skip to: 3229
/* 3190 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3193 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3202
/* 3198 */    MCD::OPC_Decode, 234, 4, 20, // Opcode: SETP_EQ_I
/* 3202 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3211
/* 3207 */    MCD::OPC_Decode, 162, 5, 20, // Opcode: SETP_LT_U_I
/* 3211 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3220
/* 3216 */    MCD::OPC_Decode, 155, 5, 20, // Opcode: SETP_LT_F_I
/* 3220 */    MCD::OPC_FilterValue, 3, 201, 5, 0, // Skip to: 4706
/* 3225 */    MCD::OPC_Decode, 255, 4, 20, // Opcode: SETP_GT_F_I
/* 3229 */    MCD::OPC_FilterValue, 160, 1, 66, 0, 0, // Skip to: 3301
/* 3235 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3238 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3247
/* 3243 */    MCD::OPC_Decode, 174, 4, 14, // Opcode: LD_SHARED
/* 3247 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3256
/* 3252 */    MCD::OPC_Decode, 175, 4, 21, // Opcode: LD_SHARED_IDX
/* 3256 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3265
/* 3261 */    MCD::OPC_Decode, 173, 4, 22, // Opcode: LD_PRED_S
/* 3265 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3274
/* 3270 */    MCD::OPC_Decode, 172, 4, 39, // Opcode: LD_PRED_LOCAL
/* 3274 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 3283
/* 3279 */    MCD::OPC_Decode, 224, 5, 21, // Opcode: SZ_GLOBAL_LD_U16
/* 3283 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 3292
/* 3288 */    MCD::OPC_Decode, 235, 5, 21, // Opcode: SZ_SHARED_LD_U8
/* 3292 */    MCD::OPC_FilterValue, 7, 129, 5, 0, // Skip to: 4706
/* 3297 */    MCD::OPC_Decode, 237, 5, 21, // Opcode: SZ_SHARED_ST_8
/* 3301 */    MCD::OPC_FilterValue, 164, 1, 39, 0, 0, // Skip to: 3346
/* 3307 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3310 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3319
/* 3315 */    MCD::OPC_Decode, 193, 2, 25, // Opcode: ATOM_MIN_U_G
/* 3319 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3328
/* 3324 */    MCD::OPC_Decode, 195, 2, 25, // Opcode: ATOM_OR_G
/* 3328 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3337
/* 3333 */    MCD::OPC_Decode, 194, 2, 25, // Opcode: ATOM_MIN_U_S
/* 3337 */    MCD::OPC_FilterValue, 5, 84, 5, 0, // Skip to: 4706
/* 3342 */    MCD::OPC_Decode, 196, 2, 25, // Opcode: ATOM_OR_S
/* 3346 */    MCD::OPC_FilterValue, 168, 1, 35, 0, 0, // Skip to: 3387
/* 3352 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3355 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3364
/* 3360 */    MCD::OPC_Decode, 205, 2, 40, // Opcode: CALL
/* 3364 */    MCD::OPC_FilterValue, 1, 57, 5, 0, // Skip to: 4706
/* 3369 */    MCD::OPC_CheckField, 30, 2, 0, 50, 5, 0, // Skip to: 4706
/* 3376 */    MCD::OPC_CheckField, 19, 8, 0, 43, 5, 0, // Skip to: 4706
/* 3383 */    MCD::OPC_Decode, 194, 4, 41, // Opcode: MONITOR
/* 3387 */    MCD::OPC_FilterValue, 176, 1, 49, 0, 0, // Skip to: 3442
/* 3393 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3396 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 3419
/* 3401 */    MCD::OPC_CheckField, 30, 2, 0, 18, 5, 0, // Skip to: 4706
/* 3408 */    MCD::OPC_CheckField, 24, 3, 0, 11, 5, 0, // Skip to: 4706
/* 3415 */    MCD::OPC_Decode, 177, 5, 28, // Opcode: SHFL_DOWN
/* 3419 */    MCD::OPC_FilterValue, 4, 2, 5, 0, // Skip to: 4706
/* 3424 */    MCD::OPC_CheckField, 30, 2, 0, 251, 4, 0, // Skip to: 4706
/* 3431 */    MCD::OPC_CheckField, 23, 4, 0, 244, 4, 0, // Skip to: 4706
/* 3438 */    MCD::OPC_Decode, 178, 5, 31, // Opcode: SHFL_DOWN_R
/* 3442 */    MCD::OPC_FilterValue, 188, 1, 155, 0, 0, // Skip to: 3603
/* 3448 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3451 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 3484
/* 3456 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3459 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3475
/* 3464 */    MCD::OPC_CheckField, 23, 4, 0, 211, 4, 0, // Skip to: 4706
/* 3471 */    MCD::OPC_Decode, 235, 4, 33, // Opcode: SETP_EQ_NP
/* 3475 */    MCD::OPC_FilterValue, 1, 202, 4, 0, // Skip to: 4706
/* 3480 */    MCD::OPC_Decode, 236, 4, 34, // Opcode: SETP_EQ_NPI
/* 3484 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 3517
/* 3489 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3492 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3508
/* 3497 */    MCD::OPC_CheckField, 23, 4, 0, 178, 4, 0, // Skip to: 4706
/* 3504 */    MCD::OPC_Decode, 163, 5, 33, // Opcode: SETP_LT_U_NP
/* 3508 */    MCD::OPC_FilterValue, 1, 169, 4, 0, // Skip to: 4706
/* 3513 */    MCD::OPC_Decode, 164, 5, 34, // Opcode: SETP_LT_U_NPI
/* 3517 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 3560
/* 3522 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3525 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3551
/* 3530 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3533 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3542
/* 3538 */    MCD::OPC_Decode, 156, 5, 33, // Opcode: SETP_LT_F_NP
/* 3542 */    MCD::OPC_FilterValue, 1, 135, 4, 0, // Skip to: 4706
/* 3547 */    MCD::OPC_Decode, 154, 5, 33, // Opcode: SETP_LT_F1_NP
/* 3551 */    MCD::OPC_FilterValue, 1, 126, 4, 0, // Skip to: 4706
/* 3556 */    MCD::OPC_Decode, 157, 5, 34, // Opcode: SETP_LT_F_NPI
/* 3560 */    MCD::OPC_FilterValue, 3, 117, 4, 0, // Skip to: 4706
/* 3565 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3568 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3594
/* 3573 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3576 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3585
/* 3581 */    MCD::OPC_Decode, 128, 5, 33, // Opcode: SETP_GT_F_NP
/* 3585 */    MCD::OPC_FilterValue, 1, 92, 4, 0, // Skip to: 4706
/* 3590 */    MCD::OPC_Decode, 254, 4, 33, // Opcode: SETP_GT_F1_NP
/* 3594 */    MCD::OPC_FilterValue, 1, 83, 4, 0, // Skip to: 4706
/* 3599 */    MCD::OPC_Decode, 129, 5, 34, // Opcode: SETP_GT_F_NPI
/* 3603 */    MCD::OPC_FilterValue, 192, 1, 44, 1, 0, // Skip to: 3909
/* 3609 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3612 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 3665
/* 3617 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3620 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3629
/* 3625 */    MCD::OPC_Decode, 200, 4, 11, // Opcode: MUL_HI_S
/* 3629 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3638
/* 3634 */    MCD::OPC_Decode, 142, 4, 11, // Opcode: FFMA_F0
/* 3638 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3647
/* 3643 */    MCD::OPC_Decode, 224, 2, 11, // Opcode: CVT_D0_S0_R3
/* 3647 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3656
/* 3652 */    MCD::OPC_Decode, 157, 3, 11, // Opcode: CVT_D2_S0_R3
/* 3656 */    MCD::OPC_FilterValue, 8, 21, 4, 0, // Skip to: 4706
/* 3661 */    MCD::OPC_Decode, 132, 4, 11, // Opcode: EX2_F32
/* 3665 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 3718
/* 3670 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3673 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3682
/* 3678 */    MCD::OPC_Decode, 171, 2, 11, // Opcode: AND
/* 3682 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3691
/* 3687 */    MCD::OPC_Decode, 133, 4, 11, // Opcode: FABS_F0
/* 3691 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3700
/* 3696 */    MCD::OPC_Decode, 234, 2, 11, // Opcode: CVT_D0_S1_R3
/* 3700 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3709
/* 3705 */    MCD::OPC_Decode, 165, 3, 11, // Opcode: CVT_D2_S1_R3
/* 3709 */    MCD::OPC_FilterValue, 8, 224, 3, 0, // Skip to: 4706
/* 3714 */    MCD::OPC_Decode, 224, 4, 11, // Opcode: RCP_U32
/* 3718 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 3753
/* 3723 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3726 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3735
/* 3731 */    MCD::OPC_Decode, 183, 5, 11, // Opcode: SHL
/* 3735 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3744
/* 3740 */    MCD::OPC_Decode, 143, 4, 11, // Opcode: FFMA_F1
/* 3744 */    MCD::OPC_FilterValue, 2, 189, 3, 0, // Skip to: 4706
/* 3749 */    MCD::OPC_Decode, 240, 2, 11, // Opcode: CVT_D0_S2_R3
/* 3753 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 3788
/* 3758 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3761 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3770
/* 3766 */    MCD::OPC_Decode, 192, 4, 11, // Opcode: MIN_U
/* 3770 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3779
/* 3775 */    MCD::OPC_Decode, 134, 4, 11, // Opcode: FABS_F1
/* 3779 */    MCD::OPC_FilterValue, 2, 154, 3, 0, // Skip to: 4706
/* 3784 */    MCD::OPC_Decode, 246, 2, 11, // Opcode: CVT_D0_S3_R3
/* 3788 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 3823
/* 3793 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3796 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3805
/* 3801 */    MCD::OPC_Decode, 255, 3, 11, // Opcode: DP4_UU
/* 3805 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3814
/* 3810 */    MCD::OPC_Decode, 255, 2, 11, // Opcode: CVT_D1_S0_R3
/* 3814 */    MCD::OPC_FilterValue, 3, 119, 3, 0, // Skip to: 4706
/* 3819 */    MCD::OPC_Decode, 173, 3, 11, // Opcode: CVT_D3_S0_R3
/* 3823 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 3867
/* 3828 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3831 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3840
/* 3836 */    MCD::OPC_Decode, 209, 2, 11, // Opcode: CLZ
/* 3840 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3849
/* 3845 */    MCD::OPC_Decode, 251, 3, 11, // Opcode: DP4_E5M2
/* 3849 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3858
/* 3854 */    MCD::OPC_Decode, 135, 3, 11, // Opcode: CVT_D1_S1_R3
/* 3858 */    MCD::OPC_FilterValue, 3, 75, 3, 0, // Skip to: 4706
/* 3863 */    MCD::OPC_Decode, 181, 3, 11, // Opcode: CVT_D3_S1_R3
/* 3867 */    MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 3893
/* 3872 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3875 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3884
/* 3880 */    MCD::OPC_Decode, 131, 4, 11, // Opcode: DP8_UU
/* 3884 */    MCD::OPC_FilterValue, 2, 49, 3, 0, // Skip to: 4706
/* 3889 */    MCD::OPC_Decode, 143, 3, 11, // Opcode: CVT_D1_S2_R3
/* 3893 */    MCD::OPC_FilterValue, 7, 40, 3, 0, // Skip to: 4706
/* 3898 */    MCD::OPC_CheckField, 27, 5, 2, 33, 3, 0, // Skip to: 4706
/* 3905 */    MCD::OPC_Decode, 151, 3, 11, // Opcode: CVT_D1_S3_R3
/* 3909 */    MCD::OPC_FilterValue, 196, 1, 218, 0, 0, // Skip to: 4133
/* 3915 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3918 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 3953
/* 3923 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3926 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3935
/* 3931 */    MCD::OPC_Decode, 201, 4, 13, // Opcode: MUL_HI_S_P
/* 3935 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3944
/* 3940 */    MCD::OPC_Decode, 225, 2, 13, // Opcode: CVT_D0_S0_R3_P
/* 3944 */    MCD::OPC_FilterValue, 3, 245, 2, 0, // Skip to: 4706
/* 3949 */    MCD::OPC_Decode, 158, 3, 13, // Opcode: CVT_D2_S0_R3_P
/* 3953 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 3988
/* 3958 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3961 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3970
/* 3966 */    MCD::OPC_Decode, 177, 2, 13, // Opcode: AND_P
/* 3970 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3979
/* 3975 */    MCD::OPC_Decode, 235, 2, 13, // Opcode: CVT_D0_S1_R3_P
/* 3979 */    MCD::OPC_FilterValue, 3, 210, 2, 0, // Skip to: 4706
/* 3984 */    MCD::OPC_Decode, 166, 3, 13, // Opcode: CVT_D2_S1_R3_P
/* 3988 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 4014
/* 3993 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3996 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4005
/* 4001 */    MCD::OPC_Decode, 186, 5, 13, // Opcode: SHL_P
/* 4005 */    MCD::OPC_FilterValue, 2, 184, 2, 0, // Skip to: 4706
/* 4010 */    MCD::OPC_Decode, 241, 2, 13, // Opcode: CVT_D0_S2_R3_P
/* 4014 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 4040
/* 4019 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4022 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4031
/* 4027 */    MCD::OPC_Decode, 193, 4, 13, // Opcode: MIN_U_P
/* 4031 */    MCD::OPC_FilterValue, 2, 158, 2, 0, // Skip to: 4706
/* 4036 */    MCD::OPC_Decode, 247, 2, 13, // Opcode: CVT_D0_S3_R3_P
/* 4040 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 4075
/* 4045 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4048 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4057
/* 4053 */    MCD::OPC_Decode, 226, 4, 13, // Opcode: SEL
/* 4057 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4066
/* 4062 */    MCD::OPC_Decode, 128, 3, 13, // Opcode: CVT_D1_S0_R3_P
/* 4066 */    MCD::OPC_FilterValue, 3, 123, 2, 0, // Skip to: 4706
/* 4071 */    MCD::OPC_Decode, 174, 3, 13, // Opcode: CVT_D3_S0_R3_P
/* 4075 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 4101
/* 4080 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4083 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4092
/* 4088 */    MCD::OPC_Decode, 136, 3, 13, // Opcode: CVT_D1_S1_R3_P
/* 4092 */    MCD::OPC_FilterValue, 3, 97, 2, 0, // Skip to: 4706
/* 4097 */    MCD::OPC_Decode, 182, 3, 13, // Opcode: CVT_D3_S1_R3_P
/* 4101 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 4117
/* 4106 */    MCD::OPC_CheckField, 30, 2, 2, 81, 2, 0, // Skip to: 4706
/* 4113 */    MCD::OPC_Decode, 144, 3, 13, // Opcode: CVT_D1_S2_R3_P
/* 4117 */    MCD::OPC_FilterValue, 7, 72, 2, 0, // Skip to: 4706
/* 4122 */    MCD::OPC_CheckField, 30, 2, 2, 65, 2, 0, // Skip to: 4706
/* 4129 */    MCD::OPC_Decode, 152, 3, 13, // Opcode: CVT_D1_S3_R3_P
/* 4133 */    MCD::OPC_FilterValue, 204, 1, 21, 0, 0, // Skip to: 4160
/* 4139 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4142 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4151
/* 4147 */    MCD::OPC_Decode, 172, 2, 14, // Opcode: ANDI
/* 4151 */    MCD::OPC_FilterValue, 2, 38, 2, 0, // Skip to: 4706
/* 4156 */    MCD::OPC_Decode, 184, 5, 15, // Opcode: SHLI
/* 4160 */    MCD::OPC_FilterValue, 208, 1, 21, 0, 0, // Skip to: 4187
/* 4166 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4169 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4178
/* 4174 */    MCD::OPC_Decode, 173, 2, 17, // Opcode: ANDI_P
/* 4178 */    MCD::OPC_FilterValue, 2, 11, 2, 0, // Skip to: 4706
/* 4183 */    MCD::OPC_Decode, 185, 5, 18, // Opcode: SHLI_P
/* 4187 */    MCD::OPC_FilterValue, 216, 1, 87, 0, 0, // Skip to: 4280
/* 4193 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4196 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4212
/* 4201 */    MCD::OPC_CheckField, 23, 4, 0, 242, 1, 0, // Skip to: 4706
/* 4208 */    MCD::OPC_Decode, 165, 5, 19, // Opcode: SETP_NE
/* 4212 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 4228
/* 4217 */    MCD::OPC_CheckField, 23, 4, 0, 226, 1, 0, // Skip to: 4706
/* 4224 */    MCD::OPC_Decode, 147, 5, 19, // Opcode: SETP_LE_U
/* 4228 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 4254
/* 4233 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4236 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4245
/* 4241 */    MCD::OPC_Decode, 138, 5, 19, // Opcode: SETP_LE_F
/* 4245 */    MCD::OPC_FilterValue, 1, 200, 1, 0, // Skip to: 4706
/* 4250 */    MCD::OPC_Decode, 139, 5, 19, // Opcode: SETP_LE_F1
/* 4254 */    MCD::OPC_FilterValue, 3, 191, 1, 0, // Skip to: 4706
/* 4259 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4262 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4271
/* 4267 */    MCD::OPC_Decode, 238, 4, 19, // Opcode: SETP_GE_F
/* 4271 */    MCD::OPC_FilterValue, 1, 174, 1, 0, // Skip to: 4706
/* 4276 */    MCD::OPC_Decode, 239, 4, 19, // Opcode: SETP_GE_F1
/* 4280 */    MCD::OPC_FilterValue, 220, 1, 39, 0, 0, // Skip to: 4325
/* 4286 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4289 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4298
/* 4294 */    MCD::OPC_Decode, 172, 5, 20, // Opcode: SETP_NE_I
/* 4298 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4307
/* 4303 */    MCD::OPC_Decode, 148, 5, 20, // Opcode: SETP_LE_U_I
/* 4307 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4316
/* 4312 */    MCD::OPC_Decode, 141, 5, 20, // Opcode: SETP_LE_F_I
/* 4316 */    MCD::OPC_FilterValue, 3, 129, 1, 0, // Skip to: 4706
/* 4321 */    MCD::OPC_Decode, 241, 4, 20, // Opcode: SETP_GE_F_I
/* 4325 */    MCD::OPC_FilterValue, 224, 1, 66, 0, 0, // Skip to: 4397
/* 4331 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4334 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4343
/* 4339 */    MCD::OPC_Decode, 211, 5, 14, // Opcode: ST_SHARED
/* 4343 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4352
/* 4348 */    MCD::OPC_Decode, 212, 5, 21, // Opcode: ST_SHARED_IDX
/* 4352 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4361
/* 4357 */    MCD::OPC_Decode, 210, 5, 22, // Opcode: ST_PRED_S
/* 4361 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4370
/* 4366 */    MCD::OPC_Decode, 209, 5, 39, // Opcode: ST_PRED_LOCAL
/* 4370 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 4379
/* 4375 */    MCD::OPC_Decode, 220, 5, 21, // Opcode: SZ_GLOBAL_LD_S16
/* 4379 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 4388
/* 4384 */    MCD::OPC_Decode, 233, 5, 21, // Opcode: SZ_SHARED_LD_S8
/* 4388 */    MCD::OPC_FilterValue, 7, 57, 1, 0, // Skip to: 4706
/* 4393 */    MCD::OPC_Decode, 236, 5, 21, // Opcode: SZ_SHARED_ST_16
/* 4397 */    MCD::OPC_FilterValue, 228, 1, 39, 0, 0, // Skip to: 4442
/* 4403 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4406 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4415
/* 4411 */    MCD::OPC_Decode, 187, 2, 25, // Opcode: ATOM_MAX_S_G
/* 4415 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4424
/* 4420 */    MCD::OPC_Decode, 197, 2, 25, // Opcode: ATOM_XOR_G
/* 4424 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4433
/* 4429 */    MCD::OPC_Decode, 188, 2, 25, // Opcode: ATOM_MAX_S_S
/* 4433 */    MCD::OPC_FilterValue, 5, 12, 1, 0, // Skip to: 4706
/* 4438 */    MCD::OPC_Decode, 198, 2, 25, // Opcode: ATOM_XOR_S
/* 4442 */    MCD::OPC_FilterValue, 232, 1, 42, 0, 0, // Skip to: 4490
/* 4448 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4451 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4467
/* 4456 */    MCD::OPC_CheckField, 27, 5, 0, 243, 0, 0, // Skip to: 4706
/* 4463 */    MCD::OPC_Decode, 200, 2, 42, // Opcode: BAR_INIT
/* 4467 */    MCD::OPC_FilterValue, 1, 234, 0, 0, // Skip to: 4706
/* 4472 */    MCD::OPC_CheckField, 30, 2, 0, 227, 0, 0, // Skip to: 4706
/* 4479 */    MCD::OPC_CheckField, 15, 12, 0, 220, 0, 0, // Skip to: 4706
/* 4486 */    MCD::OPC_Decode, 205, 4, 36, // Opcode: MWAIT
/* 4490 */    MCD::OPC_FilterValue, 240, 1, 49, 0, 0, // Skip to: 4545
/* 4496 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4499 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 4522
/* 4504 */    MCD::OPC_CheckField, 30, 2, 0, 195, 0, 0, // Skip to: 4706
/* 4511 */    MCD::OPC_CheckField, 24, 3, 0, 188, 0, 0, // Skip to: 4706
/* 4518 */    MCD::OPC_Decode, 175, 5, 28, // Opcode: SHFL_BFLY
/* 4522 */    MCD::OPC_FilterValue, 4, 179, 0, 0, // Skip to: 4706
/* 4527 */    MCD::OPC_CheckField, 30, 2, 0, 172, 0, 0, // Skip to: 4706
/* 4534 */    MCD::OPC_CheckField, 23, 4, 0, 165, 0, 0, // Skip to: 4706
/* 4541 */    MCD::OPC_Decode, 176, 5, 31, // Opcode: SHFL_BFLY_R
/* 4545 */    MCD::OPC_FilterValue, 252, 1, 155, 0, 0, // Skip to: 4706
/* 4551 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4554 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 4587
/* 4559 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4562 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4578
/* 4567 */    MCD::OPC_CheckField, 23, 4, 0, 132, 0, 0, // Skip to: 4706
/* 4574 */    MCD::OPC_Decode, 173, 5, 33, // Opcode: SETP_NE_NP
/* 4578 */    MCD::OPC_FilterValue, 1, 123, 0, 0, // Skip to: 4706
/* 4583 */    MCD::OPC_Decode, 174, 5, 34, // Opcode: SETP_NE_NPI
/* 4587 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 4620
/* 4592 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4595 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4611
/* 4600 */    MCD::OPC_CheckField, 23, 4, 0, 99, 0, 0, // Skip to: 4706
/* 4607 */    MCD::OPC_Decode, 149, 5, 33, // Opcode: SETP_LE_U_NP
/* 4611 */    MCD::OPC_FilterValue, 1, 90, 0, 0, // Skip to: 4706
/* 4616 */    MCD::OPC_Decode, 150, 5, 34, // Opcode: SETP_LE_U_NPI
/* 4620 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 4663
/* 4625 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4628 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4654
/* 4633 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4636 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4645
/* 4641 */    MCD::OPC_Decode, 142, 5, 33, // Opcode: SETP_LE_F_NP
/* 4645 */    MCD::OPC_FilterValue, 1, 56, 0, 0, // Skip to: 4706
/* 4650 */    MCD::OPC_Decode, 140, 5, 33, // Opcode: SETP_LE_F1_NP
/* 4654 */    MCD::OPC_FilterValue, 1, 47, 0, 0, // Skip to: 4706
/* 4659 */    MCD::OPC_Decode, 143, 5, 34, // Opcode: SETP_LE_F_NPI
/* 4663 */    MCD::OPC_FilterValue, 3, 38, 0, 0, // Skip to: 4706
/* 4668 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4671 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4697
/* 4676 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4679 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4688
/* 4684 */    MCD::OPC_Decode, 242, 4, 33, // Opcode: SETP_GE_F_NP
/* 4688 */    MCD::OPC_FilterValue, 1, 13, 0, 0, // Skip to: 4706
/* 4693 */    MCD::OPC_Decode, 240, 4, 33, // Opcode: SETP_GE_F1_NP
/* 4697 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4706
/* 4702 */    MCD::OPC_Decode, 243, 4, 34, // Opcode: SETP_GE_F_NPI
/* 4706 */    MCD::OPC_Fail,
  0
};

static const uint8_t DecoderTable48[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 8,  // Inst{7-0} ...
/* 3 */       MCD::OPC_FilterValue, 7, 18, 0, 0, // Skip to: 26
/* 8 */       MCD::OPC_CheckField, 30, 18, 8, 91, 0, 0, // Skip to: 106
/* 15 */      MCD::OPC_CheckField, 8, 3, 0, 84, 0, 0, // Skip to: 106
/* 22 */      MCD::OPC_Decode, 223, 4, 13, // Opcode: RCP_F32_P
/* 26 */      MCD::OPC_FilterValue, 15, 11, 0, 0, // Skip to: 42
/* 31 */      MCD::OPC_CheckField, 8, 3, 0, 68, 0, 0, // Skip to: 106
/* 38 */      MCD::OPC_Decode, 166, 2, 43, // Opcode: ADDI48
/* 42 */      MCD::OPC_FilterValue, 39, 11, 0, 0, // Skip to: 58
/* 47 */      MCD::OPC_CheckField, 8, 3, 4, 52, 0, 0, // Skip to: 106
/* 54 */      MCD::OPC_Decode, 206, 2, 44, // Opcode: CAS_G
/* 58 */      MCD::OPC_FilterValue, 47, 11, 0, 0, // Skip to: 74
/* 63 */      MCD::OPC_CheckField, 8, 3, 0, 36, 0, 0, // Skip to: 106
/* 70 */      MCD::OPC_Decode, 196, 4, 45, // Opcode: MOVI48
/* 74 */      MCD::OPC_FilterValue, 103, 11, 0, 0, // Skip to: 90
/* 79 */      MCD::OPC_CheckField, 8, 3, 4, 20, 0, 0, // Skip to: 106
/* 86 */      MCD::OPC_Decode, 207, 2, 44, // Opcode: CAS_S
/* 90 */      MCD::OPC_FilterValue, 123, 11, 0, 0, // Skip to: 106
/* 95 */      MCD::OPC_CheckField, 10, 6, 0, 4, 0, 0, // Skip to: 106
/* 102 */     MCD::OPC_Decode, 217, 4, 46, // Opcode: PMOV_IMM
/* 106 */     MCD::OPC_Fail,
  0
};

static bool checkDecoderPredicate(unsigned Idx, const FeatureBitset &Bits) {
  llvm_unreachable("Invalid index!");
}

template <typename InsnType>
static DecodeStatus decodeToMCInst(DecodeStatus S, unsigned Idx, InsnType insn, MCInst &MI,
                                   uint64_t Address, const MCDisassembler *Decoder, bool &DecodeComplete) {
  DecodeComplete = true;
  using TmpType = std::conditional_t<std::is_integral<InsnType>::value, InsnType, uint64_t>;
  TmpType tmp;
  switch (Idx) {
  default: llvm_unreachable("Invalid index!");
  case 0:
    tmp = fieldFromInstruction(insn, 4, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 4, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 1:
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 2:
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 3:
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 4:
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 5:
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 2);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 6:
    tmp = fieldFromInstruction(insn, 8, 8);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 7:
    tmp = fieldFromInstruction(insn, 8, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 10, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 13, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 8:
    tmp = fieldFromInstruction(insn, 8, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 9:
    tmp = fieldFromInstruction(insn, 11, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 8, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 10:
    tmp = fieldFromInstruction(insn, 12, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 8, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 11:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 12:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPR16RegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPR16RegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPR16RegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 13:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 14:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    if (!Check(S, decodeSImm<13>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 15:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 16:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 17:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = 0x0;
    insertBits(tmp, fieldFromInstruction(insn, 19, 8), 0, 8);
    insertBits(tmp, fieldFromInstruction(insn, 30, 2), 8, 2);
    if (!Check(S, decodeSImm<10>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 18:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = 0x0;
    insertBits(tmp, fieldFromInstruction(insn, 19, 8), 0, 8);
    insertBits(tmp, fieldFromInstruction(insn, 30, 2), 8, 2);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 19:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 20:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 21:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 1);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 24, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 22:
    tmp = fieldFromInstruction(insn, 11, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    if (!Check(S, decodeSImm<13>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 23:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 1);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 24, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 24:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 17);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 25:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 1);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 28, 4);
    if (!Check(S, decodeSImm<4>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 26:
    tmp = fieldFromInstruction(insn, 11, 21);
    if (!Check(S, decodeSImm<21>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 27:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 11, 6);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 17, 2);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 28:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 5);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 29:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 19, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 30:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 19, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 31:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 32:
    tmp = fieldFromInstruction(insn, 8, 16);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 24, 2);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 33:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 34:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 35:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = 0x0;
    insertBits(tmp, fieldFromInstruction(insn, 11, 16), 0, 16);
    insertBits(tmp, fieldFromInstruction(insn, 30, 2), 16, 2);
    if (!Check(S, decodeSImm<18>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 36:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 37:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 38:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 39:
    tmp = fieldFromInstruction(insn, 11, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 17);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 40:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 17);
    if (!Check(S, decodeSImm<17>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 41:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 42:
    tmp = fieldFromInstruction(insn, 11, 6);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 17, 10);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 43:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 29);
    if (!Check(S, decodeSImm<29>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 44:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 32, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 36, 1);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 37, 11);
    if (!Check(S, decodeSImm<11>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 45:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 33);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 46:
    tmp = fieldFromInstruction(insn, 8, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 16, 32);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  }
}

template <typename InsnType>
static DecodeStatus decodeInstruction(const uint8_t DecodeTable[], MCInst &MI,
                                      InsnType insn, uint64_t Address,
                                      const MCDisassembler *DisAsm,
                                      const MCSubtargetInfo &STI) {
  const FeatureBitset &Bits = STI.getFeatureBits();

  const uint8_t *Ptr = DecodeTable;
  uint64_t CurFieldValue = 0;
  DecodeStatus S = MCDisassembler::Success;
  while (true) {
    ptrdiff_t Loc = Ptr - DecodeTable;
    switch (*Ptr) {
    default:
      errs() << Loc << ": Unexpected decode table opcode!\n";
      return MCDisassembler::Fail;
    case MCD::OPC_ExtractField: {
      unsigned Start = *++Ptr;
      unsigned Len = *++Ptr;
      ++Ptr;
      CurFieldValue = fieldFromInstruction(insn, Start, Len);
      LLVM_DEBUG(dbgs() << Loc << ": OPC_ExtractField(" << Start << ", "
                   << Len << "): " << CurFieldValue << "\n");
      break;
    }
    case MCD::OPC_FilterValue: {
      // Decode the field value.
      unsigned Len;
      uint64_t Val = decodeULEB128(++Ptr, &Len);
      Ptr += Len;
      // NumToSkip is a plain 24-bit integer.
      unsigned NumToSkip = *Ptr++;
      NumToSkip |= (*Ptr++) << 8;
      NumToSkip |= (*Ptr++) << 16;

      // Perform the filter operation.
      if (Val != CurFieldValue)
        Ptr += NumToSkip;
      LLVM_DEBUG(dbgs() << Loc << ": OPC_FilterValue(" << Val << ", " << NumToSkip
                   << "): " << ((Val != CurFieldValue) ? "FAIL:" : "PASS:")
                   << " continuing at " << (Ptr - DecodeTable) << "\n");

      break;
    }
    case MCD::OPC_CheckField: {
      unsigned Start = *++Ptr;
      unsigned Len = *++Ptr;
      uint64_t FieldValue = fieldFromInstruction(insn, Start, Len);
      // Decode the field value.
      unsigned PtrLen = 0;
      uint64_t ExpectedValue = decodeULEB128(++Ptr, &PtrLen);
      Ptr += PtrLen;
      // NumToSkip is a plain 24-bit integer.
      unsigned NumToSkip = *Ptr++;
      NumToSkip |= (*Ptr++) << 8;
      NumToSkip |= (*Ptr++) << 16;

      // If the actual and expected values don't match, skip.
      if (ExpectedValue != FieldValue)
        Ptr += NumToSkip;
      LLVM_DEBUG(dbgs() << Loc << ": OPC_CheckField(" << Start << ", "
                   << Len << ", " << ExpectedValue << ", " << NumToSkip
                   << "): FieldValue = " << FieldValue << ", ExpectedValue = "
                   << ExpectedValue << ": "
                   << ((ExpectedValue == FieldValue) ? "PASS\n" : "FAIL\n"));
      break;
    }
    case MCD::OPC_CheckPredicate: {
      unsigned Len;
      // Decode the Predicate Index value.
      unsigned PIdx = decodeULEB128(++Ptr, &Len);
      Ptr += Len;
      // NumToSkip is a plain 24-bit integer.
      unsigned NumToSkip = *Ptr++;
      NumToSkip |= (*Ptr++) << 8;
      NumToSkip |= (*Ptr++) << 16;
      // Check the predicate.
      bool Pred;
      if (!(Pred = checkDecoderPredicate(PIdx, Bits)))
        Ptr += NumToSkip;
      (void)Pred;
      LLVM_DEBUG(dbgs() << Loc << ": OPC_CheckPredicate(" << PIdx << "): "
            << (Pred ? "PASS\n" : "FAIL\n"));

      break;
    }
    case MCD::OPC_Decode: {
      unsigned Len;
      // Decode the Opcode value.
      unsigned Opc = decodeULEB128(++Ptr, &Len);
      Ptr += Len;
      unsigned DecodeIdx = decodeULEB128(Ptr, &Len);
      Ptr += Len;

      MI.clear();
      MI.setOpcode(Opc);
      bool DecodeComplete;
      S = decodeToMCInst(S, DecodeIdx, insn, MI, Address, DisAsm, DecodeComplete);
      assert(DecodeComplete);

      LLVM_DEBUG(dbgs() << Loc << ": OPC_Decode: opcode " << Opc
                   << ", using decoder " << DecodeIdx << ": "
                   << (S != MCDisassembler::Fail ? "PASS" : "FAIL") << "\n");
      return S;
    }
    case MCD::OPC_TryDecode: {
      unsigned Len;
      // Decode the Opcode value.
      unsigned Opc = decodeULEB128(++Ptr, &Len);
      Ptr += Len;
      unsigned DecodeIdx = decodeULEB128(Ptr, &Len);
      Ptr += Len;
      // NumToSkip is a plain 24-bit integer.
      unsigned NumToSkip = *Ptr++;
      NumToSkip |= (*Ptr++) << 8;
      NumToSkip |= (*Ptr++) << 16;

      // Perform the decode operation.
      MCInst TmpMI;
      TmpMI.setOpcode(Opc);
      bool DecodeComplete;
      S = decodeToMCInst(S, DecodeIdx, insn, TmpMI, Address, DisAsm, DecodeComplete);
      LLVM_DEBUG(dbgs() << Loc << ": OPC_TryDecode: opcode " << Opc
                   << ", using decoder " << DecodeIdx << ": ");

      if (DecodeComplete) {
        // Decoding complete.
        LLVM_DEBUG(dbgs() << (S != MCDisassembler::Fail ? "PASS" : "FAIL") << "\n");
        MI = TmpMI;
        return S;
      } else {
        assert(S == MCDisassembler::Fail);
        // If the decoding was incomplete, skip.
        Ptr += NumToSkip;
        LLVM_DEBUG(dbgs() << "FAIL: continuing at " << (Ptr - DecodeTable) << "\n");
        // Reset decode status. This also drops a SoftFail status that could be
        // set before the decode attempt.
        S = MCDisassembler::Success;
      }
      break;
    }
    case MCD::OPC_SoftFail: {
      // Decode the mask values.
      unsigned Len;
      uint64_t PositiveMask = decodeULEB128(++Ptr, &Len);
      Ptr += Len;
      uint64_t NegativeMask = decodeULEB128(Ptr, &Len);
      Ptr += Len;
      bool Fail = (insn & PositiveMask) != 0 || (~insn & NegativeMask) != 0;
      if (Fail)
        S = MCDisassembler::SoftFail;
      LLVM_DEBUG(dbgs() << Loc << ": OPC_SoftFail: " << (Fail ? "FAIL\n" : "PASS\n"));
      break;
    }
    case MCD::OPC_Fail: {
      LLVM_DEBUG(dbgs() << Loc << ": OPC_Fail\n");
      return MCDisassembler::Fail;
    }
    }
  }
  llvm_unreachable("bogosity detected in disassembler state machine!");
}


} // end namespace llvm

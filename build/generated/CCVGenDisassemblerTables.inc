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
/* 8 */       MCD::OPC_Decode, 135, 4, 0, // Opcode: FFMA_ACC_F0
/* 12 */      MCD::OPC_FilterValue, 2, 145, 0, 0, // Skip to: 162
/* 17 */      MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 20 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 29
/* 25 */      MCD::OPC_Decode, 199, 3, 1, // Opcode: C_ADD
/* 29 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 38
/* 34 */      MCD::OPC_Decode, 231, 3, 1, // Opcode: C_OR
/* 38 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 47
/* 43 */      MCD::OPC_Decode, 237, 3, 1, // Opcode: C_SHR
/* 47 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 56
/* 52 */      MCD::OPC_Decode, 220, 3, 1, // Opcode: C_MAX_S
/* 56 */      MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 65
/* 61 */      MCD::OPC_Decode, 230, 3, 2, // Opcode: C_NOT
/* 65 */      MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 74
/* 70 */      MCD::OPC_Decode, 216, 3, 1, // Opcode: C_FMUL
/* 74 */      MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 83
/* 79 */      MCD::OPC_Decode, 218, 3, 2, // Opcode: C_LD_GLOBAL
/* 83 */      MCD::OPC_FilterValue, 7, 4, 0, 0, // Skip to: 92
/* 88 */      MCD::OPC_Decode, 191, 5, 3, // Opcode: SRD
/* 92 */      MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 101
/* 97 */      MCD::OPC_Decode, 200, 3, 4, // Opcode: C_ADDI
/* 101 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 110
/* 106 */     MCD::OPC_Decode, 248, 3, 4, // Opcode: C_XORI
/* 110 */     MCD::OPC_FilterValue, 10, 4, 0, 0, // Skip to: 119
/* 115 */     MCD::OPC_Decode, 224, 3, 4, // Opcode: C_MIN_SI
/* 119 */     MCD::OPC_FilterValue, 12, 11, 0, 0, // Skip to: 135
/* 124 */     MCD::OPC_CheckField, 14, 2, 0, 216, 1, 0, // Skip to: 603
/* 131 */     MCD::OPC_Decode, 209, 3, 5, // Opcode: C_CHWIDTH
/* 135 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 144
/* 140 */     MCD::OPC_Decode, 206, 3, 6, // Opcode: C_BAR_WAIT
/* 144 */     MCD::OPC_FilterValue, 14, 4, 0, 0, // Skip to: 153
/* 149 */     MCD::OPC_Decode, 213, 3, 6, // Opcode: C_FENCE
/* 153 */     MCD::OPC_FilterValue, 15, 189, 1, 0, // Skip to: 603
/* 158 */     MCD::OPC_Decode, 210, 4, 7, // Opcode: PAND
/* 162 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 171
/* 167 */     MCD::OPC_Decode, 136, 4, 0, // Opcode: FFMA_ACC_F1
/* 171 */     MCD::OPC_FilterValue, 6, 136, 0, 0, // Skip to: 312
/* 176 */     MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 179 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 188
/* 184 */     MCD::OPC_Decode, 243, 3, 1, // Opcode: C_SUB
/* 188 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 197
/* 193 */     MCD::OPC_Decode, 247, 3, 1, // Opcode: C_XOR
/* 197 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 206
/* 202 */     MCD::OPC_Decode, 239, 3, 1, // Opcode: C_SRA
/* 206 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 215
/* 211 */     MCD::OPC_Decode, 222, 3, 1, // Opcode: C_MAX_U
/* 215 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 224
/* 220 */     MCD::OPC_Decode, 198, 3, 2, // Opcode: C_ABS
/* 224 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 233
/* 229 */     MCD::OPC_Decode, 217, 3, 1, // Opcode: C_FMUL_F1
/* 233 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 242
/* 238 */     MCD::OPC_Decode, 241, 3, 2, // Opcode: C_ST_GLOBAL
/* 242 */     MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 251
/* 247 */     MCD::OPC_Decode, 244, 3, 4, // Opcode: C_SUBI
/* 251 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 260
/* 256 */     MCD::OPC_Decode, 236, 3, 4, // Opcode: C_SHLI
/* 260 */     MCD::OPC_FilterValue, 10, 4, 0, 0, // Skip to: 269
/* 265 */     MCD::OPC_Decode, 221, 3, 4, // Opcode: C_MAX_SI
/* 269 */     MCD::OPC_FilterValue, 12, 4, 0, 0, // Skip to: 278
/* 274 */     MCD::OPC_Decode, 207, 3, 8, // Opcode: C_BRA
/* 278 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 287
/* 283 */     MCD::OPC_Decode, 234, 3, 6, // Opcode: C_RET
/* 287 */     MCD::OPC_FilterValue, 14, 11, 0, 0, // Skip to: 303
/* 292 */     MCD::OPC_CheckField, 13, 3, 0, 48, 1, 0, // Skip to: 603
/* 299 */     MCD::OPC_Decode, 246, 3, 9, // Opcode: C_VOTE_ANY
/* 303 */     MCD::OPC_FilterValue, 15, 39, 1, 0, // Skip to: 603
/* 308 */     MCD::OPC_Decode, 214, 4, 7, // Opcode: POR
/* 312 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 321
/* 317 */     MCD::OPC_Decode, 251, 3, 0, // Opcode: DP4_ACC
/* 321 */     MCD::OPC_FilterValue, 10, 136, 0, 0, // Skip to: 462
/* 326 */     MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 329 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 338
/* 334 */     MCD::OPC_Decode, 228, 3, 1, // Opcode: C_MUL_LO
/* 338 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 347
/* 343 */     MCD::OPC_Decode, 203, 3, 1, // Opcode: C_ANDN
/* 347 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 356
/* 352 */     MCD::OPC_Decode, 223, 3, 1, // Opcode: C_MIN_S
/* 356 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 365
/* 361 */     MCD::OPC_Decode, 226, 3, 2, // Opcode: C_MOV
/* 365 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 374
/* 370 */     MCD::OPC_Decode, 211, 3, 1, // Opcode: C_FADD
/* 374 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 383
/* 379 */     MCD::OPC_Decode, 215, 3, 1, // Opcode: C_FMIN
/* 383 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 392
/* 388 */     MCD::OPC_Decode, 219, 3, 2, // Opcode: C_LD_SHARED
/* 392 */     MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 401
/* 397 */     MCD::OPC_Decode, 202, 3, 4, // Opcode: C_ANDI
/* 401 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 410
/* 406 */     MCD::OPC_Decode, 238, 3, 4, // Opcode: C_SHRI
/* 410 */     MCD::OPC_FilterValue, 10, 4, 0, 0, // Skip to: 419
/* 415 */     MCD::OPC_Decode, 227, 3, 3, // Opcode: C_MOVI
/* 419 */     MCD::OPC_FilterValue, 12, 4, 0, 0, // Skip to: 428
/* 424 */     MCD::OPC_Decode, 208, 3, 8, // Opcode: C_CALL
/* 428 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 437
/* 433 */     MCD::OPC_Decode, 210, 3, 6, // Opcode: C_EXIT
/* 437 */     MCD::OPC_FilterValue, 14, 11, 0, 0, // Skip to: 453
/* 442 */     MCD::OPC_CheckField, 13, 3, 0, 154, 0, 0, // Skip to: 603
/* 449 */     MCD::OPC_Decode, 245, 3, 9, // Opcode: C_VOTE_ALL
/* 453 */     MCD::OPC_FilterValue, 15, 145, 0, 0, // Skip to: 603
/* 458 */     MCD::OPC_Decode, 215, 4, 7, // Opcode: PXOR
/* 462 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 471
/* 467 */     MCD::OPC_Decode, 178, 4, 0, // Opcode: MAD_ACC
/* 471 */     MCD::OPC_FilterValue, 14, 127, 0, 0, // Skip to: 603
/* 476 */     MCD::OPC_ExtractField, 4, 4,  // Inst{7-4} ...
/* 479 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 488
/* 484 */     MCD::OPC_Decode, 201, 3, 1, // Opcode: C_AND
/* 488 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 497
/* 493 */     MCD::OPC_Decode, 235, 3, 1, // Opcode: C_SHL
/* 497 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 506
/* 502 */     MCD::OPC_Decode, 225, 3, 1, // Opcode: C_MIN_U
/* 506 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 515
/* 511 */     MCD::OPC_Decode, 229, 3, 2, // Opcode: C_NEG
/* 515 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 524
/* 520 */     MCD::OPC_Decode, 212, 3, 1, // Opcode: C_FADD_F1
/* 524 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 533
/* 529 */     MCD::OPC_Decode, 214, 3, 1, // Opcode: C_FMAX
/* 533 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 542
/* 538 */     MCD::OPC_Decode, 242, 3, 2, // Opcode: C_ST_SHARED
/* 542 */     MCD::OPC_FilterValue, 8, 4, 0, 0, // Skip to: 551
/* 547 */     MCD::OPC_Decode, 232, 3, 4, // Opcode: C_ORI
/* 551 */     MCD::OPC_FilterValue, 9, 4, 0, 0, // Skip to: 560
/* 556 */     MCD::OPC_Decode, 240, 3, 4, // Opcode: C_SRAI
/* 560 */     MCD::OPC_FilterValue, 12, 4, 0, 0, // Skip to: 569
/* 565 */     MCD::OPC_Decode, 205, 3, 6, // Opcode: C_BAR_ARRIVE
/* 569 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 578
/* 574 */     MCD::OPC_Decode, 233, 3, 6, // Opcode: C_RECONV
/* 578 */     MCD::OPC_FilterValue, 14, 11, 0, 0, // Skip to: 594
/* 583 */     MCD::OPC_CheckField, 11, 1, 0, 13, 0, 0, // Skip to: 603
/* 590 */     MCD::OPC_Decode, 204, 3, 10, // Opcode: C_BALLOT
/* 594 */     MCD::OPC_FilterValue, 15, 4, 0, 0, // Skip to: 603
/* 599 */     MCD::OPC_Decode, 211, 4, 7, // Opcode: PMOV
/* 603 */     MCD::OPC_Fail,
  0
};

static const uint8_t DecoderTable32[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 8,  // Inst{7-0} ...
/* 3 */       MCD::OPC_FilterValue, 0, 90, 1, 0, // Skip to: 354
/* 8 */       MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 11 */      MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 64
/* 16 */      MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 19 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 28
/* 24 */      MCD::OPC_Decode, 164, 2, 11, // Opcode: ADD
/* 28 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 37
/* 33 */      MCD::OPC_Decode, 130, 4, 11, // Opcode: FADD
/* 37 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 46
/* 42 */      MCD::OPC_Decode, 213, 2, 11, // Opcode: CVT_D0_S0_R0
/* 46 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 55
/* 51 */      MCD::OPC_Decode, 155, 3, 11, // Opcode: CVT_D2_S0_R0
/* 55 */      MCD::OPC_FilterValue, 8, 252, 17, 0, // Skip to: 4664
/* 60 */      MCD::OPC_Decode, 216, 4, 11, // Opcode: RCP_F32
/* 64 */      MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 117
/* 69 */      MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 72 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 81
/* 77 */      MCD::OPC_Decode, 197, 4, 11, // Opcode: MUL_HI_U
/* 81 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 90
/* 86 */      MCD::OPC_Decode, 141, 4, 11, // Opcode: FMIN
/* 90 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 99
/* 95 */      MCD::OPC_Decode, 228, 2, 11, // Opcode: CVT_D0_S1_R0
/* 99 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 108
/* 104 */     MCD::OPC_Decode, 161, 3, 11, // Opcode: CVT_D2_S1_R0
/* 108 */     MCD::OPC_FilterValue, 8, 199, 17, 0, // Skip to: 4664
/* 113 */     MCD::OPC_Decode, 173, 4, 11, // Opcode: LG2_F32
/* 117 */     MCD::OPC_FilterValue, 2, 39, 0, 0, // Skip to: 161
/* 122 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 125 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 134
/* 130 */     MCD::OPC_Decode, 203, 4, 11, // Opcode: OR
/* 134 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 143
/* 139 */     MCD::OPC_Decode, 131, 4, 11, // Opcode: FADD_F1
/* 143 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 152
/* 148 */     MCD::OPC_Decode, 189, 3, 11, // Opcode: CVT_F32_S32
/* 152 */     MCD::OPC_FilterValue, 3, 155, 17, 0, // Skip to: 4664
/* 157 */     MCD::OPC_Decode, 195, 3, 12, // Opcode: CVT_SEXT
/* 161 */     MCD::OPC_FilterValue, 3, 39, 0, 0, // Skip to: 205
/* 166 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 169 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 178
/* 174 */     MCD::OPC_Decode, 181, 5, 11, // Opcode: SHR
/* 178 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 187
/* 183 */     MCD::OPC_Decode, 142, 4, 11, // Opcode: FMIN_F1
/* 187 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 196
/* 192 */     MCD::OPC_Decode, 191, 3, 11, // Opcode: CVT_F32_U32
/* 196 */     MCD::OPC_FilterValue, 3, 111, 17, 0, // Skip to: 4664
/* 201 */     MCD::OPC_Decode, 169, 3, 11, // Opcode: CVT_D2_S3_R0
/* 205 */     MCD::OPC_FilterValue, 4, 39, 0, 0, // Skip to: 249
/* 210 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 213 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 222
/* 218 */     MCD::OPC_Decode, 179, 4, 11, // Opcode: MAX_S
/* 222 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 231
/* 227 */     MCD::OPC_Decode, 254, 3, 11, // Opcode: DP4_SS
/* 231 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 240
/* 236 */     MCD::OPC_Decode, 250, 2, 11, // Opcode: CVT_D1_S0_R0
/* 240 */     MCD::OPC_FilterValue, 3, 67, 17, 0, // Skip to: 4664
/* 245 */     MCD::OPC_Decode, 171, 3, 11, // Opcode: CVT_D3_S0_R0
/* 249 */     MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 293
/* 254 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 257 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 266
/* 262 */     MCD::OPC_Decode, 163, 2, 11, // Opcode: ABS
/* 266 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 275
/* 271 */     MCD::OPC_Decode, 249, 3, 11, // Opcode: DP2_BF16
/* 275 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 284
/* 280 */     MCD::OPC_Decode, 131, 3, 11, // Opcode: CVT_D1_S1_R0
/* 284 */     MCD::OPC_FilterValue, 3, 23, 17, 0, // Skip to: 4664
/* 289 */     MCD::OPC_Decode, 177, 3, 11, // Opcode: CVT_D3_S1_R0
/* 293 */     MCD::OPC_FilterValue, 6, 30, 0, 0, // Skip to: 328
/* 298 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 301 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 310
/* 306 */     MCD::OPC_Decode, 206, 2, 11, // Opcode: BREV
/* 310 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 319
/* 315 */     MCD::OPC_Decode, 139, 3, 11, // Opcode: CVT_D1_S2_R0
/* 319 */     MCD::OPC_FilterValue, 3, 244, 16, 0, // Skip to: 4664
/* 324 */     MCD::OPC_Decode, 185, 3, 11, // Opcode: CVT_D3_S2_R0
/* 328 */     MCD::OPC_FilterValue, 7, 235, 16, 0, // Skip to: 4664
/* 333 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 336 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 345
/* 341 */     MCD::OPC_Decode, 147, 3, 11, // Opcode: CVT_D1_S3_R0
/* 345 */     MCD::OPC_FilterValue, 3, 218, 16, 0, // Skip to: 4664
/* 350 */     MCD::OPC_Decode, 187, 3, 11, // Opcode: CVT_D3_S3_R0
/* 354 */     MCD::OPC_FilterValue, 4, 0, 1, 0, // Skip to: 615
/* 359 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 362 */     MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 406
/* 367 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 370 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 379
/* 375 */     MCD::OPC_Decode, 170, 2, 13, // Opcode: ADD_P
/* 379 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 388
/* 384 */     MCD::OPC_Decode, 133, 4, 13, // Opcode: FADD_P
/* 388 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 397
/* 393 */     MCD::OPC_Decode, 214, 2, 13, // Opcode: CVT_D0_S0_R0_P
/* 397 */     MCD::OPC_FilterValue, 3, 166, 16, 0, // Skip to: 4664
/* 402 */     MCD::OPC_Decode, 156, 3, 13, // Opcode: CVT_D2_S0_R0_P
/* 406 */     MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 441
/* 411 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 414 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 423
/* 419 */     MCD::OPC_Decode, 198, 4, 13, // Opcode: MUL_HI_U_P
/* 423 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 432
/* 428 */     MCD::OPC_Decode, 229, 2, 13, // Opcode: CVT_D0_S1_R0_P
/* 432 */     MCD::OPC_FilterValue, 3, 131, 16, 0, // Skip to: 4664
/* 437 */     MCD::OPC_Decode, 162, 3, 13, // Opcode: CVT_D2_S1_R0_P
/* 441 */     MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 467
/* 446 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 449 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 458
/* 454 */     MCD::OPC_Decode, 206, 4, 13, // Opcode: OR_P
/* 458 */     MCD::OPC_FilterValue, 2, 105, 16, 0, // Skip to: 4664
/* 463 */     MCD::OPC_Decode, 190, 3, 13, // Opcode: CVT_F32_S32_P
/* 467 */     MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 502
/* 472 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 475 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 484
/* 480 */     MCD::OPC_Decode, 184, 5, 13, // Opcode: SHR_P
/* 484 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 493
/* 489 */     MCD::OPC_Decode, 192, 3, 13, // Opcode: CVT_F32_U32_P
/* 493 */     MCD::OPC_FilterValue, 3, 70, 16, 0, // Skip to: 4664
/* 498 */     MCD::OPC_Decode, 170, 3, 13, // Opcode: CVT_D2_S3_R0_P
/* 502 */     MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 537
/* 507 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 510 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 519
/* 515 */     MCD::OPC_Decode, 180, 4, 13, // Opcode: MAX_S_P
/* 519 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 528
/* 524 */     MCD::OPC_Decode, 251, 2, 13, // Opcode: CVT_D1_S0_R0_P
/* 528 */     MCD::OPC_FilterValue, 3, 35, 16, 0, // Skip to: 4664
/* 533 */     MCD::OPC_Decode, 172, 3, 13, // Opcode: CVT_D3_S0_R0_P
/* 537 */     MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 563
/* 542 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 545 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 554
/* 550 */     MCD::OPC_Decode, 132, 3, 13, // Opcode: CVT_D1_S1_R0_P
/* 554 */     MCD::OPC_FilterValue, 3, 9, 16, 0, // Skip to: 4664
/* 559 */     MCD::OPC_Decode, 178, 3, 13, // Opcode: CVT_D3_S1_R0_P
/* 563 */     MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 589
/* 568 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 571 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 580
/* 576 */     MCD::OPC_Decode, 140, 3, 13, // Opcode: CVT_D1_S2_R0_P
/* 580 */     MCD::OPC_FilterValue, 3, 239, 15, 0, // Skip to: 4664
/* 585 */     MCD::OPC_Decode, 186, 3, 13, // Opcode: CVT_D3_S2_R0_P
/* 589 */     MCD::OPC_FilterValue, 7, 230, 15, 0, // Skip to: 4664
/* 594 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 597 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 606
/* 602 */     MCD::OPC_Decode, 148, 3, 13, // Opcode: CVT_D1_S3_R0_P
/* 606 */     MCD::OPC_FilterValue, 3, 213, 15, 0, // Skip to: 4664
/* 611 */     MCD::OPC_Decode, 188, 3, 13, // Opcode: CVT_D3_S3_R0_P
/* 615 */     MCD::OPC_FilterValue, 8, 11, 0, 0, // Skip to: 631
/* 620 */     MCD::OPC_CheckField, 8, 3, 0, 197, 15, 0, // Skip to: 4664
/* 627 */     MCD::OPC_Decode, 171, 2, 14, // Opcode: ADD_PP
/* 631 */     MCD::OPC_FilterValue, 12, 39, 0, 0, // Skip to: 675
/* 636 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 639 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 648
/* 644 */     MCD::OPC_Decode, 165, 2, 15, // Opcode: ADDI
/* 648 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 657
/* 653 */     MCD::OPC_Decode, 204, 4, 15, // Opcode: ORI
/* 657 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 666
/* 662 */     MCD::OPC_Decode, 182, 5, 16, // Opcode: SHRI
/* 666 */     MCD::OPC_FilterValue, 5, 153, 15, 0, // Skip to: 4664
/* 671 */     MCD::OPC_Decode, 208, 4, 17, // Opcode: PACKI
/* 675 */     MCD::OPC_FilterValue, 16, 30, 0, 0, // Skip to: 710
/* 680 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 683 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 692
/* 688 */     MCD::OPC_Decode, 167, 2, 18, // Opcode: ADDI_P
/* 692 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 701
/* 697 */     MCD::OPC_Decode, 205, 4, 18, // Opcode: ORI_P
/* 701 */     MCD::OPC_FilterValue, 3, 118, 15, 0, // Skip to: 4664
/* 706 */     MCD::OPC_Decode, 183, 5, 19, // Opcode: SHRI_P
/* 710 */     MCD::OPC_FilterValue, 20, 11, 0, 0, // Skip to: 726
/* 715 */     MCD::OPC_CheckField, 8, 3, 0, 102, 15, 0, // Skip to: 4664
/* 722 */     MCD::OPC_Decode, 168, 2, 20, // Opcode: ADDI_PP
/* 726 */     MCD::OPC_FilterValue, 24, 77, 0, 0, // Skip to: 808
/* 731 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 734 */     MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 750
/* 739 */     MCD::OPC_CheckField, 23, 4, 0, 78, 15, 0, // Skip to: 4664
/* 746 */     MCD::OPC_Decode, 145, 5, 21, // Opcode: SETP_LT
/* 750 */     MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 766
/* 755 */     MCD::OPC_CheckField, 23, 4, 0, 62, 15, 0, // Skip to: 4664
/* 762 */     MCD::OPC_Decode, 245, 4, 21, // Opcode: SETP_GT
/* 766 */     MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 782
/* 771 */     MCD::OPC_CheckField, 23, 4, 0, 46, 15, 0, // Skip to: 4664
/* 778 */     MCD::OPC_Decode, 255, 4, 21, // Opcode: SETP_GT_U
/* 782 */     MCD::OPC_FilterValue, 3, 37, 15, 0, // Skip to: 4664
/* 787 */     MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 790 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 799
/* 795 */     MCD::OPC_Decode, 222, 4, 21, // Opcode: SETP_EQ_F
/* 799 */     MCD::OPC_FilterValue, 1, 20, 15, 0, // Skip to: 4664
/* 804 */     MCD::OPC_Decode, 223, 4, 21, // Opcode: SETP_EQ_F1
/* 808 */     MCD::OPC_FilterValue, 28, 39, 0, 0, // Skip to: 852
/* 813 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 816 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 825
/* 821 */     MCD::OPC_Decode, 152, 5, 22, // Opcode: SETP_LT_I
/* 825 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 834
/* 830 */     MCD::OPC_Decode, 252, 4, 22, // Opcode: SETP_GT_I
/* 834 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 843
/* 839 */     MCD::OPC_Decode, 128, 5, 22, // Opcode: SETP_GT_U_I
/* 843 */     MCD::OPC_FilterValue, 3, 232, 14, 0, // Skip to: 4664
/* 848 */     MCD::OPC_Decode, 225, 4, 22, // Opcode: SETP_EQ_F_I
/* 852 */     MCD::OPC_FilterValue, 32, 75, 0, 0, // Skip to: 932
/* 857 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 860 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 869
/* 865 */     MCD::OPC_Decode, 155, 4, 15, // Opcode: LD_GLOBAL
/* 869 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 878
/* 874 */     MCD::OPC_Decode, 156, 4, 23, // Opcode: LD_GLOBAL_IDX
/* 878 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 887
/* 883 */     MCD::OPC_Decode, 166, 4, 24, // Opcode: LD_PRED_G
/* 887 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 896
/* 892 */     MCD::OPC_Decode, 160, 4, 25, // Opcode: LD_GLOBAL_SLOT
/* 896 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 905
/* 901 */     MCD::OPC_Decode, 165, 4, 26, // Opcode: LD_LOCAL
/* 905 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 914
/* 910 */     MCD::OPC_Decode, 220, 5, 23, // Opcode: SZ_GLOBAL_LD_U8
/* 914 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 923
/* 919 */     MCD::OPC_Decode, 224, 5, 23, // Opcode: SZ_GLOBAL_ST_8
/* 923 */     MCD::OPC_FilterValue, 7, 152, 14, 0, // Skip to: 4664
/* 928 */     MCD::OPC_Decode, 228, 5, 23, // Opcode: SZ_SHARED_LD_U16
/* 932 */     MCD::OPC_FilterValue, 36, 57, 0, 0, // Skip to: 994
/* 937 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 940 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 949
/* 945 */     MCD::OPC_Decode, 183, 2, 27, // Opcode: ATOM_ADD_G
/* 949 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 958
/* 954 */     MCD::OPC_Decode, 191, 2, 27, // Opcode: ATOM_MAX_U_G
/* 958 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 967
/* 963 */     MCD::OPC_Decode, 187, 2, 27, // Opcode: ATOM_EXCH_G
/* 967 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 976
/* 972 */     MCD::OPC_Decode, 184, 2, 27, // Opcode: ATOM_ADD_S
/* 976 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 985
/* 981 */     MCD::OPC_Decode, 192, 2, 27, // Opcode: ATOM_MAX_U_S
/* 985 */     MCD::OPC_FilterValue, 6, 90, 14, 0, // Skip to: 4664
/* 990 */     MCD::OPC_Decode, 188, 2, 27, // Opcode: ATOM_EXCH_S
/* 994 */     MCD::OPC_FilterValue, 40, 35, 0, 0, // Skip to: 1034
/* 999 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1002 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1011
/* 1007 */    MCD::OPC_Decode, 204, 2, 28, // Opcode: BRA
/* 1011 */    MCD::OPC_FilterValue, 1, 64, 14, 0, // Skip to: 4664
/* 1016 */    MCD::OPC_CheckField, 30, 2, 0, 57, 14, 0, // Skip to: 4664
/* 1023 */    MCD::OPC_CheckField, 19, 8, 0, 50, 14, 0, // Skip to: 4664
/* 1030 */    MCD::OPC_Decode, 203, 2, 29, // Opcode: BAR_WAIT_PHASE
/* 1034 */    MCD::OPC_FilterValue, 44, 11, 0, 0, // Skip to: 1050
/* 1039 */    MCD::OPC_CheckField, 8, 3, 0, 34, 14, 0, // Skip to: 4664
/* 1046 */    MCD::OPC_Decode, 190, 4, 26, // Opcode: MOVI
/* 1050 */    MCD::OPC_FilterValue, 48, 102, 0, 0, // Skip to: 1157
/* 1055 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1058 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 1081
/* 1063 */    MCD::OPC_CheckField, 30, 2, 0, 10, 14, 0, // Skip to: 4664
/* 1070 */    MCD::OPC_CheckField, 24, 3, 0, 3, 14, 0, // Skip to: 4664
/* 1077 */    MCD::OPC_Decode, 173, 5, 30, // Opcode: SHFL_IDX
/* 1081 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 1104
/* 1086 */    MCD::OPC_CheckField, 22, 5, 0, 243, 13, 0, // Skip to: 4664
/* 1093 */    MCD::OPC_CheckField, 11, 8, 0, 236, 13, 0, // Skip to: 4664
/* 1100 */    MCD::OPC_Decode, 235, 5, 31, // Opcode: VOTE_ANY
/* 1104 */    MCD::OPC_FilterValue, 2, 25, 0, 0, // Skip to: 1134
/* 1109 */    MCD::OPC_CheckField, 30, 2, 0, 220, 13, 0, // Skip to: 4664
/* 1116 */    MCD::OPC_CheckField, 22, 5, 0, 213, 13, 0, // Skip to: 4664
/* 1123 */    MCD::OPC_CheckField, 15, 4, 0, 206, 13, 0, // Skip to: 4664
/* 1130 */    MCD::OPC_Decode, 201, 2, 32, // Opcode: BALLOT
/* 1134 */    MCD::OPC_FilterValue, 4, 197, 13, 0, // Skip to: 4664
/* 1139 */    MCD::OPC_CheckField, 30, 2, 0, 190, 13, 0, // Skip to: 4664
/* 1146 */    MCD::OPC_CheckField, 23, 4, 0, 183, 13, 0, // Skip to: 4664
/* 1153 */    MCD::OPC_Decode, 174, 5, 33, // Opcode: SHFL_IDX_R
/* 1157 */    MCD::OPC_FilterValue, 52, 11, 0, 0, // Skip to: 1173
/* 1162 */    MCD::OPC_CheckField, 8, 3, 0, 167, 13, 0, // Skip to: 4664
/* 1169 */    MCD::OPC_Decode, 159, 4, 18, // Opcode: LD_GLOBAL_P
/* 1173 */    MCD::OPC_FilterValue, 56, 11, 0, 0, // Skip to: 1189
/* 1178 */    MCD::OPC_CheckField, 26, 6, 0, 151, 13, 0, // Skip to: 4664
/* 1185 */    MCD::OPC_Decode, 210, 2, 34, // Opcode: CHWIDTH_MULTI
/* 1189 */    MCD::OPC_FilterValue, 60, 145, 0, 0, // Skip to: 1339
/* 1194 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1197 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 1230
/* 1202 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1205 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1221
/* 1210 */    MCD::OPC_CheckField, 23, 4, 0, 119, 13, 0, // Skip to: 4664
/* 1217 */    MCD::OPC_Decode, 153, 5, 35, // Opcode: SETP_LT_NP
/* 1221 */    MCD::OPC_FilterValue, 1, 110, 13, 0, // Skip to: 4664
/* 1226 */    MCD::OPC_Decode, 154, 5, 36, // Opcode: SETP_LT_NPI
/* 1230 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 1263
/* 1235 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1238 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1254
/* 1243 */    MCD::OPC_CheckField, 23, 4, 0, 86, 13, 0, // Skip to: 4664
/* 1250 */    MCD::OPC_Decode, 253, 4, 35, // Opcode: SETP_GT_NP
/* 1254 */    MCD::OPC_FilterValue, 1, 77, 13, 0, // Skip to: 4664
/* 1259 */    MCD::OPC_Decode, 254, 4, 36, // Opcode: SETP_GT_NPI
/* 1263 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 1296
/* 1268 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1271 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1287
/* 1276 */    MCD::OPC_CheckField, 23, 4, 0, 53, 13, 0, // Skip to: 4664
/* 1283 */    MCD::OPC_Decode, 129, 5, 35, // Opcode: SETP_GT_U_NP
/* 1287 */    MCD::OPC_FilterValue, 1, 44, 13, 0, // Skip to: 4664
/* 1292 */    MCD::OPC_Decode, 130, 5, 36, // Opcode: SETP_GT_U_NPI
/* 1296 */    MCD::OPC_FilterValue, 3, 35, 13, 0, // Skip to: 4664
/* 1301 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1304 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 1330
/* 1309 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 1312 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1321
/* 1317 */    MCD::OPC_Decode, 226, 4, 35, // Opcode: SETP_EQ_F_NP
/* 1321 */    MCD::OPC_FilterValue, 1, 10, 13, 0, // Skip to: 4664
/* 1326 */    MCD::OPC_Decode, 224, 4, 35, // Opcode: SETP_EQ_F1_NP
/* 1330 */    MCD::OPC_FilterValue, 1, 1, 13, 0, // Skip to: 4664
/* 1335 */    MCD::OPC_Decode, 227, 4, 36, // Opcode: SETP_EQ_F_NPI
/* 1339 */    MCD::OPC_FilterValue, 64, 34, 1, 0, // Skip to: 1634
/* 1344 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1347 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 1400
/* 1352 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1355 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1364
/* 1360 */    MCD::OPC_Decode, 209, 5, 11, // Opcode: SUB
/* 1364 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1373
/* 1369 */    MCD::OPC_Decode, 150, 4, 11, // Opcode: FSUB
/* 1373 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1382
/* 1378 */    MCD::OPC_Decode, 222, 2, 11, // Opcode: CVT_D0_S0_R1
/* 1382 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1391
/* 1387 */    MCD::OPC_Decode, 193, 3, 11, // Opcode: CVT_S32_F32
/* 1391 */    MCD::OPC_FilterValue, 8, 196, 12, 0, // Skip to: 4664
/* 1396 */    MCD::OPC_Decode, 219, 4, 11, // Opcode: RSQRT_F32
/* 1400 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 1453
/* 1405 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1408 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1417
/* 1413 */    MCD::OPC_Decode, 176, 4, 11, // Opcode: MADLO
/* 1417 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1426
/* 1422 */    MCD::OPC_Decode, 139, 4, 11, // Opcode: FMAX
/* 1426 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1435
/* 1431 */    MCD::OPC_Decode, 232, 2, 11, // Opcode: CVT_D0_S1_R1
/* 1435 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1444
/* 1440 */    MCD::OPC_Decode, 163, 3, 11, // Opcode: CVT_D2_S1_R1
/* 1444 */    MCD::OPC_FilterValue, 8, 143, 12, 0, // Skip to: 4664
/* 1449 */    MCD::OPC_Decode, 185, 5, 11, // Opcode: SIN_F32
/* 1453 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 1488
/* 1458 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1461 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1470
/* 1466 */    MCD::OPC_Decode, 236, 5, 11, // Opcode: XOR
/* 1470 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1479
/* 1475 */    MCD::OPC_Decode, 151, 4, 11, // Opcode: FSUB_F1
/* 1479 */    MCD::OPC_FilterValue, 2, 108, 12, 0, // Skip to: 4664
/* 1484 */    MCD::OPC_Decode, 238, 2, 11, // Opcode: CVT_D0_S2_R1
/* 1488 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 1523
/* 1493 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1496 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1505
/* 1501 */    MCD::OPC_Decode, 187, 5, 11, // Opcode: SRA
/* 1505 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1514
/* 1510 */    MCD::OPC_Decode, 140, 4, 11, // Opcode: FMAX_F1
/* 1514 */    MCD::OPC_FilterValue, 2, 73, 12, 0, // Skip to: 4664
/* 1519 */    MCD::OPC_Decode, 244, 2, 11, // Opcode: CVT_D0_S3_R1
/* 1523 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 1558
/* 1528 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1531 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1540
/* 1536 */    MCD::OPC_Decode, 182, 4, 11, // Opcode: MAX_U
/* 1540 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1549
/* 1545 */    MCD::OPC_Decode, 253, 2, 11, // Opcode: CVT_D1_S0_R1
/* 1549 */    MCD::OPC_FilterValue, 3, 38, 12, 0, // Skip to: 4664
/* 1554 */    MCD::OPC_Decode, 196, 3, 11, // Opcode: CVT_U32_F32
/* 1558 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 1602
/* 1563 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1566 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1575
/* 1571 */    MCD::OPC_Decode, 202, 4, 11, // Opcode: NEG
/* 1575 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1584
/* 1580 */    MCD::OPC_Decode, 250, 3, 11, // Opcode: DP2_F16
/* 1584 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1593
/* 1589 */    MCD::OPC_Decode, 133, 3, 11, // Opcode: CVT_D1_S1_R1
/* 1593 */    MCD::OPC_FilterValue, 3, 250, 11, 0, // Skip to: 4664
/* 1598 */    MCD::OPC_Decode, 179, 3, 11, // Opcode: CVT_D3_S1_R1
/* 1602 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 1618
/* 1607 */    MCD::OPC_CheckField, 27, 5, 2, 234, 11, 0, // Skip to: 4664
/* 1614 */    MCD::OPC_Decode, 141, 3, 11, // Opcode: CVT_D1_S2_R1
/* 1618 */    MCD::OPC_FilterValue, 7, 225, 11, 0, // Skip to: 4664
/* 1623 */    MCD::OPC_CheckField, 27, 5, 2, 218, 11, 0, // Skip to: 4664
/* 1630 */    MCD::OPC_Decode, 149, 3, 11, // Opcode: CVT_D1_S3_R1
/* 1634 */    MCD::OPC_FilterValue, 68, 227, 0, 0, // Skip to: 1866
/* 1639 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1642 */    MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 1686
/* 1647 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1650 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1659
/* 1655 */    MCD::OPC_Decode, 212, 5, 13, // Opcode: SUB_P
/* 1659 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1668
/* 1664 */    MCD::OPC_Decode, 153, 4, 13, // Opcode: FSUB_P
/* 1668 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1677
/* 1673 */    MCD::OPC_Decode, 223, 2, 13, // Opcode: CVT_D0_S0_R1_P
/* 1677 */    MCD::OPC_FilterValue, 3, 166, 11, 0, // Skip to: 4664
/* 1682 */    MCD::OPC_Decode, 194, 3, 13, // Opcode: CVT_S32_F32_P
/* 1686 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 1721
/* 1691 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1694 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1703
/* 1699 */    MCD::OPC_Decode, 177, 4, 13, // Opcode: MADLO_P
/* 1703 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1712
/* 1708 */    MCD::OPC_Decode, 233, 2, 13, // Opcode: CVT_D0_S1_R1_P
/* 1712 */    MCD::OPC_FilterValue, 3, 131, 11, 0, // Skip to: 4664
/* 1717 */    MCD::OPC_Decode, 164, 3, 13, // Opcode: CVT_D2_S1_R1_P
/* 1721 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 1747
/* 1726 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1729 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1738
/* 1734 */    MCD::OPC_Decode, 239, 5, 13, // Opcode: XOR_P
/* 1738 */    MCD::OPC_FilterValue, 2, 105, 11, 0, // Skip to: 4664
/* 1743 */    MCD::OPC_Decode, 239, 2, 13, // Opcode: CVT_D0_S2_R1_P
/* 1747 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 1773
/* 1752 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1755 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1764
/* 1760 */    MCD::OPC_Decode, 190, 5, 13, // Opcode: SRA_P
/* 1764 */    MCD::OPC_FilterValue, 2, 79, 11, 0, // Skip to: 4664
/* 1769 */    MCD::OPC_Decode, 245, 2, 13, // Opcode: CVT_D0_S3_R1_P
/* 1773 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 1808
/* 1778 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1781 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1790
/* 1786 */    MCD::OPC_Decode, 183, 4, 13, // Opcode: MAX_U_P
/* 1790 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1799
/* 1795 */    MCD::OPC_Decode, 254, 2, 13, // Opcode: CVT_D1_S0_R1_P
/* 1799 */    MCD::OPC_FilterValue, 3, 44, 11, 0, // Skip to: 4664
/* 1804 */    MCD::OPC_Decode, 197, 3, 13, // Opcode: CVT_U32_F32_P
/* 1808 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 1834
/* 1813 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1816 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1825
/* 1821 */    MCD::OPC_Decode, 134, 3, 13, // Opcode: CVT_D1_S1_R1_P
/* 1825 */    MCD::OPC_FilterValue, 3, 18, 11, 0, // Skip to: 4664
/* 1830 */    MCD::OPC_Decode, 180, 3, 13, // Opcode: CVT_D3_S1_R1_P
/* 1834 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 1850
/* 1839 */    MCD::OPC_CheckField, 30, 2, 2, 2, 11, 0, // Skip to: 4664
/* 1846 */    MCD::OPC_Decode, 142, 3, 13, // Opcode: CVT_D1_S2_R1_P
/* 1850 */    MCD::OPC_FilterValue, 7, 249, 10, 0, // Skip to: 4664
/* 1855 */    MCD::OPC_CheckField, 30, 2, 2, 242, 10, 0, // Skip to: 4664
/* 1862 */    MCD::OPC_Decode, 150, 3, 13, // Opcode: CVT_D1_S3_R1_P
/* 1866 */    MCD::OPC_FilterValue, 76, 39, 0, 0, // Skip to: 1910
/* 1871 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1874 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1883
/* 1879 */    MCD::OPC_Decode, 210, 5, 15, // Opcode: SUBI
/* 1883 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1892
/* 1888 */    MCD::OPC_Decode, 237, 5, 15, // Opcode: XORI
/* 1892 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1901
/* 1897 */    MCD::OPC_Decode, 188, 5, 16, // Opcode: SRAI
/* 1901 */    MCD::OPC_FilterValue, 5, 198, 10, 0, // Skip to: 4664
/* 1906 */    MCD::OPC_Decode, 209, 4, 16, // Opcode: PACKI_Z
/* 1910 */    MCD::OPC_FilterValue, 80, 30, 0, 0, // Skip to: 1945
/* 1915 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1918 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1927
/* 1923 */    MCD::OPC_Decode, 211, 5, 18, // Opcode: SUBI_P
/* 1927 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1936
/* 1932 */    MCD::OPC_Decode, 238, 5, 18, // Opcode: XORI_P
/* 1936 */    MCD::OPC_FilterValue, 3, 163, 10, 0, // Skip to: 4664
/* 1941 */    MCD::OPC_Decode, 189, 5, 19, // Opcode: SRAI_P
/* 1945 */    MCD::OPC_FilterValue, 88, 77, 0, 0, // Skip to: 2027
/* 1950 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1953 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1969
/* 1958 */    MCD::OPC_CheckField, 23, 4, 0, 139, 10, 0, // Skip to: 4664
/* 1965 */    MCD::OPC_Decode, 131, 5, 21, // Opcode: SETP_LE
/* 1969 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 1985
/* 1974 */    MCD::OPC_CheckField, 23, 4, 0, 123, 10, 0, // Skip to: 4664
/* 1981 */    MCD::OPC_Decode, 231, 4, 21, // Opcode: SETP_GE
/* 1985 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2001
/* 1990 */    MCD::OPC_CheckField, 23, 4, 0, 107, 10, 0, // Skip to: 4664
/* 1997 */    MCD::OPC_Decode, 241, 4, 21, // Opcode: SETP_GE_U
/* 2001 */    MCD::OPC_FilterValue, 3, 98, 10, 0, // Skip to: 4664
/* 2006 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2009 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2018
/* 2014 */    MCD::OPC_Decode, 160, 5, 21, // Opcode: SETP_NE_F
/* 2018 */    MCD::OPC_FilterValue, 1, 81, 10, 0, // Skip to: 4664
/* 2023 */    MCD::OPC_Decode, 161, 5, 21, // Opcode: SETP_NE_F1
/* 2027 */    MCD::OPC_FilterValue, 92, 39, 0, 0, // Skip to: 2071
/* 2032 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2035 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2044
/* 2040 */    MCD::OPC_Decode, 138, 5, 22, // Opcode: SETP_LE_I
/* 2044 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2053
/* 2049 */    MCD::OPC_Decode, 238, 4, 22, // Opcode: SETP_GE_I
/* 2053 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2062
/* 2058 */    MCD::OPC_Decode, 242, 4, 22, // Opcode: SETP_GE_U_I
/* 2062 */    MCD::OPC_FilterValue, 3, 37, 10, 0, // Skip to: 4664
/* 2067 */    MCD::OPC_Decode, 163, 5, 22, // Opcode: SETP_NE_F_I
/* 2071 */    MCD::OPC_FilterValue, 96, 75, 0, 0, // Skip to: 2151
/* 2076 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2079 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2088
/* 2084 */    MCD::OPC_Decode, 192, 5, 15, // Opcode: ST_GLOBAL
/* 2088 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2097
/* 2093 */    MCD::OPC_Decode, 193, 5, 23, // Opcode: ST_GLOBAL_IDX
/* 2097 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2106
/* 2102 */    MCD::OPC_Decode, 202, 5, 24, // Opcode: ST_PRED_G
/* 2106 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2115
/* 2111 */    MCD::OPC_Decode, 196, 5, 25, // Opcode: ST_GLOBAL_SLOT
/* 2115 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2124
/* 2120 */    MCD::OPC_Decode, 201, 5, 26, // Opcode: ST_LOCAL
/* 2124 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2133
/* 2129 */    MCD::OPC_Decode, 216, 5, 23, // Opcode: SZ_GLOBAL_LD_S8
/* 2133 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 2142
/* 2138 */    MCD::OPC_Decode, 222, 5, 23, // Opcode: SZ_GLOBAL_ST_16
/* 2142 */    MCD::OPC_FilterValue, 7, 213, 9, 0, // Skip to: 4664
/* 2147 */    MCD::OPC_Decode, 226, 5, 23, // Opcode: SZ_SHARED_LD_S16
/* 2151 */    MCD::OPC_FilterValue, 100, 57, 0, 0, // Skip to: 2213
/* 2156 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2159 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2168
/* 2164 */    MCD::OPC_Decode, 193, 2, 27, // Opcode: ATOM_MIN_S_G
/* 2168 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2177
/* 2173 */    MCD::OPC_Decode, 185, 2, 27, // Opcode: ATOM_AND_G
/* 2177 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2186
/* 2182 */    MCD::OPC_Decode, 181, 2, 27, // Opcode: ATOM_ADD_F_G
/* 2186 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2195
/* 2191 */    MCD::OPC_Decode, 194, 2, 27, // Opcode: ATOM_MIN_S_S
/* 2195 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2204
/* 2200 */    MCD::OPC_Decode, 186, 2, 27, // Opcode: ATOM_AND_S
/* 2204 */    MCD::OPC_FilterValue, 6, 151, 9, 0, // Skip to: 4664
/* 2209 */    MCD::OPC_Decode, 182, 2, 27, // Opcode: ATOM_ADD_F_S
/* 2213 */    MCD::OPC_FilterValue, 104, 35, 0, 0, // Skip to: 2253
/* 2218 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2221 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2230
/* 2226 */    MCD::OPC_Decode, 205, 2, 37, // Opcode: BRA_PRED
/* 2230 */    MCD::OPC_FilterValue, 1, 125, 9, 0, // Skip to: 4664
/* 2235 */    MCD::OPC_CheckField, 30, 2, 0, 118, 9, 0, // Skip to: 4664
/* 2242 */    MCD::OPC_CheckField, 15, 12, 0, 111, 9, 0, // Skip to: 4664
/* 2249 */    MCD::OPC_Decode, 201, 4, 38, // Opcode: NANOWAIT
/* 2253 */    MCD::OPC_FilterValue, 112, 95, 0, 0, // Skip to: 2353
/* 2258 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2261 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 2284
/* 2266 */    MCD::OPC_CheckField, 30, 2, 0, 87, 9, 0, // Skip to: 4664
/* 2273 */    MCD::OPC_CheckField, 24, 3, 0, 80, 9, 0, // Skip to: 4664
/* 2280 */    MCD::OPC_Decode, 175, 5, 30, // Opcode: SHFL_UP
/* 2284 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 2307
/* 2289 */    MCD::OPC_CheckField, 22, 5, 0, 64, 9, 0, // Skip to: 4664
/* 2296 */    MCD::OPC_CheckField, 11, 8, 0, 57, 9, 0, // Skip to: 4664
/* 2303 */    MCD::OPC_Decode, 234, 5, 31, // Opcode: VOTE_ALL
/* 2307 */    MCD::OPC_FilterValue, 2, 18, 0, 0, // Skip to: 2330
/* 2312 */    MCD::OPC_CheckField, 19, 8, 0, 41, 9, 0, // Skip to: 4664
/* 2319 */    MCD::OPC_CheckField, 11, 4, 0, 34, 9, 0, // Skip to: 4664
/* 2326 */    MCD::OPC_Decode, 232, 5, 39, // Opcode: UNBALLOT
/* 2330 */    MCD::OPC_FilterValue, 4, 25, 9, 0, // Skip to: 4664
/* 2335 */    MCD::OPC_CheckField, 30, 2, 0, 18, 9, 0, // Skip to: 4664
/* 2342 */    MCD::OPC_CheckField, 23, 4, 0, 11, 9, 0, // Skip to: 4664
/* 2349 */    MCD::OPC_Decode, 176, 5, 33, // Opcode: SHFL_UP_R
/* 2353 */    MCD::OPC_FilterValue, 124, 145, 0, 0, // Skip to: 2503
/* 2358 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2361 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 2394
/* 2366 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2369 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2385
/* 2374 */    MCD::OPC_CheckField, 23, 4, 0, 235, 8, 0, // Skip to: 4664
/* 2381 */    MCD::OPC_Decode, 139, 5, 35, // Opcode: SETP_LE_NP
/* 2385 */    MCD::OPC_FilterValue, 1, 226, 8, 0, // Skip to: 4664
/* 2390 */    MCD::OPC_Decode, 140, 5, 36, // Opcode: SETP_LE_NPI
/* 2394 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 2427
/* 2399 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2402 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2418
/* 2407 */    MCD::OPC_CheckField, 23, 4, 0, 202, 8, 0, // Skip to: 4664
/* 2414 */    MCD::OPC_Decode, 239, 4, 35, // Opcode: SETP_GE_NP
/* 2418 */    MCD::OPC_FilterValue, 1, 193, 8, 0, // Skip to: 4664
/* 2423 */    MCD::OPC_Decode, 240, 4, 36, // Opcode: SETP_GE_NPI
/* 2427 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 2460
/* 2432 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2435 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2451
/* 2440 */    MCD::OPC_CheckField, 23, 4, 0, 169, 8, 0, // Skip to: 4664
/* 2447 */    MCD::OPC_Decode, 243, 4, 35, // Opcode: SETP_GE_U_NP
/* 2451 */    MCD::OPC_FilterValue, 1, 160, 8, 0, // Skip to: 4664
/* 2456 */    MCD::OPC_Decode, 244, 4, 36, // Opcode: SETP_GE_U_NPI
/* 2460 */    MCD::OPC_FilterValue, 3, 151, 8, 0, // Skip to: 4664
/* 2465 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2468 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 2494
/* 2473 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2476 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2485
/* 2481 */    MCD::OPC_Decode, 164, 5, 35, // Opcode: SETP_NE_F_NP
/* 2485 */    MCD::OPC_FilterValue, 1, 126, 8, 0, // Skip to: 4664
/* 2490 */    MCD::OPC_Decode, 162, 5, 35, // Opcode: SETP_NE_F1_NP
/* 2494 */    MCD::OPC_FilterValue, 1, 117, 8, 0, // Skip to: 4664
/* 2499 */    MCD::OPC_Decode, 165, 5, 36, // Opcode: SETP_NE_F_NPI
/* 2503 */    MCD::OPC_FilterValue, 128, 1, 35, 1, 0, // Skip to: 2800
/* 2509 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2512 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 2565
/* 2517 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2520 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2529
/* 2525 */    MCD::OPC_Decode, 199, 4, 11, // Opcode: MUL_LO
/* 2529 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2538
/* 2534 */    MCD::OPC_Decode, 143, 4, 11, // Opcode: FMUL
/* 2538 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2547
/* 2543 */    MCD::OPC_Decode, 224, 2, 11, // Opcode: CVT_D0_S0_R2
/* 2547 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2556
/* 2552 */    MCD::OPC_Decode, 157, 3, 11, // Opcode: CVT_D2_S0_R2
/* 2556 */    MCD::OPC_FilterValue, 8, 55, 8, 0, // Skip to: 4664
/* 2561 */    MCD::OPC_Decode, 186, 5, 11, // Opcode: SQRT_F32
/* 2565 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 2618
/* 2570 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2573 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2582
/* 2578 */    MCD::OPC_Decode, 174, 4, 11, // Opcode: MADHI_S
/* 2582 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2591
/* 2587 */    MCD::OPC_Decode, 148, 4, 11, // Opcode: FNEG_F0
/* 2591 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2600
/* 2596 */    MCD::OPC_Decode, 234, 2, 11, // Opcode: CVT_D0_S1_R2
/* 2600 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2609
/* 2605 */    MCD::OPC_Decode, 165, 3, 11, // Opcode: CVT_D2_S1_R2
/* 2609 */    MCD::OPC_FilterValue, 8, 2, 8, 0, // Skip to: 4664
/* 2614 */    MCD::OPC_Decode, 212, 2, 11, // Opcode: COS_F32
/* 2618 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 2653
/* 2623 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2626 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2635
/* 2631 */    MCD::OPC_Decode, 176, 2, 11, // Opcode: ANDN
/* 2635 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2644
/* 2640 */    MCD::OPC_Decode, 144, 4, 11, // Opcode: FMUL_F1
/* 2644 */    MCD::OPC_FilterValue, 2, 223, 7, 0, // Skip to: 4664
/* 2649 */    MCD::OPC_Decode, 240, 2, 11, // Opcode: CVT_D0_S2_R2
/* 2653 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 2688
/* 2658 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2661 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2670
/* 2666 */    MCD::OPC_Decode, 184, 4, 11, // Opcode: MIN_S
/* 2670 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2679
/* 2675 */    MCD::OPC_Decode, 149, 4, 11, // Opcode: FNEG_F1
/* 2679 */    MCD::OPC_FilterValue, 2, 188, 7, 0, // Skip to: 4664
/* 2684 */    MCD::OPC_Decode, 246, 2, 11, // Opcode: CVT_D0_S3_R2
/* 2688 */    MCD::OPC_FilterValue, 4, 21, 0, 0, // Skip to: 2714
/* 2693 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2696 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2705
/* 2701 */    MCD::OPC_Decode, 255, 2, 11, // Opcode: CVT_D1_S0_R2
/* 2705 */    MCD::OPC_FilterValue, 3, 162, 7, 0, // Skip to: 4664
/* 2710 */    MCD::OPC_Decode, 173, 3, 11, // Opcode: CVT_D3_S0_R2
/* 2714 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 2758
/* 2719 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2722 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2731
/* 2727 */    MCD::OPC_Decode, 213, 4, 11, // Opcode: POPC
/* 2731 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2740
/* 2736 */    MCD::OPC_Decode, 252, 3, 11, // Opcode: DP4_E4M3
/* 2740 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2749
/* 2745 */    MCD::OPC_Decode, 135, 3, 11, // Opcode: CVT_D1_S1_R2
/* 2749 */    MCD::OPC_FilterValue, 3, 118, 7, 0, // Skip to: 4664
/* 2754 */    MCD::OPC_Decode, 181, 3, 11, // Opcode: CVT_D3_S1_R2
/* 2758 */    MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 2784
/* 2763 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2766 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2775
/* 2771 */    MCD::OPC_Decode, 175, 4, 11, // Opcode: MADHI_U
/* 2775 */    MCD::OPC_FilterValue, 2, 92, 7, 0, // Skip to: 4664
/* 2780 */    MCD::OPC_Decode, 143, 3, 11, // Opcode: CVT_D1_S2_R2
/* 2784 */    MCD::OPC_FilterValue, 7, 83, 7, 0, // Skip to: 4664
/* 2789 */    MCD::OPC_CheckField, 27, 5, 2, 76, 7, 0, // Skip to: 4664
/* 2796 */    MCD::OPC_Decode, 151, 3, 11, // Opcode: CVT_D1_S3_R2
/* 2800 */    MCD::OPC_FilterValue, 132, 1, 199, 0, 0, // Skip to: 3005
/* 2806 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2809 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 2844
/* 2814 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2817 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2826
/* 2822 */    MCD::OPC_Decode, 146, 4, 13, // Opcode: FMUL_P
/* 2826 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2835
/* 2831 */    MCD::OPC_Decode, 225, 2, 13, // Opcode: CVT_D0_S0_R2_P
/* 2835 */    MCD::OPC_FilterValue, 3, 32, 7, 0, // Skip to: 4664
/* 2840 */    MCD::OPC_Decode, 158, 3, 13, // Opcode: CVT_D2_S0_R2_P
/* 2844 */    MCD::OPC_FilterValue, 1, 21, 0, 0, // Skip to: 2870
/* 2849 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2852 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2861
/* 2857 */    MCD::OPC_Decode, 235, 2, 13, // Opcode: CVT_D0_S1_R2_P
/* 2861 */    MCD::OPC_FilterValue, 3, 6, 7, 0, // Skip to: 4664
/* 2866 */    MCD::OPC_Decode, 166, 3, 13, // Opcode: CVT_D2_S1_R2_P
/* 2870 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2886
/* 2875 */    MCD::OPC_CheckField, 30, 2, 2, 246, 6, 0, // Skip to: 4664
/* 2882 */    MCD::OPC_Decode, 241, 2, 13, // Opcode: CVT_D0_S2_R2_P
/* 2886 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 2912
/* 2891 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2894 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2903
/* 2899 */    MCD::OPC_Decode, 185, 4, 13, // Opcode: MIN_S_P
/* 2903 */    MCD::OPC_FilterValue, 2, 220, 6, 0, // Skip to: 4664
/* 2908 */    MCD::OPC_Decode, 247, 2, 13, // Opcode: CVT_D0_S3_R2_P
/* 2912 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 2947
/* 2917 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2920 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2929
/* 2925 */    MCD::OPC_Decode, 192, 4, 40, // Opcode: MOV_P
/* 2929 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2938
/* 2934 */    MCD::OPC_Decode, 128, 3, 13, // Opcode: CVT_D1_S0_R2_P
/* 2938 */    MCD::OPC_FilterValue, 3, 185, 6, 0, // Skip to: 4664
/* 2943 */    MCD::OPC_Decode, 174, 3, 13, // Opcode: CVT_D3_S0_R2_P
/* 2947 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 2973
/* 2952 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2955 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2964
/* 2960 */    MCD::OPC_Decode, 136, 3, 13, // Opcode: CVT_D1_S1_R2_P
/* 2964 */    MCD::OPC_FilterValue, 3, 159, 6, 0, // Skip to: 4664
/* 2969 */    MCD::OPC_Decode, 182, 3, 13, // Opcode: CVT_D3_S1_R2_P
/* 2973 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 2989
/* 2978 */    MCD::OPC_CheckField, 30, 2, 2, 143, 6, 0, // Skip to: 4664
/* 2985 */    MCD::OPC_Decode, 144, 3, 13, // Opcode: CVT_D1_S2_R2_P
/* 2989 */    MCD::OPC_FilterValue, 7, 134, 6, 0, // Skip to: 4664
/* 2994 */    MCD::OPC_CheckField, 30, 2, 2, 127, 6, 0, // Skip to: 4664
/* 3001 */    MCD::OPC_Decode, 152, 3, 13, // Opcode: CVT_D1_S3_R2_P
/* 3005 */    MCD::OPC_FilterValue, 140, 1, 30, 0, 0, // Skip to: 3041
/* 3011 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3014 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3023
/* 3019 */    MCD::OPC_Decode, 193, 4, 15, // Opcode: MULI
/* 3023 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3032
/* 3028 */    MCD::OPC_Decode, 177, 2, 15, // Opcode: ANDNI
/* 3032 */    MCD::OPC_FilterValue, 5, 91, 6, 0, // Skip to: 4664
/* 3037 */    MCD::OPC_Decode, 233, 5, 16, // Opcode: UNPACKI
/* 3041 */    MCD::OPC_FilterValue, 144, 1, 21, 0, 0, // Skip to: 3068
/* 3047 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3050 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3059
/* 3055 */    MCD::OPC_Decode, 194, 4, 18, // Opcode: MULI_P
/* 3059 */    MCD::OPC_FilterValue, 2, 64, 6, 0, // Skip to: 4664
/* 3064 */    MCD::OPC_Decode, 178, 2, 18, // Opcode: ANDNI_P
/* 3068 */    MCD::OPC_FilterValue, 152, 1, 87, 0, 0, // Skip to: 3161
/* 3074 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3077 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3093
/* 3082 */    MCD::OPC_CheckField, 23, 4, 0, 39, 6, 0, // Skip to: 4664
/* 3089 */    MCD::OPC_Decode, 221, 4, 21, // Opcode: SETP_EQ
/* 3093 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 3109
/* 3098 */    MCD::OPC_CheckField, 23, 4, 0, 23, 6, 0, // Skip to: 4664
/* 3105 */    MCD::OPC_Decode, 155, 5, 21, // Opcode: SETP_LT_U
/* 3109 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 3135
/* 3114 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3117 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3126
/* 3122 */    MCD::OPC_Decode, 146, 5, 21, // Opcode: SETP_LT_F
/* 3126 */    MCD::OPC_FilterValue, 1, 253, 5, 0, // Skip to: 4664
/* 3131 */    MCD::OPC_Decode, 147, 5, 21, // Opcode: SETP_LT_F1
/* 3135 */    MCD::OPC_FilterValue, 3, 244, 5, 0, // Skip to: 4664
/* 3140 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3143 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3152
/* 3148 */    MCD::OPC_Decode, 246, 4, 21, // Opcode: SETP_GT_F
/* 3152 */    MCD::OPC_FilterValue, 1, 227, 5, 0, // Skip to: 4664
/* 3157 */    MCD::OPC_Decode, 247, 4, 21, // Opcode: SETP_GT_F1
/* 3161 */    MCD::OPC_FilterValue, 156, 1, 39, 0, 0, // Skip to: 3206
/* 3167 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3170 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3179
/* 3175 */    MCD::OPC_Decode, 228, 4, 22, // Opcode: SETP_EQ_I
/* 3179 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3188
/* 3184 */    MCD::OPC_Decode, 156, 5, 22, // Opcode: SETP_LT_U_I
/* 3188 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3197
/* 3193 */    MCD::OPC_Decode, 149, 5, 22, // Opcode: SETP_LT_F_I
/* 3197 */    MCD::OPC_FilterValue, 3, 182, 5, 0, // Skip to: 4664
/* 3202 */    MCD::OPC_Decode, 249, 4, 22, // Opcode: SETP_GT_F_I
/* 3206 */    MCD::OPC_FilterValue, 160, 1, 66, 0, 0, // Skip to: 3278
/* 3212 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3215 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3224
/* 3220 */    MCD::OPC_Decode, 169, 4, 15, // Opcode: LD_SHARED
/* 3224 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3233
/* 3229 */    MCD::OPC_Decode, 170, 4, 23, // Opcode: LD_SHARED_IDX
/* 3233 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3242
/* 3238 */    MCD::OPC_Decode, 168, 4, 24, // Opcode: LD_PRED_S
/* 3242 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3251
/* 3247 */    MCD::OPC_Decode, 167, 4, 41, // Opcode: LD_PRED_LOCAL
/* 3251 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 3260
/* 3256 */    MCD::OPC_Decode, 218, 5, 23, // Opcode: SZ_GLOBAL_LD_U16
/* 3260 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 3269
/* 3265 */    MCD::OPC_Decode, 229, 5, 23, // Opcode: SZ_SHARED_LD_U8
/* 3269 */    MCD::OPC_FilterValue, 7, 110, 5, 0, // Skip to: 4664
/* 3274 */    MCD::OPC_Decode, 231, 5, 23, // Opcode: SZ_SHARED_ST_8
/* 3278 */    MCD::OPC_FilterValue, 164, 1, 39, 0, 0, // Skip to: 3323
/* 3284 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3287 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3296
/* 3292 */    MCD::OPC_Decode, 195, 2, 27, // Opcode: ATOM_MIN_U_G
/* 3296 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3305
/* 3301 */    MCD::OPC_Decode, 197, 2, 27, // Opcode: ATOM_OR_G
/* 3305 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3314
/* 3310 */    MCD::OPC_Decode, 196, 2, 27, // Opcode: ATOM_MIN_U_S
/* 3314 */    MCD::OPC_FilterValue, 5, 65, 5, 0, // Skip to: 4664
/* 3319 */    MCD::OPC_Decode, 198, 2, 27, // Opcode: ATOM_OR_S
/* 3323 */    MCD::OPC_FilterValue, 168, 1, 35, 0, 0, // Skip to: 3364
/* 3329 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3332 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3341
/* 3337 */    MCD::OPC_Decode, 207, 2, 42, // Opcode: CALL
/* 3341 */    MCD::OPC_FilterValue, 1, 38, 5, 0, // Skip to: 4664
/* 3346 */    MCD::OPC_CheckField, 30, 2, 0, 31, 5, 0, // Skip to: 4664
/* 3353 */    MCD::OPC_CheckField, 19, 8, 0, 24, 5, 0, // Skip to: 4664
/* 3360 */    MCD::OPC_Decode, 189, 4, 43, // Opcode: MONITOR
/* 3364 */    MCD::OPC_FilterValue, 176, 1, 49, 0, 0, // Skip to: 3419
/* 3370 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3373 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 3396
/* 3378 */    MCD::OPC_CheckField, 30, 2, 0, 255, 4, 0, // Skip to: 4664
/* 3385 */    MCD::OPC_CheckField, 24, 3, 0, 248, 4, 0, // Skip to: 4664
/* 3392 */    MCD::OPC_Decode, 171, 5, 30, // Opcode: SHFL_DOWN
/* 3396 */    MCD::OPC_FilterValue, 4, 239, 4, 0, // Skip to: 4664
/* 3401 */    MCD::OPC_CheckField, 30, 2, 0, 232, 4, 0, // Skip to: 4664
/* 3408 */    MCD::OPC_CheckField, 23, 4, 0, 225, 4, 0, // Skip to: 4664
/* 3415 */    MCD::OPC_Decode, 172, 5, 33, // Opcode: SHFL_DOWN_R
/* 3419 */    MCD::OPC_FilterValue, 188, 1, 155, 0, 0, // Skip to: 3580
/* 3425 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3428 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 3461
/* 3433 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3436 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3452
/* 3441 */    MCD::OPC_CheckField, 23, 4, 0, 192, 4, 0, // Skip to: 4664
/* 3448 */    MCD::OPC_Decode, 229, 4, 35, // Opcode: SETP_EQ_NP
/* 3452 */    MCD::OPC_FilterValue, 1, 183, 4, 0, // Skip to: 4664
/* 3457 */    MCD::OPC_Decode, 230, 4, 36, // Opcode: SETP_EQ_NPI
/* 3461 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 3494
/* 3466 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3469 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3485
/* 3474 */    MCD::OPC_CheckField, 23, 4, 0, 159, 4, 0, // Skip to: 4664
/* 3481 */    MCD::OPC_Decode, 157, 5, 35, // Opcode: SETP_LT_U_NP
/* 3485 */    MCD::OPC_FilterValue, 1, 150, 4, 0, // Skip to: 4664
/* 3490 */    MCD::OPC_Decode, 158, 5, 36, // Opcode: SETP_LT_U_NPI
/* 3494 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 3537
/* 3499 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3502 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3528
/* 3507 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3510 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3519
/* 3515 */    MCD::OPC_Decode, 150, 5, 35, // Opcode: SETP_LT_F_NP
/* 3519 */    MCD::OPC_FilterValue, 1, 116, 4, 0, // Skip to: 4664
/* 3524 */    MCD::OPC_Decode, 148, 5, 35, // Opcode: SETP_LT_F1_NP
/* 3528 */    MCD::OPC_FilterValue, 1, 107, 4, 0, // Skip to: 4664
/* 3533 */    MCD::OPC_Decode, 151, 5, 36, // Opcode: SETP_LT_F_NPI
/* 3537 */    MCD::OPC_FilterValue, 3, 98, 4, 0, // Skip to: 4664
/* 3542 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3545 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3571
/* 3550 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3553 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3562
/* 3558 */    MCD::OPC_Decode, 250, 4, 35, // Opcode: SETP_GT_F_NP
/* 3562 */    MCD::OPC_FilterValue, 1, 73, 4, 0, // Skip to: 4664
/* 3567 */    MCD::OPC_Decode, 248, 4, 35, // Opcode: SETP_GT_F1_NP
/* 3571 */    MCD::OPC_FilterValue, 1, 64, 4, 0, // Skip to: 4664
/* 3576 */    MCD::OPC_Decode, 251, 4, 36, // Opcode: SETP_GT_F_NPI
/* 3580 */    MCD::OPC_FilterValue, 192, 1, 25, 1, 0, // Skip to: 3867
/* 3586 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3589 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 3642
/* 3594 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3597 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3606
/* 3602 */    MCD::OPC_Decode, 195, 4, 11, // Opcode: MUL_HI_S
/* 3606 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3615
/* 3611 */    MCD::OPC_Decode, 137, 4, 11, // Opcode: FFMA_F0
/* 3615 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3624
/* 3620 */    MCD::OPC_Decode, 226, 2, 11, // Opcode: CVT_D0_S0_R3
/* 3624 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3633
/* 3629 */    MCD::OPC_Decode, 159, 3, 11, // Opcode: CVT_D2_S0_R3
/* 3633 */    MCD::OPC_FilterValue, 8, 2, 4, 0, // Skip to: 4664
/* 3638 */    MCD::OPC_Decode, 255, 3, 11, // Opcode: EX2_F32
/* 3642 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 3695
/* 3647 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3650 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3659
/* 3655 */    MCD::OPC_Decode, 173, 2, 11, // Opcode: AND
/* 3659 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3668
/* 3664 */    MCD::OPC_Decode, 128, 4, 11, // Opcode: FABS_F0
/* 3668 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3677
/* 3673 */    MCD::OPC_Decode, 236, 2, 11, // Opcode: CVT_D0_S1_R3
/* 3677 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3686
/* 3682 */    MCD::OPC_Decode, 167, 3, 11, // Opcode: CVT_D2_S1_R3
/* 3686 */    MCD::OPC_FilterValue, 8, 205, 3, 0, // Skip to: 4664
/* 3691 */    MCD::OPC_Decode, 218, 4, 11, // Opcode: RCP_U32
/* 3695 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 3730
/* 3700 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3703 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3712
/* 3708 */    MCD::OPC_Decode, 177, 5, 11, // Opcode: SHL
/* 3712 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3721
/* 3717 */    MCD::OPC_Decode, 138, 4, 11, // Opcode: FFMA_F1
/* 3721 */    MCD::OPC_FilterValue, 2, 170, 3, 0, // Skip to: 4664
/* 3726 */    MCD::OPC_Decode, 242, 2, 11, // Opcode: CVT_D0_S2_R3
/* 3730 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 3765
/* 3735 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3738 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3747
/* 3743 */    MCD::OPC_Decode, 187, 4, 11, // Opcode: MIN_U
/* 3747 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3756
/* 3752 */    MCD::OPC_Decode, 129, 4, 11, // Opcode: FABS_F1
/* 3756 */    MCD::OPC_FilterValue, 2, 135, 3, 0, // Skip to: 4664
/* 3761 */    MCD::OPC_Decode, 248, 2, 11, // Opcode: CVT_D0_S3_R3
/* 3765 */    MCD::OPC_FilterValue, 4, 21, 0, 0, // Skip to: 3791
/* 3770 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3773 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3782
/* 3778 */    MCD::OPC_Decode, 129, 3, 11, // Opcode: CVT_D1_S0_R3
/* 3782 */    MCD::OPC_FilterValue, 3, 109, 3, 0, // Skip to: 4664
/* 3787 */    MCD::OPC_Decode, 175, 3, 11, // Opcode: CVT_D3_S0_R3
/* 3791 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 3835
/* 3796 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3799 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3808
/* 3804 */    MCD::OPC_Decode, 211, 2, 11, // Opcode: CLZ
/* 3808 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3817
/* 3813 */    MCD::OPC_Decode, 253, 3, 11, // Opcode: DP4_E5M2
/* 3817 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3826
/* 3822 */    MCD::OPC_Decode, 137, 3, 11, // Opcode: CVT_D1_S1_R3
/* 3826 */    MCD::OPC_FilterValue, 3, 65, 3, 0, // Skip to: 4664
/* 3831 */    MCD::OPC_Decode, 183, 3, 11, // Opcode: CVT_D3_S1_R3
/* 3835 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 3851
/* 3840 */    MCD::OPC_CheckField, 27, 5, 2, 49, 3, 0, // Skip to: 4664
/* 3847 */    MCD::OPC_Decode, 145, 3, 11, // Opcode: CVT_D1_S2_R3
/* 3851 */    MCD::OPC_FilterValue, 7, 40, 3, 0, // Skip to: 4664
/* 3856 */    MCD::OPC_CheckField, 27, 5, 2, 33, 3, 0, // Skip to: 4664
/* 3863 */    MCD::OPC_Decode, 153, 3, 11, // Opcode: CVT_D1_S3_R3
/* 3867 */    MCD::OPC_FilterValue, 196, 1, 218, 0, 0, // Skip to: 4091
/* 3873 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3876 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 3911
/* 3881 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3884 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3893
/* 3889 */    MCD::OPC_Decode, 196, 4, 13, // Opcode: MUL_HI_S_P
/* 3893 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3902
/* 3898 */    MCD::OPC_Decode, 227, 2, 13, // Opcode: CVT_D0_S0_R3_P
/* 3902 */    MCD::OPC_FilterValue, 3, 245, 2, 0, // Skip to: 4664
/* 3907 */    MCD::OPC_Decode, 160, 3, 13, // Opcode: CVT_D2_S0_R3_P
/* 3911 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 3946
/* 3916 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3919 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3928
/* 3924 */    MCD::OPC_Decode, 179, 2, 13, // Opcode: AND_P
/* 3928 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3937
/* 3933 */    MCD::OPC_Decode, 237, 2, 13, // Opcode: CVT_D0_S1_R3_P
/* 3937 */    MCD::OPC_FilterValue, 3, 210, 2, 0, // Skip to: 4664
/* 3942 */    MCD::OPC_Decode, 168, 3, 13, // Opcode: CVT_D2_S1_R3_P
/* 3946 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 3972
/* 3951 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3954 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3963
/* 3959 */    MCD::OPC_Decode, 180, 5, 13, // Opcode: SHL_P
/* 3963 */    MCD::OPC_FilterValue, 2, 184, 2, 0, // Skip to: 4664
/* 3968 */    MCD::OPC_Decode, 243, 2, 13, // Opcode: CVT_D0_S2_R3_P
/* 3972 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 3998
/* 3977 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3980 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3989
/* 3985 */    MCD::OPC_Decode, 188, 4, 13, // Opcode: MIN_U_P
/* 3989 */    MCD::OPC_FilterValue, 2, 158, 2, 0, // Skip to: 4664
/* 3994 */    MCD::OPC_Decode, 249, 2, 13, // Opcode: CVT_D0_S3_R3_P
/* 3998 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 4033
/* 4003 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4006 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4015
/* 4011 */    MCD::OPC_Decode, 220, 4, 13, // Opcode: SEL
/* 4015 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4024
/* 4020 */    MCD::OPC_Decode, 130, 3, 13, // Opcode: CVT_D1_S0_R3_P
/* 4024 */    MCD::OPC_FilterValue, 3, 123, 2, 0, // Skip to: 4664
/* 4029 */    MCD::OPC_Decode, 176, 3, 13, // Opcode: CVT_D3_S0_R3_P
/* 4033 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 4059
/* 4038 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4041 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4050
/* 4046 */    MCD::OPC_Decode, 138, 3, 13, // Opcode: CVT_D1_S1_R3_P
/* 4050 */    MCD::OPC_FilterValue, 3, 97, 2, 0, // Skip to: 4664
/* 4055 */    MCD::OPC_Decode, 184, 3, 13, // Opcode: CVT_D3_S1_R3_P
/* 4059 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 4075
/* 4064 */    MCD::OPC_CheckField, 30, 2, 2, 81, 2, 0, // Skip to: 4664
/* 4071 */    MCD::OPC_Decode, 146, 3, 13, // Opcode: CVT_D1_S2_R3_P
/* 4075 */    MCD::OPC_FilterValue, 7, 72, 2, 0, // Skip to: 4664
/* 4080 */    MCD::OPC_CheckField, 30, 2, 2, 65, 2, 0, // Skip to: 4664
/* 4087 */    MCD::OPC_Decode, 154, 3, 13, // Opcode: CVT_D1_S3_R3_P
/* 4091 */    MCD::OPC_FilterValue, 204, 1, 21, 0, 0, // Skip to: 4118
/* 4097 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4100 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4109
/* 4105 */    MCD::OPC_Decode, 174, 2, 15, // Opcode: ANDI
/* 4109 */    MCD::OPC_FilterValue, 2, 38, 2, 0, // Skip to: 4664
/* 4114 */    MCD::OPC_Decode, 178, 5, 16, // Opcode: SHLI
/* 4118 */    MCD::OPC_FilterValue, 208, 1, 21, 0, 0, // Skip to: 4145
/* 4124 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4127 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4136
/* 4132 */    MCD::OPC_Decode, 175, 2, 18, // Opcode: ANDI_P
/* 4136 */    MCD::OPC_FilterValue, 2, 11, 2, 0, // Skip to: 4664
/* 4141 */    MCD::OPC_Decode, 179, 5, 19, // Opcode: SHLI_P
/* 4145 */    MCD::OPC_FilterValue, 216, 1, 87, 0, 0, // Skip to: 4238
/* 4151 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4154 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4170
/* 4159 */    MCD::OPC_CheckField, 23, 4, 0, 242, 1, 0, // Skip to: 4664
/* 4166 */    MCD::OPC_Decode, 159, 5, 21, // Opcode: SETP_NE
/* 4170 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 4186
/* 4175 */    MCD::OPC_CheckField, 23, 4, 0, 226, 1, 0, // Skip to: 4664
/* 4182 */    MCD::OPC_Decode, 141, 5, 21, // Opcode: SETP_LE_U
/* 4186 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 4212
/* 4191 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4194 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4203
/* 4199 */    MCD::OPC_Decode, 132, 5, 21, // Opcode: SETP_LE_F
/* 4203 */    MCD::OPC_FilterValue, 1, 200, 1, 0, // Skip to: 4664
/* 4208 */    MCD::OPC_Decode, 133, 5, 21, // Opcode: SETP_LE_F1
/* 4212 */    MCD::OPC_FilterValue, 3, 191, 1, 0, // Skip to: 4664
/* 4217 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4220 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4229
/* 4225 */    MCD::OPC_Decode, 232, 4, 21, // Opcode: SETP_GE_F
/* 4229 */    MCD::OPC_FilterValue, 1, 174, 1, 0, // Skip to: 4664
/* 4234 */    MCD::OPC_Decode, 233, 4, 21, // Opcode: SETP_GE_F1
/* 4238 */    MCD::OPC_FilterValue, 220, 1, 39, 0, 0, // Skip to: 4283
/* 4244 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4247 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4256
/* 4252 */    MCD::OPC_Decode, 166, 5, 22, // Opcode: SETP_NE_I
/* 4256 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4265
/* 4261 */    MCD::OPC_Decode, 142, 5, 22, // Opcode: SETP_LE_U_I
/* 4265 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4274
/* 4270 */    MCD::OPC_Decode, 135, 5, 22, // Opcode: SETP_LE_F_I
/* 4274 */    MCD::OPC_FilterValue, 3, 129, 1, 0, // Skip to: 4664
/* 4279 */    MCD::OPC_Decode, 235, 4, 22, // Opcode: SETP_GE_F_I
/* 4283 */    MCD::OPC_FilterValue, 224, 1, 66, 0, 0, // Skip to: 4355
/* 4289 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4292 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4301
/* 4297 */    MCD::OPC_Decode, 205, 5, 15, // Opcode: ST_SHARED
/* 4301 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4310
/* 4306 */    MCD::OPC_Decode, 206, 5, 23, // Opcode: ST_SHARED_IDX
/* 4310 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4319
/* 4315 */    MCD::OPC_Decode, 204, 5, 24, // Opcode: ST_PRED_S
/* 4319 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4328
/* 4324 */    MCD::OPC_Decode, 203, 5, 41, // Opcode: ST_PRED_LOCAL
/* 4328 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 4337
/* 4333 */    MCD::OPC_Decode, 214, 5, 23, // Opcode: SZ_GLOBAL_LD_S16
/* 4337 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 4346
/* 4342 */    MCD::OPC_Decode, 227, 5, 23, // Opcode: SZ_SHARED_LD_S8
/* 4346 */    MCD::OPC_FilterValue, 7, 57, 1, 0, // Skip to: 4664
/* 4351 */    MCD::OPC_Decode, 230, 5, 23, // Opcode: SZ_SHARED_ST_16
/* 4355 */    MCD::OPC_FilterValue, 228, 1, 39, 0, 0, // Skip to: 4400
/* 4361 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4364 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4373
/* 4369 */    MCD::OPC_Decode, 189, 2, 27, // Opcode: ATOM_MAX_S_G
/* 4373 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4382
/* 4378 */    MCD::OPC_Decode, 199, 2, 27, // Opcode: ATOM_XOR_G
/* 4382 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4391
/* 4387 */    MCD::OPC_Decode, 190, 2, 27, // Opcode: ATOM_MAX_S_S
/* 4391 */    MCD::OPC_FilterValue, 5, 12, 1, 0, // Skip to: 4664
/* 4396 */    MCD::OPC_Decode, 200, 2, 27, // Opcode: ATOM_XOR_S
/* 4400 */    MCD::OPC_FilterValue, 232, 1, 42, 0, 0, // Skip to: 4448
/* 4406 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4409 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4425
/* 4414 */    MCD::OPC_CheckField, 27, 5, 0, 243, 0, 0, // Skip to: 4664
/* 4421 */    MCD::OPC_Decode, 202, 2, 44, // Opcode: BAR_INIT
/* 4425 */    MCD::OPC_FilterValue, 1, 234, 0, 0, // Skip to: 4664
/* 4430 */    MCD::OPC_CheckField, 30, 2, 0, 227, 0, 0, // Skip to: 4664
/* 4437 */    MCD::OPC_CheckField, 15, 12, 0, 220, 0, 0, // Skip to: 4664
/* 4444 */    MCD::OPC_Decode, 200, 4, 38, // Opcode: MWAIT
/* 4448 */    MCD::OPC_FilterValue, 240, 1, 49, 0, 0, // Skip to: 4503
/* 4454 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4457 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 4480
/* 4462 */    MCD::OPC_CheckField, 30, 2, 0, 195, 0, 0, // Skip to: 4664
/* 4469 */    MCD::OPC_CheckField, 24, 3, 0, 188, 0, 0, // Skip to: 4664
/* 4476 */    MCD::OPC_Decode, 169, 5, 30, // Opcode: SHFL_BFLY
/* 4480 */    MCD::OPC_FilterValue, 4, 179, 0, 0, // Skip to: 4664
/* 4485 */    MCD::OPC_CheckField, 30, 2, 0, 172, 0, 0, // Skip to: 4664
/* 4492 */    MCD::OPC_CheckField, 23, 4, 0, 165, 0, 0, // Skip to: 4664
/* 4499 */    MCD::OPC_Decode, 170, 5, 33, // Opcode: SHFL_BFLY_R
/* 4503 */    MCD::OPC_FilterValue, 252, 1, 155, 0, 0, // Skip to: 4664
/* 4509 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4512 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 4545
/* 4517 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4520 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4536
/* 4525 */    MCD::OPC_CheckField, 23, 4, 0, 132, 0, 0, // Skip to: 4664
/* 4532 */    MCD::OPC_Decode, 167, 5, 35, // Opcode: SETP_NE_NP
/* 4536 */    MCD::OPC_FilterValue, 1, 123, 0, 0, // Skip to: 4664
/* 4541 */    MCD::OPC_Decode, 168, 5, 36, // Opcode: SETP_NE_NPI
/* 4545 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 4578
/* 4550 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4553 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4569
/* 4558 */    MCD::OPC_CheckField, 23, 4, 0, 99, 0, 0, // Skip to: 4664
/* 4565 */    MCD::OPC_Decode, 143, 5, 35, // Opcode: SETP_LE_U_NP
/* 4569 */    MCD::OPC_FilterValue, 1, 90, 0, 0, // Skip to: 4664
/* 4574 */    MCD::OPC_Decode, 144, 5, 36, // Opcode: SETP_LE_U_NPI
/* 4578 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 4621
/* 4583 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4586 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4612
/* 4591 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4594 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4603
/* 4599 */    MCD::OPC_Decode, 136, 5, 35, // Opcode: SETP_LE_F_NP
/* 4603 */    MCD::OPC_FilterValue, 1, 56, 0, 0, // Skip to: 4664
/* 4608 */    MCD::OPC_Decode, 134, 5, 35, // Opcode: SETP_LE_F1_NP
/* 4612 */    MCD::OPC_FilterValue, 1, 47, 0, 0, // Skip to: 4664
/* 4617 */    MCD::OPC_Decode, 137, 5, 36, // Opcode: SETP_LE_F_NPI
/* 4621 */    MCD::OPC_FilterValue, 3, 38, 0, 0, // Skip to: 4664
/* 4626 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4629 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4655
/* 4634 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4637 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4646
/* 4642 */    MCD::OPC_Decode, 236, 4, 35, // Opcode: SETP_GE_F_NP
/* 4646 */    MCD::OPC_FilterValue, 1, 13, 0, 0, // Skip to: 4664
/* 4651 */    MCD::OPC_Decode, 234, 4, 35, // Opcode: SETP_GE_F1_NP
/* 4655 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4664
/* 4660 */    MCD::OPC_Decode, 237, 4, 36, // Opcode: SETP_GE_F_NPI
/* 4664 */    MCD::OPC_Fail,
  0
};

static const uint8_t DecoderTable48[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 8,  // Inst{7-0} ...
/* 3 */       MCD::OPC_FilterValue, 7, 18, 0, 0, // Skip to: 26
/* 8 */       MCD::OPC_CheckField, 30, 18, 8, 91, 0, 0, // Skip to: 106
/* 15 */      MCD::OPC_CheckField, 8, 3, 0, 84, 0, 0, // Skip to: 106
/* 22 */      MCD::OPC_Decode, 217, 4, 13, // Opcode: RCP_F32_P
/* 26 */      MCD::OPC_FilterValue, 15, 11, 0, 0, // Skip to: 42
/* 31 */      MCD::OPC_CheckField, 8, 3, 0, 68, 0, 0, // Skip to: 106
/* 38 */      MCD::OPC_Decode, 166, 2, 45, // Opcode: ADDI48
/* 42 */      MCD::OPC_FilterValue, 39, 11, 0, 0, // Skip to: 58
/* 47 */      MCD::OPC_CheckField, 8, 3, 4, 52, 0, 0, // Skip to: 106
/* 54 */      MCD::OPC_Decode, 208, 2, 46, // Opcode: CAS_G
/* 58 */      MCD::OPC_FilterValue, 47, 11, 0, 0, // Skip to: 74
/* 63 */      MCD::OPC_CheckField, 8, 3, 0, 36, 0, 0, // Skip to: 106
/* 70 */      MCD::OPC_Decode, 191, 4, 47, // Opcode: MOVI48
/* 74 */      MCD::OPC_FilterValue, 103, 11, 0, 0, // Skip to: 90
/* 79 */      MCD::OPC_CheckField, 8, 3, 4, 20, 0, 0, // Skip to: 106
/* 86 */      MCD::OPC_Decode, 209, 2, 46, // Opcode: CAS_S
/* 90 */      MCD::OPC_FilterValue, 123, 11, 0, 0, // Skip to: 106
/* 95 */      MCD::OPC_CheckField, 10, 6, 0, 4, 0, 0, // Skip to: 106
/* 102 */     MCD::OPC_Decode, 212, 4, 48, // Opcode: PMOV_IMM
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
    tmp = fieldFromInstruction(insn, 4, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 8, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 12, 4);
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
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 23, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 15:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    if (!Check(S, decodeSImm<13>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 16:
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
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    MI.addOperand(MCOperand::createImm(tmp));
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
    if (!Check(S, decodeSImm<10>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 19:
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
  case 20:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 21:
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
  case 22:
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
  case 23:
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
  case 24:
    tmp = fieldFromInstruction(insn, 11, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 13);
    if (!Check(S, decodeSImm<13>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 25:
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
  case 26:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 17);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 27:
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
  case 28:
    tmp = fieldFromInstruction(insn, 11, 21);
    if (!Check(S, decodeSImm<21>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 29:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 11, 6);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 17, 2);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 30:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 5);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 31:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 19, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 32:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 19, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 33:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 34:
    tmp = fieldFromInstruction(insn, 8, 16);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 24, 2);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 35:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 36:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 8);
    if (!Check(S, decodeSImm<8>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 37:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = 0x0;
    insertBits(tmp, fieldFromInstruction(insn, 11, 16), 0, 16);
    insertBits(tmp, fieldFromInstruction(insn, 30, 2), 16, 2);
    if (!Check(S, decodeSImm<18>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 38:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 39:
    tmp = fieldFromInstruction(insn, 30, 2);
    if (!Check(S, DecodePRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 40:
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
  case 41:
    tmp = fieldFromInstruction(insn, 11, 4);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 15, 17);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 42:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 17);
    if (!Check(S, decodeSImm<17>(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 43:
    tmp = fieldFromInstruction(insn, 27, 3);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    return S;
  case 44:
    tmp = fieldFromInstruction(insn, 11, 6);
    MI.addOperand(MCOperand::createImm(tmp));
    tmp = fieldFromInstruction(insn, 17, 10);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 45:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 19, 29);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 46:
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
  case 47:
    tmp = fieldFromInstruction(insn, 11, 4);
    if (!Check(S, DecodeGPRRegisterClass(MI, tmp, Address, Decoder))) { return MCDisassembler::Fail; }
    tmp = fieldFromInstruction(insn, 15, 33);
    MI.addOperand(MCOperand::createImm(tmp));
    return S;
  case 48:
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

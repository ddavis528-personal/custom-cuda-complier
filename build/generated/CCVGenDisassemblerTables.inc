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
/* 88 */      MCD::OPC_Decode, 189, 5, 3, // Opcode: SRD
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
/* 158 */     MCD::OPC_Decode, 208, 4, 7, // Opcode: PAND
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
/* 308 */     MCD::OPC_Decode, 212, 4, 7, // Opcode: POR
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
/* 458 */     MCD::OPC_Decode, 213, 4, 7, // Opcode: PXOR
/* 462 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 471
/* 467 */     MCD::OPC_Decode, 176, 4, 0, // Opcode: MAD_ACC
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
/* 599 */     MCD::OPC_Decode, 209, 4, 7, // Opcode: PMOV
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
/* 55 */      MCD::OPC_FilterValue, 8, 233, 17, 0, // Skip to: 4645
/* 60 */      MCD::OPC_Decode, 214, 4, 11, // Opcode: RCP_F32
/* 64 */      MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 117
/* 69 */      MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 72 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 81
/* 77 */      MCD::OPC_Decode, 195, 4, 11, // Opcode: MUL_HI_U
/* 81 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 90
/* 86 */      MCD::OPC_Decode, 141, 4, 11, // Opcode: FMIN
/* 90 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 99
/* 95 */      MCD::OPC_Decode, 228, 2, 11, // Opcode: CVT_D0_S1_R0
/* 99 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 108
/* 104 */     MCD::OPC_Decode, 161, 3, 11, // Opcode: CVT_D2_S1_R0
/* 108 */     MCD::OPC_FilterValue, 8, 180, 17, 0, // Skip to: 4645
/* 113 */     MCD::OPC_Decode, 173, 4, 11, // Opcode: LG2_F32
/* 117 */     MCD::OPC_FilterValue, 2, 39, 0, 0, // Skip to: 161
/* 122 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 125 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 134
/* 130 */     MCD::OPC_Decode, 201, 4, 11, // Opcode: OR
/* 134 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 143
/* 139 */     MCD::OPC_Decode, 131, 4, 11, // Opcode: FADD_F1
/* 143 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 152
/* 148 */     MCD::OPC_Decode, 189, 3, 11, // Opcode: CVT_F32_S32
/* 152 */     MCD::OPC_FilterValue, 3, 136, 17, 0, // Skip to: 4645
/* 157 */     MCD::OPC_Decode, 195, 3, 12, // Opcode: CVT_SEXT
/* 161 */     MCD::OPC_FilterValue, 3, 39, 0, 0, // Skip to: 205
/* 166 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 169 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 178
/* 174 */     MCD::OPC_Decode, 179, 5, 11, // Opcode: SHR
/* 178 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 187
/* 183 */     MCD::OPC_Decode, 142, 4, 11, // Opcode: FMIN_F1
/* 187 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 196
/* 192 */     MCD::OPC_Decode, 191, 3, 11, // Opcode: CVT_F32_U32
/* 196 */     MCD::OPC_FilterValue, 3, 92, 17, 0, // Skip to: 4645
/* 201 */     MCD::OPC_Decode, 169, 3, 11, // Opcode: CVT_D2_S3_R0
/* 205 */     MCD::OPC_FilterValue, 4, 39, 0, 0, // Skip to: 249
/* 210 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 213 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 222
/* 218 */     MCD::OPC_Decode, 177, 4, 11, // Opcode: MAX_S
/* 222 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 231
/* 227 */     MCD::OPC_Decode, 254, 3, 11, // Opcode: DP4_SS
/* 231 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 240
/* 236 */     MCD::OPC_Decode, 250, 2, 11, // Opcode: CVT_D1_S0_R0
/* 240 */     MCD::OPC_FilterValue, 3, 48, 17, 0, // Skip to: 4645
/* 245 */     MCD::OPC_Decode, 171, 3, 11, // Opcode: CVT_D3_S0_R0
/* 249 */     MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 293
/* 254 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 257 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 266
/* 262 */     MCD::OPC_Decode, 163, 2, 11, // Opcode: ABS
/* 266 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 275
/* 271 */     MCD::OPC_Decode, 249, 3, 11, // Opcode: DP2_BF16
/* 275 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 284
/* 280 */     MCD::OPC_Decode, 131, 3, 11, // Opcode: CVT_D1_S1_R0
/* 284 */     MCD::OPC_FilterValue, 3, 4, 17, 0, // Skip to: 4645
/* 289 */     MCD::OPC_Decode, 177, 3, 11, // Opcode: CVT_D3_S1_R0
/* 293 */     MCD::OPC_FilterValue, 6, 30, 0, 0, // Skip to: 328
/* 298 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 301 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 310
/* 306 */     MCD::OPC_Decode, 206, 2, 11, // Opcode: BREV
/* 310 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 319
/* 315 */     MCD::OPC_Decode, 139, 3, 11, // Opcode: CVT_D1_S2_R0
/* 319 */     MCD::OPC_FilterValue, 3, 225, 16, 0, // Skip to: 4645
/* 324 */     MCD::OPC_Decode, 185, 3, 11, // Opcode: CVT_D3_S2_R0
/* 328 */     MCD::OPC_FilterValue, 7, 216, 16, 0, // Skip to: 4645
/* 333 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 336 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 345
/* 341 */     MCD::OPC_Decode, 147, 3, 11, // Opcode: CVT_D1_S3_R0
/* 345 */     MCD::OPC_FilterValue, 3, 199, 16, 0, // Skip to: 4645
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
/* 397 */     MCD::OPC_FilterValue, 3, 147, 16, 0, // Skip to: 4645
/* 402 */     MCD::OPC_Decode, 156, 3, 13, // Opcode: CVT_D2_S0_R0_P
/* 406 */     MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 441
/* 411 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 414 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 423
/* 419 */     MCD::OPC_Decode, 196, 4, 13, // Opcode: MUL_HI_U_P
/* 423 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 432
/* 428 */     MCD::OPC_Decode, 229, 2, 13, // Opcode: CVT_D0_S1_R0_P
/* 432 */     MCD::OPC_FilterValue, 3, 112, 16, 0, // Skip to: 4645
/* 437 */     MCD::OPC_Decode, 162, 3, 13, // Opcode: CVT_D2_S1_R0_P
/* 441 */     MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 467
/* 446 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 449 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 458
/* 454 */     MCD::OPC_Decode, 204, 4, 13, // Opcode: OR_P
/* 458 */     MCD::OPC_FilterValue, 2, 86, 16, 0, // Skip to: 4645
/* 463 */     MCD::OPC_Decode, 190, 3, 13, // Opcode: CVT_F32_S32_P
/* 467 */     MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 502
/* 472 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 475 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 484
/* 480 */     MCD::OPC_Decode, 182, 5, 13, // Opcode: SHR_P
/* 484 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 493
/* 489 */     MCD::OPC_Decode, 192, 3, 13, // Opcode: CVT_F32_U32_P
/* 493 */     MCD::OPC_FilterValue, 3, 51, 16, 0, // Skip to: 4645
/* 498 */     MCD::OPC_Decode, 170, 3, 13, // Opcode: CVT_D2_S3_R0_P
/* 502 */     MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 537
/* 507 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 510 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 519
/* 515 */     MCD::OPC_Decode, 178, 4, 13, // Opcode: MAX_S_P
/* 519 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 528
/* 524 */     MCD::OPC_Decode, 251, 2, 13, // Opcode: CVT_D1_S0_R0_P
/* 528 */     MCD::OPC_FilterValue, 3, 16, 16, 0, // Skip to: 4645
/* 533 */     MCD::OPC_Decode, 172, 3, 13, // Opcode: CVT_D3_S0_R0_P
/* 537 */     MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 563
/* 542 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 545 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 554
/* 550 */     MCD::OPC_Decode, 132, 3, 13, // Opcode: CVT_D1_S1_R0_P
/* 554 */     MCD::OPC_FilterValue, 3, 246, 15, 0, // Skip to: 4645
/* 559 */     MCD::OPC_Decode, 178, 3, 13, // Opcode: CVT_D3_S1_R0_P
/* 563 */     MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 589
/* 568 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 571 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 580
/* 576 */     MCD::OPC_Decode, 140, 3, 13, // Opcode: CVT_D1_S2_R0_P
/* 580 */     MCD::OPC_FilterValue, 3, 220, 15, 0, // Skip to: 4645
/* 585 */     MCD::OPC_Decode, 186, 3, 13, // Opcode: CVT_D3_S2_R0_P
/* 589 */     MCD::OPC_FilterValue, 7, 211, 15, 0, // Skip to: 4645
/* 594 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 597 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 606
/* 602 */     MCD::OPC_Decode, 148, 3, 13, // Opcode: CVT_D1_S3_R0_P
/* 606 */     MCD::OPC_FilterValue, 3, 194, 15, 0, // Skip to: 4645
/* 611 */     MCD::OPC_Decode, 188, 3, 13, // Opcode: CVT_D3_S3_R0_P
/* 615 */     MCD::OPC_FilterValue, 8, 11, 0, 0, // Skip to: 631
/* 620 */     MCD::OPC_CheckField, 8, 3, 0, 178, 15, 0, // Skip to: 4645
/* 627 */     MCD::OPC_Decode, 171, 2, 14, // Opcode: ADD_PP
/* 631 */     MCD::OPC_FilterValue, 12, 39, 0, 0, // Skip to: 675
/* 636 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 639 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 648
/* 644 */     MCD::OPC_Decode, 165, 2, 15, // Opcode: ADDI
/* 648 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 657
/* 653 */     MCD::OPC_Decode, 202, 4, 15, // Opcode: ORI
/* 657 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 666
/* 662 */     MCD::OPC_Decode, 180, 5, 16, // Opcode: SHRI
/* 666 */     MCD::OPC_FilterValue, 5, 134, 15, 0, // Skip to: 4645
/* 671 */     MCD::OPC_Decode, 206, 4, 17, // Opcode: PACKI
/* 675 */     MCD::OPC_FilterValue, 16, 30, 0, 0, // Skip to: 710
/* 680 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 683 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 692
/* 688 */     MCD::OPC_Decode, 167, 2, 18, // Opcode: ADDI_P
/* 692 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 701
/* 697 */     MCD::OPC_Decode, 203, 4, 18, // Opcode: ORI_P
/* 701 */     MCD::OPC_FilterValue, 3, 99, 15, 0, // Skip to: 4645
/* 706 */     MCD::OPC_Decode, 181, 5, 19, // Opcode: SHRI_P
/* 710 */     MCD::OPC_FilterValue, 20, 11, 0, 0, // Skip to: 726
/* 715 */     MCD::OPC_CheckField, 8, 3, 0, 83, 15, 0, // Skip to: 4645
/* 722 */     MCD::OPC_Decode, 168, 2, 20, // Opcode: ADDI_PP
/* 726 */     MCD::OPC_FilterValue, 24, 77, 0, 0, // Skip to: 808
/* 731 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 734 */     MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 750
/* 739 */     MCD::OPC_CheckField, 23, 4, 0, 59, 15, 0, // Skip to: 4645
/* 746 */     MCD::OPC_Decode, 143, 5, 21, // Opcode: SETP_LT
/* 750 */     MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 766
/* 755 */     MCD::OPC_CheckField, 23, 4, 0, 43, 15, 0, // Skip to: 4645
/* 762 */     MCD::OPC_Decode, 243, 4, 21, // Opcode: SETP_GT
/* 766 */     MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 782
/* 771 */     MCD::OPC_CheckField, 23, 4, 0, 27, 15, 0, // Skip to: 4645
/* 778 */     MCD::OPC_Decode, 253, 4, 21, // Opcode: SETP_GT_U
/* 782 */     MCD::OPC_FilterValue, 3, 18, 15, 0, // Skip to: 4645
/* 787 */     MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 790 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 799
/* 795 */     MCD::OPC_Decode, 220, 4, 21, // Opcode: SETP_EQ_F
/* 799 */     MCD::OPC_FilterValue, 1, 1, 15, 0, // Skip to: 4645
/* 804 */     MCD::OPC_Decode, 221, 4, 21, // Opcode: SETP_EQ_F1
/* 808 */     MCD::OPC_FilterValue, 28, 39, 0, 0, // Skip to: 852
/* 813 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 816 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 825
/* 821 */     MCD::OPC_Decode, 150, 5, 22, // Opcode: SETP_LT_I
/* 825 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 834
/* 830 */     MCD::OPC_Decode, 250, 4, 22, // Opcode: SETP_GT_I
/* 834 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 843
/* 839 */     MCD::OPC_Decode, 254, 4, 22, // Opcode: SETP_GT_U_I
/* 843 */     MCD::OPC_FilterValue, 3, 213, 14, 0, // Skip to: 4645
/* 848 */     MCD::OPC_Decode, 223, 4, 22, // Opcode: SETP_EQ_F_I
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
/* 910 */     MCD::OPC_Decode, 218, 5, 23, // Opcode: SZ_GLOBAL_LD_U8
/* 914 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 923
/* 919 */     MCD::OPC_Decode, 222, 5, 23, // Opcode: SZ_GLOBAL_ST_8
/* 923 */     MCD::OPC_FilterValue, 7, 133, 14, 0, // Skip to: 4645
/* 928 */     MCD::OPC_Decode, 226, 5, 23, // Opcode: SZ_SHARED_LD_U16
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
/* 985 */     MCD::OPC_FilterValue, 6, 71, 14, 0, // Skip to: 4645
/* 990 */     MCD::OPC_Decode, 188, 2, 27, // Opcode: ATOM_EXCH_S
/* 994 */     MCD::OPC_FilterValue, 40, 35, 0, 0, // Skip to: 1034
/* 999 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1002 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1011
/* 1007 */    MCD::OPC_Decode, 204, 2, 28, // Opcode: BRA
/* 1011 */    MCD::OPC_FilterValue, 1, 45, 14, 0, // Skip to: 4645
/* 1016 */    MCD::OPC_CheckField, 30, 2, 0, 38, 14, 0, // Skip to: 4645
/* 1023 */    MCD::OPC_CheckField, 19, 8, 0, 31, 14, 0, // Skip to: 4645
/* 1030 */    MCD::OPC_Decode, 203, 2, 29, // Opcode: BAR_WAIT_PHASE
/* 1034 */    MCD::OPC_FilterValue, 44, 11, 0, 0, // Skip to: 1050
/* 1039 */    MCD::OPC_CheckField, 8, 3, 0, 15, 14, 0, // Skip to: 4645
/* 1046 */    MCD::OPC_Decode, 188, 4, 26, // Opcode: MOVI
/* 1050 */    MCD::OPC_FilterValue, 48, 102, 0, 0, // Skip to: 1157
/* 1055 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1058 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 1081
/* 1063 */    MCD::OPC_CheckField, 30, 2, 0, 247, 13, 0, // Skip to: 4645
/* 1070 */    MCD::OPC_CheckField, 24, 3, 0, 240, 13, 0, // Skip to: 4645
/* 1077 */    MCD::OPC_Decode, 171, 5, 30, // Opcode: SHFL_IDX
/* 1081 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 1104
/* 1086 */    MCD::OPC_CheckField, 22, 5, 0, 224, 13, 0, // Skip to: 4645
/* 1093 */    MCD::OPC_CheckField, 11, 8, 0, 217, 13, 0, // Skip to: 4645
/* 1100 */    MCD::OPC_Decode, 233, 5, 31, // Opcode: VOTE_ANY
/* 1104 */    MCD::OPC_FilterValue, 2, 25, 0, 0, // Skip to: 1134
/* 1109 */    MCD::OPC_CheckField, 30, 2, 0, 201, 13, 0, // Skip to: 4645
/* 1116 */    MCD::OPC_CheckField, 22, 5, 0, 194, 13, 0, // Skip to: 4645
/* 1123 */    MCD::OPC_CheckField, 15, 4, 0, 187, 13, 0, // Skip to: 4645
/* 1130 */    MCD::OPC_Decode, 201, 2, 32, // Opcode: BALLOT
/* 1134 */    MCD::OPC_FilterValue, 4, 178, 13, 0, // Skip to: 4645
/* 1139 */    MCD::OPC_CheckField, 30, 2, 0, 171, 13, 0, // Skip to: 4645
/* 1146 */    MCD::OPC_CheckField, 23, 4, 0, 164, 13, 0, // Skip to: 4645
/* 1153 */    MCD::OPC_Decode, 172, 5, 33, // Opcode: SHFL_IDX_R
/* 1157 */    MCD::OPC_FilterValue, 52, 11, 0, 0, // Skip to: 1173
/* 1162 */    MCD::OPC_CheckField, 8, 3, 0, 148, 13, 0, // Skip to: 4645
/* 1169 */    MCD::OPC_Decode, 159, 4, 18, // Opcode: LD_GLOBAL_P
/* 1173 */    MCD::OPC_FilterValue, 56, 11, 0, 0, // Skip to: 1189
/* 1178 */    MCD::OPC_CheckField, 26, 6, 0, 132, 13, 0, // Skip to: 4645
/* 1185 */    MCD::OPC_Decode, 210, 2, 34, // Opcode: CHWIDTH_MULTI
/* 1189 */    MCD::OPC_FilterValue, 60, 145, 0, 0, // Skip to: 1339
/* 1194 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1197 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 1230
/* 1202 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1205 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1221
/* 1210 */    MCD::OPC_CheckField, 23, 4, 0, 100, 13, 0, // Skip to: 4645
/* 1217 */    MCD::OPC_Decode, 151, 5, 35, // Opcode: SETP_LT_NP
/* 1221 */    MCD::OPC_FilterValue, 1, 91, 13, 0, // Skip to: 4645
/* 1226 */    MCD::OPC_Decode, 152, 5, 36, // Opcode: SETP_LT_NPI
/* 1230 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 1263
/* 1235 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1238 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1254
/* 1243 */    MCD::OPC_CheckField, 23, 4, 0, 67, 13, 0, // Skip to: 4645
/* 1250 */    MCD::OPC_Decode, 251, 4, 35, // Opcode: SETP_GT_NP
/* 1254 */    MCD::OPC_FilterValue, 1, 58, 13, 0, // Skip to: 4645
/* 1259 */    MCD::OPC_Decode, 252, 4, 36, // Opcode: SETP_GT_NPI
/* 1263 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 1296
/* 1268 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1271 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1287
/* 1276 */    MCD::OPC_CheckField, 23, 4, 0, 34, 13, 0, // Skip to: 4645
/* 1283 */    MCD::OPC_Decode, 255, 4, 35, // Opcode: SETP_GT_U_NP
/* 1287 */    MCD::OPC_FilterValue, 1, 25, 13, 0, // Skip to: 4645
/* 1292 */    MCD::OPC_Decode, 128, 5, 36, // Opcode: SETP_GT_U_NPI
/* 1296 */    MCD::OPC_FilterValue, 3, 16, 13, 0, // Skip to: 4645
/* 1301 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1304 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 1330
/* 1309 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 1312 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1321
/* 1317 */    MCD::OPC_Decode, 224, 4, 35, // Opcode: SETP_EQ_F_NP
/* 1321 */    MCD::OPC_FilterValue, 1, 247, 12, 0, // Skip to: 4645
/* 1326 */    MCD::OPC_Decode, 222, 4, 35, // Opcode: SETP_EQ_F1_NP
/* 1330 */    MCD::OPC_FilterValue, 1, 238, 12, 0, // Skip to: 4645
/* 1335 */    MCD::OPC_Decode, 225, 4, 36, // Opcode: SETP_EQ_F_NPI
/* 1339 */    MCD::OPC_FilterValue, 64, 34, 1, 0, // Skip to: 1634
/* 1344 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1347 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 1400
/* 1352 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1355 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1364
/* 1360 */    MCD::OPC_Decode, 207, 5, 11, // Opcode: SUB
/* 1364 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1373
/* 1369 */    MCD::OPC_Decode, 150, 4, 11, // Opcode: FSUB
/* 1373 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1382
/* 1378 */    MCD::OPC_Decode, 222, 2, 11, // Opcode: CVT_D0_S0_R1
/* 1382 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1391
/* 1387 */    MCD::OPC_Decode, 193, 3, 11, // Opcode: CVT_S32_F32
/* 1391 */    MCD::OPC_FilterValue, 8, 177, 12, 0, // Skip to: 4645
/* 1396 */    MCD::OPC_Decode, 217, 4, 11, // Opcode: RSQRT_F32
/* 1400 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 1453
/* 1405 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1408 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1417
/* 1413 */    MCD::OPC_Decode, 174, 4, 11, // Opcode: MADLO
/* 1417 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1426
/* 1422 */    MCD::OPC_Decode, 139, 4, 11, // Opcode: FMAX
/* 1426 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1435
/* 1431 */    MCD::OPC_Decode, 232, 2, 11, // Opcode: CVT_D0_S1_R1
/* 1435 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1444
/* 1440 */    MCD::OPC_Decode, 163, 3, 11, // Opcode: CVT_D2_S1_R1
/* 1444 */    MCD::OPC_FilterValue, 8, 124, 12, 0, // Skip to: 4645
/* 1449 */    MCD::OPC_Decode, 183, 5, 11, // Opcode: SIN_F32
/* 1453 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 1488
/* 1458 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1461 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1470
/* 1466 */    MCD::OPC_Decode, 234, 5, 11, // Opcode: XOR
/* 1470 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1479
/* 1475 */    MCD::OPC_Decode, 151, 4, 11, // Opcode: FSUB_F1
/* 1479 */    MCD::OPC_FilterValue, 2, 89, 12, 0, // Skip to: 4645
/* 1484 */    MCD::OPC_Decode, 238, 2, 11, // Opcode: CVT_D0_S2_R1
/* 1488 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 1523
/* 1493 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1496 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1505
/* 1501 */    MCD::OPC_Decode, 185, 5, 11, // Opcode: SRA
/* 1505 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1514
/* 1510 */    MCD::OPC_Decode, 140, 4, 11, // Opcode: FMAX_F1
/* 1514 */    MCD::OPC_FilterValue, 2, 54, 12, 0, // Skip to: 4645
/* 1519 */    MCD::OPC_Decode, 244, 2, 11, // Opcode: CVT_D0_S3_R1
/* 1523 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 1558
/* 1528 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1531 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1540
/* 1536 */    MCD::OPC_Decode, 180, 4, 11, // Opcode: MAX_U
/* 1540 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1549
/* 1545 */    MCD::OPC_Decode, 253, 2, 11, // Opcode: CVT_D1_S0_R1
/* 1549 */    MCD::OPC_FilterValue, 3, 19, 12, 0, // Skip to: 4645
/* 1554 */    MCD::OPC_Decode, 196, 3, 11, // Opcode: CVT_U32_F32
/* 1558 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 1602
/* 1563 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1566 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1575
/* 1571 */    MCD::OPC_Decode, 200, 4, 11, // Opcode: NEG
/* 1575 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1584
/* 1580 */    MCD::OPC_Decode, 250, 3, 11, // Opcode: DP2_F16
/* 1584 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1593
/* 1589 */    MCD::OPC_Decode, 133, 3, 11, // Opcode: CVT_D1_S1_R1
/* 1593 */    MCD::OPC_FilterValue, 3, 231, 11, 0, // Skip to: 4645
/* 1598 */    MCD::OPC_Decode, 179, 3, 11, // Opcode: CVT_D3_S1_R1
/* 1602 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 1618
/* 1607 */    MCD::OPC_CheckField, 27, 5, 2, 215, 11, 0, // Skip to: 4645
/* 1614 */    MCD::OPC_Decode, 141, 3, 11, // Opcode: CVT_D1_S2_R1
/* 1618 */    MCD::OPC_FilterValue, 7, 206, 11, 0, // Skip to: 4645
/* 1623 */    MCD::OPC_CheckField, 27, 5, 2, 199, 11, 0, // Skip to: 4645
/* 1630 */    MCD::OPC_Decode, 149, 3, 11, // Opcode: CVT_D1_S3_R1
/* 1634 */    MCD::OPC_FilterValue, 68, 227, 0, 0, // Skip to: 1866
/* 1639 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1642 */    MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 1686
/* 1647 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1650 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1659
/* 1655 */    MCD::OPC_Decode, 210, 5, 13, // Opcode: SUB_P
/* 1659 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1668
/* 1664 */    MCD::OPC_Decode, 153, 4, 13, // Opcode: FSUB_P
/* 1668 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1677
/* 1673 */    MCD::OPC_Decode, 223, 2, 13, // Opcode: CVT_D0_S0_R1_P
/* 1677 */    MCD::OPC_FilterValue, 3, 147, 11, 0, // Skip to: 4645
/* 1682 */    MCD::OPC_Decode, 194, 3, 13, // Opcode: CVT_S32_F32_P
/* 1686 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 1721
/* 1691 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1694 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1703
/* 1699 */    MCD::OPC_Decode, 175, 4, 13, // Opcode: MADLO_P
/* 1703 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1712
/* 1708 */    MCD::OPC_Decode, 233, 2, 13, // Opcode: CVT_D0_S1_R1_P
/* 1712 */    MCD::OPC_FilterValue, 3, 112, 11, 0, // Skip to: 4645
/* 1717 */    MCD::OPC_Decode, 164, 3, 13, // Opcode: CVT_D2_S1_R1_P
/* 1721 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 1747
/* 1726 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1729 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1738
/* 1734 */    MCD::OPC_Decode, 237, 5, 13, // Opcode: XOR_P
/* 1738 */    MCD::OPC_FilterValue, 2, 86, 11, 0, // Skip to: 4645
/* 1743 */    MCD::OPC_Decode, 239, 2, 13, // Opcode: CVT_D0_S2_R1_P
/* 1747 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 1773
/* 1752 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1755 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1764
/* 1760 */    MCD::OPC_Decode, 188, 5, 13, // Opcode: SRA_P
/* 1764 */    MCD::OPC_FilterValue, 2, 60, 11, 0, // Skip to: 4645
/* 1769 */    MCD::OPC_Decode, 245, 2, 13, // Opcode: CVT_D0_S3_R1_P
/* 1773 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 1808
/* 1778 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1781 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1790
/* 1786 */    MCD::OPC_Decode, 181, 4, 13, // Opcode: MAX_U_P
/* 1790 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1799
/* 1795 */    MCD::OPC_Decode, 254, 2, 13, // Opcode: CVT_D1_S0_R1_P
/* 1799 */    MCD::OPC_FilterValue, 3, 25, 11, 0, // Skip to: 4645
/* 1804 */    MCD::OPC_Decode, 197, 3, 13, // Opcode: CVT_U32_F32_P
/* 1808 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 1834
/* 1813 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1816 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1825
/* 1821 */    MCD::OPC_Decode, 134, 3, 13, // Opcode: CVT_D1_S1_R1_P
/* 1825 */    MCD::OPC_FilterValue, 3, 255, 10, 0, // Skip to: 4645
/* 1830 */    MCD::OPC_Decode, 180, 3, 13, // Opcode: CVT_D3_S1_R1_P
/* 1834 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 1850
/* 1839 */    MCD::OPC_CheckField, 30, 2, 2, 239, 10, 0, // Skip to: 4645
/* 1846 */    MCD::OPC_Decode, 142, 3, 13, // Opcode: CVT_D1_S2_R1_P
/* 1850 */    MCD::OPC_FilterValue, 7, 230, 10, 0, // Skip to: 4645
/* 1855 */    MCD::OPC_CheckField, 30, 2, 2, 223, 10, 0, // Skip to: 4645
/* 1862 */    MCD::OPC_Decode, 150, 3, 13, // Opcode: CVT_D1_S3_R1_P
/* 1866 */    MCD::OPC_FilterValue, 76, 39, 0, 0, // Skip to: 1910
/* 1871 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1874 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1883
/* 1879 */    MCD::OPC_Decode, 208, 5, 15, // Opcode: SUBI
/* 1883 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1892
/* 1888 */    MCD::OPC_Decode, 235, 5, 15, // Opcode: XORI
/* 1892 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1901
/* 1897 */    MCD::OPC_Decode, 186, 5, 16, // Opcode: SRAI
/* 1901 */    MCD::OPC_FilterValue, 5, 179, 10, 0, // Skip to: 4645
/* 1906 */    MCD::OPC_Decode, 207, 4, 16, // Opcode: PACKI_Z
/* 1910 */    MCD::OPC_FilterValue, 80, 30, 0, 0, // Skip to: 1945
/* 1915 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1918 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1927
/* 1923 */    MCD::OPC_Decode, 209, 5, 18, // Opcode: SUBI_P
/* 1927 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1936
/* 1932 */    MCD::OPC_Decode, 236, 5, 18, // Opcode: XORI_P
/* 1936 */    MCD::OPC_FilterValue, 3, 144, 10, 0, // Skip to: 4645
/* 1941 */    MCD::OPC_Decode, 187, 5, 19, // Opcode: SRAI_P
/* 1945 */    MCD::OPC_FilterValue, 88, 77, 0, 0, // Skip to: 2027
/* 1950 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1953 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1969
/* 1958 */    MCD::OPC_CheckField, 23, 4, 0, 120, 10, 0, // Skip to: 4645
/* 1965 */    MCD::OPC_Decode, 129, 5, 21, // Opcode: SETP_LE
/* 1969 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 1985
/* 1974 */    MCD::OPC_CheckField, 23, 4, 0, 104, 10, 0, // Skip to: 4645
/* 1981 */    MCD::OPC_Decode, 229, 4, 21, // Opcode: SETP_GE
/* 1985 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2001
/* 1990 */    MCD::OPC_CheckField, 23, 4, 0, 88, 10, 0, // Skip to: 4645
/* 1997 */    MCD::OPC_Decode, 239, 4, 21, // Opcode: SETP_GE_U
/* 2001 */    MCD::OPC_FilterValue, 3, 79, 10, 0, // Skip to: 4645
/* 2006 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2009 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2018
/* 2014 */    MCD::OPC_Decode, 158, 5, 21, // Opcode: SETP_NE_F
/* 2018 */    MCD::OPC_FilterValue, 1, 62, 10, 0, // Skip to: 4645
/* 2023 */    MCD::OPC_Decode, 159, 5, 21, // Opcode: SETP_NE_F1
/* 2027 */    MCD::OPC_FilterValue, 92, 39, 0, 0, // Skip to: 2071
/* 2032 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2035 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2044
/* 2040 */    MCD::OPC_Decode, 136, 5, 22, // Opcode: SETP_LE_I
/* 2044 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2053
/* 2049 */    MCD::OPC_Decode, 236, 4, 22, // Opcode: SETP_GE_I
/* 2053 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2062
/* 2058 */    MCD::OPC_Decode, 240, 4, 22, // Opcode: SETP_GE_U_I
/* 2062 */    MCD::OPC_FilterValue, 3, 18, 10, 0, // Skip to: 4645
/* 2067 */    MCD::OPC_Decode, 161, 5, 22, // Opcode: SETP_NE_F_I
/* 2071 */    MCD::OPC_FilterValue, 96, 75, 0, 0, // Skip to: 2151
/* 2076 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2079 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2088
/* 2084 */    MCD::OPC_Decode, 190, 5, 15, // Opcode: ST_GLOBAL
/* 2088 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2097
/* 2093 */    MCD::OPC_Decode, 191, 5, 23, // Opcode: ST_GLOBAL_IDX
/* 2097 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2106
/* 2102 */    MCD::OPC_Decode, 200, 5, 24, // Opcode: ST_PRED_G
/* 2106 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2115
/* 2111 */    MCD::OPC_Decode, 194, 5, 25, // Opcode: ST_GLOBAL_SLOT
/* 2115 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2124
/* 2120 */    MCD::OPC_Decode, 199, 5, 26, // Opcode: ST_LOCAL
/* 2124 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2133
/* 2129 */    MCD::OPC_Decode, 214, 5, 23, // Opcode: SZ_GLOBAL_LD_S8
/* 2133 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 2142
/* 2138 */    MCD::OPC_Decode, 220, 5, 23, // Opcode: SZ_GLOBAL_ST_16
/* 2142 */    MCD::OPC_FilterValue, 7, 194, 9, 0, // Skip to: 4645
/* 2147 */    MCD::OPC_Decode, 224, 5, 23, // Opcode: SZ_SHARED_LD_S16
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
/* 2204 */    MCD::OPC_FilterValue, 6, 132, 9, 0, // Skip to: 4645
/* 2209 */    MCD::OPC_Decode, 182, 2, 27, // Opcode: ATOM_ADD_F_S
/* 2213 */    MCD::OPC_FilterValue, 104, 35, 0, 0, // Skip to: 2253
/* 2218 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2221 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2230
/* 2226 */    MCD::OPC_Decode, 205, 2, 37, // Opcode: BRA_PRED
/* 2230 */    MCD::OPC_FilterValue, 1, 106, 9, 0, // Skip to: 4645
/* 2235 */    MCD::OPC_CheckField, 30, 2, 0, 99, 9, 0, // Skip to: 4645
/* 2242 */    MCD::OPC_CheckField, 15, 12, 0, 92, 9, 0, // Skip to: 4645
/* 2249 */    MCD::OPC_Decode, 199, 4, 38, // Opcode: NANOWAIT
/* 2253 */    MCD::OPC_FilterValue, 112, 95, 0, 0, // Skip to: 2353
/* 2258 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2261 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 2284
/* 2266 */    MCD::OPC_CheckField, 30, 2, 0, 68, 9, 0, // Skip to: 4645
/* 2273 */    MCD::OPC_CheckField, 24, 3, 0, 61, 9, 0, // Skip to: 4645
/* 2280 */    MCD::OPC_Decode, 173, 5, 30, // Opcode: SHFL_UP
/* 2284 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 2307
/* 2289 */    MCD::OPC_CheckField, 22, 5, 0, 45, 9, 0, // Skip to: 4645
/* 2296 */    MCD::OPC_CheckField, 11, 8, 0, 38, 9, 0, // Skip to: 4645
/* 2303 */    MCD::OPC_Decode, 232, 5, 31, // Opcode: VOTE_ALL
/* 2307 */    MCD::OPC_FilterValue, 2, 18, 0, 0, // Skip to: 2330
/* 2312 */    MCD::OPC_CheckField, 19, 8, 0, 22, 9, 0, // Skip to: 4645
/* 2319 */    MCD::OPC_CheckField, 11, 4, 0, 15, 9, 0, // Skip to: 4645
/* 2326 */    MCD::OPC_Decode, 230, 5, 39, // Opcode: UNBALLOT
/* 2330 */    MCD::OPC_FilterValue, 4, 6, 9, 0, // Skip to: 4645
/* 2335 */    MCD::OPC_CheckField, 30, 2, 0, 255, 8, 0, // Skip to: 4645
/* 2342 */    MCD::OPC_CheckField, 23, 4, 0, 248, 8, 0, // Skip to: 4645
/* 2349 */    MCD::OPC_Decode, 174, 5, 33, // Opcode: SHFL_UP_R
/* 2353 */    MCD::OPC_FilterValue, 124, 145, 0, 0, // Skip to: 2503
/* 2358 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2361 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 2394
/* 2366 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2369 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2385
/* 2374 */    MCD::OPC_CheckField, 23, 4, 0, 216, 8, 0, // Skip to: 4645
/* 2381 */    MCD::OPC_Decode, 137, 5, 35, // Opcode: SETP_LE_NP
/* 2385 */    MCD::OPC_FilterValue, 1, 207, 8, 0, // Skip to: 4645
/* 2390 */    MCD::OPC_Decode, 138, 5, 36, // Opcode: SETP_LE_NPI
/* 2394 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 2427
/* 2399 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2402 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2418
/* 2407 */    MCD::OPC_CheckField, 23, 4, 0, 183, 8, 0, // Skip to: 4645
/* 2414 */    MCD::OPC_Decode, 237, 4, 35, // Opcode: SETP_GE_NP
/* 2418 */    MCD::OPC_FilterValue, 1, 174, 8, 0, // Skip to: 4645
/* 2423 */    MCD::OPC_Decode, 238, 4, 36, // Opcode: SETP_GE_NPI
/* 2427 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 2460
/* 2432 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2435 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2451
/* 2440 */    MCD::OPC_CheckField, 23, 4, 0, 150, 8, 0, // Skip to: 4645
/* 2447 */    MCD::OPC_Decode, 241, 4, 35, // Opcode: SETP_GE_U_NP
/* 2451 */    MCD::OPC_FilterValue, 1, 141, 8, 0, // Skip to: 4645
/* 2456 */    MCD::OPC_Decode, 242, 4, 36, // Opcode: SETP_GE_U_NPI
/* 2460 */    MCD::OPC_FilterValue, 3, 132, 8, 0, // Skip to: 4645
/* 2465 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2468 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 2494
/* 2473 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2476 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2485
/* 2481 */    MCD::OPC_Decode, 162, 5, 35, // Opcode: SETP_NE_F_NP
/* 2485 */    MCD::OPC_FilterValue, 1, 107, 8, 0, // Skip to: 4645
/* 2490 */    MCD::OPC_Decode, 160, 5, 35, // Opcode: SETP_NE_F1_NP
/* 2494 */    MCD::OPC_FilterValue, 1, 98, 8, 0, // Skip to: 4645
/* 2499 */    MCD::OPC_Decode, 163, 5, 36, // Opcode: SETP_NE_F_NPI
/* 2503 */    MCD::OPC_FilterValue, 128, 1, 16, 1, 0, // Skip to: 2781
/* 2509 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2512 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 2565
/* 2517 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2520 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2529
/* 2525 */    MCD::OPC_Decode, 197, 4, 11, // Opcode: MUL_LO
/* 2529 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2538
/* 2534 */    MCD::OPC_Decode, 143, 4, 11, // Opcode: FMUL
/* 2538 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2547
/* 2543 */    MCD::OPC_Decode, 224, 2, 11, // Opcode: CVT_D0_S0_R2
/* 2547 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2556
/* 2552 */    MCD::OPC_Decode, 157, 3, 11, // Opcode: CVT_D2_S0_R2
/* 2556 */    MCD::OPC_FilterValue, 8, 36, 8, 0, // Skip to: 4645
/* 2561 */    MCD::OPC_Decode, 184, 5, 11, // Opcode: SQRT_F32
/* 2565 */    MCD::OPC_FilterValue, 1, 39, 0, 0, // Skip to: 2609
/* 2570 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2573 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2582
/* 2578 */    MCD::OPC_Decode, 148, 4, 11, // Opcode: FNEG_F0
/* 2582 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2591
/* 2587 */    MCD::OPC_Decode, 234, 2, 11, // Opcode: CVT_D0_S1_R2
/* 2591 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2600
/* 2596 */    MCD::OPC_Decode, 165, 3, 11, // Opcode: CVT_D2_S1_R2
/* 2600 */    MCD::OPC_FilterValue, 8, 248, 7, 0, // Skip to: 4645
/* 2605 */    MCD::OPC_Decode, 212, 2, 11, // Opcode: COS_F32
/* 2609 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 2644
/* 2614 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2617 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2626
/* 2622 */    MCD::OPC_Decode, 176, 2, 11, // Opcode: ANDN
/* 2626 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2635
/* 2631 */    MCD::OPC_Decode, 144, 4, 11, // Opcode: FMUL_F1
/* 2635 */    MCD::OPC_FilterValue, 2, 213, 7, 0, // Skip to: 4645
/* 2640 */    MCD::OPC_Decode, 240, 2, 11, // Opcode: CVT_D0_S2_R2
/* 2644 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 2679
/* 2649 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2652 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2661
/* 2657 */    MCD::OPC_Decode, 182, 4, 11, // Opcode: MIN_S
/* 2661 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2670
/* 2666 */    MCD::OPC_Decode, 149, 4, 11, // Opcode: FNEG_F1
/* 2670 */    MCD::OPC_FilterValue, 2, 178, 7, 0, // Skip to: 4645
/* 2675 */    MCD::OPC_Decode, 246, 2, 11, // Opcode: CVT_D0_S3_R2
/* 2679 */    MCD::OPC_FilterValue, 4, 21, 0, 0, // Skip to: 2705
/* 2684 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2687 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2696
/* 2692 */    MCD::OPC_Decode, 255, 2, 11, // Opcode: CVT_D1_S0_R2
/* 2696 */    MCD::OPC_FilterValue, 3, 152, 7, 0, // Skip to: 4645
/* 2701 */    MCD::OPC_Decode, 173, 3, 11, // Opcode: CVT_D3_S0_R2
/* 2705 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 2749
/* 2710 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2713 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2722
/* 2718 */    MCD::OPC_Decode, 211, 4, 11, // Opcode: POPC
/* 2722 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2731
/* 2727 */    MCD::OPC_Decode, 252, 3, 11, // Opcode: DP4_E4M3
/* 2731 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2740
/* 2736 */    MCD::OPC_Decode, 135, 3, 11, // Opcode: CVT_D1_S1_R2
/* 2740 */    MCD::OPC_FilterValue, 3, 108, 7, 0, // Skip to: 4645
/* 2745 */    MCD::OPC_Decode, 181, 3, 11, // Opcode: CVT_D3_S1_R2
/* 2749 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 2765
/* 2754 */    MCD::OPC_CheckField, 27, 5, 2, 92, 7, 0, // Skip to: 4645
/* 2761 */    MCD::OPC_Decode, 143, 3, 11, // Opcode: CVT_D1_S2_R2
/* 2765 */    MCD::OPC_FilterValue, 7, 83, 7, 0, // Skip to: 4645
/* 2770 */    MCD::OPC_CheckField, 27, 5, 2, 76, 7, 0, // Skip to: 4645
/* 2777 */    MCD::OPC_Decode, 151, 3, 11, // Opcode: CVT_D1_S3_R2
/* 2781 */    MCD::OPC_FilterValue, 132, 1, 199, 0, 0, // Skip to: 2986
/* 2787 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2790 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 2825
/* 2795 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2798 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2807
/* 2803 */    MCD::OPC_Decode, 146, 4, 13, // Opcode: FMUL_P
/* 2807 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2816
/* 2812 */    MCD::OPC_Decode, 225, 2, 13, // Opcode: CVT_D0_S0_R2_P
/* 2816 */    MCD::OPC_FilterValue, 3, 32, 7, 0, // Skip to: 4645
/* 2821 */    MCD::OPC_Decode, 158, 3, 13, // Opcode: CVT_D2_S0_R2_P
/* 2825 */    MCD::OPC_FilterValue, 1, 21, 0, 0, // Skip to: 2851
/* 2830 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2833 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2842
/* 2838 */    MCD::OPC_Decode, 235, 2, 13, // Opcode: CVT_D0_S1_R2_P
/* 2842 */    MCD::OPC_FilterValue, 3, 6, 7, 0, // Skip to: 4645
/* 2847 */    MCD::OPC_Decode, 166, 3, 13, // Opcode: CVT_D2_S1_R2_P
/* 2851 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2867
/* 2856 */    MCD::OPC_CheckField, 30, 2, 2, 246, 6, 0, // Skip to: 4645
/* 2863 */    MCD::OPC_Decode, 241, 2, 13, // Opcode: CVT_D0_S2_R2_P
/* 2867 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 2893
/* 2872 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2875 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2884
/* 2880 */    MCD::OPC_Decode, 183, 4, 13, // Opcode: MIN_S_P
/* 2884 */    MCD::OPC_FilterValue, 2, 220, 6, 0, // Skip to: 4645
/* 2889 */    MCD::OPC_Decode, 247, 2, 13, // Opcode: CVT_D0_S3_R2_P
/* 2893 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 2928
/* 2898 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2901 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2910
/* 2906 */    MCD::OPC_Decode, 190, 4, 40, // Opcode: MOV_P
/* 2910 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2919
/* 2915 */    MCD::OPC_Decode, 128, 3, 13, // Opcode: CVT_D1_S0_R2_P
/* 2919 */    MCD::OPC_FilterValue, 3, 185, 6, 0, // Skip to: 4645
/* 2924 */    MCD::OPC_Decode, 174, 3, 13, // Opcode: CVT_D3_S0_R2_P
/* 2928 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 2954
/* 2933 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2936 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2945
/* 2941 */    MCD::OPC_Decode, 136, 3, 13, // Opcode: CVT_D1_S1_R2_P
/* 2945 */    MCD::OPC_FilterValue, 3, 159, 6, 0, // Skip to: 4645
/* 2950 */    MCD::OPC_Decode, 182, 3, 13, // Opcode: CVT_D3_S1_R2_P
/* 2954 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 2970
/* 2959 */    MCD::OPC_CheckField, 30, 2, 2, 143, 6, 0, // Skip to: 4645
/* 2966 */    MCD::OPC_Decode, 144, 3, 13, // Opcode: CVT_D1_S2_R2_P
/* 2970 */    MCD::OPC_FilterValue, 7, 134, 6, 0, // Skip to: 4645
/* 2975 */    MCD::OPC_CheckField, 30, 2, 2, 127, 6, 0, // Skip to: 4645
/* 2982 */    MCD::OPC_Decode, 152, 3, 13, // Opcode: CVT_D1_S3_R2_P
/* 2986 */    MCD::OPC_FilterValue, 140, 1, 30, 0, 0, // Skip to: 3022
/* 2992 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2995 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3004
/* 3000 */    MCD::OPC_Decode, 191, 4, 15, // Opcode: MULI
/* 3004 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3013
/* 3009 */    MCD::OPC_Decode, 177, 2, 15, // Opcode: ANDNI
/* 3013 */    MCD::OPC_FilterValue, 5, 91, 6, 0, // Skip to: 4645
/* 3018 */    MCD::OPC_Decode, 231, 5, 16, // Opcode: UNPACKI
/* 3022 */    MCD::OPC_FilterValue, 144, 1, 21, 0, 0, // Skip to: 3049
/* 3028 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3031 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3040
/* 3036 */    MCD::OPC_Decode, 192, 4, 18, // Opcode: MULI_P
/* 3040 */    MCD::OPC_FilterValue, 2, 64, 6, 0, // Skip to: 4645
/* 3045 */    MCD::OPC_Decode, 178, 2, 18, // Opcode: ANDNI_P
/* 3049 */    MCD::OPC_FilterValue, 152, 1, 87, 0, 0, // Skip to: 3142
/* 3055 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3058 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3074
/* 3063 */    MCD::OPC_CheckField, 23, 4, 0, 39, 6, 0, // Skip to: 4645
/* 3070 */    MCD::OPC_Decode, 219, 4, 21, // Opcode: SETP_EQ
/* 3074 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 3090
/* 3079 */    MCD::OPC_CheckField, 23, 4, 0, 23, 6, 0, // Skip to: 4645
/* 3086 */    MCD::OPC_Decode, 153, 5, 21, // Opcode: SETP_LT_U
/* 3090 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 3116
/* 3095 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3098 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3107
/* 3103 */    MCD::OPC_Decode, 144, 5, 21, // Opcode: SETP_LT_F
/* 3107 */    MCD::OPC_FilterValue, 1, 253, 5, 0, // Skip to: 4645
/* 3112 */    MCD::OPC_Decode, 145, 5, 21, // Opcode: SETP_LT_F1
/* 3116 */    MCD::OPC_FilterValue, 3, 244, 5, 0, // Skip to: 4645
/* 3121 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3124 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3133
/* 3129 */    MCD::OPC_Decode, 244, 4, 21, // Opcode: SETP_GT_F
/* 3133 */    MCD::OPC_FilterValue, 1, 227, 5, 0, // Skip to: 4645
/* 3138 */    MCD::OPC_Decode, 245, 4, 21, // Opcode: SETP_GT_F1
/* 3142 */    MCD::OPC_FilterValue, 156, 1, 39, 0, 0, // Skip to: 3187
/* 3148 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3151 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3160
/* 3156 */    MCD::OPC_Decode, 226, 4, 22, // Opcode: SETP_EQ_I
/* 3160 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3169
/* 3165 */    MCD::OPC_Decode, 154, 5, 22, // Opcode: SETP_LT_U_I
/* 3169 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3178
/* 3174 */    MCD::OPC_Decode, 147, 5, 22, // Opcode: SETP_LT_F_I
/* 3178 */    MCD::OPC_FilterValue, 3, 182, 5, 0, // Skip to: 4645
/* 3183 */    MCD::OPC_Decode, 247, 4, 22, // Opcode: SETP_GT_F_I
/* 3187 */    MCD::OPC_FilterValue, 160, 1, 66, 0, 0, // Skip to: 3259
/* 3193 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3196 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3205
/* 3201 */    MCD::OPC_Decode, 169, 4, 15, // Opcode: LD_SHARED
/* 3205 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3214
/* 3210 */    MCD::OPC_Decode, 170, 4, 23, // Opcode: LD_SHARED_IDX
/* 3214 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3223
/* 3219 */    MCD::OPC_Decode, 168, 4, 24, // Opcode: LD_PRED_S
/* 3223 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3232
/* 3228 */    MCD::OPC_Decode, 167, 4, 41, // Opcode: LD_PRED_LOCAL
/* 3232 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 3241
/* 3237 */    MCD::OPC_Decode, 216, 5, 23, // Opcode: SZ_GLOBAL_LD_U16
/* 3241 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 3250
/* 3246 */    MCD::OPC_Decode, 227, 5, 23, // Opcode: SZ_SHARED_LD_U8
/* 3250 */    MCD::OPC_FilterValue, 7, 110, 5, 0, // Skip to: 4645
/* 3255 */    MCD::OPC_Decode, 229, 5, 23, // Opcode: SZ_SHARED_ST_8
/* 3259 */    MCD::OPC_FilterValue, 164, 1, 39, 0, 0, // Skip to: 3304
/* 3265 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3268 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3277
/* 3273 */    MCD::OPC_Decode, 195, 2, 27, // Opcode: ATOM_MIN_U_G
/* 3277 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3286
/* 3282 */    MCD::OPC_Decode, 197, 2, 27, // Opcode: ATOM_OR_G
/* 3286 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3295
/* 3291 */    MCD::OPC_Decode, 196, 2, 27, // Opcode: ATOM_MIN_U_S
/* 3295 */    MCD::OPC_FilterValue, 5, 65, 5, 0, // Skip to: 4645
/* 3300 */    MCD::OPC_Decode, 198, 2, 27, // Opcode: ATOM_OR_S
/* 3304 */    MCD::OPC_FilterValue, 168, 1, 35, 0, 0, // Skip to: 3345
/* 3310 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3313 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3322
/* 3318 */    MCD::OPC_Decode, 207, 2, 42, // Opcode: CALL
/* 3322 */    MCD::OPC_FilterValue, 1, 38, 5, 0, // Skip to: 4645
/* 3327 */    MCD::OPC_CheckField, 30, 2, 0, 31, 5, 0, // Skip to: 4645
/* 3334 */    MCD::OPC_CheckField, 19, 8, 0, 24, 5, 0, // Skip to: 4645
/* 3341 */    MCD::OPC_Decode, 187, 4, 43, // Opcode: MONITOR
/* 3345 */    MCD::OPC_FilterValue, 176, 1, 49, 0, 0, // Skip to: 3400
/* 3351 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3354 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 3377
/* 3359 */    MCD::OPC_CheckField, 30, 2, 0, 255, 4, 0, // Skip to: 4645
/* 3366 */    MCD::OPC_CheckField, 24, 3, 0, 248, 4, 0, // Skip to: 4645
/* 3373 */    MCD::OPC_Decode, 169, 5, 30, // Opcode: SHFL_DOWN
/* 3377 */    MCD::OPC_FilterValue, 4, 239, 4, 0, // Skip to: 4645
/* 3382 */    MCD::OPC_CheckField, 30, 2, 0, 232, 4, 0, // Skip to: 4645
/* 3389 */    MCD::OPC_CheckField, 23, 4, 0, 225, 4, 0, // Skip to: 4645
/* 3396 */    MCD::OPC_Decode, 170, 5, 33, // Opcode: SHFL_DOWN_R
/* 3400 */    MCD::OPC_FilterValue, 188, 1, 155, 0, 0, // Skip to: 3561
/* 3406 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3409 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 3442
/* 3414 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3417 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3433
/* 3422 */    MCD::OPC_CheckField, 23, 4, 0, 192, 4, 0, // Skip to: 4645
/* 3429 */    MCD::OPC_Decode, 227, 4, 35, // Opcode: SETP_EQ_NP
/* 3433 */    MCD::OPC_FilterValue, 1, 183, 4, 0, // Skip to: 4645
/* 3438 */    MCD::OPC_Decode, 228, 4, 36, // Opcode: SETP_EQ_NPI
/* 3442 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 3475
/* 3447 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3450 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3466
/* 3455 */    MCD::OPC_CheckField, 23, 4, 0, 159, 4, 0, // Skip to: 4645
/* 3462 */    MCD::OPC_Decode, 155, 5, 35, // Opcode: SETP_LT_U_NP
/* 3466 */    MCD::OPC_FilterValue, 1, 150, 4, 0, // Skip to: 4645
/* 3471 */    MCD::OPC_Decode, 156, 5, 36, // Opcode: SETP_LT_U_NPI
/* 3475 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 3518
/* 3480 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3483 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3509
/* 3488 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3491 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3500
/* 3496 */    MCD::OPC_Decode, 148, 5, 35, // Opcode: SETP_LT_F_NP
/* 3500 */    MCD::OPC_FilterValue, 1, 116, 4, 0, // Skip to: 4645
/* 3505 */    MCD::OPC_Decode, 146, 5, 35, // Opcode: SETP_LT_F1_NP
/* 3509 */    MCD::OPC_FilterValue, 1, 107, 4, 0, // Skip to: 4645
/* 3514 */    MCD::OPC_Decode, 149, 5, 36, // Opcode: SETP_LT_F_NPI
/* 3518 */    MCD::OPC_FilterValue, 3, 98, 4, 0, // Skip to: 4645
/* 3523 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3526 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3552
/* 3531 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3534 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3543
/* 3539 */    MCD::OPC_Decode, 248, 4, 35, // Opcode: SETP_GT_F_NP
/* 3543 */    MCD::OPC_FilterValue, 1, 73, 4, 0, // Skip to: 4645
/* 3548 */    MCD::OPC_Decode, 246, 4, 35, // Opcode: SETP_GT_F1_NP
/* 3552 */    MCD::OPC_FilterValue, 1, 64, 4, 0, // Skip to: 4645
/* 3557 */    MCD::OPC_Decode, 249, 4, 36, // Opcode: SETP_GT_F_NPI
/* 3561 */    MCD::OPC_FilterValue, 192, 1, 25, 1, 0, // Skip to: 3848
/* 3567 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3570 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 3623
/* 3575 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3578 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3587
/* 3583 */    MCD::OPC_Decode, 193, 4, 11, // Opcode: MUL_HI_S
/* 3587 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3596
/* 3592 */    MCD::OPC_Decode, 137, 4, 11, // Opcode: FFMA_F0
/* 3596 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3605
/* 3601 */    MCD::OPC_Decode, 226, 2, 11, // Opcode: CVT_D0_S0_R3
/* 3605 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3614
/* 3610 */    MCD::OPC_Decode, 159, 3, 11, // Opcode: CVT_D2_S0_R3
/* 3614 */    MCD::OPC_FilterValue, 8, 2, 4, 0, // Skip to: 4645
/* 3619 */    MCD::OPC_Decode, 255, 3, 11, // Opcode: EX2_F32
/* 3623 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 3676
/* 3628 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3631 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3640
/* 3636 */    MCD::OPC_Decode, 173, 2, 11, // Opcode: AND
/* 3640 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3649
/* 3645 */    MCD::OPC_Decode, 128, 4, 11, // Opcode: FABS_F0
/* 3649 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3658
/* 3654 */    MCD::OPC_Decode, 236, 2, 11, // Opcode: CVT_D0_S1_R3
/* 3658 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3667
/* 3663 */    MCD::OPC_Decode, 167, 3, 11, // Opcode: CVT_D2_S1_R3
/* 3667 */    MCD::OPC_FilterValue, 8, 205, 3, 0, // Skip to: 4645
/* 3672 */    MCD::OPC_Decode, 216, 4, 11, // Opcode: RCP_U32
/* 3676 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 3711
/* 3681 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3684 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3693
/* 3689 */    MCD::OPC_Decode, 175, 5, 11, // Opcode: SHL
/* 3693 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3702
/* 3698 */    MCD::OPC_Decode, 138, 4, 11, // Opcode: FFMA_F1
/* 3702 */    MCD::OPC_FilterValue, 2, 170, 3, 0, // Skip to: 4645
/* 3707 */    MCD::OPC_Decode, 242, 2, 11, // Opcode: CVT_D0_S2_R3
/* 3711 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 3746
/* 3716 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3719 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3728
/* 3724 */    MCD::OPC_Decode, 185, 4, 11, // Opcode: MIN_U
/* 3728 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3737
/* 3733 */    MCD::OPC_Decode, 129, 4, 11, // Opcode: FABS_F1
/* 3737 */    MCD::OPC_FilterValue, 2, 135, 3, 0, // Skip to: 4645
/* 3742 */    MCD::OPC_Decode, 248, 2, 11, // Opcode: CVT_D0_S3_R3
/* 3746 */    MCD::OPC_FilterValue, 4, 21, 0, 0, // Skip to: 3772
/* 3751 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3754 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3763
/* 3759 */    MCD::OPC_Decode, 129, 3, 11, // Opcode: CVT_D1_S0_R3
/* 3763 */    MCD::OPC_FilterValue, 3, 109, 3, 0, // Skip to: 4645
/* 3768 */    MCD::OPC_Decode, 175, 3, 11, // Opcode: CVT_D3_S0_R3
/* 3772 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 3816
/* 3777 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3780 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3789
/* 3785 */    MCD::OPC_Decode, 211, 2, 11, // Opcode: CLZ
/* 3789 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3798
/* 3794 */    MCD::OPC_Decode, 253, 3, 11, // Opcode: DP4_E5M2
/* 3798 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3807
/* 3803 */    MCD::OPC_Decode, 137, 3, 11, // Opcode: CVT_D1_S1_R3
/* 3807 */    MCD::OPC_FilterValue, 3, 65, 3, 0, // Skip to: 4645
/* 3812 */    MCD::OPC_Decode, 183, 3, 11, // Opcode: CVT_D3_S1_R3
/* 3816 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 3832
/* 3821 */    MCD::OPC_CheckField, 27, 5, 2, 49, 3, 0, // Skip to: 4645
/* 3828 */    MCD::OPC_Decode, 145, 3, 11, // Opcode: CVT_D1_S2_R3
/* 3832 */    MCD::OPC_FilterValue, 7, 40, 3, 0, // Skip to: 4645
/* 3837 */    MCD::OPC_CheckField, 27, 5, 2, 33, 3, 0, // Skip to: 4645
/* 3844 */    MCD::OPC_Decode, 153, 3, 11, // Opcode: CVT_D1_S3_R3
/* 3848 */    MCD::OPC_FilterValue, 196, 1, 218, 0, 0, // Skip to: 4072
/* 3854 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3857 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 3892
/* 3862 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3865 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3874
/* 3870 */    MCD::OPC_Decode, 194, 4, 13, // Opcode: MUL_HI_S_P
/* 3874 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3883
/* 3879 */    MCD::OPC_Decode, 227, 2, 13, // Opcode: CVT_D0_S0_R3_P
/* 3883 */    MCD::OPC_FilterValue, 3, 245, 2, 0, // Skip to: 4645
/* 3888 */    MCD::OPC_Decode, 160, 3, 13, // Opcode: CVT_D2_S0_R3_P
/* 3892 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 3927
/* 3897 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3900 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3909
/* 3905 */    MCD::OPC_Decode, 179, 2, 13, // Opcode: AND_P
/* 3909 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3918
/* 3914 */    MCD::OPC_Decode, 237, 2, 13, // Opcode: CVT_D0_S1_R3_P
/* 3918 */    MCD::OPC_FilterValue, 3, 210, 2, 0, // Skip to: 4645
/* 3923 */    MCD::OPC_Decode, 168, 3, 13, // Opcode: CVT_D2_S1_R3_P
/* 3927 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 3953
/* 3932 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3935 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3944
/* 3940 */    MCD::OPC_Decode, 178, 5, 13, // Opcode: SHL_P
/* 3944 */    MCD::OPC_FilterValue, 2, 184, 2, 0, // Skip to: 4645
/* 3949 */    MCD::OPC_Decode, 243, 2, 13, // Opcode: CVT_D0_S2_R3_P
/* 3953 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 3979
/* 3958 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3961 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3970
/* 3966 */    MCD::OPC_Decode, 186, 4, 13, // Opcode: MIN_U_P
/* 3970 */    MCD::OPC_FilterValue, 2, 158, 2, 0, // Skip to: 4645
/* 3975 */    MCD::OPC_Decode, 249, 2, 13, // Opcode: CVT_D0_S3_R3_P
/* 3979 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 4014
/* 3984 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3987 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3996
/* 3992 */    MCD::OPC_Decode, 218, 4, 13, // Opcode: SEL
/* 3996 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4005
/* 4001 */    MCD::OPC_Decode, 130, 3, 13, // Opcode: CVT_D1_S0_R3_P
/* 4005 */    MCD::OPC_FilterValue, 3, 123, 2, 0, // Skip to: 4645
/* 4010 */    MCD::OPC_Decode, 176, 3, 13, // Opcode: CVT_D3_S0_R3_P
/* 4014 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 4040
/* 4019 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4022 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4031
/* 4027 */    MCD::OPC_Decode, 138, 3, 13, // Opcode: CVT_D1_S1_R3_P
/* 4031 */    MCD::OPC_FilterValue, 3, 97, 2, 0, // Skip to: 4645
/* 4036 */    MCD::OPC_Decode, 184, 3, 13, // Opcode: CVT_D3_S1_R3_P
/* 4040 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 4056
/* 4045 */    MCD::OPC_CheckField, 30, 2, 2, 81, 2, 0, // Skip to: 4645
/* 4052 */    MCD::OPC_Decode, 146, 3, 13, // Opcode: CVT_D1_S2_R3_P
/* 4056 */    MCD::OPC_FilterValue, 7, 72, 2, 0, // Skip to: 4645
/* 4061 */    MCD::OPC_CheckField, 30, 2, 2, 65, 2, 0, // Skip to: 4645
/* 4068 */    MCD::OPC_Decode, 154, 3, 13, // Opcode: CVT_D1_S3_R3_P
/* 4072 */    MCD::OPC_FilterValue, 204, 1, 21, 0, 0, // Skip to: 4099
/* 4078 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4081 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4090
/* 4086 */    MCD::OPC_Decode, 174, 2, 15, // Opcode: ANDI
/* 4090 */    MCD::OPC_FilterValue, 2, 38, 2, 0, // Skip to: 4645
/* 4095 */    MCD::OPC_Decode, 176, 5, 16, // Opcode: SHLI
/* 4099 */    MCD::OPC_FilterValue, 208, 1, 21, 0, 0, // Skip to: 4126
/* 4105 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4108 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4117
/* 4113 */    MCD::OPC_Decode, 175, 2, 18, // Opcode: ANDI_P
/* 4117 */    MCD::OPC_FilterValue, 2, 11, 2, 0, // Skip to: 4645
/* 4122 */    MCD::OPC_Decode, 177, 5, 19, // Opcode: SHLI_P
/* 4126 */    MCD::OPC_FilterValue, 216, 1, 87, 0, 0, // Skip to: 4219
/* 4132 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4135 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4151
/* 4140 */    MCD::OPC_CheckField, 23, 4, 0, 242, 1, 0, // Skip to: 4645
/* 4147 */    MCD::OPC_Decode, 157, 5, 21, // Opcode: SETP_NE
/* 4151 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 4167
/* 4156 */    MCD::OPC_CheckField, 23, 4, 0, 226, 1, 0, // Skip to: 4645
/* 4163 */    MCD::OPC_Decode, 139, 5, 21, // Opcode: SETP_LE_U
/* 4167 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 4193
/* 4172 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4175 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4184
/* 4180 */    MCD::OPC_Decode, 130, 5, 21, // Opcode: SETP_LE_F
/* 4184 */    MCD::OPC_FilterValue, 1, 200, 1, 0, // Skip to: 4645
/* 4189 */    MCD::OPC_Decode, 131, 5, 21, // Opcode: SETP_LE_F1
/* 4193 */    MCD::OPC_FilterValue, 3, 191, 1, 0, // Skip to: 4645
/* 4198 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4201 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4210
/* 4206 */    MCD::OPC_Decode, 230, 4, 21, // Opcode: SETP_GE_F
/* 4210 */    MCD::OPC_FilterValue, 1, 174, 1, 0, // Skip to: 4645
/* 4215 */    MCD::OPC_Decode, 231, 4, 21, // Opcode: SETP_GE_F1
/* 4219 */    MCD::OPC_FilterValue, 220, 1, 39, 0, 0, // Skip to: 4264
/* 4225 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4228 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4237
/* 4233 */    MCD::OPC_Decode, 164, 5, 22, // Opcode: SETP_NE_I
/* 4237 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4246
/* 4242 */    MCD::OPC_Decode, 140, 5, 22, // Opcode: SETP_LE_U_I
/* 4246 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4255
/* 4251 */    MCD::OPC_Decode, 133, 5, 22, // Opcode: SETP_LE_F_I
/* 4255 */    MCD::OPC_FilterValue, 3, 129, 1, 0, // Skip to: 4645
/* 4260 */    MCD::OPC_Decode, 233, 4, 22, // Opcode: SETP_GE_F_I
/* 4264 */    MCD::OPC_FilterValue, 224, 1, 66, 0, 0, // Skip to: 4336
/* 4270 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4273 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4282
/* 4278 */    MCD::OPC_Decode, 203, 5, 15, // Opcode: ST_SHARED
/* 4282 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4291
/* 4287 */    MCD::OPC_Decode, 204, 5, 23, // Opcode: ST_SHARED_IDX
/* 4291 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4300
/* 4296 */    MCD::OPC_Decode, 202, 5, 24, // Opcode: ST_PRED_S
/* 4300 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4309
/* 4305 */    MCD::OPC_Decode, 201, 5, 41, // Opcode: ST_PRED_LOCAL
/* 4309 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 4318
/* 4314 */    MCD::OPC_Decode, 212, 5, 23, // Opcode: SZ_GLOBAL_LD_S16
/* 4318 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 4327
/* 4323 */    MCD::OPC_Decode, 225, 5, 23, // Opcode: SZ_SHARED_LD_S8
/* 4327 */    MCD::OPC_FilterValue, 7, 57, 1, 0, // Skip to: 4645
/* 4332 */    MCD::OPC_Decode, 228, 5, 23, // Opcode: SZ_SHARED_ST_16
/* 4336 */    MCD::OPC_FilterValue, 228, 1, 39, 0, 0, // Skip to: 4381
/* 4342 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4345 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4354
/* 4350 */    MCD::OPC_Decode, 189, 2, 27, // Opcode: ATOM_MAX_S_G
/* 4354 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4363
/* 4359 */    MCD::OPC_Decode, 199, 2, 27, // Opcode: ATOM_XOR_G
/* 4363 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4372
/* 4368 */    MCD::OPC_Decode, 190, 2, 27, // Opcode: ATOM_MAX_S_S
/* 4372 */    MCD::OPC_FilterValue, 5, 12, 1, 0, // Skip to: 4645
/* 4377 */    MCD::OPC_Decode, 200, 2, 27, // Opcode: ATOM_XOR_S
/* 4381 */    MCD::OPC_FilterValue, 232, 1, 42, 0, 0, // Skip to: 4429
/* 4387 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4390 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4406
/* 4395 */    MCD::OPC_CheckField, 27, 5, 0, 243, 0, 0, // Skip to: 4645
/* 4402 */    MCD::OPC_Decode, 202, 2, 44, // Opcode: BAR_INIT
/* 4406 */    MCD::OPC_FilterValue, 1, 234, 0, 0, // Skip to: 4645
/* 4411 */    MCD::OPC_CheckField, 30, 2, 0, 227, 0, 0, // Skip to: 4645
/* 4418 */    MCD::OPC_CheckField, 15, 12, 0, 220, 0, 0, // Skip to: 4645
/* 4425 */    MCD::OPC_Decode, 198, 4, 38, // Opcode: MWAIT
/* 4429 */    MCD::OPC_FilterValue, 240, 1, 49, 0, 0, // Skip to: 4484
/* 4435 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4438 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 4461
/* 4443 */    MCD::OPC_CheckField, 30, 2, 0, 195, 0, 0, // Skip to: 4645
/* 4450 */    MCD::OPC_CheckField, 24, 3, 0, 188, 0, 0, // Skip to: 4645
/* 4457 */    MCD::OPC_Decode, 167, 5, 30, // Opcode: SHFL_BFLY
/* 4461 */    MCD::OPC_FilterValue, 4, 179, 0, 0, // Skip to: 4645
/* 4466 */    MCD::OPC_CheckField, 30, 2, 0, 172, 0, 0, // Skip to: 4645
/* 4473 */    MCD::OPC_CheckField, 23, 4, 0, 165, 0, 0, // Skip to: 4645
/* 4480 */    MCD::OPC_Decode, 168, 5, 33, // Opcode: SHFL_BFLY_R
/* 4484 */    MCD::OPC_FilterValue, 252, 1, 155, 0, 0, // Skip to: 4645
/* 4490 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4493 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 4526
/* 4498 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4501 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4517
/* 4506 */    MCD::OPC_CheckField, 23, 4, 0, 132, 0, 0, // Skip to: 4645
/* 4513 */    MCD::OPC_Decode, 165, 5, 35, // Opcode: SETP_NE_NP
/* 4517 */    MCD::OPC_FilterValue, 1, 123, 0, 0, // Skip to: 4645
/* 4522 */    MCD::OPC_Decode, 166, 5, 36, // Opcode: SETP_NE_NPI
/* 4526 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 4559
/* 4531 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4534 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4550
/* 4539 */    MCD::OPC_CheckField, 23, 4, 0, 99, 0, 0, // Skip to: 4645
/* 4546 */    MCD::OPC_Decode, 141, 5, 35, // Opcode: SETP_LE_U_NP
/* 4550 */    MCD::OPC_FilterValue, 1, 90, 0, 0, // Skip to: 4645
/* 4555 */    MCD::OPC_Decode, 142, 5, 36, // Opcode: SETP_LE_U_NPI
/* 4559 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 4602
/* 4564 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4567 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4593
/* 4572 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4575 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4584
/* 4580 */    MCD::OPC_Decode, 134, 5, 35, // Opcode: SETP_LE_F_NP
/* 4584 */    MCD::OPC_FilterValue, 1, 56, 0, 0, // Skip to: 4645
/* 4589 */    MCD::OPC_Decode, 132, 5, 35, // Opcode: SETP_LE_F1_NP
/* 4593 */    MCD::OPC_FilterValue, 1, 47, 0, 0, // Skip to: 4645
/* 4598 */    MCD::OPC_Decode, 135, 5, 36, // Opcode: SETP_LE_F_NPI
/* 4602 */    MCD::OPC_FilterValue, 3, 38, 0, 0, // Skip to: 4645
/* 4607 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4610 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4636
/* 4615 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4618 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4627
/* 4623 */    MCD::OPC_Decode, 234, 4, 35, // Opcode: SETP_GE_F_NP
/* 4627 */    MCD::OPC_FilterValue, 1, 13, 0, 0, // Skip to: 4645
/* 4632 */    MCD::OPC_Decode, 232, 4, 35, // Opcode: SETP_GE_F1_NP
/* 4636 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4645
/* 4641 */    MCD::OPC_Decode, 235, 4, 36, // Opcode: SETP_GE_F_NPI
/* 4645 */    MCD::OPC_Fail,
  0
};

static const uint8_t DecoderTable48[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 8,  // Inst{7-0} ...
/* 3 */       MCD::OPC_FilterValue, 7, 18, 0, 0, // Skip to: 26
/* 8 */       MCD::OPC_CheckField, 30, 18, 8, 91, 0, 0, // Skip to: 106
/* 15 */      MCD::OPC_CheckField, 8, 3, 0, 84, 0, 0, // Skip to: 106
/* 22 */      MCD::OPC_Decode, 215, 4, 13, // Opcode: RCP_F32_P
/* 26 */      MCD::OPC_FilterValue, 15, 11, 0, 0, // Skip to: 42
/* 31 */      MCD::OPC_CheckField, 8, 3, 0, 68, 0, 0, // Skip to: 106
/* 38 */      MCD::OPC_Decode, 166, 2, 45, // Opcode: ADDI48
/* 42 */      MCD::OPC_FilterValue, 39, 11, 0, 0, // Skip to: 58
/* 47 */      MCD::OPC_CheckField, 8, 3, 4, 52, 0, 0, // Skip to: 106
/* 54 */      MCD::OPC_Decode, 208, 2, 46, // Opcode: CAS_G
/* 58 */      MCD::OPC_FilterValue, 47, 11, 0, 0, // Skip to: 74
/* 63 */      MCD::OPC_CheckField, 8, 3, 0, 36, 0, 0, // Skip to: 106
/* 70 */      MCD::OPC_Decode, 189, 4, 47, // Opcode: MOVI48
/* 74 */      MCD::OPC_FilterValue, 103, 11, 0, 0, // Skip to: 90
/* 79 */      MCD::OPC_CheckField, 8, 3, 4, 20, 0, 0, // Skip to: 106
/* 86 */      MCD::OPC_Decode, 209, 2, 46, // Opcode: CAS_S
/* 90 */      MCD::OPC_FilterValue, 123, 11, 0, 0, // Skip to: 106
/* 95 */      MCD::OPC_CheckField, 10, 6, 0, 4, 0, 0, // Skip to: 106
/* 102 */     MCD::OPC_Decode, 210, 4, 48, // Opcode: PMOV_IMM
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

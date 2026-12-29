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
/* 8 */       MCD::OPC_Decode, 142, 4, 0, // Opcode: FFMA_ACC_F0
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
/* 88 */      MCD::OPC_Decode, 199, 5, 3, // Opcode: SRD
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
/* 158 */     MCD::OPC_Decode, 217, 4, 7, // Opcode: PAND
/* 162 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 171
/* 167 */     MCD::OPC_Decode, 143, 4, 0, // Opcode: FFMA_ACC_F1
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
/* 308 */     MCD::OPC_Decode, 221, 4, 7, // Opcode: POR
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
/* 458 */     MCD::OPC_Decode, 223, 4, 7, // Opcode: PXOR
/* 462 */     MCD::OPC_FilterValue, 13, 4, 0, 0, // Skip to: 471
/* 467 */     MCD::OPC_Decode, 185, 4, 0, // Opcode: MAD_ACC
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
/* 599 */     MCD::OPC_Decode, 218, 4, 7, // Opcode: PMOV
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
/* 33 */      MCD::OPC_Decode, 137, 4, 11, // Opcode: FADD
/* 37 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 46
/* 42 */      MCD::OPC_Decode, 213, 2, 11, // Opcode: CVT_D0_S0_R0
/* 46 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 55
/* 51 */      MCD::OPC_Decode, 155, 3, 11, // Opcode: CVT_D2_S0_R0
/* 55 */      MCD::OPC_FilterValue, 8, 70, 18, 0, // Skip to: 4738
/* 60 */      MCD::OPC_Decode, 224, 4, 11, // Opcode: RCP_F32
/* 64 */      MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 117
/* 69 */      MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 72 */      MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 81
/* 77 */      MCD::OPC_Decode, 204, 4, 11, // Opcode: MUL_HI_U
/* 81 */      MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 90
/* 86 */      MCD::OPC_Decode, 148, 4, 11, // Opcode: FMIN
/* 90 */      MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 99
/* 95 */      MCD::OPC_Decode, 228, 2, 11, // Opcode: CVT_D0_S1_R0
/* 99 */      MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 108
/* 104 */     MCD::OPC_Decode, 161, 3, 11, // Opcode: CVT_D2_S1_R0
/* 108 */     MCD::OPC_FilterValue, 8, 17, 18, 0, // Skip to: 4738
/* 113 */     MCD::OPC_Decode, 180, 4, 11, // Opcode: LG2_F32
/* 117 */     MCD::OPC_FilterValue, 2, 39, 0, 0, // Skip to: 161
/* 122 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 125 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 134
/* 130 */     MCD::OPC_Decode, 210, 4, 11, // Opcode: OR
/* 134 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 143
/* 139 */     MCD::OPC_Decode, 138, 4, 11, // Opcode: FADD_F1
/* 143 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 152
/* 148 */     MCD::OPC_Decode, 189, 3, 11, // Opcode: CVT_F32_S32
/* 152 */     MCD::OPC_FilterValue, 3, 229, 17, 0, // Skip to: 4738
/* 157 */     MCD::OPC_Decode, 195, 3, 12, // Opcode: CVT_SEXT
/* 161 */     MCD::OPC_FilterValue, 3, 39, 0, 0, // Skip to: 205
/* 166 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 169 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 178
/* 174 */     MCD::OPC_Decode, 189, 5, 11, // Opcode: SHR
/* 178 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 187
/* 183 */     MCD::OPC_Decode, 149, 4, 11, // Opcode: FMIN_F1
/* 187 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 196
/* 192 */     MCD::OPC_Decode, 191, 3, 11, // Opcode: CVT_F32_U32
/* 196 */     MCD::OPC_FilterValue, 3, 185, 17, 0, // Skip to: 4738
/* 201 */     MCD::OPC_Decode, 169, 3, 11, // Opcode: CVT_D2_S3_R0
/* 205 */     MCD::OPC_FilterValue, 4, 39, 0, 0, // Skip to: 249
/* 210 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 213 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 222
/* 218 */     MCD::OPC_Decode, 186, 4, 11, // Opcode: MAX_S
/* 222 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 231
/* 227 */     MCD::OPC_Decode, 254, 3, 11, // Opcode: DP4_SS
/* 231 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 240
/* 236 */     MCD::OPC_Decode, 250, 2, 11, // Opcode: CVT_D1_S0_R0
/* 240 */     MCD::OPC_FilterValue, 3, 141, 17, 0, // Skip to: 4738
/* 245 */     MCD::OPC_Decode, 171, 3, 11, // Opcode: CVT_D3_S0_R0
/* 249 */     MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 293
/* 254 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 257 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 266
/* 262 */     MCD::OPC_Decode, 163, 2, 11, // Opcode: ABS
/* 266 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 275
/* 271 */     MCD::OPC_Decode, 249, 3, 11, // Opcode: DP2_BF16
/* 275 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 284
/* 280 */     MCD::OPC_Decode, 131, 3, 11, // Opcode: CVT_D1_S1_R0
/* 284 */     MCD::OPC_FilterValue, 3, 97, 17, 0, // Skip to: 4738
/* 289 */     MCD::OPC_Decode, 177, 3, 11, // Opcode: CVT_D3_S1_R0
/* 293 */     MCD::OPC_FilterValue, 6, 39, 0, 0, // Skip to: 337
/* 298 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 301 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 310
/* 306 */     MCD::OPC_Decode, 206, 2, 11, // Opcode: BREV
/* 310 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 319
/* 315 */     MCD::OPC_Decode, 130, 4, 11, // Opcode: DP8_SS
/* 319 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 328
/* 324 */     MCD::OPC_Decode, 139, 3, 11, // Opcode: CVT_D1_S2_R0
/* 328 */     MCD::OPC_FilterValue, 3, 53, 17, 0, // Skip to: 4738
/* 333 */     MCD::OPC_Decode, 185, 3, 11, // Opcode: CVT_D3_S2_R0
/* 337 */     MCD::OPC_FilterValue, 7, 44, 17, 0, // Skip to: 4738
/* 342 */     MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 345 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 354
/* 350 */     MCD::OPC_Decode, 147, 3, 11, // Opcode: CVT_D1_S3_R0
/* 354 */     MCD::OPC_FilterValue, 3, 27, 17, 0, // Skip to: 4738
/* 359 */     MCD::OPC_Decode, 187, 3, 11, // Opcode: CVT_D3_S3_R0
/* 363 */     MCD::OPC_FilterValue, 4, 0, 1, 0, // Skip to: 624
/* 368 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 371 */     MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 415
/* 376 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 379 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 388
/* 384 */     MCD::OPC_Decode, 170, 2, 13, // Opcode: ADD_P
/* 388 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 397
/* 393 */     MCD::OPC_Decode, 140, 4, 13, // Opcode: FADD_P
/* 397 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 406
/* 402 */     MCD::OPC_Decode, 214, 2, 13, // Opcode: CVT_D0_S0_R0_P
/* 406 */     MCD::OPC_FilterValue, 3, 231, 16, 0, // Skip to: 4738
/* 411 */     MCD::OPC_Decode, 156, 3, 13, // Opcode: CVT_D2_S0_R0_P
/* 415 */     MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 450
/* 420 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 423 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 432
/* 428 */     MCD::OPC_Decode, 205, 4, 13, // Opcode: MUL_HI_U_P
/* 432 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 441
/* 437 */     MCD::OPC_Decode, 229, 2, 13, // Opcode: CVT_D0_S1_R0_P
/* 441 */     MCD::OPC_FilterValue, 3, 196, 16, 0, // Skip to: 4738
/* 446 */     MCD::OPC_Decode, 162, 3, 13, // Opcode: CVT_D2_S1_R0_P
/* 450 */     MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 476
/* 455 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 458 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 467
/* 463 */     MCD::OPC_Decode, 213, 4, 13, // Opcode: OR_P
/* 467 */     MCD::OPC_FilterValue, 2, 170, 16, 0, // Skip to: 4738
/* 472 */     MCD::OPC_Decode, 190, 3, 13, // Opcode: CVT_F32_S32_P
/* 476 */     MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 511
/* 481 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 484 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 493
/* 489 */     MCD::OPC_Decode, 192, 5, 13, // Opcode: SHR_P
/* 493 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 502
/* 498 */     MCD::OPC_Decode, 192, 3, 13, // Opcode: CVT_F32_U32_P
/* 502 */     MCD::OPC_FilterValue, 3, 135, 16, 0, // Skip to: 4738
/* 507 */     MCD::OPC_Decode, 170, 3, 13, // Opcode: CVT_D2_S3_R0_P
/* 511 */     MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 546
/* 516 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 519 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 528
/* 524 */     MCD::OPC_Decode, 187, 4, 13, // Opcode: MAX_S_P
/* 528 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 537
/* 533 */     MCD::OPC_Decode, 251, 2, 13, // Opcode: CVT_D1_S0_R0_P
/* 537 */     MCD::OPC_FilterValue, 3, 100, 16, 0, // Skip to: 4738
/* 542 */     MCD::OPC_Decode, 172, 3, 13, // Opcode: CVT_D3_S0_R0_P
/* 546 */     MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 572
/* 551 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 554 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 563
/* 559 */     MCD::OPC_Decode, 132, 3, 13, // Opcode: CVT_D1_S1_R0_P
/* 563 */     MCD::OPC_FilterValue, 3, 74, 16, 0, // Skip to: 4738
/* 568 */     MCD::OPC_Decode, 178, 3, 13, // Opcode: CVT_D3_S1_R0_P
/* 572 */     MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 598
/* 577 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 580 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 589
/* 585 */     MCD::OPC_Decode, 140, 3, 13, // Opcode: CVT_D1_S2_R0_P
/* 589 */     MCD::OPC_FilterValue, 3, 48, 16, 0, // Skip to: 4738
/* 594 */     MCD::OPC_Decode, 186, 3, 13, // Opcode: CVT_D3_S2_R0_P
/* 598 */     MCD::OPC_FilterValue, 7, 39, 16, 0, // Skip to: 4738
/* 603 */     MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 606 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 615
/* 611 */     MCD::OPC_Decode, 148, 3, 13, // Opcode: CVT_D1_S3_R0_P
/* 615 */     MCD::OPC_FilterValue, 3, 22, 16, 0, // Skip to: 4738
/* 620 */     MCD::OPC_Decode, 188, 3, 13, // Opcode: CVT_D3_S3_R0_P
/* 624 */     MCD::OPC_FilterValue, 8, 11, 0, 0, // Skip to: 640
/* 629 */     MCD::OPC_CheckField, 8, 3, 0, 6, 16, 0, // Skip to: 4738
/* 636 */     MCD::OPC_Decode, 171, 2, 14, // Opcode: ADD_PP
/* 640 */     MCD::OPC_FilterValue, 12, 39, 0, 0, // Skip to: 684
/* 645 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 648 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 657
/* 653 */     MCD::OPC_Decode, 165, 2, 15, // Opcode: ADDI
/* 657 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 666
/* 662 */     MCD::OPC_Decode, 211, 4, 15, // Opcode: ORI
/* 666 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 675
/* 671 */     MCD::OPC_Decode, 190, 5, 16, // Opcode: SHRI
/* 675 */     MCD::OPC_FilterValue, 5, 218, 15, 0, // Skip to: 4738
/* 680 */     MCD::OPC_Decode, 215, 4, 17, // Opcode: PACKI
/* 684 */     MCD::OPC_FilterValue, 16, 30, 0, 0, // Skip to: 719
/* 689 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 692 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 701
/* 697 */     MCD::OPC_Decode, 167, 2, 18, // Opcode: ADDI_P
/* 701 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 710
/* 706 */     MCD::OPC_Decode, 212, 4, 18, // Opcode: ORI_P
/* 710 */     MCD::OPC_FilterValue, 3, 183, 15, 0, // Skip to: 4738
/* 715 */     MCD::OPC_Decode, 191, 5, 19, // Opcode: SHRI_P
/* 719 */     MCD::OPC_FilterValue, 20, 11, 0, 0, // Skip to: 735
/* 724 */     MCD::OPC_CheckField, 8, 3, 0, 167, 15, 0, // Skip to: 4738
/* 731 */     MCD::OPC_Decode, 168, 2, 20, // Opcode: ADDI_PP
/* 735 */     MCD::OPC_FilterValue, 24, 77, 0, 0, // Skip to: 817
/* 740 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 743 */     MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 759
/* 748 */     MCD::OPC_CheckField, 23, 4, 0, 143, 15, 0, // Skip to: 4738
/* 755 */     MCD::OPC_Decode, 153, 5, 21, // Opcode: SETP_LT
/* 759 */     MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 775
/* 764 */     MCD::OPC_CheckField, 23, 4, 0, 127, 15, 0, // Skip to: 4738
/* 771 */     MCD::OPC_Decode, 253, 4, 21, // Opcode: SETP_GT
/* 775 */     MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 791
/* 780 */     MCD::OPC_CheckField, 23, 4, 0, 111, 15, 0, // Skip to: 4738
/* 787 */     MCD::OPC_Decode, 135, 5, 21, // Opcode: SETP_GT_U
/* 791 */     MCD::OPC_FilterValue, 3, 102, 15, 0, // Skip to: 4738
/* 796 */     MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 799 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 808
/* 804 */     MCD::OPC_Decode, 230, 4, 21, // Opcode: SETP_EQ_F
/* 808 */     MCD::OPC_FilterValue, 1, 85, 15, 0, // Skip to: 4738
/* 813 */     MCD::OPC_Decode, 231, 4, 21, // Opcode: SETP_EQ_F1
/* 817 */     MCD::OPC_FilterValue, 28, 39, 0, 0, // Skip to: 861
/* 822 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 825 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 834
/* 830 */     MCD::OPC_Decode, 160, 5, 22, // Opcode: SETP_LT_I
/* 834 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 843
/* 839 */     MCD::OPC_Decode, 132, 5, 22, // Opcode: SETP_GT_I
/* 843 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 852
/* 848 */     MCD::OPC_Decode, 136, 5, 22, // Opcode: SETP_GT_U_I
/* 852 */     MCD::OPC_FilterValue, 3, 41, 15, 0, // Skip to: 4738
/* 857 */     MCD::OPC_Decode, 233, 4, 22, // Opcode: SETP_EQ_F_I
/* 861 */     MCD::OPC_FilterValue, 32, 75, 0, 0, // Skip to: 941
/* 866 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 869 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 878
/* 874 */     MCD::OPC_Decode, 162, 4, 15, // Opcode: LD_GLOBAL
/* 878 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 887
/* 883 */     MCD::OPC_Decode, 163, 4, 23, // Opcode: LD_GLOBAL_IDX
/* 887 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 896
/* 892 */     MCD::OPC_Decode, 173, 4, 24, // Opcode: LD_PRED_G
/* 896 */     MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 905
/* 901 */     MCD::OPC_Decode, 167, 4, 25, // Opcode: LD_GLOBAL_SLOT
/* 905 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 914
/* 910 */     MCD::OPC_Decode, 172, 4, 26, // Opcode: LD_LOCAL
/* 914 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 923
/* 919 */     MCD::OPC_Decode, 228, 5, 23, // Opcode: SZ_GLOBAL_LD_U8
/* 923 */     MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 932
/* 928 */     MCD::OPC_Decode, 232, 5, 23, // Opcode: SZ_GLOBAL_ST_8
/* 932 */     MCD::OPC_FilterValue, 7, 217, 14, 0, // Skip to: 4738
/* 937 */     MCD::OPC_Decode, 236, 5, 23, // Opcode: SZ_SHARED_LD_U16
/* 941 */     MCD::OPC_FilterValue, 36, 57, 0, 0, // Skip to: 1003
/* 946 */     MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 949 */     MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 958
/* 954 */     MCD::OPC_Decode, 183, 2, 27, // Opcode: ATOM_ADD_G
/* 958 */     MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 967
/* 963 */     MCD::OPC_Decode, 191, 2, 27, // Opcode: ATOM_MAX_U_G
/* 967 */     MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 976
/* 972 */     MCD::OPC_Decode, 187, 2, 27, // Opcode: ATOM_EXCH_G
/* 976 */     MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 985
/* 981 */     MCD::OPC_Decode, 184, 2, 27, // Opcode: ATOM_ADD_S
/* 985 */     MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 994
/* 990 */     MCD::OPC_Decode, 192, 2, 27, // Opcode: ATOM_MAX_U_S
/* 994 */     MCD::OPC_FilterValue, 6, 155, 14, 0, // Skip to: 4738
/* 999 */     MCD::OPC_Decode, 188, 2, 27, // Opcode: ATOM_EXCH_S
/* 1003 */    MCD::OPC_FilterValue, 40, 35, 0, 0, // Skip to: 1043
/* 1008 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1011 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1020
/* 1016 */    MCD::OPC_Decode, 204, 2, 28, // Opcode: BRA
/* 1020 */    MCD::OPC_FilterValue, 1, 129, 14, 0, // Skip to: 4738
/* 1025 */    MCD::OPC_CheckField, 30, 2, 0, 122, 14, 0, // Skip to: 4738
/* 1032 */    MCD::OPC_CheckField, 19, 8, 0, 115, 14, 0, // Skip to: 4738
/* 1039 */    MCD::OPC_Decode, 203, 2, 29, // Opcode: BAR_WAIT_PHASE
/* 1043 */    MCD::OPC_FilterValue, 44, 11, 0, 0, // Skip to: 1059
/* 1048 */    MCD::OPC_CheckField, 8, 3, 0, 99, 14, 0, // Skip to: 4738
/* 1055 */    MCD::OPC_Decode, 197, 4, 26, // Opcode: MOVI
/* 1059 */    MCD::OPC_FilterValue, 48, 102, 0, 0, // Skip to: 1166
/* 1064 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1067 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 1090
/* 1072 */    MCD::OPC_CheckField, 30, 2, 0, 75, 14, 0, // Skip to: 4738
/* 1079 */    MCD::OPC_CheckField, 24, 3, 0, 68, 14, 0, // Skip to: 4738
/* 1086 */    MCD::OPC_Decode, 181, 5, 30, // Opcode: SHFL_IDX
/* 1090 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 1113
/* 1095 */    MCD::OPC_CheckField, 22, 5, 0, 52, 14, 0, // Skip to: 4738
/* 1102 */    MCD::OPC_CheckField, 11, 8, 0, 45, 14, 0, // Skip to: 4738
/* 1109 */    MCD::OPC_Decode, 243, 5, 31, // Opcode: VOTE_ANY
/* 1113 */    MCD::OPC_FilterValue, 2, 25, 0, 0, // Skip to: 1143
/* 1118 */    MCD::OPC_CheckField, 30, 2, 0, 29, 14, 0, // Skip to: 4738
/* 1125 */    MCD::OPC_CheckField, 22, 5, 0, 22, 14, 0, // Skip to: 4738
/* 1132 */    MCD::OPC_CheckField, 15, 4, 0, 15, 14, 0, // Skip to: 4738
/* 1139 */    MCD::OPC_Decode, 201, 2, 32, // Opcode: BALLOT
/* 1143 */    MCD::OPC_FilterValue, 4, 6, 14, 0, // Skip to: 4738
/* 1148 */    MCD::OPC_CheckField, 30, 2, 0, 255, 13, 0, // Skip to: 4738
/* 1155 */    MCD::OPC_CheckField, 23, 4, 0, 248, 13, 0, // Skip to: 4738
/* 1162 */    MCD::OPC_Decode, 182, 5, 33, // Opcode: SHFL_IDX_R
/* 1166 */    MCD::OPC_FilterValue, 52, 11, 0, 0, // Skip to: 1182
/* 1171 */    MCD::OPC_CheckField, 8, 3, 0, 232, 13, 0, // Skip to: 4738
/* 1178 */    MCD::OPC_Decode, 166, 4, 18, // Opcode: LD_GLOBAL_P
/* 1182 */    MCD::OPC_FilterValue, 56, 11, 0, 0, // Skip to: 1198
/* 1187 */    MCD::OPC_CheckField, 26, 6, 0, 216, 13, 0, // Skip to: 4738
/* 1194 */    MCD::OPC_Decode, 210, 2, 34, // Opcode: CHWIDTH_MULTI
/* 1198 */    MCD::OPC_FilterValue, 60, 145, 0, 0, // Skip to: 1348
/* 1203 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1206 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 1239
/* 1211 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1214 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1230
/* 1219 */    MCD::OPC_CheckField, 23, 4, 0, 184, 13, 0, // Skip to: 4738
/* 1226 */    MCD::OPC_Decode, 161, 5, 35, // Opcode: SETP_LT_NP
/* 1230 */    MCD::OPC_FilterValue, 1, 175, 13, 0, // Skip to: 4738
/* 1235 */    MCD::OPC_Decode, 162, 5, 36, // Opcode: SETP_LT_NPI
/* 1239 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 1272
/* 1244 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1247 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1263
/* 1252 */    MCD::OPC_CheckField, 23, 4, 0, 151, 13, 0, // Skip to: 4738
/* 1259 */    MCD::OPC_Decode, 133, 5, 35, // Opcode: SETP_GT_NP
/* 1263 */    MCD::OPC_FilterValue, 1, 142, 13, 0, // Skip to: 4738
/* 1268 */    MCD::OPC_Decode, 134, 5, 36, // Opcode: SETP_GT_NPI
/* 1272 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 1305
/* 1277 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1280 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 1296
/* 1285 */    MCD::OPC_CheckField, 23, 4, 0, 118, 13, 0, // Skip to: 4738
/* 1292 */    MCD::OPC_Decode, 137, 5, 35, // Opcode: SETP_GT_U_NP
/* 1296 */    MCD::OPC_FilterValue, 1, 109, 13, 0, // Skip to: 4738
/* 1301 */    MCD::OPC_Decode, 138, 5, 36, // Opcode: SETP_GT_U_NPI
/* 1305 */    MCD::OPC_FilterValue, 3, 100, 13, 0, // Skip to: 4738
/* 1310 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 1313 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 1339
/* 1318 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 1321 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1330
/* 1326 */    MCD::OPC_Decode, 234, 4, 35, // Opcode: SETP_EQ_F_NP
/* 1330 */    MCD::OPC_FilterValue, 1, 75, 13, 0, // Skip to: 4738
/* 1335 */    MCD::OPC_Decode, 232, 4, 35, // Opcode: SETP_EQ_F1_NP
/* 1339 */    MCD::OPC_FilterValue, 1, 66, 13, 0, // Skip to: 4738
/* 1344 */    MCD::OPC_Decode, 235, 4, 36, // Opcode: SETP_EQ_F_NPI
/* 1348 */    MCD::OPC_FilterValue, 64, 62, 1, 0, // Skip to: 1671
/* 1353 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1356 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 1409
/* 1361 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1364 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1373
/* 1369 */    MCD::OPC_Decode, 217, 5, 11, // Opcode: SUB
/* 1373 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1382
/* 1378 */    MCD::OPC_Decode, 157, 4, 11, // Opcode: FSUB
/* 1382 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1391
/* 1387 */    MCD::OPC_Decode, 222, 2, 11, // Opcode: CVT_D0_S0_R1
/* 1391 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1400
/* 1396 */    MCD::OPC_Decode, 193, 3, 11, // Opcode: CVT_S32_F32
/* 1400 */    MCD::OPC_FilterValue, 8, 5, 13, 0, // Skip to: 4738
/* 1405 */    MCD::OPC_Decode, 227, 4, 11, // Opcode: RSQRT_F32
/* 1409 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 1462
/* 1414 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1417 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1426
/* 1422 */    MCD::OPC_Decode, 183, 4, 11, // Opcode: MADLO
/* 1426 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1435
/* 1431 */    MCD::OPC_Decode, 146, 4, 11, // Opcode: FMAX
/* 1435 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1444
/* 1440 */    MCD::OPC_Decode, 232, 2, 11, // Opcode: CVT_D0_S1_R1
/* 1444 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1453
/* 1449 */    MCD::OPC_Decode, 163, 3, 11, // Opcode: CVT_D2_S1_R1
/* 1453 */    MCD::OPC_FilterValue, 8, 208, 12, 0, // Skip to: 4738
/* 1458 */    MCD::OPC_Decode, 193, 5, 11, // Opcode: SIN_F32
/* 1462 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 1497
/* 1467 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1470 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1479
/* 1475 */    MCD::OPC_Decode, 244, 5, 11, // Opcode: XOR
/* 1479 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1488
/* 1484 */    MCD::OPC_Decode, 158, 4, 11, // Opcode: FSUB_F1
/* 1488 */    MCD::OPC_FilterValue, 2, 173, 12, 0, // Skip to: 4738
/* 1493 */    MCD::OPC_Decode, 238, 2, 11, // Opcode: CVT_D0_S2_R1
/* 1497 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 1532
/* 1502 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1505 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1514
/* 1510 */    MCD::OPC_Decode, 195, 5, 11, // Opcode: SRA
/* 1514 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1523
/* 1519 */    MCD::OPC_Decode, 147, 4, 11, // Opcode: FMAX_F1
/* 1523 */    MCD::OPC_FilterValue, 2, 138, 12, 0, // Skip to: 4738
/* 1528 */    MCD::OPC_Decode, 244, 2, 11, // Opcode: CVT_D0_S3_R1
/* 1532 */    MCD::OPC_FilterValue, 4, 39, 0, 0, // Skip to: 1576
/* 1537 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1540 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1549
/* 1545 */    MCD::OPC_Decode, 189, 4, 11, // Opcode: MAX_U
/* 1549 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1558
/* 1554 */    MCD::OPC_Decode, 255, 3, 11, // Opcode: DP4_SU
/* 1558 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1567
/* 1563 */    MCD::OPC_Decode, 253, 2, 11, // Opcode: CVT_D1_S0_R1
/* 1567 */    MCD::OPC_FilterValue, 3, 94, 12, 0, // Skip to: 4738
/* 1572 */    MCD::OPC_Decode, 196, 3, 11, // Opcode: CVT_U32_F32
/* 1576 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 1620
/* 1581 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1584 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1593
/* 1589 */    MCD::OPC_Decode, 209, 4, 11, // Opcode: NEG
/* 1593 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1602
/* 1598 */    MCD::OPC_Decode, 250, 3, 11, // Opcode: DP2_F16
/* 1602 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1611
/* 1607 */    MCD::OPC_Decode, 133, 3, 11, // Opcode: CVT_D1_S1_R1
/* 1611 */    MCD::OPC_FilterValue, 3, 50, 12, 0, // Skip to: 4738
/* 1616 */    MCD::OPC_Decode, 179, 3, 11, // Opcode: CVT_D3_S1_R1
/* 1620 */    MCD::OPC_FilterValue, 6, 30, 0, 0, // Skip to: 1655
/* 1625 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 1628 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1637
/* 1633 */    MCD::OPC_Decode, 222, 4, 11, // Opcode: PRMT
/* 1637 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1646
/* 1642 */    MCD::OPC_Decode, 131, 4, 11, // Opcode: DP8_SU
/* 1646 */    MCD::OPC_FilterValue, 2, 15, 12, 0, // Skip to: 4738
/* 1651 */    MCD::OPC_Decode, 141, 3, 11, // Opcode: CVT_D1_S2_R1
/* 1655 */    MCD::OPC_FilterValue, 7, 6, 12, 0, // Skip to: 4738
/* 1660 */    MCD::OPC_CheckField, 27, 5, 2, 255, 11, 0, // Skip to: 4738
/* 1667 */    MCD::OPC_Decode, 149, 3, 11, // Opcode: CVT_D1_S3_R1
/* 1671 */    MCD::OPC_FilterValue, 68, 227, 0, 0, // Skip to: 1903
/* 1676 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1679 */    MCD::OPC_FilterValue, 0, 39, 0, 0, // Skip to: 1723
/* 1684 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1687 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1696
/* 1692 */    MCD::OPC_Decode, 220, 5, 13, // Opcode: SUB_P
/* 1696 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 1705
/* 1701 */    MCD::OPC_Decode, 160, 4, 13, // Opcode: FSUB_P
/* 1705 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1714
/* 1710 */    MCD::OPC_Decode, 223, 2, 13, // Opcode: CVT_D0_S0_R1_P
/* 1714 */    MCD::OPC_FilterValue, 3, 203, 11, 0, // Skip to: 4738
/* 1719 */    MCD::OPC_Decode, 194, 3, 13, // Opcode: CVT_S32_F32_P
/* 1723 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 1758
/* 1728 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1731 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1740
/* 1736 */    MCD::OPC_Decode, 184, 4, 13, // Opcode: MADLO_P
/* 1740 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1749
/* 1745 */    MCD::OPC_Decode, 233, 2, 13, // Opcode: CVT_D0_S1_R1_P
/* 1749 */    MCD::OPC_FilterValue, 3, 168, 11, 0, // Skip to: 4738
/* 1754 */    MCD::OPC_Decode, 164, 3, 13, // Opcode: CVT_D2_S1_R1_P
/* 1758 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 1784
/* 1763 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1766 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1775
/* 1771 */    MCD::OPC_Decode, 247, 5, 13, // Opcode: XOR_P
/* 1775 */    MCD::OPC_FilterValue, 2, 142, 11, 0, // Skip to: 4738
/* 1780 */    MCD::OPC_Decode, 239, 2, 13, // Opcode: CVT_D0_S2_R1_P
/* 1784 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 1810
/* 1789 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1792 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1801
/* 1797 */    MCD::OPC_Decode, 198, 5, 13, // Opcode: SRA_P
/* 1801 */    MCD::OPC_FilterValue, 2, 116, 11, 0, // Skip to: 4738
/* 1806 */    MCD::OPC_Decode, 245, 2, 13, // Opcode: CVT_D0_S3_R1_P
/* 1810 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 1845
/* 1815 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1818 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1827
/* 1823 */    MCD::OPC_Decode, 190, 4, 13, // Opcode: MAX_U_P
/* 1827 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1836
/* 1832 */    MCD::OPC_Decode, 254, 2, 13, // Opcode: CVT_D1_S0_R1_P
/* 1836 */    MCD::OPC_FilterValue, 3, 81, 11, 0, // Skip to: 4738
/* 1841 */    MCD::OPC_Decode, 197, 3, 13, // Opcode: CVT_U32_F32_P
/* 1845 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 1871
/* 1850 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 1853 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1862
/* 1858 */    MCD::OPC_Decode, 134, 3, 13, // Opcode: CVT_D1_S1_R1_P
/* 1862 */    MCD::OPC_FilterValue, 3, 55, 11, 0, // Skip to: 4738
/* 1867 */    MCD::OPC_Decode, 180, 3, 13, // Opcode: CVT_D3_S1_R1_P
/* 1871 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 1887
/* 1876 */    MCD::OPC_CheckField, 30, 2, 2, 39, 11, 0, // Skip to: 4738
/* 1883 */    MCD::OPC_Decode, 142, 3, 13, // Opcode: CVT_D1_S2_R1_P
/* 1887 */    MCD::OPC_FilterValue, 7, 30, 11, 0, // Skip to: 4738
/* 1892 */    MCD::OPC_CheckField, 30, 2, 2, 23, 11, 0, // Skip to: 4738
/* 1899 */    MCD::OPC_Decode, 150, 3, 13, // Opcode: CVT_D1_S3_R1_P
/* 1903 */    MCD::OPC_FilterValue, 76, 39, 0, 0, // Skip to: 1947
/* 1908 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1911 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1920
/* 1916 */    MCD::OPC_Decode, 218, 5, 15, // Opcode: SUBI
/* 1920 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1929
/* 1925 */    MCD::OPC_Decode, 245, 5, 15, // Opcode: XORI
/* 1929 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 1938
/* 1934 */    MCD::OPC_Decode, 196, 5, 16, // Opcode: SRAI
/* 1938 */    MCD::OPC_FilterValue, 5, 235, 10, 0, // Skip to: 4738
/* 1943 */    MCD::OPC_Decode, 216, 4, 16, // Opcode: PACKI_Z
/* 1947 */    MCD::OPC_FilterValue, 80, 30, 0, 0, // Skip to: 1982
/* 1952 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1955 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 1964
/* 1960 */    MCD::OPC_Decode, 219, 5, 18, // Opcode: SUBI_P
/* 1964 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 1973
/* 1969 */    MCD::OPC_Decode, 246, 5, 18, // Opcode: XORI_P
/* 1973 */    MCD::OPC_FilterValue, 3, 200, 10, 0, // Skip to: 4738
/* 1978 */    MCD::OPC_Decode, 197, 5, 19, // Opcode: SRAI_P
/* 1982 */    MCD::OPC_FilterValue, 88, 77, 0, 0, // Skip to: 2064
/* 1987 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 1990 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2006
/* 1995 */    MCD::OPC_CheckField, 23, 4, 0, 176, 10, 0, // Skip to: 4738
/* 2002 */    MCD::OPC_Decode, 139, 5, 21, // Opcode: SETP_LE
/* 2006 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 2022
/* 2011 */    MCD::OPC_CheckField, 23, 4, 0, 160, 10, 0, // Skip to: 4738
/* 2018 */    MCD::OPC_Decode, 239, 4, 21, // Opcode: SETP_GE
/* 2022 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2038
/* 2027 */    MCD::OPC_CheckField, 23, 4, 0, 144, 10, 0, // Skip to: 4738
/* 2034 */    MCD::OPC_Decode, 249, 4, 21, // Opcode: SETP_GE_U
/* 2038 */    MCD::OPC_FilterValue, 3, 135, 10, 0, // Skip to: 4738
/* 2043 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2046 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2055
/* 2051 */    MCD::OPC_Decode, 168, 5, 21, // Opcode: SETP_NE_F
/* 2055 */    MCD::OPC_FilterValue, 1, 118, 10, 0, // Skip to: 4738
/* 2060 */    MCD::OPC_Decode, 169, 5, 21, // Opcode: SETP_NE_F1
/* 2064 */    MCD::OPC_FilterValue, 92, 39, 0, 0, // Skip to: 2108
/* 2069 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2072 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2081
/* 2077 */    MCD::OPC_Decode, 146, 5, 22, // Opcode: SETP_LE_I
/* 2081 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2090
/* 2086 */    MCD::OPC_Decode, 246, 4, 22, // Opcode: SETP_GE_I
/* 2090 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2099
/* 2095 */    MCD::OPC_Decode, 250, 4, 22, // Opcode: SETP_GE_U_I
/* 2099 */    MCD::OPC_FilterValue, 3, 74, 10, 0, // Skip to: 4738
/* 2104 */    MCD::OPC_Decode, 171, 5, 22, // Opcode: SETP_NE_F_I
/* 2108 */    MCD::OPC_FilterValue, 96, 75, 0, 0, // Skip to: 2188
/* 2113 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2116 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2125
/* 2121 */    MCD::OPC_Decode, 200, 5, 15, // Opcode: ST_GLOBAL
/* 2125 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2134
/* 2130 */    MCD::OPC_Decode, 201, 5, 23, // Opcode: ST_GLOBAL_IDX
/* 2134 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2143
/* 2139 */    MCD::OPC_Decode, 210, 5, 24, // Opcode: ST_PRED_G
/* 2143 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2152
/* 2148 */    MCD::OPC_Decode, 204, 5, 25, // Opcode: ST_GLOBAL_SLOT
/* 2152 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2161
/* 2157 */    MCD::OPC_Decode, 209, 5, 26, // Opcode: ST_LOCAL
/* 2161 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2170
/* 2166 */    MCD::OPC_Decode, 224, 5, 23, // Opcode: SZ_GLOBAL_LD_S8
/* 2170 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 2179
/* 2175 */    MCD::OPC_Decode, 230, 5, 23, // Opcode: SZ_GLOBAL_ST_16
/* 2179 */    MCD::OPC_FilterValue, 7, 250, 9, 0, // Skip to: 4738
/* 2184 */    MCD::OPC_Decode, 234, 5, 23, // Opcode: SZ_SHARED_LD_S16
/* 2188 */    MCD::OPC_FilterValue, 100, 57, 0, 0, // Skip to: 2250
/* 2193 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2196 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2205
/* 2201 */    MCD::OPC_Decode, 193, 2, 27, // Opcode: ATOM_MIN_S_G
/* 2205 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2214
/* 2210 */    MCD::OPC_Decode, 185, 2, 27, // Opcode: ATOM_AND_G
/* 2214 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2223
/* 2219 */    MCD::OPC_Decode, 181, 2, 27, // Opcode: ATOM_ADD_F_G
/* 2223 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 2232
/* 2228 */    MCD::OPC_Decode, 194, 2, 27, // Opcode: ATOM_MIN_S_S
/* 2232 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 2241
/* 2237 */    MCD::OPC_Decode, 186, 2, 27, // Opcode: ATOM_AND_S
/* 2241 */    MCD::OPC_FilterValue, 6, 188, 9, 0, // Skip to: 4738
/* 2246 */    MCD::OPC_Decode, 182, 2, 27, // Opcode: ATOM_ADD_F_S
/* 2250 */    MCD::OPC_FilterValue, 104, 35, 0, 0, // Skip to: 2290
/* 2255 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2258 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2267
/* 2263 */    MCD::OPC_Decode, 205, 2, 37, // Opcode: BRA_PRED
/* 2267 */    MCD::OPC_FilterValue, 1, 162, 9, 0, // Skip to: 4738
/* 2272 */    MCD::OPC_CheckField, 30, 2, 0, 155, 9, 0, // Skip to: 4738
/* 2279 */    MCD::OPC_CheckField, 15, 12, 0, 148, 9, 0, // Skip to: 4738
/* 2286 */    MCD::OPC_Decode, 208, 4, 38, // Opcode: NANOWAIT
/* 2290 */    MCD::OPC_FilterValue, 112, 95, 0, 0, // Skip to: 2390
/* 2295 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2298 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 2321
/* 2303 */    MCD::OPC_CheckField, 30, 2, 0, 124, 9, 0, // Skip to: 4738
/* 2310 */    MCD::OPC_CheckField, 24, 3, 0, 117, 9, 0, // Skip to: 4738
/* 2317 */    MCD::OPC_Decode, 183, 5, 30, // Opcode: SHFL_UP
/* 2321 */    MCD::OPC_FilterValue, 1, 18, 0, 0, // Skip to: 2344
/* 2326 */    MCD::OPC_CheckField, 22, 5, 0, 101, 9, 0, // Skip to: 4738
/* 2333 */    MCD::OPC_CheckField, 11, 8, 0, 94, 9, 0, // Skip to: 4738
/* 2340 */    MCD::OPC_Decode, 242, 5, 31, // Opcode: VOTE_ALL
/* 2344 */    MCD::OPC_FilterValue, 2, 18, 0, 0, // Skip to: 2367
/* 2349 */    MCD::OPC_CheckField, 19, 8, 0, 78, 9, 0, // Skip to: 4738
/* 2356 */    MCD::OPC_CheckField, 11, 4, 0, 71, 9, 0, // Skip to: 4738
/* 2363 */    MCD::OPC_Decode, 240, 5, 39, // Opcode: UNBALLOT
/* 2367 */    MCD::OPC_FilterValue, 4, 62, 9, 0, // Skip to: 4738
/* 2372 */    MCD::OPC_CheckField, 30, 2, 0, 55, 9, 0, // Skip to: 4738
/* 2379 */    MCD::OPC_CheckField, 23, 4, 0, 48, 9, 0, // Skip to: 4738
/* 2386 */    MCD::OPC_Decode, 184, 5, 33, // Opcode: SHFL_UP_R
/* 2390 */    MCD::OPC_FilterValue, 124, 145, 0, 0, // Skip to: 2540
/* 2395 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2398 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 2431
/* 2403 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2406 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2422
/* 2411 */    MCD::OPC_CheckField, 23, 4, 0, 16, 9, 0, // Skip to: 4738
/* 2418 */    MCD::OPC_Decode, 147, 5, 35, // Opcode: SETP_LE_NP
/* 2422 */    MCD::OPC_FilterValue, 1, 7, 9, 0, // Skip to: 4738
/* 2427 */    MCD::OPC_Decode, 148, 5, 36, // Opcode: SETP_LE_NPI
/* 2431 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 2464
/* 2436 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2439 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2455
/* 2444 */    MCD::OPC_CheckField, 23, 4, 0, 239, 8, 0, // Skip to: 4738
/* 2451 */    MCD::OPC_Decode, 247, 4, 35, // Opcode: SETP_GE_NP
/* 2455 */    MCD::OPC_FilterValue, 1, 230, 8, 0, // Skip to: 4738
/* 2460 */    MCD::OPC_Decode, 248, 4, 36, // Opcode: SETP_GE_NPI
/* 2464 */    MCD::OPC_FilterValue, 2, 28, 0, 0, // Skip to: 2497
/* 2469 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2472 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 2488
/* 2477 */    MCD::OPC_CheckField, 23, 4, 0, 206, 8, 0, // Skip to: 4738
/* 2484 */    MCD::OPC_Decode, 251, 4, 35, // Opcode: SETP_GE_U_NP
/* 2488 */    MCD::OPC_FilterValue, 1, 197, 8, 0, // Skip to: 4738
/* 2493 */    MCD::OPC_Decode, 252, 4, 36, // Opcode: SETP_GE_U_NPI
/* 2497 */    MCD::OPC_FilterValue, 3, 188, 8, 0, // Skip to: 4738
/* 2502 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 2505 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 2531
/* 2510 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 2513 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2522
/* 2518 */    MCD::OPC_Decode, 172, 5, 35, // Opcode: SETP_NE_F_NP
/* 2522 */    MCD::OPC_FilterValue, 1, 163, 8, 0, // Skip to: 4738
/* 2527 */    MCD::OPC_Decode, 170, 5, 35, // Opcode: SETP_NE_F1_NP
/* 2531 */    MCD::OPC_FilterValue, 1, 154, 8, 0, // Skip to: 4738
/* 2536 */    MCD::OPC_Decode, 173, 5, 36, // Opcode: SETP_NE_F_NPI
/* 2540 */    MCD::OPC_FilterValue, 128, 1, 53, 1, 0, // Skip to: 2855
/* 2546 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2549 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 2602
/* 2554 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2557 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2566
/* 2562 */    MCD::OPC_Decode, 206, 4, 11, // Opcode: MUL_LO
/* 2566 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2575
/* 2571 */    MCD::OPC_Decode, 150, 4, 11, // Opcode: FMUL
/* 2575 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2584
/* 2580 */    MCD::OPC_Decode, 224, 2, 11, // Opcode: CVT_D0_S0_R2
/* 2584 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2593
/* 2589 */    MCD::OPC_Decode, 157, 3, 11, // Opcode: CVT_D2_S0_R2
/* 2593 */    MCD::OPC_FilterValue, 8, 92, 8, 0, // Skip to: 4738
/* 2598 */    MCD::OPC_Decode, 194, 5, 11, // Opcode: SQRT_F32
/* 2602 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 2655
/* 2607 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2610 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2619
/* 2615 */    MCD::OPC_Decode, 181, 4, 11, // Opcode: MADHI_S
/* 2619 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2628
/* 2624 */    MCD::OPC_Decode, 155, 4, 11, // Opcode: FNEG_F0
/* 2628 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2637
/* 2633 */    MCD::OPC_Decode, 234, 2, 11, // Opcode: CVT_D0_S1_R2
/* 2637 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 2646
/* 2642 */    MCD::OPC_Decode, 165, 3, 11, // Opcode: CVT_D2_S1_R2
/* 2646 */    MCD::OPC_FilterValue, 8, 39, 8, 0, // Skip to: 4738
/* 2651 */    MCD::OPC_Decode, 212, 2, 11, // Opcode: COS_F32
/* 2655 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 2690
/* 2660 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2663 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2672
/* 2668 */    MCD::OPC_Decode, 176, 2, 11, // Opcode: ANDN
/* 2672 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2681
/* 2677 */    MCD::OPC_Decode, 151, 4, 11, // Opcode: FMUL_F1
/* 2681 */    MCD::OPC_FilterValue, 2, 4, 8, 0, // Skip to: 4738
/* 2686 */    MCD::OPC_Decode, 240, 2, 11, // Opcode: CVT_D0_S2_R2
/* 2690 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 2725
/* 2695 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2698 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2707
/* 2703 */    MCD::OPC_Decode, 191, 4, 11, // Opcode: MIN_S
/* 2707 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2716
/* 2712 */    MCD::OPC_Decode, 156, 4, 11, // Opcode: FNEG_F1
/* 2716 */    MCD::OPC_FilterValue, 2, 225, 7, 0, // Skip to: 4738
/* 2721 */    MCD::OPC_Decode, 246, 2, 11, // Opcode: CVT_D0_S3_R2
/* 2725 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 2760
/* 2730 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2733 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2742
/* 2738 */    MCD::OPC_Decode, 128, 4, 11, // Opcode: DP4_US
/* 2742 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2751
/* 2747 */    MCD::OPC_Decode, 255, 2, 11, // Opcode: CVT_D1_S0_R2
/* 2751 */    MCD::OPC_FilterValue, 3, 190, 7, 0, // Skip to: 4738
/* 2756 */    MCD::OPC_Decode, 173, 3, 11, // Opcode: CVT_D3_S0_R2
/* 2760 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 2804
/* 2765 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2768 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2777
/* 2773 */    MCD::OPC_Decode, 220, 4, 11, // Opcode: POPC
/* 2777 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2786
/* 2782 */    MCD::OPC_Decode, 252, 3, 11, // Opcode: DP4_E4M3
/* 2786 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2795
/* 2791 */    MCD::OPC_Decode, 135, 3, 11, // Opcode: CVT_D1_S1_R2
/* 2795 */    MCD::OPC_FilterValue, 3, 146, 7, 0, // Skip to: 4738
/* 2800 */    MCD::OPC_Decode, 181, 3, 11, // Opcode: CVT_D3_S1_R2
/* 2804 */    MCD::OPC_FilterValue, 6, 30, 0, 0, // Skip to: 2839
/* 2809 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 2812 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2821
/* 2817 */    MCD::OPC_Decode, 182, 4, 11, // Opcode: MADHI_U
/* 2821 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2830
/* 2826 */    MCD::OPC_Decode, 132, 4, 11, // Opcode: DP8_US
/* 2830 */    MCD::OPC_FilterValue, 2, 111, 7, 0, // Skip to: 4738
/* 2835 */    MCD::OPC_Decode, 143, 3, 11, // Opcode: CVT_D1_S2_R2
/* 2839 */    MCD::OPC_FilterValue, 7, 102, 7, 0, // Skip to: 4738
/* 2844 */    MCD::OPC_CheckField, 27, 5, 2, 95, 7, 0, // Skip to: 4738
/* 2851 */    MCD::OPC_Decode, 151, 3, 11, // Opcode: CVT_D1_S3_R2
/* 2855 */    MCD::OPC_FilterValue, 132, 1, 199, 0, 0, // Skip to: 3060
/* 2861 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 2864 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 2899
/* 2869 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2872 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 2881
/* 2877 */    MCD::OPC_Decode, 153, 4, 13, // Opcode: FMUL_P
/* 2881 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2890
/* 2886 */    MCD::OPC_Decode, 225, 2, 13, // Opcode: CVT_D0_S0_R2_P
/* 2890 */    MCD::OPC_FilterValue, 3, 51, 7, 0, // Skip to: 4738
/* 2895 */    MCD::OPC_Decode, 158, 3, 13, // Opcode: CVT_D2_S0_R2_P
/* 2899 */    MCD::OPC_FilterValue, 1, 21, 0, 0, // Skip to: 2925
/* 2904 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2907 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2916
/* 2912 */    MCD::OPC_Decode, 235, 2, 13, // Opcode: CVT_D0_S1_R2_P
/* 2916 */    MCD::OPC_FilterValue, 3, 25, 7, 0, // Skip to: 4738
/* 2921 */    MCD::OPC_Decode, 166, 3, 13, // Opcode: CVT_D2_S1_R2_P
/* 2925 */    MCD::OPC_FilterValue, 2, 11, 0, 0, // Skip to: 2941
/* 2930 */    MCD::OPC_CheckField, 30, 2, 2, 9, 7, 0, // Skip to: 4738
/* 2937 */    MCD::OPC_Decode, 241, 2, 13, // Opcode: CVT_D0_S2_R2_P
/* 2941 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 2967
/* 2946 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2949 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2958
/* 2954 */    MCD::OPC_Decode, 192, 4, 13, // Opcode: MIN_S_P
/* 2958 */    MCD::OPC_FilterValue, 2, 239, 6, 0, // Skip to: 4738
/* 2963 */    MCD::OPC_Decode, 247, 2, 13, // Opcode: CVT_D0_S3_R2_P
/* 2967 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 3002
/* 2972 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 2975 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 2984
/* 2980 */    MCD::OPC_Decode, 199, 4, 40, // Opcode: MOV_P
/* 2984 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 2993
/* 2989 */    MCD::OPC_Decode, 128, 3, 13, // Opcode: CVT_D1_S0_R2_P
/* 2993 */    MCD::OPC_FilterValue, 3, 204, 6, 0, // Skip to: 4738
/* 2998 */    MCD::OPC_Decode, 174, 3, 13, // Opcode: CVT_D3_S0_R2_P
/* 3002 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 3028
/* 3007 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3010 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3019
/* 3015 */    MCD::OPC_Decode, 136, 3, 13, // Opcode: CVT_D1_S1_R2_P
/* 3019 */    MCD::OPC_FilterValue, 3, 178, 6, 0, // Skip to: 4738
/* 3024 */    MCD::OPC_Decode, 182, 3, 13, // Opcode: CVT_D3_S1_R2_P
/* 3028 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 3044
/* 3033 */    MCD::OPC_CheckField, 30, 2, 2, 162, 6, 0, // Skip to: 4738
/* 3040 */    MCD::OPC_Decode, 144, 3, 13, // Opcode: CVT_D1_S2_R2_P
/* 3044 */    MCD::OPC_FilterValue, 7, 153, 6, 0, // Skip to: 4738
/* 3049 */    MCD::OPC_CheckField, 30, 2, 2, 146, 6, 0, // Skip to: 4738
/* 3056 */    MCD::OPC_Decode, 152, 3, 13, // Opcode: CVT_D1_S3_R2_P
/* 3060 */    MCD::OPC_FilterValue, 140, 1, 30, 0, 0, // Skip to: 3096
/* 3066 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3069 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3078
/* 3074 */    MCD::OPC_Decode, 200, 4, 15, // Opcode: MULI
/* 3078 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3087
/* 3083 */    MCD::OPC_Decode, 177, 2, 15, // Opcode: ANDNI
/* 3087 */    MCD::OPC_FilterValue, 5, 110, 6, 0, // Skip to: 4738
/* 3092 */    MCD::OPC_Decode, 241, 5, 16, // Opcode: UNPACKI
/* 3096 */    MCD::OPC_FilterValue, 144, 1, 21, 0, 0, // Skip to: 3123
/* 3102 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3105 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3114
/* 3110 */    MCD::OPC_Decode, 201, 4, 18, // Opcode: MULI_P
/* 3114 */    MCD::OPC_FilterValue, 2, 83, 6, 0, // Skip to: 4738
/* 3119 */    MCD::OPC_Decode, 178, 2, 18, // Opcode: ANDNI_P
/* 3123 */    MCD::OPC_FilterValue, 152, 1, 87, 0, 0, // Skip to: 3216
/* 3129 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3132 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3148
/* 3137 */    MCD::OPC_CheckField, 23, 4, 0, 58, 6, 0, // Skip to: 4738
/* 3144 */    MCD::OPC_Decode, 229, 4, 21, // Opcode: SETP_EQ
/* 3148 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 3164
/* 3153 */    MCD::OPC_CheckField, 23, 4, 0, 42, 6, 0, // Skip to: 4738
/* 3160 */    MCD::OPC_Decode, 163, 5, 21, // Opcode: SETP_LT_U
/* 3164 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 3190
/* 3169 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3172 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3181
/* 3177 */    MCD::OPC_Decode, 154, 5, 21, // Opcode: SETP_LT_F
/* 3181 */    MCD::OPC_FilterValue, 1, 16, 6, 0, // Skip to: 4738
/* 3186 */    MCD::OPC_Decode, 155, 5, 21, // Opcode: SETP_LT_F1
/* 3190 */    MCD::OPC_FilterValue, 3, 7, 6, 0, // Skip to: 4738
/* 3195 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3198 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3207
/* 3203 */    MCD::OPC_Decode, 254, 4, 21, // Opcode: SETP_GT_F
/* 3207 */    MCD::OPC_FilterValue, 1, 246, 5, 0, // Skip to: 4738
/* 3212 */    MCD::OPC_Decode, 255, 4, 21, // Opcode: SETP_GT_F1
/* 3216 */    MCD::OPC_FilterValue, 156, 1, 39, 0, 0, // Skip to: 3261
/* 3222 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3225 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3234
/* 3230 */    MCD::OPC_Decode, 236, 4, 22, // Opcode: SETP_EQ_I
/* 3234 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3243
/* 3239 */    MCD::OPC_Decode, 164, 5, 22, // Opcode: SETP_LT_U_I
/* 3243 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3252
/* 3248 */    MCD::OPC_Decode, 157, 5, 22, // Opcode: SETP_LT_F_I
/* 3252 */    MCD::OPC_FilterValue, 3, 201, 5, 0, // Skip to: 4738
/* 3257 */    MCD::OPC_Decode, 129, 5, 22, // Opcode: SETP_GT_F_I
/* 3261 */    MCD::OPC_FilterValue, 160, 1, 66, 0, 0, // Skip to: 3333
/* 3267 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3270 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3279
/* 3275 */    MCD::OPC_Decode, 176, 4, 15, // Opcode: LD_SHARED
/* 3279 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3288
/* 3284 */    MCD::OPC_Decode, 177, 4, 23, // Opcode: LD_SHARED_IDX
/* 3288 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3297
/* 3293 */    MCD::OPC_Decode, 175, 4, 24, // Opcode: LD_PRED_S
/* 3297 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3306
/* 3302 */    MCD::OPC_Decode, 174, 4, 41, // Opcode: LD_PRED_LOCAL
/* 3306 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 3315
/* 3311 */    MCD::OPC_Decode, 226, 5, 23, // Opcode: SZ_GLOBAL_LD_U16
/* 3315 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 3324
/* 3320 */    MCD::OPC_Decode, 237, 5, 23, // Opcode: SZ_SHARED_LD_U8
/* 3324 */    MCD::OPC_FilterValue, 7, 129, 5, 0, // Skip to: 4738
/* 3329 */    MCD::OPC_Decode, 239, 5, 23, // Opcode: SZ_SHARED_ST_8
/* 3333 */    MCD::OPC_FilterValue, 164, 1, 39, 0, 0, // Skip to: 3378
/* 3339 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3342 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3351
/* 3347 */    MCD::OPC_Decode, 195, 2, 27, // Opcode: ATOM_MIN_U_G
/* 3351 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3360
/* 3356 */    MCD::OPC_Decode, 197, 2, 27, // Opcode: ATOM_OR_G
/* 3360 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 3369
/* 3365 */    MCD::OPC_Decode, 196, 2, 27, // Opcode: ATOM_MIN_U_S
/* 3369 */    MCD::OPC_FilterValue, 5, 84, 5, 0, // Skip to: 4738
/* 3374 */    MCD::OPC_Decode, 198, 2, 27, // Opcode: ATOM_OR_S
/* 3378 */    MCD::OPC_FilterValue, 168, 1, 35, 0, 0, // Skip to: 3419
/* 3384 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3387 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3396
/* 3392 */    MCD::OPC_Decode, 207, 2, 42, // Opcode: CALL
/* 3396 */    MCD::OPC_FilterValue, 1, 57, 5, 0, // Skip to: 4738
/* 3401 */    MCD::OPC_CheckField, 30, 2, 0, 50, 5, 0, // Skip to: 4738
/* 3408 */    MCD::OPC_CheckField, 19, 8, 0, 43, 5, 0, // Skip to: 4738
/* 3415 */    MCD::OPC_Decode, 196, 4, 43, // Opcode: MONITOR
/* 3419 */    MCD::OPC_FilterValue, 176, 1, 49, 0, 0, // Skip to: 3474
/* 3425 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3428 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 3451
/* 3433 */    MCD::OPC_CheckField, 30, 2, 0, 18, 5, 0, // Skip to: 4738
/* 3440 */    MCD::OPC_CheckField, 24, 3, 0, 11, 5, 0, // Skip to: 4738
/* 3447 */    MCD::OPC_Decode, 179, 5, 30, // Opcode: SHFL_DOWN
/* 3451 */    MCD::OPC_FilterValue, 4, 2, 5, 0, // Skip to: 4738
/* 3456 */    MCD::OPC_CheckField, 30, 2, 0, 251, 4, 0, // Skip to: 4738
/* 3463 */    MCD::OPC_CheckField, 23, 4, 0, 244, 4, 0, // Skip to: 4738
/* 3470 */    MCD::OPC_Decode, 180, 5, 33, // Opcode: SHFL_DOWN_R
/* 3474 */    MCD::OPC_FilterValue, 188, 1, 155, 0, 0, // Skip to: 3635
/* 3480 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3483 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 3516
/* 3488 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3491 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3507
/* 3496 */    MCD::OPC_CheckField, 23, 4, 0, 211, 4, 0, // Skip to: 4738
/* 3503 */    MCD::OPC_Decode, 237, 4, 35, // Opcode: SETP_EQ_NP
/* 3507 */    MCD::OPC_FilterValue, 1, 202, 4, 0, // Skip to: 4738
/* 3512 */    MCD::OPC_Decode, 238, 4, 36, // Opcode: SETP_EQ_NPI
/* 3516 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 3549
/* 3521 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3524 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 3540
/* 3529 */    MCD::OPC_CheckField, 23, 4, 0, 178, 4, 0, // Skip to: 4738
/* 3536 */    MCD::OPC_Decode, 165, 5, 35, // Opcode: SETP_LT_U_NP
/* 3540 */    MCD::OPC_FilterValue, 1, 169, 4, 0, // Skip to: 4738
/* 3545 */    MCD::OPC_Decode, 166, 5, 36, // Opcode: SETP_LT_U_NPI
/* 3549 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 3592
/* 3554 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3557 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3583
/* 3562 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3565 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3574
/* 3570 */    MCD::OPC_Decode, 158, 5, 35, // Opcode: SETP_LT_F_NP
/* 3574 */    MCD::OPC_FilterValue, 1, 135, 4, 0, // Skip to: 4738
/* 3579 */    MCD::OPC_Decode, 156, 5, 35, // Opcode: SETP_LT_F1_NP
/* 3583 */    MCD::OPC_FilterValue, 1, 126, 4, 0, // Skip to: 4738
/* 3588 */    MCD::OPC_Decode, 159, 5, 36, // Opcode: SETP_LT_F_NPI
/* 3592 */    MCD::OPC_FilterValue, 3, 117, 4, 0, // Skip to: 4738
/* 3597 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 3600 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 3626
/* 3605 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 3608 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3617
/* 3613 */    MCD::OPC_Decode, 130, 5, 35, // Opcode: SETP_GT_F_NP
/* 3617 */    MCD::OPC_FilterValue, 1, 92, 4, 0, // Skip to: 4738
/* 3622 */    MCD::OPC_Decode, 128, 5, 35, // Opcode: SETP_GT_F1_NP
/* 3626 */    MCD::OPC_FilterValue, 1, 83, 4, 0, // Skip to: 4738
/* 3631 */    MCD::OPC_Decode, 131, 5, 36, // Opcode: SETP_GT_F_NPI
/* 3635 */    MCD::OPC_FilterValue, 192, 1, 44, 1, 0, // Skip to: 3941
/* 3641 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3644 */    MCD::OPC_FilterValue, 0, 48, 0, 0, // Skip to: 3697
/* 3649 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3652 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3661
/* 3657 */    MCD::OPC_Decode, 202, 4, 11, // Opcode: MUL_HI_S
/* 3661 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3670
/* 3666 */    MCD::OPC_Decode, 144, 4, 11, // Opcode: FFMA_F0
/* 3670 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3679
/* 3675 */    MCD::OPC_Decode, 226, 2, 11, // Opcode: CVT_D0_S0_R3
/* 3679 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3688
/* 3684 */    MCD::OPC_Decode, 159, 3, 11, // Opcode: CVT_D2_S0_R3
/* 3688 */    MCD::OPC_FilterValue, 8, 21, 4, 0, // Skip to: 4738
/* 3693 */    MCD::OPC_Decode, 134, 4, 11, // Opcode: EX2_F32
/* 3697 */    MCD::OPC_FilterValue, 1, 48, 0, 0, // Skip to: 3750
/* 3702 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3705 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3714
/* 3710 */    MCD::OPC_Decode, 173, 2, 11, // Opcode: AND
/* 3714 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3723
/* 3719 */    MCD::OPC_Decode, 135, 4, 11, // Opcode: FABS_F0
/* 3723 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3732
/* 3728 */    MCD::OPC_Decode, 236, 2, 11, // Opcode: CVT_D0_S1_R3
/* 3732 */    MCD::OPC_FilterValue, 3, 4, 0, 0, // Skip to: 3741
/* 3737 */    MCD::OPC_Decode, 167, 3, 11, // Opcode: CVT_D2_S1_R3
/* 3741 */    MCD::OPC_FilterValue, 8, 224, 3, 0, // Skip to: 4738
/* 3746 */    MCD::OPC_Decode, 226, 4, 11, // Opcode: RCP_U32
/* 3750 */    MCD::OPC_FilterValue, 2, 30, 0, 0, // Skip to: 3785
/* 3755 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3758 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3767
/* 3763 */    MCD::OPC_Decode, 185, 5, 11, // Opcode: SHL
/* 3767 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3776
/* 3772 */    MCD::OPC_Decode, 145, 4, 11, // Opcode: FFMA_F1
/* 3776 */    MCD::OPC_FilterValue, 2, 189, 3, 0, // Skip to: 4738
/* 3781 */    MCD::OPC_Decode, 242, 2, 11, // Opcode: CVT_D0_S2_R3
/* 3785 */    MCD::OPC_FilterValue, 3, 30, 0, 0, // Skip to: 3820
/* 3790 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3793 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3802
/* 3798 */    MCD::OPC_Decode, 194, 4, 11, // Opcode: MIN_U
/* 3802 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3811
/* 3807 */    MCD::OPC_Decode, 136, 4, 11, // Opcode: FABS_F1
/* 3811 */    MCD::OPC_FilterValue, 2, 154, 3, 0, // Skip to: 4738
/* 3816 */    MCD::OPC_Decode, 248, 2, 11, // Opcode: CVT_D0_S3_R3
/* 3820 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 3855
/* 3825 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3828 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3837
/* 3833 */    MCD::OPC_Decode, 129, 4, 11, // Opcode: DP4_UU
/* 3837 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3846
/* 3842 */    MCD::OPC_Decode, 129, 3, 11, // Opcode: CVT_D1_S0_R3
/* 3846 */    MCD::OPC_FilterValue, 3, 119, 3, 0, // Skip to: 4738
/* 3851 */    MCD::OPC_Decode, 175, 3, 11, // Opcode: CVT_D3_S0_R3
/* 3855 */    MCD::OPC_FilterValue, 5, 39, 0, 0, // Skip to: 3899
/* 3860 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3863 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3872
/* 3868 */    MCD::OPC_Decode, 211, 2, 11, // Opcode: CLZ
/* 3872 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3881
/* 3877 */    MCD::OPC_Decode, 253, 3, 11, // Opcode: DP4_E5M2
/* 3881 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3890
/* 3886 */    MCD::OPC_Decode, 137, 3, 11, // Opcode: CVT_D1_S1_R3
/* 3890 */    MCD::OPC_FilterValue, 3, 75, 3, 0, // Skip to: 4738
/* 3895 */    MCD::OPC_Decode, 183, 3, 11, // Opcode: CVT_D3_S1_R3
/* 3899 */    MCD::OPC_FilterValue, 6, 21, 0, 0, // Skip to: 3925
/* 3904 */    MCD::OPC_ExtractField, 27, 5,  // Inst{31-27} ...
/* 3907 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 3916
/* 3912 */    MCD::OPC_Decode, 133, 4, 11, // Opcode: DP8_UU
/* 3916 */    MCD::OPC_FilterValue, 2, 49, 3, 0, // Skip to: 4738
/* 3921 */    MCD::OPC_Decode, 145, 3, 11, // Opcode: CVT_D1_S2_R3
/* 3925 */    MCD::OPC_FilterValue, 7, 40, 3, 0, // Skip to: 4738
/* 3930 */    MCD::OPC_CheckField, 27, 5, 2, 33, 3, 0, // Skip to: 4738
/* 3937 */    MCD::OPC_Decode, 153, 3, 11, // Opcode: CVT_D1_S3_R3
/* 3941 */    MCD::OPC_FilterValue, 196, 1, 218, 0, 0, // Skip to: 4165
/* 3947 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 3950 */    MCD::OPC_FilterValue, 0, 30, 0, 0, // Skip to: 3985
/* 3955 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3958 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 3967
/* 3963 */    MCD::OPC_Decode, 203, 4, 13, // Opcode: MUL_HI_S_P
/* 3967 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 3976
/* 3972 */    MCD::OPC_Decode, 227, 2, 13, // Opcode: CVT_D0_S0_R3_P
/* 3976 */    MCD::OPC_FilterValue, 3, 245, 2, 0, // Skip to: 4738
/* 3981 */    MCD::OPC_Decode, 160, 3, 13, // Opcode: CVT_D2_S0_R3_P
/* 3985 */    MCD::OPC_FilterValue, 1, 30, 0, 0, // Skip to: 4020
/* 3990 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 3993 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4002
/* 3998 */    MCD::OPC_Decode, 179, 2, 13, // Opcode: AND_P
/* 4002 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4011
/* 4007 */    MCD::OPC_Decode, 237, 2, 13, // Opcode: CVT_D0_S1_R3_P
/* 4011 */    MCD::OPC_FilterValue, 3, 210, 2, 0, // Skip to: 4738
/* 4016 */    MCD::OPC_Decode, 168, 3, 13, // Opcode: CVT_D2_S1_R3_P
/* 4020 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 4046
/* 4025 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4028 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4037
/* 4033 */    MCD::OPC_Decode, 188, 5, 13, // Opcode: SHL_P
/* 4037 */    MCD::OPC_FilterValue, 2, 184, 2, 0, // Skip to: 4738
/* 4042 */    MCD::OPC_Decode, 243, 2, 13, // Opcode: CVT_D0_S2_R3_P
/* 4046 */    MCD::OPC_FilterValue, 3, 21, 0, 0, // Skip to: 4072
/* 4051 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4054 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4063
/* 4059 */    MCD::OPC_Decode, 195, 4, 13, // Opcode: MIN_U_P
/* 4063 */    MCD::OPC_FilterValue, 2, 158, 2, 0, // Skip to: 4738
/* 4068 */    MCD::OPC_Decode, 249, 2, 13, // Opcode: CVT_D0_S3_R3_P
/* 4072 */    MCD::OPC_FilterValue, 4, 30, 0, 0, // Skip to: 4107
/* 4077 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4080 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4089
/* 4085 */    MCD::OPC_Decode, 228, 4, 13, // Opcode: SEL
/* 4089 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4098
/* 4094 */    MCD::OPC_Decode, 130, 3, 13, // Opcode: CVT_D1_S0_R3_P
/* 4098 */    MCD::OPC_FilterValue, 3, 123, 2, 0, // Skip to: 4738
/* 4103 */    MCD::OPC_Decode, 176, 3, 13, // Opcode: CVT_D3_S0_R3_P
/* 4107 */    MCD::OPC_FilterValue, 5, 21, 0, 0, // Skip to: 4133
/* 4112 */    MCD::OPC_ExtractField, 30, 2,  // Inst{31-30} ...
/* 4115 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4124
/* 4120 */    MCD::OPC_Decode, 138, 3, 13, // Opcode: CVT_D1_S1_R3_P
/* 4124 */    MCD::OPC_FilterValue, 3, 97, 2, 0, // Skip to: 4738
/* 4129 */    MCD::OPC_Decode, 184, 3, 13, // Opcode: CVT_D3_S1_R3_P
/* 4133 */    MCD::OPC_FilterValue, 6, 11, 0, 0, // Skip to: 4149
/* 4138 */    MCD::OPC_CheckField, 30, 2, 2, 81, 2, 0, // Skip to: 4738
/* 4145 */    MCD::OPC_Decode, 146, 3, 13, // Opcode: CVT_D1_S2_R3_P
/* 4149 */    MCD::OPC_FilterValue, 7, 72, 2, 0, // Skip to: 4738
/* 4154 */    MCD::OPC_CheckField, 30, 2, 2, 65, 2, 0, // Skip to: 4738
/* 4161 */    MCD::OPC_Decode, 154, 3, 13, // Opcode: CVT_D1_S3_R3_P
/* 4165 */    MCD::OPC_FilterValue, 204, 1, 21, 0, 0, // Skip to: 4192
/* 4171 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4174 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4183
/* 4179 */    MCD::OPC_Decode, 174, 2, 15, // Opcode: ANDI
/* 4183 */    MCD::OPC_FilterValue, 2, 38, 2, 0, // Skip to: 4738
/* 4188 */    MCD::OPC_Decode, 186, 5, 16, // Opcode: SHLI
/* 4192 */    MCD::OPC_FilterValue, 208, 1, 21, 0, 0, // Skip to: 4219
/* 4198 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4201 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4210
/* 4206 */    MCD::OPC_Decode, 175, 2, 18, // Opcode: ANDI_P
/* 4210 */    MCD::OPC_FilterValue, 2, 11, 2, 0, // Skip to: 4738
/* 4215 */    MCD::OPC_Decode, 187, 5, 19, // Opcode: SHLI_P
/* 4219 */    MCD::OPC_FilterValue, 216, 1, 87, 0, 0, // Skip to: 4312
/* 4225 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4228 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4244
/* 4233 */    MCD::OPC_CheckField, 23, 4, 0, 242, 1, 0, // Skip to: 4738
/* 4240 */    MCD::OPC_Decode, 167, 5, 21, // Opcode: SETP_NE
/* 4244 */    MCD::OPC_FilterValue, 1, 11, 0, 0, // Skip to: 4260
/* 4249 */    MCD::OPC_CheckField, 23, 4, 0, 226, 1, 0, // Skip to: 4738
/* 4256 */    MCD::OPC_Decode, 149, 5, 21, // Opcode: SETP_LE_U
/* 4260 */    MCD::OPC_FilterValue, 2, 21, 0, 0, // Skip to: 4286
/* 4265 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4268 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4277
/* 4273 */    MCD::OPC_Decode, 140, 5, 21, // Opcode: SETP_LE_F
/* 4277 */    MCD::OPC_FilterValue, 1, 200, 1, 0, // Skip to: 4738
/* 4282 */    MCD::OPC_Decode, 141, 5, 21, // Opcode: SETP_LE_F1
/* 4286 */    MCD::OPC_FilterValue, 3, 191, 1, 0, // Skip to: 4738
/* 4291 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4294 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4303
/* 4299 */    MCD::OPC_Decode, 240, 4, 21, // Opcode: SETP_GE_F
/* 4303 */    MCD::OPC_FilterValue, 1, 174, 1, 0, // Skip to: 4738
/* 4308 */    MCD::OPC_Decode, 241, 4, 21, // Opcode: SETP_GE_F1
/* 4312 */    MCD::OPC_FilterValue, 220, 1, 39, 0, 0, // Skip to: 4357
/* 4318 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4321 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4330
/* 4326 */    MCD::OPC_Decode, 174, 5, 22, // Opcode: SETP_NE_I
/* 4330 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4339
/* 4335 */    MCD::OPC_Decode, 150, 5, 22, // Opcode: SETP_LE_U_I
/* 4339 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4348
/* 4344 */    MCD::OPC_Decode, 143, 5, 22, // Opcode: SETP_LE_F_I
/* 4348 */    MCD::OPC_FilterValue, 3, 129, 1, 0, // Skip to: 4738
/* 4353 */    MCD::OPC_Decode, 243, 4, 22, // Opcode: SETP_GE_F_I
/* 4357 */    MCD::OPC_FilterValue, 224, 1, 66, 0, 0, // Skip to: 4429
/* 4363 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4366 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4375
/* 4371 */    MCD::OPC_Decode, 213, 5, 15, // Opcode: ST_SHARED
/* 4375 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4384
/* 4380 */    MCD::OPC_Decode, 214, 5, 23, // Opcode: ST_SHARED_IDX
/* 4384 */    MCD::OPC_FilterValue, 2, 4, 0, 0, // Skip to: 4393
/* 4389 */    MCD::OPC_Decode, 212, 5, 24, // Opcode: ST_PRED_S
/* 4393 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4402
/* 4398 */    MCD::OPC_Decode, 211, 5, 41, // Opcode: ST_PRED_LOCAL
/* 4402 */    MCD::OPC_FilterValue, 5, 4, 0, 0, // Skip to: 4411
/* 4407 */    MCD::OPC_Decode, 222, 5, 23, // Opcode: SZ_GLOBAL_LD_S16
/* 4411 */    MCD::OPC_FilterValue, 6, 4, 0, 0, // Skip to: 4420
/* 4416 */    MCD::OPC_Decode, 235, 5, 23, // Opcode: SZ_SHARED_LD_S8
/* 4420 */    MCD::OPC_FilterValue, 7, 57, 1, 0, // Skip to: 4738
/* 4425 */    MCD::OPC_Decode, 238, 5, 23, // Opcode: SZ_SHARED_ST_16
/* 4429 */    MCD::OPC_FilterValue, 228, 1, 39, 0, 0, // Skip to: 4474
/* 4435 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4438 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4447
/* 4443 */    MCD::OPC_Decode, 189, 2, 27, // Opcode: ATOM_MAX_S_G
/* 4447 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4456
/* 4452 */    MCD::OPC_Decode, 199, 2, 27, // Opcode: ATOM_XOR_G
/* 4456 */    MCD::OPC_FilterValue, 4, 4, 0, 0, // Skip to: 4465
/* 4461 */    MCD::OPC_Decode, 190, 2, 27, // Opcode: ATOM_MAX_S_S
/* 4465 */    MCD::OPC_FilterValue, 5, 12, 1, 0, // Skip to: 4738
/* 4470 */    MCD::OPC_Decode, 200, 2, 27, // Opcode: ATOM_XOR_S
/* 4474 */    MCD::OPC_FilterValue, 232, 1, 42, 0, 0, // Skip to: 4522
/* 4480 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4483 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4499
/* 4488 */    MCD::OPC_CheckField, 27, 5, 0, 243, 0, 0, // Skip to: 4738
/* 4495 */    MCD::OPC_Decode, 202, 2, 44, // Opcode: BAR_INIT
/* 4499 */    MCD::OPC_FilterValue, 1, 234, 0, 0, // Skip to: 4738
/* 4504 */    MCD::OPC_CheckField, 30, 2, 0, 227, 0, 0, // Skip to: 4738
/* 4511 */    MCD::OPC_CheckField, 15, 12, 0, 220, 0, 0, // Skip to: 4738
/* 4518 */    MCD::OPC_Decode, 207, 4, 38, // Opcode: MWAIT
/* 4522 */    MCD::OPC_FilterValue, 240, 1, 49, 0, 0, // Skip to: 4577
/* 4528 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4531 */    MCD::OPC_FilterValue, 0, 18, 0, 0, // Skip to: 4554
/* 4536 */    MCD::OPC_CheckField, 30, 2, 0, 195, 0, 0, // Skip to: 4738
/* 4543 */    MCD::OPC_CheckField, 24, 3, 0, 188, 0, 0, // Skip to: 4738
/* 4550 */    MCD::OPC_Decode, 177, 5, 30, // Opcode: SHFL_BFLY
/* 4554 */    MCD::OPC_FilterValue, 4, 179, 0, 0, // Skip to: 4738
/* 4559 */    MCD::OPC_CheckField, 30, 2, 0, 172, 0, 0, // Skip to: 4738
/* 4566 */    MCD::OPC_CheckField, 23, 4, 0, 165, 0, 0, // Skip to: 4738
/* 4573 */    MCD::OPC_Decode, 178, 5, 33, // Opcode: SHFL_BFLY_R
/* 4577 */    MCD::OPC_FilterValue, 252, 1, 155, 0, 0, // Skip to: 4738
/* 4583 */    MCD::OPC_ExtractField, 8, 3,  // Inst{10-8} ...
/* 4586 */    MCD::OPC_FilterValue, 0, 28, 0, 0, // Skip to: 4619
/* 4591 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4594 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4610
/* 4599 */    MCD::OPC_CheckField, 23, 4, 0, 132, 0, 0, // Skip to: 4738
/* 4606 */    MCD::OPC_Decode, 175, 5, 35, // Opcode: SETP_NE_NP
/* 4610 */    MCD::OPC_FilterValue, 1, 123, 0, 0, // Skip to: 4738
/* 4615 */    MCD::OPC_Decode, 176, 5, 36, // Opcode: SETP_NE_NPI
/* 4619 */    MCD::OPC_FilterValue, 1, 28, 0, 0, // Skip to: 4652
/* 4624 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4627 */    MCD::OPC_FilterValue, 0, 11, 0, 0, // Skip to: 4643
/* 4632 */    MCD::OPC_CheckField, 23, 4, 0, 99, 0, 0, // Skip to: 4738
/* 4639 */    MCD::OPC_Decode, 151, 5, 35, // Opcode: SETP_LE_U_NP
/* 4643 */    MCD::OPC_FilterValue, 1, 90, 0, 0, // Skip to: 4738
/* 4648 */    MCD::OPC_Decode, 152, 5, 36, // Opcode: SETP_LE_U_NPI
/* 4652 */    MCD::OPC_FilterValue, 2, 38, 0, 0, // Skip to: 4695
/* 4657 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4660 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4686
/* 4665 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4668 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4677
/* 4673 */    MCD::OPC_Decode, 144, 5, 35, // Opcode: SETP_LE_F_NP
/* 4677 */    MCD::OPC_FilterValue, 1, 56, 0, 0, // Skip to: 4738
/* 4682 */    MCD::OPC_Decode, 142, 5, 35, // Opcode: SETP_LE_F1_NP
/* 4686 */    MCD::OPC_FilterValue, 1, 47, 0, 0, // Skip to: 4738
/* 4691 */    MCD::OPC_Decode, 145, 5, 36, // Opcode: SETP_LE_F_NPI
/* 4695 */    MCD::OPC_FilterValue, 3, 38, 0, 0, // Skip to: 4738
/* 4700 */    MCD::OPC_ExtractField, 27, 3,  // Inst{29-27} ...
/* 4703 */    MCD::OPC_FilterValue, 0, 21, 0, 0, // Skip to: 4729
/* 4708 */    MCD::OPC_ExtractField, 23, 4,  // Inst{26-23} ...
/* 4711 */    MCD::OPC_FilterValue, 0, 4, 0, 0, // Skip to: 4720
/* 4716 */    MCD::OPC_Decode, 244, 4, 35, // Opcode: SETP_GE_F_NP
/* 4720 */    MCD::OPC_FilterValue, 1, 13, 0, 0, // Skip to: 4738
/* 4725 */    MCD::OPC_Decode, 242, 4, 35, // Opcode: SETP_GE_F1_NP
/* 4729 */    MCD::OPC_FilterValue, 1, 4, 0, 0, // Skip to: 4738
/* 4734 */    MCD::OPC_Decode, 245, 4, 36, // Opcode: SETP_GE_F_NPI
/* 4738 */    MCD::OPC_Fail,
  0
};

static const uint8_t DecoderTable48[] = {
/* 0 */       MCD::OPC_ExtractField, 0, 8,  // Inst{7-0} ...
/* 3 */       MCD::OPC_FilterValue, 7, 18, 0, 0, // Skip to: 26
/* 8 */       MCD::OPC_CheckField, 30, 18, 8, 91, 0, 0, // Skip to: 106
/* 15 */      MCD::OPC_CheckField, 8, 3, 0, 84, 0, 0, // Skip to: 106
/* 22 */      MCD::OPC_Decode, 225, 4, 13, // Opcode: RCP_F32_P
/* 26 */      MCD::OPC_FilterValue, 15, 11, 0, 0, // Skip to: 42
/* 31 */      MCD::OPC_CheckField, 8, 3, 0, 68, 0, 0, // Skip to: 106
/* 38 */      MCD::OPC_Decode, 166, 2, 45, // Opcode: ADDI48
/* 42 */      MCD::OPC_FilterValue, 39, 11, 0, 0, // Skip to: 58
/* 47 */      MCD::OPC_CheckField, 8, 3, 4, 52, 0, 0, // Skip to: 106
/* 54 */      MCD::OPC_Decode, 208, 2, 46, // Opcode: CAS_G
/* 58 */      MCD::OPC_FilterValue, 47, 11, 0, 0, // Skip to: 74
/* 63 */      MCD::OPC_CheckField, 8, 3, 0, 36, 0, 0, // Skip to: 106
/* 70 */      MCD::OPC_Decode, 198, 4, 47, // Opcode: MOVI48
/* 74 */      MCD::OPC_FilterValue, 103, 11, 0, 0, // Skip to: 90
/* 79 */      MCD::OPC_CheckField, 8, 3, 4, 20, 0, 0, // Skip to: 106
/* 86 */      MCD::OPC_Decode, 209, 2, 46, // Opcode: CAS_S
/* 90 */      MCD::OPC_FilterValue, 123, 11, 0, 0, // Skip to: 106
/* 95 */      MCD::OPC_CheckField, 10, 6, 0, 4, 0, 0, // Skip to: 106
/* 102 */     MCD::OPC_Decode, 219, 4, 48, // Opcode: PMOV_IMM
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

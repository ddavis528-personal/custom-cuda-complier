//===-- CCVAsmBackend.cpp -------------------------------------------------===//
//
// Minimal: enough to emit an object file. No relaxation yet -- the 48-bit
// siblings of §3 are chosen at selection time rather than by relaxing a short
// form, and branch ranges (±2 MB for `bra`) have not yet bound on anything.
//
//===----------------------------------------------------------------------===//

#include "CCVFixupKinds.h"
#include "llvm/MC/MCInst.h"
#include "CCVMCTargetDesc.h"
#include "llvm/MC/MCAsmBackend.h"
#include "llvm/MC/MCFixupKindInfo.h"
#include "llvm/MC/MCAssembler.h"
#include "llvm/MC/MCContext.h"
#include "llvm/MC/MCELFObjectWriter.h"
#include "llvm/MC/MCObjectWriter.h"
#include "llvm/MC/MCSubtargetInfo.h"
#include "llvm/MC/MCValue.h"
#include "llvm/MC/TargetRegistry.h"

using namespace llvm;

/// are 16-bit granular. LLVM computes a PC-relative fixup value relative to the
/// fixup location, which is the start of the instruction, so the instruction's
/// own size comes off before the halfword division.
static int64_t branchDisplacement(uint64_t Value, unsigned InstrSize) {
  return (int64_t(Value) - int64_t(InstrSize)) / 2;
}

namespace {

class CCVAsmBackend : public MCAsmBackend {
public:
  CCVAsmBackend() : MCAsmBackend(llvm::endianness::little) {}

  unsigned getNumFixupKinds() const override {
    return CCV::NumTargetFixupKinds;
  }

  const MCFixupKindInfo &getFixupKindInfo(MCFixupKind Kind) const override {
    // Offsets and widths here describe the *contiguous* case; bra.pred's field
    // is split and is scattered by hand in applyFixup, so its entry only has to
    // carry the PC-relative flag.
    static const MCFixupKindInfo Infos[CCV::NumTargetFixupKinds] = {
        // name                    offset  size  flags
        {"fixup_ccv_bra21",        11,     21,   MCFixupKindInfo::FKF_IsPCRel},
        {"fixup_ccv_brapred18",    0,      32,   MCFixupKindInfo::FKF_IsPCRel},
        {"fixup_ccv_call17",       15,     17,   MCFixupKindInfo::FKF_IsPCRel},
        {"fixup_ccv_bra8",          8,      8,   MCFixupKindInfo::FKF_IsPCRel},
        {"fixup_ccv_abs17",        15,     17,   0},
    };
    if (Kind < FirstTargetFixupKind)
      return MCAsmBackend::getFixupKindInfo(Kind);
    return Infos[Kind - FirstTargetFixupKind];
  }

  void applyFixup(const MCAssembler &, const MCFixup &Fixup,
                  const MCValue &Target, MutableArrayRef<char> Data,
                  uint64_t Value, bool IsResolved,
                  const MCSubtargetInfo *) const override;

  /// §3 gives bra.short ±256 bytes. Whether a branch fits is a property of the
  /// final layout, not of the IR, so the selector emits the 16-bit form
  /// optimistically and this grows it when it turns out not to reach.
  bool mayNeedRelaxation(const MCInst &Inst, const MCSubtargetInfo &)
      const override {
    return Inst.getOpcode() == CCV::C_BRA;
  }

  bool fixupNeedsRelaxation(const MCFixup &Fixup, uint64_t Value,
                            const MCRelaxableFragment *,
                            const MCAsmLayout &) const override {
    if (Fixup.getKind() != CCV::fixup_ccv_bra8)
      return false;
    return !isInt<8>(branchDisplacement(Value, /*InstrSize=*/2));
  }

  void relaxInstruction(MCInst &Inst,
                        const MCSubtargetInfo &) const override {
    assert(Inst.getOpcode() == CCV::C_BRA && "nothing else relaxes");
    Inst.setOpcode(CCV::BRA);   // same single operand, 16 bits -> 32
  }

  bool writeNopData(raw_ostream &OS, uint64_t Count,
                    const MCSubtargetInfo *) const override {
    // Instruction length is 16-bit granular (§2), so padding is whole
    // halfwords. A zero halfword decodes as a 32-bit form, so pad with the
    // compressed encoding of a value that is at least well-formed.
    if (Count % 2 != 0)
      return false;
    for (uint64_t I = 0; I != Count; I += 2)
      OS.write("\x02\x00", 2); // class=10 (Format K), opcode 0
    return true;
  }
};

/// §3: branch offsets are measured from the instruction *after* the branch and

static void write32le(MutableArrayRef<char> Data, uint64_t Off, uint32_t V) {
  for (unsigned I = 0; I != 4; ++I)
    Data[Off + I] = char((V >> (8 * I)) & 0xff);
}
static uint32_t read32le(MutableArrayRef<char> Data, uint64_t Off) {
  uint32_t V = 0;
  for (unsigned I = 0; I != 4; ++I)
    V |= uint32_t(uint8_t(Data[Off + I])) << (8 * I);
  return V;
}

class CCVELFObjectWriter : public MCELFObjectTargetWriter {
public:
  CCVELFObjectWriter()
      : MCELFObjectTargetWriter(/*Is64Bit=*/true, /*OSABI=*/0,
                                ELF::EM_NONE, /*HasRelocationAddend=*/true) {}
  unsigned getRelocType(MCContext &, const MCValue &, const MCFixup &,
                        bool) const override {
    return 0;
  }
};

void CCVAsmBackend::applyFixup(const MCAssembler &, const MCFixup &Fixup,
                               const MCValue &, MutableArrayRef<char> Data,
                               uint64_t Value, bool IsResolved,
                               const MCSubtargetInfo *) const {
  if (!Value)
    return;
  const unsigned Kind = Fixup.getKind();
  const uint64_t Off = Fixup.getOffset();

  // bra.short is the one branch on a 16-bit instruction, so its displacement
  // is measured from a different instruction size and it patches a halfword.
  if (Kind == CCV::fixup_ccv_bra8) {
    const int64_t D8 = branchDisplacement(Value, /*InstrSize=*/2);
    if (!isInt<8>(D8))
      report_fatal_error("CCV: bra.short target out of range -- relaxation "
                         "should have grown this to Format E's bra");
    Data[Off + 1] = char(uint8_t(D8));      // payload is [15:8]
    return;
  }

  // A 32-bit datum: .ccv_kinfo's kernel entries, each a distance within
  // .text, which the image's layout fixes with no relocation (CP-85).
  if (Kind == FK_Data_4) {
    if (!IsResolved || !isUInt<32>(Value))
      report_fatal_error("CCV: a 32-bit datum is not resolved within the image");
    write32le(Data, Off, uint32_t(Value));
    return;
  }

  if (Kind == CCV::fixup_ccv_abs17) {
    if (!IsResolved || !isUInt<17>(Value))
      report_fatal_error("CCV: a function's code address does not fit movi's "
                         "17-bit immediate, or is not resolved within the image");
    write32le(Data, Off, read32le(Data, Off) | uint32_t(Value) << 15);
    return;
  }

  // Every other branch fixup in §3 sits on a 32-bit instruction.
  const int64_t D = branchDisplacement(Value, /*InstrSize=*/4);
  uint32_t Word = read32le(Data, Off);

  switch (Kind) {
  case CCV::fixup_ccv_bra21:
    if (!isInt<21>(D))
      report_fatal_error("CCV: bra target out of range (±2 MB, §3 Format E)");
    Word |= uint32_t(D & 0x1fffff) << 11;
    break;

  case CCV::fixup_ccv_brapred18: {
    // Split around the predicate qualifier, which stays at [29:27]: low 16
    // bits at [26:11], high 2 at [31:30]. Same technique as Format D′ (O-10).
    if (!isInt<18>(D))
      report_fatal_error("CCV: bra.pred target out of range (±256 KB, §3)");
    uint32_t U = uint32_t(D) & 0x3ffff;
    Word |= (U & 0xffff) << 11;
    Word |= ((U >> 16) & 0x3) << 30;
    break;
  }

  case CCV::fixup_ccv_call17:
    if (!isInt<17>(D))
      report_fatal_error("CCV: call target out of range (±128 KB, §3)");
    Word |= uint32_t(D & 0x1ffff) << 15;
    break;

  default:
    report_fatal_error("CCV: unknown fixup kind");
  }
  write32le(Data, Off, Word);
}

} // namespace

namespace {
class CCVAsmBackendWithWriter : public CCVAsmBackend {
public:
  std::unique_ptr<MCObjectTargetWriter>
  createObjectTargetWriter() const override {
    return std::make_unique<CCVELFObjectWriter>();
  }
};
} // namespace

MCAsmBackend *llvm::createCCVAsmBackend(const Target &, const MCSubtargetInfo &,
                                        const MCRegisterInfo &,
                                        const MCTargetOptions &) {
  return new CCVAsmBackendWithWriter();
}

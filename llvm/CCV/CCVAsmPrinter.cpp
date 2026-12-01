//===-- CCVAsmPrinter.cpp -------------------------------------------------===//
#include "CCVSubtarget.h"
#include "CCVTargetMachine.h"
#include "MCTargetDesc/CCVMCTargetDesc.h"
#include "TargetInfo/CCVTargetInfo.h"
#include "llvm/CodeGen/AsmPrinter.h"
#include "CCVFrameLowering.h"
#include "llvm/ADT/SetVector.h"
#include "llvm/BinaryFormat/ELF.h"
#include "llvm/CodeGen/MachineFunction.h"
#include "llvm/MC/MCContext.h"
#include "llvm/MC/MCExpr.h"
#include "llvm/MC/MCInst.h"
#include "llvm/MC/MCSectionELF.h"
#include "llvm/MC/MCStreamer.h"
#include "llvm/MC/TargetRegistry.h"
#include "llvm/Target/TargetLoweringObjectFile.h"
#include "llvm/IR/InstrTypes.h"
#include "llvm/IR/Module.h"
#include "llvm/Support/CommandLine.h"

using namespace llvm;

// Where the image is loaded, for a function's code address as a value: the low
// 32 bits of its PC (ISA v1.8 §3 Format E), a link-time constant against the
// load address (AR-22). Must match ccv-sim's -code-base default and ccv-as's
// @label.
static cl::opt<uint64_t> CodeBase("ccv-code-base", cl::init(0x1000),
                                  cl::desc("the image's load address, for "
                                           "function pointers"));

// Mutation control for tools/check-kinfo.sh: a kernel's barrier count is only
// the IDs its own code names, not those its calls do.
static cl::opt<bool> TestBarNoReach(
    "ccv-test-kinfo-barriers-no-reach", cl::init(false), cl::Hidden,
    cl::desc("count only a kernel's own barrier IDs, to test that it is "
             "caught"));

namespace {
class CCVAsmPrinter : public AsmPrinter {
public:
  CCVAsmPrinter(TargetMachine &TM, std::unique_ptr<MCStreamer> Streamer)
      : AsmPrinter(TM, std::move(Streamer)) {}

  StringRef getPassName() const override { return "CCV Assembly Printer"; }
  void emitInstruction(const MachineInstr *MI) override;
  void emitStartOfAsmFile(Module &M) override;
  void emitFunctionBodyEnd() override;
  void emitEndOfAsmFile(Module &M) override;

private:
  /// Per function, one past the highest barrier ID its code names (0 for
  /// none): what .ccv_kinfo's barrier count is made from.
  DenseMap<const Function *, unsigned> BarriersNamed;
  /// The start of .text, which is image offset 0: a code address is its
  /// distance from here plus the load address, which the assembler resolves
  /// with no relocation. Made only for a module with function pointers, so
  /// every other listing is unchanged.
  MCSymbol *TextStart = nullptr;
};
} // namespace

void CCVAsmPrinter::emitInstruction(const MachineInstr *MI) {
  MCInst Inst;
  Inst.setOpcode(MI->getOpcode());
  for (const MachineOperand &MO : MI->operands()) {
    switch (MO.getType()) {
    case MachineOperand::MO_Register:
      if (MO.isImplicit())
        continue;
      Inst.addOperand(MCOperand::createReg(MO.getReg()));
      break;
    case MachineOperand::MO_Immediate:
      Inst.addOperand(MCOperand::createImm(MO.getImm()));
      break;
    case MachineOperand::MO_MachineBasicBlock:
      Inst.addOperand(MCOperand::createExpr(
          MCSymbolRefExpr::create(MO.getMBB()->getSymbol(), OutContext)));
      break;
    case MachineOperand::MO_GlobalAddress: { // a call's target (F-21)
      const MCExpr *E = MCSymbolRefExpr::create(getSymbol(MO.getGlobal()), OutContext);
      if (MO.getTargetFlags() == CCVII::MO_CODEADDR) {
        if (!TextStart)
          report_fatal_error("CCV: a code address with no image start to "
                             "measure it from");
        E = MCBinaryExpr::createAdd(
            MCBinaryExpr::createSub(
                E, MCSymbolRefExpr::create(TextStart, OutContext), OutContext),
            MCConstantExpr::create(int64_t(CodeBase & 0xffffffff), OutContext),
            OutContext);
      }
      Inst.addOperand(MCOperand::createExpr(E));
      break;
    }
    case MachineOperand::MO_MCSymbol:        // an indirect call's stub
      Inst.addOperand(MCOperand::createExpr(
          MCSymbolRefExpr::create(MO.getMCSymbol(), OutContext)));
      break;
    case MachineOperand::MO_RegisterMask:    // a call's clobbers: codegen only
      continue;
    default:
      report_fatal_error("CCV: unhandled machine operand in asm printing");
    }
  }
  EmitToStreamer(*OutStreamer, Inst);
}

void CCVAsmPrinter::emitStartOfAsmFile(Module &M) {
  // Every module with code: .ccv_kinfo measures each kernel's entry from it.
  if (all_of(M, [](const Function &F) { return F.isDeclaration(); }))
    return;
  OutStreamer->switchSection(getObjFileLowering().getTextSection());
  TextStart = OutContext.getOrCreateSymbol(".Lccv_text");
  OutStreamer->emitLabel(TextStart);
}

/// An indirect call's stub (calling-convention.md §4): `call R14` lands here
/// with the target in R7, and `ret r7` jumps to it, leaving the link the call
/// wrote for the target to return through.
void CCVAsmPrinter::emitFunctionBodyEnd() {
  unsigned &Named = BarriersNamed[&MF->getFunction()];
  for (const MachineBasicBlock &MBB : *MF)
    for (const MachineInstr &MI : MBB) {
      int64_t Id;
      switch (MI.getOpcode()) {
      case CCV::BAR_INIT:       Id = MI.getOperand(0).getImm(); break;
      case CCV::BAR_WAIT_PHASE: Id = MI.getOperand(1).getImm(); break;
      // Format K: the 6-bit barrier ID is the payload's low bits.
      case CCV::C_BAR_ARRIVE:
      case CCV::C_BAR_WAIT:     Id = MI.getOperand(0).getImm() & 0x3f; break;
      default:                  continue;
      }
      Named = std::max(Named, unsigned(Id) + 1);
    }

  MCSymbol *Stub =
      OutContext.lookupSymbol(".Lccv_icall_" + MF->getName());
  if (!Stub)
    return;
  OutStreamer->emitLabel(Stub);
  MCInst Ret;
  Ret.setOpcode(CCV::C_RET);
  Ret.addOperand(MCOperand::createImm(  // rs is [15:12], the payload's high nibble
      MF->getSubtarget().getRegisterInfo()->getEncodingValue(CCV::R7) << 4));
  EmitToStreamer(*OutStreamer, Ret);
}

/// .ccv_kinfo (WA-1, CP-85): what the host needs to admit each kernel, which
/// it copies into RAU's grid descriptor. Little-endian, version 1:
///
///   header  u16 version (1), u16 entry size (12), u32 kernel count
///   entry   u32 the kernel's entry, as an offset into .text
///           u32 its .shared bytes, rounded up to RAU's 128-byte granule
///           u8  its barrier count: one past the highest barrier ID it, or
///               anything it calls, names (0 for none; IDs are immediates
///               below 16, CCVCheckIR)
///           u8[3] zero
///
/// A reader takes entries entry-size bytes apart, so a later version can add
/// fields after these without moving them. A kernel that reaches an indirect
/// call is given the module's widest need, since the call could reach any
/// function.
void CCVAsmPrinter::emitEndOfAsmFile(Module &M) {
  if (!TextStart)
    return;
  SmallVector<const Function *, 4> Kernels;
  for (const Function &F : M)
    if (!F.isDeclaration() && ccvIsKernel(F))
      Kernels.push_back(&F);
  unsigned Widest = 0;
  for (auto &[F, N] : BarriersNamed)
    Widest = std::max(Widest, N);

  constexpr unsigned Version = 1, EntrySize = 12, Granule = 128;
  OutStreamer->switchSection(
      OutContext.getELFSection(".ccv_kinfo", ELF::SHT_PROGBITS, ELF::SHF_ALLOC));
  OutStreamer->emitValueToAlignment(Align(4));
  OutStreamer->emitIntValue(Version, 2);
  OutStreamer->emitIntValue(EntrySize, 2);
  OutStreamer->emitIntValue(Kernels.size(), 4);
  for (const Function *K : Kernels) {
    unsigned Barriers = 0;
    SmallSetVector<const Function *, 16> Reach;
    Reach.insert(K);
    for (unsigned I = 0; I != Reach.size(); ++I) {
      Barriers = std::max(Barriers, BarriersNamed.lookup(Reach[I]));
      for (const BasicBlock &BB : *Reach[I])
        for (const Instruction &Inst : BB)
          if (const auto *CB = dyn_cast<CallBase>(&Inst); CB && !CB->isInlineAsm()) {
            const Function *Callee = CB->getCalledFunction();
            if (!Callee)
              Barriers = Widest;
            else if (!Callee->isDeclaration() && !TestBarNoReach)
              Reach.insert(Callee);
          }
    }
    uint64_t Shared = 0;
    if (K->hasFnAttribute("ccv-shared-bytes"))
      K->getFnAttribute("ccv-shared-bytes").getValueAsString().getAsInteger(10, Shared);
    OutStreamer->emitValue(
        MCBinaryExpr::createSub(MCSymbolRefExpr::create(getSymbol(K), OutContext),
                                MCSymbolRefExpr::create(TextStart, OutContext),
                                OutContext),
        4);
    OutStreamer->emitIntValue(alignTo(Shared, Granule), 4);
    OutStreamer->emitIntValue(Barriers, 1);
    OutStreamer->emitZeros(3);
  }
}

extern "C" void LLVMInitializeCCVAsmPrinter() {
  RegisterAsmPrinter<CCVAsmPrinter> X(getTheCCVTarget());
}

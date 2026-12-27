//===-- CCVInstrInfo.cpp --------------------------------------------------===//
#include "CCVInstrInfo.h"
#include "CCVFrameLowering.h"
#include "MCTargetDesc/CCVMCTargetDesc.h"
#include "llvm/CodeGen/LiveIntervals.h"
#include "llvm/CodeGen/LiveVariables.h"
#include "llvm/CodeGen/MachineFrameInfo.h"
#include "llvm/CodeGen/MachineInstrBuilder.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/ErrorHandling.h"

#define GET_INSTRINFO_CTOR_DTOR
#include "CCVGenInstrInfo.inc"

using namespace llvm;

// F-228's control: predicate spill slots stay in the default stack ID, so
// StackSlotColoring may share one with a GPR's spill slot, as before F-228.
static cl::opt<bool> TestPredSlotSharing(
    "ccv-test-pred-slot-sharing", cl::init(false), cl::Hidden,
    cl::desc("let a predicate's spill slot share a GPR's (before F-228)"));

/// F-228: a predicate's spill slot is warp-scoped storage -- st.pred writes
/// lane 0's cell with the whole warp's bits, merged on the issue mask (O-63)
/// -- and a GPR's is per-lane. StackSlotColoring shares slots whose live
/// ranges are disjoint in the CFG, but under divergence a lane group outside
/// the predicate's range may be inside the GPR's at the same time, so the
/// predicate store overwrites lane 0's spilled GPR. Predicate slots get a
/// stack ID of their own, which StackSlotColoring colors apart; sharing among
/// them is safe, the merge making each lane's bit its own. The ID is put back
/// to the default before the frame is laid out (CCVFrameLowering).
static void markPredSlot(MachineBasicBlock &MBB, int FrameIndex) {
  if (TestPredSlotSharing)
    return;
  MachineFrameInfo &MFI = MBB.getParent()->getFrameInfo();
  if (MFI.isSpillSlotObjectIndex(FrameIndex))
    MFI.setStackID(FrameIndex, CCVPredSpillStackID);
}

/// Spill and reload. The frame pointer holds this thread's `.local` WINDOW
/// index (O-30), so the frame offset is the whole address computation -- one
/// base+offset instruction, no index register, and the frame costs one
/// reserved GPR rather than two.
///
/// A predicate spills through `ld.pred`/`st.pred` (O-19), which is what those
/// instructions were added for in v1.3: F-2 found there was no way to get a
/// predicate into memory at all, and without one the allocator cannot spill a
/// predicate even in principle.
void CCVInstrInfo::storeRegToStackSlot(MachineBasicBlock &MBB,
                                       MachineBasicBlock::iterator MI,
                                       Register SrcReg, bool isKill,
                                       int FrameIndex,
                                       const TargetRegisterClass *RC,
                                       const TargetRegisterInfo *,
                                       Register) const {
  DebugLoc DL = MI != MBB.end() ? MI->getDebugLoc() : DebugLoc();
  if (RC->getID() == CCV::PRRegClassID) {
    // §3: [14:11] is a 4-bit predicate MASK, not a register number, so the
    // register is not known until allocation is done; CCVExpandPseudos makes
    // the mask and the positional displacement from it.
    markPredSlot(MBB, FrameIndex);
    BuildMI(MBB, MI, DL, get(CCV::PSEUDO_ST_PRED))
        .addReg(SrcReg, getKillRegState(isKill))
        .addFrameIndex(FrameIndex)
        .addImm(0);
    return;
  }
  BuildMI(MBB, MI, DL, get(CCV::ST_GLOBAL))
      .addReg(SrcReg, getKillRegState(isKill))
      .addFrameIndex(FrameIndex)
      .addImm(0);
}

void CCVInstrInfo::loadRegFromStackSlot(MachineBasicBlock &MBB,
                                        MachineBasicBlock::iterator MI,
                                        Register DestReg, int FrameIndex,
                                        const TargetRegisterClass *RC,
                                        const TargetRegisterInfo *,
                                        Register) const {
  DebugLoc DL = MI != MBB.end() ? MI->getDebugLoc() : DebugLoc();
  if (RC->getID() == CCV::PRRegClassID) {
    markPredSlot(MBB, FrameIndex);
    BuildMI(MBB, MI, DL, get(CCV::PSEUDO_LD_PRED), DestReg)
        .addFrameIndex(FrameIndex)
        .addImm(0);
    return;
  }
  BuildMI(MBB, MI, DL, get(CCV::LD_GLOBAL), DestReg)
      .addFrameIndex(FrameIndex)
      .addImm(0);
}

/// §1: a predicate is 32 bits, one per lane, in a register file of its own
/// (invariant 5). `regOf` and the encoding both number P0-P3 from zero, so a
/// predicate copy emitted as a GPR move is not a type error anywhere -- it
/// assembles, disassembles and executes, and silently clobbers R0-R3.
static bool isPred(MCRegister R) { return R >= CCV::P0 && R <= CCV::P3; }

// MaskUniform's lane-0 forms (O-33) name p3 in a qualifier immediate, as
// the hardware encodes it, and carry no use of it: P3 is reserved and written
// once, by the `pmov p3, 1` MaskUniform puts at the top of the entry block. An
// implicit use on each would change what the default pipeline's passes may
// move (MachineLICM, sinking), so the write is a scheduling boundary instead:
// it bounds only the schedulers, both off by default (PF-73 (4)). Without it
// the post-RA scheduler hoisted `@p3 ld.global` above the write
// (pathtrace-prod, CP-138).
bool CCVInstrInfo::isSchedulingBoundary(const MachineInstr &MI,
                                        const MachineBasicBlock *MBB,
                                        const MachineFunction &MF) const {
  if (MI.getOpcode() == CCV::PMOV_IMM && MI.getOperand(0).isReg() &&
      MI.getOperand(0).getReg() == CCV::P3 && !CCVP3Unbounded)
    return true;
  return TargetInstrInfo::isSchedulingBoundary(MI, MBB, MF);
}

void CCVInstrInfo::copyPhysReg(MachineBasicBlock &MBB,
                               MachineBasicBlock::iterator MI,
                               const DebugLoc &DL, MCRegister DestReg,
                               MCRegister SrcReg, bool KillSrc) const {
  if (isPred(DestReg) != isPred(SrcReg))
    report_fatal_error("CCV: no copy between a GPR and a predicate -- they are "
                       "separate files (invariant 5); use ballot/unballot");

  if (isPred(DestReg)) {
    // O-20's predicate logic gives a copy for free: `por pd, ps, ps` is ps.
    // 16 bits, no new opcode point, and it reads the source twice rather than
    // needing a dedicated move.
    auto qual = [](MCRegister R) { return unsigned(R - CCV::P0); };
    // The qualifiers name ps, so ps goes on as an implicit use: without it
    // nothing after allocation sees the copy read it (CCVRegisterInfo's
    // predicate spills, CP-138).
    auto B = BuildMI(MBB, MI, DL, get(CCV::POR), DestReg)
                 .addImm(qual(SrcReg))
                 .addImm(qual(SrcReg));
    if (!CCVPredBare)
      B.addReg(SrcReg, RegState::Implicit | getKillRegState(KillSrc));
    return;
  }

  // The compressed mov is 16 bits (§3, Format K). Between registers of one
  // width it is a rename-time no-op. Across widths, as a narrow kernel's
  // copies between its 16- and 32-bit registers are (F-200), it executes as
  // an operation: rs's element, zero-extended or truncated to rd's (O-82).
  BuildMI(MBB, MI, DL, get(CCV::C_MOV), DestReg)
      .addReg(SrcReg, getKillRegState(KillSrc));
}

// A condition is {guard predicate register, negate bit} -- the two halves of
// the qualifier at §3's [29:27].
static bool isCondBranch(const MachineInstr &MI) {
  return MI.getOpcode() == CCV::PSEUDO_BRA_PRED;
}
/// Both lengths. The selector emits the 16-bit `bra.short` and the assembler
/// relaxes it to Format E's 32-bit `bra` when the target does not reach
/// (F-28) -- but that decision belongs to layout, so at this level they are
/// one operation and every hook below has to accept either. Recognising only
/// `BRA` here is not a missed optimisation: the branch folder stops working,
/// and the dead fall-through branch F-26 removed comes straight back.
static bool isUncondBranch(const MachineInstr &MI) {
  return MI.getOpcode() == CCV::BRA || MI.getOpcode() == CCV::C_BRA;
}

bool CCVInstrInfo::analyzeBranch(MachineBasicBlock &MBB,
                                 MachineBasicBlock *&TBB,
                                 MachineBasicBlock *&FBB,
                                 SmallVectorImpl<MachineOperand> &Cond,
                                 bool AllowModify) const {
  TBB = FBB = nullptr;
  Cond.clear();

  MachineBasicBlock::iterator I = MBB.getLastNonDebugInstr();
  if (I == MBB.end() || !isUnpredicatedTerminator(*I))
    return false;

  MachineBasicBlock::iterator FirstTerm = I;
  unsigned NumTerm = 0;
  while (I != MBB.begin() && isUnpredicatedTerminator(*std::prev(I))) {
    --I;
    ++NumTerm;
  }
  FirstTerm = I;
  (void)NumTerm;

  MachineInstr &Last = *MBB.getLastNonDebugInstr();

  // Anything that is not a branch we understand -- `exit`, for instance --
  // means the block cannot be analyzed.
  for (auto J = FirstTerm; J != MBB.end(); ++J)
    if (!J->isDebugInstr() && !isCondBranch(*J) && !isUncondBranch(*J))
      return true;

  if (FirstTerm == std::prev(MBB.end())) {
    if (isUncondBranch(Last)) {
      TBB = Last.getOperand(0).getMBB();
      return false;
    }
    if (isCondBranch(Last)) {
      TBB = Last.getOperand(2).getMBB();
      Cond.push_back(Last.getOperand(0));   // guard register
      Cond.push_back(Last.getOperand(1));   // negate bit
      return false;
    }
    return true;
  }

  // Two terminators: conditional then unconditional.
  MachineInstr &First = *FirstTerm;
  if (isCondBranch(First) && isUncondBranch(Last)) {
    TBB = First.getOperand(2).getMBB();
    Cond.push_back(First.getOperand(0));
    Cond.push_back(First.getOperand(1));
    FBB = Last.getOperand(0).getMBB();
    return false;
  }
  return true;
}

unsigned CCVInstrInfo::removeBranch(MachineBasicBlock &MBB,
                                    int *BytesRemoved) const {
  if (BytesRemoved)
    *BytesRemoved = 0;
  unsigned Count = 0;
  MachineBasicBlock::iterator I = MBB.end();
  while (I != MBB.begin()) {
    --I;
    if (I->isDebugInstr())
      continue;
    if (!isCondBranch(*I) && !isUncondBranch(*I))
      break;
    if (BytesRemoved)
      *BytesRemoved += getInstSizeInBytes(*I);
    I = MBB.erase(I);
    I = MBB.end();
    ++Count;
  }
  return Count;
}

unsigned CCVInstrInfo::insertBranch(MachineBasicBlock &MBB,
                                    MachineBasicBlock *TBB,
                                    MachineBasicBlock *FBB,
                                    ArrayRef<MachineOperand> Cond,
                                    const DebugLoc &DL, int *BytesAdded) const {
  if (BytesAdded)
    *BytesAdded = 0;
  assert(TBB && "insertBranch needs a destination");
  assert((Cond.size() == 2 || Cond.empty()) &&
         "condition is {guard, negate}");

  if (Cond.empty()) {
    BuildMI(&MBB, DL, get(CCV::C_BRA)).addMBB(TBB);
    return 1;
  }

  BuildMI(&MBB, DL, get(CCV::PSEUDO_BRA_PRED))
      .add(Cond[0])
      .add(Cond[1])
      .addMBB(TBB);
  if (!FBB)
    return 1;
  BuildMI(&MBB, DL, get(CCV::C_BRA)).addMBB(FBB);
  return 2;
}

bool CCVInstrInfo::reverseBranchCondition(
    SmallVectorImpl<MachineOperand> &Cond) const {
  assert(Cond.size() == 2 && "condition is {guard, negate}");
  // The qualifier carries a negate bit (§1), so inverting a branch costs
  // nothing -- no extra instruction, no extra predicate.
  Cond[1].setImm(Cond[1].getImm() ? 0 : 1);
  return false;
}

//===----------------------------------------------------------------------===//
// PF-73 (1): two-address copies.
//===----------------------------------------------------------------------===//

cl::opt<bool> llvm::CCVPredBare(
    "ccv-pred-bare", cl::init(false), cl::Hidden,
    cl::desc("negative control (CP-138): predicate spills, reloads and copies "
             "without their implicit register operand"));

cl::opt<bool> llvm::CCVP3Unbounded(
    "ccv-p3-unbounded", cl::init(false), cl::Hidden,
    cl::desc("negative control (CP-138): the lane-0 mask's pmov p3 is no "
             "scheduling boundary"));

cl::opt<bool> llvm::CCVOptBase(
    "ccv-opt-base", cl::init(false), cl::Hidden,
    cl::desc("turn every PF-73 optimization off: the code before PF-73"));

static cl::opt<bool> ThreeAddr(
    "ccv-three-addr", cl::init(true), cl::Hidden,
    cl::desc("PF-73 (1): commute or convert a two-address form, and a select, "
             "whose tied source stays live, rather than copy it"));

// On since the reconvergence layout (AR 623): before it, the select's form
// moved the issue count of the per-lane divergent kernels by tens of percent
// either way, through block layout and lowest-PC-first reconvergence rather
// than through the select itself (pathtrace-spp1 +58% with it, CP-124). With
// post-dominators above their regions it gains on every kernel it changes
// (pathtrace -3.5%, pathtrace-spp1 -3.1% against the layout alone).
static cl::opt<bool> ThreeAddrSel(
    "ccv-three-addr-sel", cl::init(true), cl::Hidden,
    cl::desc("PF-73 (1): a select whose false arm stays live becomes sel"));

//===----------------------------------------------------------------------===//
// PF-73 (2): constants.
//===----------------------------------------------------------------------===//

// A .shared object's address is its offset (CCVLowerShared), so an access at
// a constant index has a constant address, and an unrolled loop over a
// .shared array (gemv's xs[k]) gave each access a movi of its own, which
// LICM then hoisted into a register apiece. Off, as before PF-73.
cl::opt<bool> llvm::CCVSharedZeroBase(
    "ccv-shared-zero-base", cl::init(true), cl::Hidden,
    cl::desc("PF-73 (2): a constant .shared address is a displacement from "
             "one zero register"));
cl::opt<bool> llvm::CCVBranchNegate(
    "ccv-branch-negate", cl::init(true), cl::Hidden,
    cl::desc("PF-73 (2): a branch on an inverted predicate is the predicate "
             "with the negate bit, not a pxor and the branch"));

static unsigned threeAddrTwin(unsigned Opc) {
  switch (Opc) {
  case CCV::C_FADD: return CCV::FADD;
  case CCV::C_FMUL: return CCV::FMUL;
  case CCV::C_FMIN: return CCV::FMIN;
  case CCV::C_FMAX: return CCV::FMAX;
  case CCV::C_SHLI: return CCV::SHLI;
  case CCV::C_SHRI: return CCV::SHRI;
  case CCV::C_SRAI: return CCV::SRAI;
  case CCV::PSEUDO_PMOV: return CCV::PSEUDO_SEL;
  default: return 0;
  }
}

/// isCommutable is set only on the PF-73 float forms; with the optimization
/// off they do not commute, as before it.
bool CCVInstrInfo::findCommutedOpIndices(const MachineInstr &MI,
                                         unsigned &SrcOpIdx1,
                                         unsigned &SrcOpIdx2) const {
  if (threeAddrTwin(MI.getOpcode()) && !ccvOptOn(ThreeAddr))
    return false;
  return TargetInstrInfo::findCommutedOpIndices(MI, SrcOpIdx1, SrcOpIdx2);
}

/// The two-address pass calls this when the tied source is live past MI, where
/// it would otherwise copy the source. Every compressed form ISel picks
/// outright has a three-address twin, and a select whose false arm stays live
/// becomes `sel`. The twin is never compressed afterwards: its destination
/// differs from its source, since the source is still live.
MachineInstr *CCVInstrInfo::convertToThreeAddress(MachineInstr &MI,
                                                  LiveVariables *LV,
                                                  LiveIntervals *LIS) const {
  unsigned Twin = threeAddrTwin(MI.getOpcode());
  if (!Twin || !ccvOptOn(ThreeAddr))
    return nullptr;
  if (MI.getOpcode() == CCV::PSEUDO_PMOV && !ccvOptOn(ThreeAddrSel))
    return nullptr;
  auto use = [](const MachineOperand &MO, bool Kill = true) {
    return MachineOperand::CreateReg(MO.getReg(), false, false,
                                     Kill && MO.isKill(), false, MO.isUndef());
  };
  const MachineOperand &Dst = MI.getOperand(0);
  MachineInstrBuilder B =
      BuildMI(*MI.getParent(), MI, MI.getDebugLoc(), get(Twin))
          .addReg(Dst.getReg(), RegState::Define | getDeadRegState(Dst.isDead()));
  switch (MI.getOpcode()) {
  case CCV::PSEUDO_PMOV: // rd, false, cond, a -> rd, cond, a, false
    B.add(use(MI.getOperand(2))).add(use(MI.getOperand(3)))
        .add(use(MI.getOperand(1)));
    break;
  case CCV::C_SHLI: case CCV::C_SHRI: case CCV::C_SRAI: // rd, rs, imm
    B.add(use(MI.getOperand(1))).addImm(MI.getOperand(2).getImm());
    break;
  default: // rd, a, b -> rd, a, b, a (rs2 unread, as the selected forms tie it)
    B.add(use(MI.getOperand(1))).add(use(MI.getOperand(2)))
        .add(use(MI.getOperand(1), /*Kill=*/false));
    break;
  }
  MachineInstr *NewMI = B;
  if (LV)
    for (const MachineOperand &MO : MI.operands())
      if (MO.isReg() && MO.getReg().isVirtual() && (MO.isKill() || MO.isDead()))
        LV->replaceKillInstruction(MO.getReg(), MI, *NewMI);
  if (LIS)
    LIS->ReplaceMachineInstrInMaps(MI, *NewMI);
  return NewMI;
}

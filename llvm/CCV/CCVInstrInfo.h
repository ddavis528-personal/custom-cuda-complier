//===-- CCVInstrInfo.h ------------------------------------------*- C++ -*-===//
#ifndef CCV_CCVINSTRINFO_H
#define CCV_CCVINSTRINFO_H

#include "CCVRegisterInfo.h"
#include "MCTargetDesc/CCVMCTargetDesc.h"
#include "llvm/CodeGen/TargetInstrInfo.h"
#include "llvm/Support/CommandLine.h"

#define GET_INSTRINFO_HEADER
#include "CCVGenInstrInfo.inc"

namespace llvm {

/// PF-73: -ccv-opt-base turns every PF-73 optimization off, giving the code
/// as it was before PF-73. export-kernels.py builds each bench's -base twin
/// with it, and the gate holds those twins to the pre-PF-73 release's images.
extern cl::opt<bool> CCVOptBase;
/// True when the PF-73 optimization behind \p Flag is on.
inline bool ccvOptOn(const cl::opt<bool> &Flag) { return Flag && !CCVOptBase; }
/// PF-73 (2): a constant .shared address is a displacement from one zero
/// register (CCVInstrPatterns.td), rather than a movi of its own.
extern cl::opt<bool> CCVSharedZeroBase;
/// PF-73 (2): a branch on an inverted predicate sets the qualifier's negate
/// bit rather than inverting the predicate first (CCVISelDAGToDAG.cpp).
extern cl::opt<bool> CCVBranchNegate;
/// CP-138's negative control only: build a predicate spill, reload and copy
/// without the implicit operand that names the predicate its mask encodes
/// (tools/check-sched.sh holds the verifier to rejecting it).
extern cl::opt<bool> CCVPredBare;
/// CP-138's negative control only: the lane-0 mask's write of p3 is no
/// scheduling boundary (tools/check-sched.sh must see a masked op cross it).
extern cl::opt<bool> CCVP3Unbounded;


class CCVInstrInfo : public CCVGenInstrInfo {
  const CCVRegisterInfo RI;

public:
  CCVInstrInfo()
      : CCVGenInstrInfo(CCV::ADJCALLSTACKDOWN, CCV::ADJCALLSTACKUP) {}
  const CCVRegisterInfo &getRegisterInfo() const { return RI; }

  /// Spilling needs somewhere to spill TO, and there is none: §5.1 mentions
  /// `.local` reaching memory through its own window, but no window is
  /// allocated, no frame index is lowered, and the launch block carries no
  /// per-thread stack base. The default implementations of these do not
  /// diagnose -- the allocator's spiller calls into them and corrupts the heap,
  /// which is how this surfaced. See F-46.
  void storeRegToStackSlot(MachineBasicBlock &MBB,
                           MachineBasicBlock::iterator MI, Register SrcReg,
                           bool isKill, int FrameIndex,
                           const TargetRegisterClass *RC,
                           const TargetRegisterInfo *TRI,
                           Register VReg) const override;
  void loadRegFromStackSlot(MachineBasicBlock &MBB,
                            MachineBasicBlock::iterator MI, Register DestReg,
                            int FrameIndex, const TargetRegisterClass *RC,
                            const TargetRegisterInfo *TRI,
                            Register VReg) const override;

  /// PF-73 (4) (CP-138): the lane-0 mask's `pmov p3, 1` bounds a schedule.
  bool isSchedulingBoundary(const MachineInstr &MI,
                            const MachineBasicBlock *MBB,
                            const MachineFunction &MF) const override;

  void copyPhysReg(MachineBasicBlock &MBB, MachineBasicBlock::iterator MI,
                   const DebugLoc &DL, MCRegister DestReg, MCRegister SrcReg,
                   bool KillSrc) const override;

  // Without these the generic branch folder cannot act, and every
  // fall-through edge is emitted as an explicit branch to the next
  // instruction. See roadmap F-26.
  bool analyzeBranch(MachineBasicBlock &MBB, MachineBasicBlock *&TBB,
                     MachineBasicBlock *&FBB,
                     SmallVectorImpl<MachineOperand> &Cond,
                     bool AllowModify) const override;
  unsigned removeBranch(MachineBasicBlock &MBB,
                        int *BytesRemoved = nullptr) const override;
  unsigned insertBranch(MachineBasicBlock &MBB, MachineBasicBlock *TBB,
                        MachineBasicBlock *FBB, ArrayRef<MachineOperand> Cond,
                        const DebugLoc &DL,
                        int *BytesAdded = nullptr) const override;
  bool reverseBranchCondition(
      SmallVectorImpl<MachineOperand> &Cond) const override;

  // PF-73 (1): commuting and three-address conversion for the two-address
  // pass, so that a tied source that stays live costs no copy.
  bool findCommutedOpIndices(const MachineInstr &MI, unsigned &SrcOpIdx1,
                             unsigned &SrcOpIdx2) const override;
  MachineInstr *convertToThreeAddress(MachineInstr &MI, LiveVariables *LV,
                                      LiveIntervals *LIS) const override;
};
} // namespace llvm
#endif

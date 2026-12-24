//===-- CCVISelLowering.h ---------------------------------------*- C++ -*-===//
#ifndef CCV_CCVISELLOWERING_H
#define CCV_CCVISELLOWERING_H

#include "llvm/CodeGen/TargetLowering.h"
#include "llvm/CodeGen/ValueTypes.h"

namespace llvm {
class CCVSubtarget;

namespace CCVISD {
enum NodeType : unsigned {
  FIRST_NUMBER = ISD::BUILTIN_OP_END,
  RET,       ///< kernel exit, or a device function's return (link, regs...)
  CALL,      ///< direct call -- chain, callee, argument regs, regmask, glue
  SRD,       ///< identity / dynamic state read (§5.3)
  LD_BASEIDX, ///< load  from (rbase << 16) + idx  -- chain, rbase, idx
  ST_BASEIDX, ///< store to   (rbase << 16) + idx  -- chain, value, rbase, idx
  LD_BASEOFF, ///< load  from (rbase << 16) + off  -- chain, rbase, off
  ST_BASEOFF, ///< store to   (rbase << 16) + off  -- chain, value, rbase, off
  DP4_SS,     ///< 4xINT8 dot product plus accumulator -- x, y, acc (F-121)
  LD_SLOTIDX, ///< load  from (launch[slot] << 16) + idx -- chain, slot, idx, scale
  ST_SLOTIDX, ///< store to   (launch[slot] << 16) + idx -- chain, value, slot, idx, scale
  LD_FRAME,   ///< load  from a .local frame slot -- chain, FI, idx, scale
  ST_FRAME,   ///< store to   a .local frame slot -- chain, value, FI, idx, scale
  CODEADDR,   ///< a function's 32-bit code address -- target global (F-21)
  FRAMEOFF,   ///< a frame object's offset in the frame's window (R15's under IS-25) -- target FI
  ATOM,       ///< O-72 RMW -- chain, base, idx, scale, disp, value, op, shared
  CAS,        ///< O-72 CAS -- chain, base, idx, scale, disp, cmp, swap, shared
};
} // namespace CCVISD

class CCVTargetLowering : public TargetLowering {
public:
  explicit CCVTargetLowering(const TargetMachine &TM, const CCVSubtarget &STI);

private:
  /// i16 a legal type at width 16: a narrow kernel's subtarget (F-200),
  /// or -ccv-test-i16-legal everywhere. Otherwise 16-bit integers run at 32
  /// bits (F-199).
  bool I16Legal;

public:

  /// A compare writes a predicate, and a predicate is one bit per lane at every
  /// chwidth (invariant 5). The default here is a pointer-sized integer, which
  /// on a 64-bit pointer target means setcc produces an i64 that then has to be
  /// truncated -- reintroducing the 64-bit value invariant 11 exists to
  /// prevent. i1 is both correct and the only representable answer.
  EVT getSetCCResultType(const DataLayout &, LLVMContext &,
                         EVT VT) const override {
    return MVT::i1;
  }

  /// O-72's atomics take every ordering as relaxed between fences, which
  /// AtomicExpand places; the rest is CCVISelLowering.cpp's.
  bool shouldInsertFencesForAtomic(const Instruction *) const override {
    return true;
  }
  AtomicExpansionKind shouldExpandAtomicRMWInIR(AtomicRMWInst *RMW) const override;
  AtomicExpansionKind
  shouldExpandAtomicCmpXchgInIR(AtomicCmpXchgInst *CX) const override;

  /// No access is wider than 32 bits, so adjacent stores merge no further: a
  /// merged i64 store reached the type legalizer with its address already a
  /// frame or window node, and splitting it again crashed.
  bool canMergeStoresTo(unsigned, EVT MemVT,
                        const MachineFunction &) const override {
    return MemVT.getSizeInBits() <= 32;
  }

  SDValue LowerFormalArguments(SDValue Chain, CallingConv::ID CallConv,
                               bool IsVarArg,
                               const SmallVectorImpl<ISD::InputArg> &Ins,
                               const SDLoc &DL, SelectionDAG &DAG,
                               SmallVectorImpl<SDValue> &InVals) const override;
  SDValue LowerReturn(SDValue Chain, CallingConv::ID CallConv, bool IsVarArg,
                      const SmallVectorImpl<ISD::OutputArg> &Outs,
                      const SmallVectorImpl<SDValue> &OutVals, const SDLoc &DL,
                      SelectionDAG &DAG) const override;
  SDValue LowerCall(CallLoweringInfo &CLI,
                    SmallVectorImpl<SDValue> &InVals) const override;
  SDValue LowerOperation(SDValue Op, SelectionDAG &DAG) const override;

  /// §4 gives FP32 a fused multiply-add at one instruction and one rounding,
  /// and Format J gives the accumulating form a 16-bit encoding. Without this
  /// the DAG combiner leaves `contract`-flagged `fmul`/`fadd` pairs unfused --
  /// which is what every GEMM inner loop is -- and the machine's whole reason
  /// for having an FMA goes unused. F-121.
  bool isFMAFasterThanFMulAndFAdd(const MachineFunction &MF,
                                  EVT VT) const override {
    return VT == MVT::f32;
  }
  SDValue PerformDAGCombine(SDNode *N, DAGCombinerInfo &DCI) const override;
  const char *getTargetNodeName(unsigned Opcode) const override;

  /// 'r' is a GPR. Predicates are a separate namespace (invariant 5) and get
  /// their own constraint letter when if-conversion needs one. PTX's 'f' and
  /// 'h' are register classes too (CP-6, CCVExpandPTXAsm).
  ConstraintType getConstraintType(StringRef Constraint) const override {
    if (Constraint.size() == 1 && (Constraint[0] == 'f' || Constraint[0] == 'h'))
      return C_RegisterClass;
    return TargetLowering::getConstraintType(Constraint);
  }
  std::pair<unsigned, const TargetRegisterClass *>
  getRegForInlineAsmConstraint(const TargetRegisterInfo *TRI,
                               StringRef Constraint, MVT VT) const override;

  /// Shift amounts are 32-bit. The default is the pointer type, which is 64
  /// bits here (§5.1) -- but no register holds 64 bits (invariant 11), so the
  /// default produces shifts that cannot be selected.
  MVT getScalarShiftAmountTy(const DataLayout &, EVT) const override {
    return MVT::i32;
  }

  /// A jump table is a table of code addresses in data, indexed at the
  /// pointer's width, then an indirect branch; none of the three exists here.
  /// A dense switch with an unreachable default (the CoreMark-derived port's
  /// state machine) became one, and stopped the type legalizer. Without
  /// tables a switch is compares and bit tests.
  bool areJTsAllowed(const Function *) const override { return false; }
};
/// F-227's control flag (-ccv-test-fp-unsigned-cc).
bool ccvTestFpUnsignedCC();
} // namespace llvm
#endif

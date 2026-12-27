//===-- CCVIfConvert.cpp - short divergent arms in inner loops, as selects --===//
//
// PF-73 (5), route I (CP-132, AR 643). A branch on a divergent condition
// costs the warp both arms anyway, and then the reconvergence: the branch,
// the jump that skips the other arm, and the lowest-PC-first scheduling that
// orders them (§1). For short arms inside an innermost loop, running both
// arms as straight-line code and choosing the result with a select is
// cheaper. pathtrace's own -pred variant, written that way by hand (FA rev
// 267), issues 7.0% fewer cycles than the branching source.
//
// What stops a generic if-conversion is memory. LLVM's speculation needs an
// arm free of stores, and of loads it cannot prove dereferenceable, and a
// traversal stack's push and pop (`stack[sp++] = far`, `n = stack[--sp]`) are
// exactly those. This pass handles them for a private array, an alloca of
// [N x T] indexed by a variable: it appends one spare element to the array,
// and an access in an arm runs at `cond ? i : N` -- its own element when the
// arm is taken, the spare one when it is not. A store that should not happen
// lands in the spare; a load that should not happen reads it, and the select
// that replaces the join's phi discards what it read. No bounds proof is
// needed: an index that was in bounds on the taken path still is, and the
// untaken path's index is never used.
//
// A shape is converted when all of these hold:
//   - the branch is in an innermost loop and its condition is divergent
//     (CCVUniformity's analysis): a uniform branch costs one arm, not two;
//   - it is a triangle (one arm, then the join) or a diamond (two arms that
//     meet), every arm a block of its own with the branch as its only
//     predecessor, the join inside the loop and not its header;
//   - each arm holds at most -ccv-if-convert-max instructions besides casts
//     and address arithmetic (12 by default), every one
//     safe to speculate, or a simple load or store through a private array
//     as above. Calls, atomics, barriers and global stores keep the branch.
// The pass repeats until nothing changes, so a diamond nested in an arm is
// flattened first and its arm then counts as one straight block.
//
// -ccv-if-convert enables it, and it is OFF by default (CP-133): across the
// 51 exports it costs issue groups, +41% on coremark-derived-pl and +2.2% on
// pathtrace-prod, because a statically divergent condition mostly agrees across
// the warp at run time, so the branch skips an arm the selects must run, and
// the hoisted arms raise register pressure (coremark: 33 more spill accesses).
// It stays for a workload whose arms really diverge, and AR rules on route I.
// -ccv-opt-base turns it off with the rest
// of PF-73.
//
//===----------------------------------------------------------------------===//

#include "CCVInstrInfo.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Analysis/UniformityAnalysis.h"
#include "llvm/Analysis/ValueTracking.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Dominators.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/InitializePasses.h"
#include "llvm/Pass.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/BasicBlockUtils.h"
#include "llvm/Transforms/Utils/Local.h"

using namespace llvm;

#define DEBUG_TYPE "ccv-if-convert"

static cl::opt<bool> IfConvert(
    "ccv-if-convert", cl::init(false), cl::Hidden,
    cl::desc("PF-73 (5): run short divergent arms in innermost loops as "
             "straight-line code with selects, private-array accesses through "
             "a spare element"));

static cl::opt<unsigned> IfConvertMax(
    "ccv-if-convert-max", cl::init(12), cl::Hidden,
    cl::desc("PF-73 (5): the most instructions an arm may hold"));

static cl::opt<bool> IfConvertUniform(
    "ccv-if-convert-uniform", cl::init(false), cl::Hidden,
    cl::desc("PF-73 (5): convert branches on uniform conditions too"));

// A negative control for tools/check-if-convert.sh only: hoists an arm's
// private-array accesses as they are, so a store runs whether or not its arm
// was taken. Wrong code by construction.
static cl::opt<bool> IfConvertUnguarded(
    "ccv-if-convert-unguarded", cl::init(false), cl::Hidden,
    cl::desc("testing only: speculate arms without the spare element (wrong "
             "code; the check's negative control)"));

static cl::opt<bool> IfConvertStats(
    "ccv-if-convert-stats", cl::init(false), cl::Hidden,
    cl::desc("PF-73 (5): report each conversion on stderr"));

namespace {

/// A private-array access: element Idx of alloca A, whose elements are T.
struct ArrayRef_ {
  AllocaInst *A = nullptr;
  Type *T = nullptr;
  Value *Idx = nullptr;
};

class CCVIfConvert : public FunctionPass {
public:
  static char ID;
  CCVIfConvert() : FunctionPass(ID) {
    initializeUniformityInfoWrapperPassPass(*PassRegistry::getPassRegistry());
    initializeLoopInfoWrapperPassPass(*PassRegistry::getPassRegistry());
  }

  void getAnalysisUsage(AnalysisUsage &AU) const override {
    AU.addRequired<UniformityInfoWrapperPass>();
    AU.addRequired<LoopInfoWrapperPass>();
  }

  bool runOnFunction(Function &F) override;

private:
  const DataLayout *DL = nullptr;
  /// The spare element's index of each array this pass has grown.
  DenseMap<AllocaInst *, uint64_t> Spare;

  bool arrayAccess(Value *Ptr, Type *AccTy, ArrayRef_ &R) const;
  bool armOK(BasicBlock *Arm) const;
  uint64_t spareOf(AllocaInst *A);
  void guard(BasicBlock *Arm, Value *C, bool Taken);
  bool tryConvert(BasicBlock *B, SmallPtrSetImpl<BasicBlock *> &InLoop,
                  BasicBlock *Header);
};

} // namespace

char CCVIfConvert::ID = 0;

/// Ptr addresses element Idx of a static alloca of [N x T]: the alloca
/// itself (element 0), `gep [N x T], A, 0, Idx` or `gep T, A, Idx`. The
/// access must fit one element, so the spare one holds it.
bool CCVIfConvert::arrayAccess(Value *Ptr, Type *AccTy, ArrayRef_ &R) const {
  auto arrayOf = [&](Value *V) -> AllocaInst * {
    auto *A = dyn_cast<AllocaInst>(V);
    if (!A || !A->isStaticAlloca() || !A->getAllocatedType()->isArrayTy())
      return nullptr;
    return A;
  };
  Type *I64 = Type::getInt64Ty(Ptr->getContext());
  if (AllocaInst *A = arrayOf(Ptr)) {
    R = {A, A->getAllocatedType()->getArrayElementType(),
         ConstantInt::get(I64, 0)};
  } else if (auto *G = dyn_cast<GetElementPtrInst>(Ptr)) {
    AllocaInst *A = arrayOf(G->getPointerOperand());
    if (!A)
      return false;
    Type *T = A->getAllocatedType()->getArrayElementType();
    Type *Src = G->getSourceElementType();
    if (G->getNumIndices() == 2 && Src->isArrayTy() &&
        Src->getArrayElementType() == T) {
      auto *Z = dyn_cast<ConstantInt>(G->getOperand(1));
      if (!Z || !Z->isZero())
        return false;
      R = {A, T, G->getOperand(2)};
    } else if (G->getNumIndices() == 1 && Src == T) {
      R = {A, T, G->getOperand(1)};
    } else {
      return false;
    }
  } else {
    return false;
  }
  if (!R.Idx->getType()->isIntegerTy())
    return false;
  return DL->getTypeStoreSize(AccTy) <= DL->getTypeAllocSize(R.T) &&
         !DL->getTypeAllocSize(R.T).isScalable();
}

/// Can every instruction of this arm run when the arm is not taken?
bool CCVIfConvert::armOK(BasicBlock *Arm) const {
  unsigned N = 0;
  for (Instruction &I : *Arm) {
    if (I.isTerminator() || isa<DbgInfoIntrinsic>(I))
      continue;
    if (isa<PHINode>(I))
      return false;
    // Casts and address arithmetic fold into base+index addressing (§5.1):
    // they are not what running both arms costs.
    if (!isa<CastInst>(I) && !isa<GetElementPtrInst>(I) && ++N > IfConvertMax)
      return false;
    ArrayRef_ R;
    if (auto *S = dyn_cast<StoreInst>(&I)) {
      if (!S->isSimple() ||
          !arrayAccess(S->getPointerOperand(), S->getValueOperand()->getType(),
                       R))
        return false;
      continue;
    }
    if (auto *L = dyn_cast<LoadInst>(&I)) {
      if (!L->isSimple())
        return false;
      if (isSafeToSpeculativelyExecute(L) ||
          arrayAccess(L->getPointerOperand(), L->getType(), R))
        continue;
      return false;
    }
    if (isa<AllocaInst>(I) || I.mayHaveSideEffects() ||
        I.mayReadOrWriteMemory() || !isSafeToSpeculativelyExecute(&I))
      return false;
  }
  return true;
}

/// The array's spare element, appending it on first use.
uint64_t CCVIfConvert::spareOf(AllocaInst *A) {
  auto It = Spare.find(A);
  if (It != Spare.end())
    return It->second;
  auto *AT = cast<ArrayType>(A->getAllocatedType());
  uint64_t N = AT->getNumElements();
  uint64_t Old = DL->getTypeAllocSize(AT);
  A->setAllocatedType(ArrayType::get(AT->getElementType(), N + 1));
  uint64_t New = DL->getTypeAllocSize(A->getAllocatedType());
  // A lifetime marker that names the array's size names the new one.
  for (User *U : A->users())
    if (auto *II = dyn_cast<IntrinsicInst>(U))
      if (II->isLifetimeStartOrEnd())
        if (auto *Sz = dyn_cast<ConstantInt>(II->getArgOperand(0)))
          if (Sz->getZExtValue() == Old)
            II->setArgOperand(0, ConstantInt::get(Sz->getType(), New));
  Spare[A] = N;
  return N;
}

/// Send every private-array access in Arm that must not happen when the arm
/// is not taken (C != Taken) to the array's spare element.
void CCVIfConvert::guard(BasicBlock *Arm, Value *C, bool Taken) {
  if (IfConvertUnguarded)
    return;
  SmallVector<Instruction *, 8> Acc;
  for (Instruction &I : *Arm)
    if (isa<StoreInst>(I) ||
        (isa<LoadInst>(I) && !isSafeToSpeculativelyExecute(&I)))
      Acc.push_back(&I);
  for (Instruction *I : Acc) {
    Value *Ptr = getLoadStorePointerOperand(I);
    Type *AccTy = isa<StoreInst>(I)
                      ? cast<StoreInst>(I)->getValueOperand()->getType()
                      : I->getType();
    ArrayRef_ R;
    bool Ok = arrayAccess(Ptr, AccTy, R);
    assert(Ok && "armOK accepted it");
    (void)Ok;
    uint64_t S = spareOf(R.A);
    IRBuilder<> IB(I);
    Value *SpareIdx = ConstantInt::get(R.Idx->getType(), S);
    Value *Idx = Taken ? IB.CreateSelect(C, R.Idx, SpareIdx, "ifc.idx")
                       : IB.CreateSelect(C, SpareIdx, R.Idx, "ifc.idx");
    Value *P = IB.CreateInBoundsGEP(
        R.A->getAllocatedType(), R.A,
        {ConstantInt::get(R.Idx->getType(), 0), Idx}, "ifc.ptr");
    if (auto *S = dyn_cast<StoreInst>(I))
      S->setOperand(S->getPointerOperandIndex(), P);
    else
      cast<LoadInst>(I)->setOperand(LoadInst::getPointerOperandIndex(), P);
    RecursivelyDeleteTriviallyDeadInstructions(Ptr);
  }
}

bool CCVIfConvert::tryConvert(BasicBlock *B,
                              SmallPtrSetImpl<BasicBlock *> &InLoop,
                              BasicBlock *Header) {
  auto *Br = dyn_cast<BranchInst>(B->getTerminator());
  if (!Br || !Br->isConditional())
    return false;
  Value *C = Br->getCondition();
  if (isa<Constant>(C))
    return false;
  BasicBlock *S0 = Br->getSuccessor(0), *S1 = Br->getSuccessor(1);
  if (S0 == S1 || !InLoop.count(S0) || !InLoop.count(S1))
    return false;

  // An arm: entered only from B, leaving unconditionally.
  auto isArm = [&](BasicBlock *X) {
    return X != Header && X->getSinglePredecessor() == B &&
           X->getSingleSuccessor() && !X->hasAddressTaken();
  };
  BasicBlock *T = nullptr, *E = nullptr, *J = nullptr;
  if (isArm(S0) && isArm(S1) &&
      S0->getSingleSuccessor() == S1->getSingleSuccessor()) {
    T = S0, E = S1, J = S0->getSingleSuccessor();     // diamond
  } else if (isArm(S0) && S0->getSingleSuccessor() == S1) {
    T = S0, J = S1;                                    // triangle, true arm
  } else if (isArm(S1) && S1->getSingleSuccessor() == S0) {
    E = S1, J = S0;                                    // triangle, false arm
  } else {
    return false;
  }
  if (J == Header || !InLoop.count(J) || J == B || J == T || J == E)
    return false;
  if ((T && !armOK(T)) || (E && !armOK(E)))
    return false;

  auto &UI = getAnalysis<UniformityInfoWrapperPass>().getUniformityInfo();
  if (!IfConvertUniform && !UI.isDivergent(C))
    return false;

  if (IfConvertStats)
    errs() << "ccv-if-convert: " << B->getParent()->getName() << ": "
           << (T && E ? "diamond" : "triangle") << " at " << B->getName()
           << ", arms " << (T ? T->size() - 1 : 0) << "+"
           << (E ? E->size() - 1 : 0) << "\n";

  // Guard, then hoist each arm ahead of the branch, true arm first: at most
  // one arm's accesses reach the array, so their order between arms is free.
  for (auto [X, Taken] : {std::pair{T, true}, std::pair{E, false}}) {
    if (!X)
      continue;
    guard(X, C, Taken);
    while (X->size() > 1) {
      Instruction &I = X->front();
      I.moveBefore(Br);
      // Speculated: whatever held only because the branch was taken no
      // longer does.
      I.dropUBImplyingAttrsAndMetadata();
    }
  }

  // The join's phis: what each side brought becomes a select on C.
  BasicBlock *FromT = T ? T : B, *FromE = E ? E : B;
  IRBuilder<> IB(Br);
  for (PHINode &P : J->phis()) {
    Value *VT = P.getIncomingValueForBlock(FromT);
    Value *VE = P.getIncomingValueForBlock(FromE);
    Value *V = VT == VE ? VT : IB.CreateSelect(C, VT, VE, P.getName() + ".ifc");
    if (T)
      P.removeIncomingValue(T, false);
    if (E)
      P.removeIncomingValue(E, false);
    int K = P.getBasicBlockIndex(B);
    if (K >= 0)
      P.setIncomingValue(K, V);
    else
      P.addIncoming(V, B);
  }
  BranchInst::Create(J, Br);
  Br->eraseFromParent();
  for (BasicBlock *X : {T, E})
    if (X) {
      InLoop.erase(X);
      X->eraseFromParent();
    }
  // A join left with B alone folds into it, so an enclosing arm becomes one
  // block again.
  if (J->getSinglePredecessor() == B) {
    InLoop.erase(J);
    if (!MergeBlockIntoPredecessor(J))
      InLoop.insert(J);
  }
  return true;
}

bool CCVIfConvert::runOnFunction(Function &F) {
  if (!ccvOptOn(IfConvert) || F.isDeclaration())
    return false;
  DL = &F.getParent()->getDataLayout();
  Spare.clear();
  auto &LI = getAnalysis<LoopInfoWrapperPass>().getLoopInfo();

  SmallVector<std::pair<SmallPtrSet<BasicBlock *, 32>, BasicBlock *>, 4> Inner;
  for (Loop *L : LI.getLoopsInPreorder())
    if (L->isInnermost())
      Inner.push_back({SmallPtrSet<BasicBlock *, 32>(L->block_begin(),
                                                     L->block_end()),
                       L->getHeader()});

  bool Changed = false;
  for (auto &[InLoop, Header] : Inner) {
    for (bool Again = true; Again;) {
      Again = false;
      SmallVector<BasicBlock *, 32> Blocks(InLoop.begin(), InLoop.end());
      // Function order, so the result does not depend on pointer values.
      DenseMap<BasicBlock *, unsigned> Pos;
      unsigned K = 0;
      for (BasicBlock &BB : F)
        Pos[&BB] = K++;
      llvm::sort(Blocks, [&](BasicBlock *X, BasicBlock *Y) {
        return Pos[X] < Pos[Y];
      });
      for (BasicBlock *B : Blocks)
        if (InLoop.count(B) && tryConvert(B, InLoop, Header)) {
          Changed = Again = true;
          break;
        }
    }
  }
  return Changed;
}

namespace llvm {
FunctionPass *createCCVIfConvert() { return new CCVIfConvert(); }
} // namespace llvm

//===-- CCVSharedLayout.h - the module's one .shared layout ---------------===//
//
// A module's addrspace(3) objects in module order, each at its own natural
// alignment, and each function's need: the furthest object end it or its
// calls reach, the whole layout if it reaches an indirect call (WA-1, CP-85).
// CCVLowerShared bakes the offsets into the code and records the need for
// .ccv_kinfo; CCVCheckIR refuses a kernel whose need no CTA can hold
// (WA-15 (6)). One computation, so the two can never disagree.
//
//===----------------------------------------------------------------------===//

#ifndef LLVM_LIB_TARGET_CCV_CCVSHAREDLAYOUT_H
#define LLVM_LIB_TARGET_CCV_CCVSHAREDLAYOUT_H

#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SetVector.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Module.h"

namespace llvm {

/// RAU's largest CTA allocation of .shared, in bytes (WA-15 (6)).
constexpr uint64_t CCVMaxSharedBytes = 128 * 1024;

struct CCVSharedLayout {
  SmallVector<std::pair<GlobalVariable *, uint64_t>, 4> Offsets;
  uint64_t Total = 0;                              ///< the layout's end
  DenseMap<const Function *, uint64_t> Need;       ///< per defined function
};

/// NoReach counts only a function's own objects, not its calls' (the
/// -ccv-test-shared-no-reach control).
inline CCVSharedLayout ccvLayoutShared(Module &M, bool NoReach = false) {
  CCVSharedLayout R;
  const DataLayout &DL = M.getDataLayout();
  DenseMap<const Function *, uint64_t> Ends;
  for (GlobalVariable &GV : M.globals()) {
    if (GV.getAddressSpace() != 3)
      continue;
    Align A = GV.getAlign().value_or(DL.getPrefTypeAlign(GV.getValueType()));
    uint64_t Offset = alignTo(R.Total, A);
    uint64_t End = Offset + DL.getTypeAllocSize(GV.getValueType());
    // The functions that name this object, through any constant expression.
    SmallVector<const User *, 8> Work(GV.users());
    while (!Work.empty()) {
      const User *U = Work.pop_back_val();
      if (const auto *I = dyn_cast<Instruction>(U)) {
        uint64_t &E = Ends[I->getFunction()];
        E = std::max(E, End);
      } else if (isa<Constant>(U)) {
        Work.append(U->user_begin(), U->user_end());
      }
    }
    R.Offsets.push_back({&GV, Offset});
    R.Total = End;
  }
  if (R.Offsets.empty())
    return R;
  for (Function &F : M) {
    if (F.isDeclaration())
      continue;
    uint64_t Need = 0;
    SmallSetVector<const Function *, 16> Reach;
    Reach.insert(&F);
    for (unsigned I = 0; I != Reach.size() && Need != R.Total; ++I) {
      const Function *G = Reach[I];
      Need = std::max(Need, Ends.lookup(G));
      for (const BasicBlock &BB : *G)
        for (const Instruction &Inst : BB) {
          const auto *CB = dyn_cast<CallBase>(&Inst);
          if (!CB || CB->isInlineAsm())
            continue;
          const Function *Callee = CB->getCalledFunction();
          if (!Callee)
            Need = R.Total;                  // indirect: could reach any of it
          else if (!Callee->isDeclaration() && !NoReach)
            Reach.insert(Callee);
        }
    }
    R.Need[&F] = Need;
  }
  return R;
}

} // namespace llvm

#endif

//===-- CCVLowerShared.cpp - assign addresses to .shared globals ---------===//
//
// A `__shared__` array arrives as a global in addrspace(3). §5.1 makes that
// space flat 32-bit -- no window, no launch-block indirection -- so a shared
// object's address is simply its offset inside the CTA's shared allocation,
// and that offset is known at compile time.
//
// So there is nothing to relocate. This pass lays the objects out and replaces
// each one with an `inttoptr` of its offset, which leaves the backend selecting
// ordinary base+index arithmetic against a constant it can materialise with one
// `movi`. No relocation kind, no .shared section, no linker step.
//
// Each kernel's need is recorded as a function attribute, ccv-shared-bytes:
// the end of the last object the kernel can reach, through its calls, in the
// module's one layout (WA-1, CP-85). The AsmPrinter carries it to the host in
// .ccv_kinfo, rounded up to RAU's 128-byte granule. A kernel that reaches an
// indirect call is given the whole layout, since the call could reach any of it.
//
//===----------------------------------------------------------------------===//

#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SetVector.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Module.h"
#include "llvm/Pass.h"
#include "llvm/Support/CommandLine.h"

using namespace llvm;

#define DEBUG_TYPE "ccv-lower-shared"

// Mutation control for tools/check-kinfo.sh: a kernel's need is only the
// objects it names itself, not those its calls reach.
static cl::opt<bool> TestNoReach(
    "ccv-test-shared-no-reach", cl::init(false), cl::Hidden,
    cl::desc("count only a kernel's own .shared objects, to test that it is "
             "caught"));

namespace {

constexpr unsigned AS_SHARED = 3;

bool runOnMod(Module &M) {
  const DataLayout &DL = M.getDataLayout();

  SmallVector<GlobalVariable *, 4> Shared;
  for (GlobalVariable &GV : M.globals())
    if (GV.getAddressSpace() == AS_SHARED)
      Shared.push_back(&GV);
  if (Shared.empty())
    return false;

  // Module order, each object at its own natural alignment. Deterministic and
  // stable, which matters because the offsets end up baked into the code.
  uint64_t Offset = 0;
  DenseMap<const Function *, uint64_t> Ends;
  for (GlobalVariable *GV : Shared) {
    Align A = GV->getAlign().value_or(DL.getPrefTypeAlign(GV->getValueType()));
    Offset = alignTo(Offset, A);

    // The functions that name this object, through any constant expression.
    uint64_t End = Offset + DL.getTypeAllocSize(GV->getValueType());
    SmallVector<const User *, 8> Work(GV->users());
    while (!Work.empty()) {
      const User *U = Work.pop_back_val();
      if (const auto *I = dyn_cast<Instruction>(U)) {
        uint64_t &E = Ends[I->getFunction()];
        E = std::max(E, End);
      } else if (isa<Constant>(U)) {
        Work.append(U->user_begin(), U->user_end());
      }
    }

    Type *PtrTy = GV->getType();
    Constant *Addr = ConstantExpr::getIntToPtr(
        ConstantInt::get(Type::getInt32Ty(M.getContext()), Offset), PtrTy);
    GV->replaceAllUsesWith(Addr);

    Offset += DL.getTypeAllocSize(GV->getValueType());
  }

  for (GlobalVariable *GV : Shared)
    GV->eraseFromParent();

  // A function's need is the furthest end (Ends) of everything it and its
  // calls reach. Every function gets the attribute; only a kernel's is
  // carried out, in .ccv_kinfo.
  for (Function &F : M) {
    if (F.isDeclaration())
      continue;
    uint64_t Need = 0;
    SmallSetVector<const Function *, 16> Reach;
    Reach.insert(&F);
    for (unsigned I = 0; I != Reach.size() && Need != Offset; ++I) {
      const Function *G = Reach[I];
      Need = std::max(Need, Ends.lookup(G));
      for (const BasicBlock &BB : *G)
        for (const Instruction &Inst : BB) {
          const auto *CB = dyn_cast<CallBase>(&Inst);
          if (!CB || CB->isInlineAsm())
            continue;
          const Function *Callee = CB->getCalledFunction();
          if (!Callee)
            Need = Offset;                    // indirect: could reach any of it
          else if (!Callee->isDeclaration() && !TestNoReach)
            Reach.insert(Callee);
        }
    }
    F.addFnAttr("ccv-shared-bytes", std::to_string(Need));
  }
  return true;
}

class CCVLowerShared : public ModulePass {
public:
  static char ID;
  CCVLowerShared() : ModulePass(ID) {}
  bool runOnModule(Module &M) override { return runOnMod(M); }
  StringRef getPassName() const override { return "CCV .shared layout"; }
};

} // namespace

char CCVLowerShared::ID = 0;

namespace llvm {
ModulePass *createCCVLowerShared() { return new CCVLowerShared(); }
} // namespace llvm

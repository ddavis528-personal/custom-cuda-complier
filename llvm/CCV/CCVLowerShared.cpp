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

#include "CCVSharedLayout.h"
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

bool runOnMod(Module &M) {
  // The layout and each function's need, computed before any object is
  // replaced, since a need is found from the objects' users (CCVSharedLayout.h).
  CCVSharedLayout L = ccvLayoutShared(M, TestNoReach);
  if (L.Offsets.empty())
    return false;

  // Deterministic and stable, which matters because the offsets end up baked
  // into the code.
  for (auto [GV, Offset] : L.Offsets) {
    Constant *Addr = ConstantExpr::getIntToPtr(
        ConstantInt::get(Type::getInt32Ty(M.getContext()), Offset), GV->getType());
    GV->replaceAllUsesWith(Addr);
  }
  for (auto [GV, Offset] : L.Offsets)
    GV->eraseFromParent();

  // Every function gets the attribute; only a kernel's is carried out, in
  // .ccv_kinfo.
  for (auto [F, Need] : L.Need)
    const_cast<Function *>(F)->addFnAttr("ccv-shared-bytes", std::to_string(Need));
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

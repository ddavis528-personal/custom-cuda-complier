//===-- CCVCheckIR.cpp - reject IR this target cannot lower --------------===//
//
// Invariant 11 says no register holds an address: an address exists only inside
// the AGU, formed from two 32-bit registers (§5.1). The backend honours that by
// consuming address arithmetic in a DAGCombine before type legalization sees it
// (F-20).
//
// That combine is a WHITELIST of two shapes. Anything outside it leaves a live
// i64 that reaches the type legalizer, which has no register class to expand it
// into. Left alone, LLVM does not report that -- it crashes, with SIGSEGV or a
// stack-smash abort and no diagnostic. A crash is not an acceptable failure
// mode for a compiler: it is indistinguishable from a bug in the compiler
// itself and tells the user nothing.
//
// This runs before codegen and turns every such case into a diagnostic naming
// the construct and why the target cannot express it.
//
//===----------------------------------------------------------------------===//

#include "CCVCheckIR.h"
#include "CCVFrameLowering.h"
#include "CCVSharedLayout.h"
#include "llvm/IR/Constants.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/IR/IntrinsicsNVPTX.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Operator.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

// NVVM address-space numbering, which the target follows so clang's device IR
// needs no rewriting (F-7).
static constexpr unsigned AS_CONST = 4;
static constexpr unsigned kBaseShift = 16;

namespace {

void report(const Instruction &I, StringRef What, StringRef Why,
            SmallVectorImpl<std::string> &Out) {
  std::string S;
  raw_string_ostream OS(S);
  OS << What << " in @" << I.getFunction()->getName() << ": " << Why << "\n    ";
  I.print(OS);
  Out.push_back(OS.str());
}

/// Format D base+index computes (rbase << 16) + (rindex << scale) + disp:
/// ONE window plus ONE index. The AGU has three inputs and the displacement is
/// an immediate, so there is no room for a second register addend.
///
/// Count what the address actually supplies. An aligned pointer argument
/// lowers to a bare window and the getelementptr contributes the single index;
/// an unaligned one lowers to window + in-window offset, so the same GEP makes
/// two register addends and no longer fits (F-27).
///
/// Deliberately mirrors CCVTargetLowering::PerformDAGCombine: if the two drift
/// apart this check stops protecting anything.
bool isWindow(const Value *V) {
  const auto *Shl = dyn_cast<BinaryOperator>(V);
  if (!Shl || Shl->getOpcode() != Instruction::Shl)
    return false;
  const auto *C = dyn_cast<ConstantInt>(Shl->getOperand(1));
  if (!C || C->getZExtValue() != kBaseShift)
    return false;
  const Value *In = Shl->getOperand(0);
  if (const auto *Z = dyn_cast<ZExtInst>(In))
    In = Z->getOperand(0);
  return In->getType()->isIntegerTy(32);
}

/// Register addends the base contributes beyond the window, or -1 if the shape
/// is not recognised at all.
int baseAddends(const Value *V) {
  if (isa<ConstantInt>(V) || isa<ConstantExpr>(V))
    return 0; // a constant address -- Format D base+offset
  if (isWindow(V))
    return 0;
  const auto *Add = dyn_cast<BinaryOperator>(V);
  if (!Add || Add->getOpcode() != Instruction::Add)
    return -1;
  const Value *A = Add->getOperand(0), *B = Add->getOperand(1);
  // The non-window operand has to be something the AGU can take as an index:
  // a 32-bit value, possibly extended and possibly scaled. Anything else --
  // 64-bit arithmetic, a second sum -- is not an addressing mode.
  auto isIndex = [](const Value *X) {
    if (const auto *Shl = dyn_cast<BinaryOperator>(X))
      if (Shl->getOpcode() == Instruction::Shl &&
          isa<ConstantInt>(Shl->getOperand(1)))
        X = Shl->getOperand(0);
    if (const auto *Z = dyn_cast<ZExtInst>(X))
      X = Z->getOperand(0);
    else if (const auto *Se = dyn_cast<SExtInst>(X))
      X = Se->getOperand(0);
    return X->getType()->isIntegerTy(32);
  };
  // A window plus a constant: the displacement, no register (a global in
  // the module's data image, O-61).
  if ((isWindow(A) && isa<ConstantInt>(B)) || (isWindow(B) && isa<ConstantInt>(A)))
    return 0;
  if (isWindow(A) && isIndex(B))
    return 1;
  if (isWindow(B) && isIndex(A))
    return 1;
  return -1;
}

} // namespace

bool llvm::checkCCVModule(Module &M, raw_ostream &Err) {
  SmallVector<std::string, 8> Problems;

  // --- FP64 is out of scope for V1 (DA's response IS-13; ISA v1.8 §10) ----
  // There is no FP64 instruction, width code or register, and `double` in
  // device code is an error rather than silent emulation, so nothing that
  // should not pass does. Before this rule a double multiply reached the type
  // legalizer and aborted there with no diagnostic. Reported once per
  // function, at the first value of FP64 type.
  auto isFP64 = [](Type *T) { return T->getScalarType()->isDoubleTy(); };
  for (Function &F : M) {
    if (F.isDeclaration())
      continue;
    bool Sig = isFP64(F.getReturnType());
    for (Argument &A : F.args())
      Sig |= isFP64(A.getType());
    const Instruction *First = nullptr;
    for (BasicBlock &BB : F) {
      for (Instruction &I : BB) {
        bool Uses = isFP64(I.getType());
        for (const Value *Op : I.operands())
          Uses |= isFP64(Op->getType());
        if (Uses) { First = &I; break; }
      }
      if (First) break;
    }
    if (First)
      report(*First, "double-precision (FP64) arithmetic",
             "FP64 is out of scope for V1 (ISA v1.8 §10, DA's response IS-13): "
             "there is no FP64 instruction; use float",
             Problems);
    else if (Sig)
      report(*F.getEntryBlock().getFirstNonPHIOrDbg(),
             "a double-precision (FP64) argument or return",
             "FP64 is out of scope for V1 (ISA v1.8 §10, DA's response IS-13)",
             Problems);
  }

  // --- a kernel's pointer argument -------------------------------------------
  // A kernel's arguments arrive in the launch block (§5.2), and
  // ccv-lower-kernel-args rewrites every use into a load from it; a pointer
  // argument that is still used means that step was skipped -- hand-written IR,
  // say. Left alone, the 64-bit argument reached LLVM's store expansion and
  // crashed it (F-186).
  for (Function &F : M) {
    if (F.isDeclaration() || !ccvIsKernel(F))
      continue;
    for (Argument &A : F.args())
      // A .shared pointer, address space 3, is 32 bits and an ordinary
      // register (§5.1), as is 5's; the module's own data layout cannot say
      // so, since hand-written IR often has none.
      if (A.getType()->isPointerTy() && !A.use_empty() &&
          A.getType()->getPointerAddressSpace() != 3 &&
          A.getType()->getPointerAddressSpace() != 5) {
        report(*cast<Instruction>(*A.user_begin()), "a kernel's pointer argument",
               "kernel arguments arrive in the launch block (§5.2); run "
               "ccv-lower-kernel-args first (opt -passes=ccv-lower-kernel-args "
               "with build/CCVLowerKernelArgs.so)",
               Problems);
        break;
      }
  }

  for (Function &F : M) {
    for (BasicBlock &BB : F) {
      for (Instruction &I : BB) {
        // --- .const is read-only by contract (§3, §5.2) -------------------
        if (auto *SI = dyn_cast<StoreInst>(&I))
          if (SI->getPointerAddressSpace() == AS_CONST)
            report(I, "store to constant memory",
                   "addrspace(4) is .const, which §5.2 specifies as read-only "
                   "for the kernel's lifetime -- the launch block lives there",
                   Problems);

        // --- an atomic wider than a word (O-72) ---------------------------
        // Format M's RMW and CAS are one word; a sub-word or float atomic is a
        // CAS loop on its word (AtomicExpand). A 64-bit one has no CAS to
        // loop on: there is no 64-bit compare-and-swap, nor a library.
        {
          Type *AT = nullptr;
          if (auto *RMW = dyn_cast<AtomicRMWInst>(&I))
            AT = RMW->getType();
          else if (auto *CX = dyn_cast<AtomicCmpXchgInst>(&I))
            AT = CX->getNewValOperand()->getType();
          if (AT && AT->getPrimitiveSizeInBits() > 32)
            report(I, "64-bit atomic",
                   "Format M's atomics are one word (O-72), and there is no "
                   "64-bit compare-and-swap to build one from",
                   Problems);
        }

        // --- a pointer that escapes an addressing mode --------------------
        // Invariant 11: there is no register to materialise one into, and the
        // ISA has no 64-bit instruction to operate on a pair (span is deferred,
        // §10). Each of these needs a lowering convention that does not exist.
        if (auto *SI = dyn_cast<StoreInst>(&I))
          if (SI->getValueOperand()->getType()->isPointerTy())
            report(I, "pointer stored to memory",
                   "memory holds a pointer as a flat 64-bit address (ISA "
                   "v1.9 §5.7), built from the (rbase, roffset) pair the "
                   "pointer came from; this one has no such pair -- from a "
                   "phi or a select, into .shared or a frame, or stored "
                   "atomically -- see F-22",
                   Problems);

        if (auto *CI = dyn_cast<ICmpInst>(&I))
          if (CI->getOperand(0)->getType()->isPointerTy())
            report(I, "pointer comparison",
                   "CCVPointerPairs compares two pointers by their flat "
                   "addresses (ISA v1.9 §5.7); this one is signed, or one side "
                   "has no (rbase, roffset) pair to build the address from -- "
                   "see F-22",
                   Problems);

        if (auto *PN = dyn_cast<PHINode>(&I))
          if (PN->getType()->isPointerTy())
            report(I, "pointer phi",
                   "CCVPointerPairs makes a pointer phi two i32 phis; this one "
                   "has an incoming pointer with no (rbase, roffset) pair -- "
                   "see F-22",
                   Problems);

        // --- a named barrier the ISA cannot name (O-74) -------------------
        // bar.init's ID and count are immediates, the ID below 16 (O-59), and
        // PTX's thread count is a multiple of 32 up to 1024.
        if (auto *II = dyn_cast<IntrinsicInst>(&I)) {
          Intrinsic::ID IID = II->getIntrinsicID();
          if (IID == Intrinsic::nvvm_bar_sync || IID == Intrinsic::nvvm_barrier_sync ||
              IID == Intrinsic::nvvm_barrier_n || IID == Intrinsic::nvvm_barrier_sync_cnt ||
              IID == Intrinsic::nvvm_barrier) {
            auto *Id = dyn_cast<ConstantInt>(II->getArgOperand(0));
            auto *Cnt = II->arg_size() > 1
                            ? dyn_cast<ConstantInt>(II->getArgOperand(1))
                            : nullptr;
            bool Ok = Id && Id->getZExtValue() < 16 &&
                      (II->arg_size() == 1 ||
                       (Cnt && Cnt->getZExtValue() <= 1024 &&
                        Cnt->getZExtValue() % 32 == 0));
            if (!Ok)
              report(I, "named barrier with a variable or out-of-range operand",
                     "bar.init's barrier ID and thread count are immediates "
                     "(O-74): the ID a constant below 16 (O-59), the count a "
                     "constant multiple of 32 up to 1024",
                     Problems);
          }
        }

        if (auto *CB = dyn_cast<CallBase>(&I)) {
          // __ccv_frame_offset is CCVPointerPairs' own: it names a frame
          // object to the backend and passes nothing at run time.
          const Function *Callee = CB->getCalledFunction();
          if (CB->getIntrinsicID() == Intrinsic::not_intrinsic &&
              !CB->isInlineAsm() &&
              !(Callee && Callee->getName() == "__ccv_frame_offset"))
            for (const Use &A : CB->args())
              if (A->getType()->isPointerTy()) {
                report(I, "pointer passed across a call",
                       "invariant 11: the calling convention has no way to pass "
                       "an address -- see F-22",
                       Problems);
                break;
              }
        }

        // --- a pointer READ out of memory ---------------------------------
        //
        // CCVPointerPairs splits a pointer load into two 32-bit loads and
        // §5.7's window/offset split (CP-3, O-54), which is how
        // `multi_tensor_apply`'s table of tensor pointers is read (F-147).
        // What is left here is what that cannot do: an atomic load, which two
        // loads would not keep single-copy atomic, or a pointer into .shared
        // or a frame, which is not a windowed address.
        if (auto *LI = dyn_cast<LoadInst>(&I))
          if (LI->getType()->isPointerTy())
            report(I, "pointer loaded from memory",
                   "memory holds a pointer as a flat 64-bit address (ISA v1.9 "
                   "§5.7), read as two 32-bit loads; this load is atomic, or "
                   "of a .shared or frame pointer, and cannot be split -- see "
                   "F-147",
                   Problems);

        // --- an address the DAGCombine whitelist will not consume ---------
        const Value *Ptr = nullptr;
        if (auto *LI = dyn_cast<LoadInst>(&I))
          Ptr = LI->getPointerOperand();
        else if (auto *SI = dyn_cast<StoreInst>(&I))
          Ptr = SI->getPointerOperand();
        if (Ptr) {
          // Look through getelementptr to the underlying address computation.
          // An earlier version checked only a direct inttoptr, so every
          // GEP-based access -- which is every array access clang emits --
          // slipped past and crashed in the type legalizer instead.
          const Value *Base = Ptr;
          while (const auto *GEP = dyn_cast<GetElementPtrInst>(Base))
            Base = GEP->getPointerOperand();
          // Only a DYNAMIC index counts against the AGU's register inputs. A
          // constant one is a displacement -- Format D base+index has an 8-bit
          // signed field for it, and a constant too large for the field folds
          // into the index register at the cost of one `add`. Counting them as
          // register addends made this check DISAGREE with the DAG matcher in
          // the safe direction for the unaligned shape and the unsafe direction
          // for the aligned one: `out[i + 1]` on an aligned pointer counted two,
          // passed here, and then segfaulted the type legalizer because the
          // matcher genuinely did not implement the displacement (F-142).
          unsigned GEPIndices = 0;
          for (const Value *W = Ptr; ;) {
            const auto *G = dyn_cast<GetElementPtrInst>(W);
            if (!G)
              break;
            if (!G->hasAllZeroIndices() && !G->hasAllConstantIndices())
              ++GEPIndices;
            W = G->getPointerOperand();
          }
          if (const auto *ITP = dyn_cast<IntToPtrInst>(Base)) {
            // One window plus at most two register addends: an in-window
            // offset and an index. Two are folded into one register by the
            // backend (§5.5); three would not fit.
            int N = baseAddends(ITP->getOperand(0));
            if (N < 0 || unsigned(N) + GEPIndices > 2)
              report(I, "unsupported address shape",
                     "the address is not a window plus at most an in-window "
                     "offset and an index, so it has more register addends "
                     "than the AGU has inputs (§5.1) "
                     "and cannot be folded into a Format D addressing mode",
                     Problems);
          }
        }
      }
    }
  }

  // --- a .shared object aligned past the 128-byte granule (WA-4, CP-85) -----
  // CCVLowerShared bakes each .shared object's offset into the code, counted
  // from the CTA's allocation base, so the code assumes that base is aligned
  // to every object's alignment. RAU places a CTA's region on a 128-byte
  // granule (one row of the 32 four-byte banks) and promises nothing more, so
  // a larger alignment (__align__(256), alignas(256)) would hold only by luck.
  // Reported at the object's first use in code; an unused one is laid out by
  // no one.
  for (GlobalVariable &G : M.globals()) {
    if (G.getAddressSpace() != 3 || !G.getAlign() || G.getAlign()->value() <= 128)
      continue;
    SmallVector<const User *, 8> Work(G.users());
    const Instruction *At = nullptr;
    while (!Work.empty() && !At) {
      const User *U = Work.pop_back_val();
      if ((At = dyn_cast<Instruction>(U)))
        break;
      if (isa<ConstantExpr>(U))
        Work.append(U->user_begin(), U->user_end());
    }
    if (At)
      report(*At, ".shared object aligned past 128 bytes",
             "a CTA's .shared allocation starts on a 128-byte granule and on "
             "nothing coarser (WA-4), and the object's offset is fixed at "
             "compile time; align it to 128 bytes or less",
             Problems);
  }

  // --- a kernel whose .shared no CTA can hold (WA-15 (6), CP-87) ----------
  // RAU gives a CTA at most 128 KB of .shared. A kernel's need is fixed at
  // compile time, the furthest object its code or calls reach in the
  // module's one layout (CCVSharedLayout.h), so a kernel past it could never
  // be admitted and is refused here. Reported at the kernel's first
  // instruction.
  {
    CCVSharedLayout L = ccvLayoutShared(M);
    for (Function &F : M) {
      uint64_t Need = L.Need.lookup(&F);
      if (F.isDeclaration() || !ccvIsKernel(F) || Need <= CCVMaxSharedBytes)
        continue;
      report(F.getEntryBlock().front(), ".shared past 128 KB",
             "the kernel reaches " + std::to_string(Need) + " bytes of .shared "
             "through its code and calls, and RAU gives a CTA at most 131072 "
             "(WA-15 (6)), so it could never be launched",
             Problems);
    }
  }

  if (Problems.empty())
    return true;
  Err << "ccv: this module cannot be lowered for the CCV target:\n";
  for (const std::string &P : Problems)
    Err << "  - " << P << "\n";
  return false;
}

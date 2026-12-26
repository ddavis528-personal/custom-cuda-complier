//===-- CCVReconvLayout.cpp - lay blocks out so lanes reconverge ---------===//
//
// PF-73, AR 623: layout for reconvergence.
//
// WHY LAYOUT IS A REFERENCE POINT ON THIS MACHINE. §1 gives every lane its own
// PC and the issue stage groups lanes by PC, lowest PC first (ccv-sim; FET's
// policy, O-60). No instruction marks a reconvergence point (backend-context
// §5.2). Lanes that diverge at a branch meet again only when the lanes behind
// catch up with the ones ahead, and under lowest-PC-first the ones behind are
// the ones at lower PCs. So lanes meet at a block only if every block they
// could still be in sits BELOW it in PC: the lowest-PC group then runs until it
// reaches the meeting block and waits there, by construction, for the rest.
//
// When a block of the region sits above the meeting point, the lanes that
// reach the meeting point first run on past it -- they are now the lowest --
// and the warp stays split until some later point happens to line up. CP-124
// measured what that costs: pathtrace-spp1 issued 58% more groups after a
// change to one select, because a block moved, and average active lanes per
// group fell from 5.3 to 3.2.
//
// THE INVARIANT this pass establishes, and reports with -ccv-layout-report:
//  (R) for every conditional branch B with an immediate post-dominator P,
//      every block that lies on a path from B to P, without passing P and
//      without taking the back edge of a loop that holds both B and P, sits
//      below P in PC (round that back edge is the next iteration, which (L)
//      makes a meeting point of its own);
//  (X) for every loop, every block its exits reach sits above every block
//      of the loop;
//  (L) every loop has one latch, the only block that branches to its header,
//      and it is the loop's highest block. Lanes that `continue` then wait
//      there for the rest of the iteration's lanes, which sit below it, and
//      the warp starts the next iteration whole. With two latches, the lanes
//      at the lower one go round first and run the next iteration while the
//      others are still in this one (FA rev 235).
//  (N) no loop closes more than one loop of the IR's nest: each of the
//      source's loops keeps a header of its own (THE NEST, below).
// A branch whose paths end in different exits has no P and is not counted;
// an exit edge to an enclosing loop's header is a back edge of that loop, so
// it cannot sit above, and is counted apart.
//
// THE ORDER. A topological order of the CFG with each loop kept contiguous and
// its back edges removed, recursively, loop by loop. In a reducible CFG every
// path from B to P is a forward path at some loop level, so P follows the
// region; a loop's exits follow the whole loop. Among blocks that are ready,
// the one that came first in the order block placement chose goes first, so
// the pass moves only what the invariant needs to move. An irreducible
// function, or one whose terminators cannot be analysed, keeps block
// placement's order and is reported.
//
// THE LATCH. A loop with more than one latch gets a new block at its end that
// branches to the header, and its latches branch to that block instead
// (-ccv-merge-latches, LLVM's loop-simplify form, which later passes undo).
// The latch the order puts just below it falls through; each other one pays
// one branch, taken by the lanes on that arm only.
//
// THE NEST. Codegen can fold an outer loop's header into the inner loop's when
// the outer header holds nothing but PHIs: `while (a) { while (b) ..; ..; }`
// then reaches the machine as one loop with two latches, and merging those
// would turn the source's while-while into an if-if (CP-126: pathtrace-prod's
// leaf loop fell from 3.41 to 2.19 lanes a group). Before it merges latches
// the pass asks the IR's loop nest, which codegen keeps, which loop each latch
// closes, and gives each enclosing loop a header of its own again
// (-ccv-separate-nests): a new block above the shared one, entered from
// outside and from that loop's latches.
//
// Placed first in addPreEmitPass: after block placement, whose order it
// starts from, and before chwidth, pseudo expansion and compression, none of
// which moves a block.
//
//===----------------------------------------------------------------------===//

#include "CCVInstrInfo.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/CodeGen/MachineDominators.h"
#include "llvm/CodeGen/MachineFunctionPass.h"
#include "llvm/CodeGen/MachineJumpTableInfo.h"
#include "llvm/CodeGen/MachineLoopInfo.h"
#include "llvm/CodeGen/MachinePostDominators.h"
#include "llvm/CodeGen/TargetInstrInfo.h"
#include "llvm/CodeGen/TargetSubtargetInfo.h"
#include "llvm/IR/Dominators.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/raw_ostream.h"
#include <map>
#include <queue>

using namespace llvm;

#define DEBUG_TYPE "ccv-reconv-layout"

static cl::opt<bool> ReconvLayout(
    "ccv-reconv-layout", cl::init(true), cl::Hidden,
    cl::desc("PF-73 (AR 623): lay blocks out so every branch's "
             "post-dominator sits above its region and every loop's exits "
             "above its body"));

static cl::opt<bool> MergeLatches(
    "ccv-merge-latches", cl::init(true), cl::Hidden,
    cl::desc("with -ccv-reconv-layout, give every loop one latch, at its "
             "highest PC (FA rev 235)"));

static cl::opt<bool> SeparateNests(
    "ccv-separate-nests", cl::init(true), cl::Hidden,
    cl::desc("with -ccv-merge-latches, first give each IR loop that shares a "
             "machine header with a nested one a header of its own"));

static cl::opt<bool> LayoutDetail(
    "ccv-layout-detail", cl::init(false), cl::Hidden,
    cl::desc("with -ccv-layout-report, name each violation's blocks"));

static cl::opt<bool> LayoutReport(
    "ccv-layout-report", cl::init(false), cl::Hidden,
    cl::desc("print, per function, the reconvergence layout invariant's "
             "branches and violations (tools/check-layout.py)"));

namespace {

struct Counts {
  unsigned Branches = 0;  // conditional branches with a post-dominator
  unsigned RegionBad = 0; // (R) violated
  unsigned Loops = 0;
  unsigned ExitBad = 0;   // (X) violated
  unsigned ExitBack = 0;  // exits to an enclosing header: unavoidable
  unsigned LatchBad = 0;  // (L) violated
  unsigned NestBad = 0;   // (N) violated
};

class CCVReconvLayout : public MachineFunctionPass {
public:
  static char ID;
  CCVReconvLayout() : MachineFunctionPass(ID) {}
  StringRef getPassName() const override {
    return "CCV reconvergence layout";
  }
  void getAnalysisUsage(AnalysisUsage &AU) const override {
    AU.addRequired<MachineLoopInfo>();
    AU.addRequired<MachinePostDominatorTree>();
    MachineFunctionPass::getAnalysisUsage(AU);
  }
  bool runOnMachineFunction(MachineFunction &MF) override;

private:
  MachineLoopInfo *MLI = nullptr;
  const TargetInstrInfo *TII = nullptr;

  Counts measure(MachineFunction &MF, MachinePostDominatorTree &PDT);
  bool order(MachineLoop *L, MachineBasicBlock *Entry,
             const DenseMap<MachineBasicBlock *, unsigned> &Idx,
             std::vector<MachineBasicBlock *> &Out);
  bool relayout(MachineFunction &MF, MachinePostDominatorTree &PDT);
  bool mergeLatches(MachineFunction &MF);
  bool separateNests(MachineFunction &MF);
  bool latchNest(MachineLoop *L, const LoopInfo &LI,
                 std::map<unsigned, SmallVector<MachineBasicBlock *, 4>> &ByDepth);
  MachineBasicBlock *newJumpTo(MachineFunction &MF, MachineBasicBlock *H);
  void redirect(MachineFunction &MF, MachineBasicBlock *X,
                MachineBasicBlock *From, MachineBasicBlock *To);
};

} // namespace

char CCVReconvLayout::ID = 0;

Counts CCVReconvLayout::measure(MachineFunction &MF,
                                MachinePostDominatorTree &PDT) {
  Counts C;
  DenseMap<const MachineBasicBlock *, unsigned> Pos;
  unsigned N = 0;
  for (MachineBasicBlock &B : MF)
    Pos[&B] = N++;

  for (MachineBasicBlock &B : MF) {
    if (B.succ_size() < 2)
      continue;
    MachineDomTreeNode *Node = PDT.getNode(&B);
    if (!Node || !Node->getIDom())
      continue;
    MachineBasicBlock *P = Node->getIDom()->getBlock();
    if (!P)
      continue; // the virtual exit: the paths end in different exits
    ++C.Branches;
    // Every block reachable from B without passing P. The next iteration of
    // a loop that holds both B and P is not B's region: lanes there meet P
    // again on the way round.
    auto Round = [&](MachineBasicBlock *X, MachineBasicBlock *S) {
      MachineLoop *SL = MLI->getLoopFor(S);
      return SL && SL->getHeader() == S && SL->contains(X) &&
             SL->contains(&B) && SL->contains(P);
    };
    SmallPtrSet<MachineBasicBlock *, 32> Seen;
    SmallVector<MachineBasicBlock *, 32> Work{&B};
    Seen.insert(&B);
    while (!Work.empty()) {
      MachineBasicBlock *X = Work.pop_back_val();
      for (MachineBasicBlock *S : X->successors())
        if (!Round(X, S) && S != P && Seen.insert(S).second)
          Work.push_back(S);
    }
    // Of those, the ones that go on to P in this iteration. A block that
    // reaches P only round the back edge (a `continue`) meets P's lanes at
    // the loop's header, whatever its place.
    SmallPtrSet<MachineBasicBlock *, 32> Meets;
    Work.push_back(P);
    while (!Work.empty()) {
      MachineBasicBlock *X = Work.pop_back_val();
      for (MachineBasicBlock *Q : X->predecessors())
        if (Seen.count(Q) && !Round(Q, X) && Meets.insert(Q).second)
          Work.push_back(Q);
    }
    bool Bad = false;
    MachineBasicBlock *Above = nullptr;
    for (MachineBasicBlock *X : Meets)
      if (Pos[X] > Pos[P] && (!Above || Pos[X] > Pos[Above])) {
        Bad = true;
        Above = X;
      }
    C.RegionBad += Bad;
    if (Bad && LayoutDetail) {
      errs() << "ccv-layout-detail: " << MF.getName() << " bb." << B.getNumber()
             << " at " << Pos[&B] << " meets at bb." << P->getNumber() << " at "
             << Pos[P] << ", bb." << Above->getNumber() << " at " << Pos[Above]
             << " (loop depth B " << MLI->getLoopDepth(&B) << ", P "
             << MLI->getLoopDepth(P) << ", it " << MLI->getLoopDepth(Above)
             << ", succs";
      for (MachineBasicBlock *T : Above->successors())
        errs() << " bb." << T->getNumber() << "@" << Pos[T]
               << (MLI->getLoopFor(T) && MLI->getLoopFor(T)->getHeader() == T ? "h" : "");
      errs() << ")\n";
    }
  }

  DominatorTree DT(MF.getFunction());
  LoopInfo LI(DT);
  for (MachineLoop *Top : *MLI) {
    SmallVector<MachineLoop *, 8> Work{Top};
    while (!Work.empty()) {
      MachineLoop *L = Work.pop_back_val();
      Work.append(L->begin(), L->end());
      ++C.Loops;
      unsigned Max = 0;
      for (MachineBasicBlock *B : L->blocks())
        Max = std::max(Max, Pos[B]);
      std::map<unsigned, SmallVector<MachineBasicBlock *, 4>> ByDepth;
      bool NestBad = latchNest(L, LI, ByDepth) && ByDepth.size() > 1;
      C.NestBad += NestBad;
      if (NestBad && LayoutDetail)
        errs() << "ccv-layout-detail: " << MF.getName() << " loop bb."
               << L->getHeader()->getNumber() << ": closes " << ByDepth.size()
               << " IR loops\n";
      MachineBasicBlock *Latch = L->getLoopLatch(); // null unless just one
      bool LatchBad = !Latch || Pos[Latch] != Max;
      C.LatchBad += LatchBad;
      if (LatchBad && LayoutDetail)
        errs() << "ccv-layout-detail: " << MF.getName() << " loop bb."
               << L->getHeader()->getNumber() << ": "
               << (Latch ? "its latch is not its highest block"
                         : "more than one latch")
               << "\n";
      SmallVector<MachineBasicBlock *, 4> Exits;
      L->getExitBlocks(Exits);
      for (MachineBasicBlock *E : Exits) {
        bool Back = false;
        for (MachineLoop *P = L->getParentLoop(); P; P = P->getParentLoop())
          Back |= P->getHeader() == E;
        if (Back)
          ++C.ExitBack;
        else if (Pos[E] < Max)
          ++C.ExitBad;
      }
    }
  }
  return C;
}

/// The blocks of L (the function when L is null), in an order that keeps each
/// subloop contiguous and is topological once L's own back edges are removed.
bool CCVReconvLayout::order(MachineLoop *L, MachineBasicBlock *Entry,
                            const DenseMap<MachineBasicBlock *, unsigned> &Idx,
                            std::vector<MachineBasicBlock *> &Out) {
  // A node at this level is a block whose innermost loop is L, or the header
  // of a subloop of L standing for all of it.
  auto NodeOf = [&](MachineBasicBlock *B) -> MachineBasicBlock * {
    MachineLoop *X = MLI->getLoopFor(B);
    if (X == L)
      return B;
    while (X && X->getParentLoop() != L)
      X = X->getParentLoop();
    return X ? X->getHeader() : nullptr; // null: outside L
  };
  auto Members = [&](MachineBasicBlock *N) {
    SmallVector<MachineBasicBlock *, 8> V;
    MachineLoop *X = MLI->getLoopFor(N);
    if (X != L && X && X->getHeader() == N) {
      while (X->getParentLoop() != L)
        X = X->getParentLoop();
      V.append(X->block_begin(), X->block_end());
    } else {
      V.push_back(N);
    }
    return V;
  };

  SmallVector<MachineBasicBlock *, 32> Nodes;
  if (L) {
    for (MachineBasicBlock *B : L->blocks())
      if (NodeOf(B) == B)
        Nodes.push_back(B);
  } else {
    for (MachineBasicBlock &B : *Entry->getParent())
      if (NodeOf(&B) == &B)
        Nodes.push_back(&B);
  }

  DenseMap<MachineBasicBlock *, unsigned> InDeg;
  DenseMap<MachineBasicBlock *, SmallVector<MachineBasicBlock *, 4>> Succs;
  for (MachineBasicBlock *N : Nodes) {
    InDeg.try_emplace(N, 0);
    SmallPtrSet<MachineBasicBlock *, 8> Done;
    for (MachineBasicBlock *B : Members(N))
      for (MachineBasicBlock *S : B->successors()) {
        MachineBasicBlock *T = NodeOf(S);
        if (!T || T == N || (L && S == L->getHeader()))
          continue; // leaves L, stays in N, or is L's back edge
        if (Done.insert(T).second) {
          Succs[N].push_back(T);
          ++InDeg[T];
        }
      }
  }

  // L's latch, or the subloop holding it, goes last, so that it is L's
  // highest block (L).
  MachineBasicBlock *LatchNode = nullptr;
  if (L)
    if (MachineBasicBlock *Latch = L->getLoopLatch())
      LatchNode = NodeOf(Latch);
  auto Later = [&](MachineBasicBlock *A, MachineBasicBlock *B) {
    return std::make_pair(A == LatchNode, Idx.lookup(A)) >
           std::make_pair(B == LatchNode, Idx.lookup(B));
  };
  std::priority_queue<MachineBasicBlock *, std::vector<MachineBasicBlock *>,
                      decltype(Later)>
      Ready(Later);
  for (MachineBasicBlock *N : Nodes)
    if (InDeg[N] == 0)
      Ready.push(N);
  unsigned Emitted = 0;
  while (!Ready.empty()) {
    MachineBasicBlock *N = Ready.top();
    Ready.pop();
    ++Emitted;
    MachineLoop *X = MLI->getLoopFor(N);
    if (X != L && X && X->getHeader() == N) {
      while (X->getParentLoop() != L)
        X = X->getParentLoop();
      if (!order(X, N, Idx, Out))
        return false;
    } else {
      Out.push_back(N);
    }
    for (MachineBasicBlock *T : Succs[N])
      if (--InDeg[T] == 0)
        Ready.push(T);
  }
  // A node never ready is on a cycle that is not a natural loop: irreducible.
  // An unreachable block is ready at once and lands by its old position.
  if (Emitted != Nodes.size())
    return false;
  return Out.empty() || L || Out.front() == Entry;
}

/// Give every loop with more than one latch a new block that branches to its
/// header, and send its latches there. Loops whose latches cannot all be
/// analysed are left as they are, and (L) reports them.
bool CCVReconvLayout::mergeLatches(MachineFunction &MF) {
  struct Merge {
    MachineBasicBlock *Header;
    SmallVector<MachineBasicBlock *, 4> Latches;
  };
  SmallVector<Merge, 8> Todo;
  SmallVector<MachineLoop *, 8> Work(MLI->begin(), MLI->end());
  while (!Work.empty()) {
    MachineLoop *L = Work.pop_back_val();
    Work.append(L->begin(), L->end());
    Merge M{L->getHeader(), {}};
    bool Ok = true;
    for (MachineBasicBlock *P : M.Header->predecessors())
      if (L->contains(P)) {
        MachineBasicBlock *T = nullptr, *F = nullptr;
        SmallVector<MachineOperand, 2> Cond;
        Ok &= !TII->analyzeBranch(*P, T, F, Cond);
        M.Latches.push_back(P);
      }
    if (Ok && M.Latches.size() > 1)
      Todo.push_back(M);
  }
  // Each loop's latches branch to its own header, so the merges are
  // independent: a new block belongs to its loop alone.
  for (Merge &M : Todo) {
    MachineBasicBlock *NB = newJumpTo(MF, M.Header);
    for (MachineBasicBlock *X : M.Latches)
      redirect(MF, X, M.Header, NB);
  }
  return !Todo.empty();
}

/// A new block at the end of MF that branches to H, live into as H is.
MachineBasicBlock *CCVReconvLayout::newJumpTo(MachineFunction &MF,
                                              MachineBasicBlock *H) {
  MachineBasicBlock *NB = MF.CreateMachineBasicBlock(H->getBasicBlock());
  MF.insert(MF.end(), NB);
  TII->insertBranch(*NB, H, nullptr, {}, DebugLoc());
  NB->addSuccessor(H);
  for (const MachineBasicBlock::RegisterMaskPair &LI : H->liveins())
    NB->addLiveIn(LI);
  return NB;
}

/// Send X's edges to From to To instead. X's terminators must be analysable.
void CCVReconvLayout::redirect(MachineFunction &MF, MachineBasicBlock *X,
                               MachineBasicBlock *From, MachineBasicBlock *To) {
  auto Next = std::next(X->getIterator());
  MachineBasicBlock *Prev = Next == MF.end() ? nullptr : &*Next;
  X->ReplaceUsesOfBlockWith(From, To);
  // A block that fell through to From now needs a branch to To: telling
  // updateTerminator To was its fall-through puts one there.
  X->updateTerminator(Prev == From ? To : Prev);
}

/// Sort L's latches by the depth of the IR loop each one closes: the
/// innermost loop of the IR nest around L's header's IR block that holds the
/// latch's. False when the IR cannot say (a block with no IR block, a header
/// in no IR loop, a latch outside the header's nest).
bool CCVReconvLayout::latchNest(
    MachineLoop *L, const LoopInfo &LI,
    std::map<unsigned, SmallVector<MachineBasicBlock *, 4>> &ByDepth) {
  MachineBasicBlock *H = L->getHeader();
  const BasicBlock *HB = H->getBasicBlock();
  Loop *IL = HB ? LI.getLoopFor(HB) : nullptr;
  if (!IL)
    return false;
  for (MachineBasicBlock *P : H->predecessors()) {
    if (!L->contains(P))
      continue;
    const BasicBlock *PB = P->getBasicBlock();
    Loop *C = IL;
    while (C && !(PB && C->contains(PB)))
      C = C->getParentLoop();
    if (!C)
      return false;
    ByDepth[C->getLoopDepth()].push_back(P);
  }
  return true;
}

/// For each machine loop whose latches close different loops of the IR's
/// nest (an outer loop's empty header folded into the inner one's), give
/// each enclosing IR loop its own header again, outermost first: a new block
/// that branches to the shared header, which the loop's entries and that IR
/// loop's latches now branch to. A loop the IR cannot account for (a block
/// with no IR block, a latch outside every loop of the header's nest, a
/// terminator that cannot be analysed) is left as it is.
bool CCVReconvLayout::separateNests(MachineFunction &MF) {
  DominatorTree DT(MF.getFunction());
  LoopInfo LI(DT);
  struct Split {
    MachineBasicBlock *Header;
    SmallVector<MachineBasicBlock *, 4> Entries;
    // latches by the depth of the IR loop they close, outermost first
    std::map<unsigned, SmallVector<MachineBasicBlock *, 4>> ByDepth;
  };
  auto Analysable = [&](MachineBasicBlock *X) {
    MachineBasicBlock *T = nullptr, *F = nullptr;
    SmallVector<MachineOperand, 2> Cond;
    return !TII->analyzeBranch(*X, T, F, Cond);
  };
  SmallVector<Split, 8> Todo;
  SmallVector<MachineLoop *, 8> Work(MLI->begin(), MLI->end());
  while (!Work.empty()) {
    MachineLoop *L = Work.pop_back_val();
    Work.append(L->begin(), L->end());
    MachineBasicBlock *H = L->getHeader();
    Split S{H, {}, {}};
    bool Ok = H != &MF.front() && latchNest(L, LI, S.ByDepth);
    for (MachineBasicBlock *P : H->predecessors()) {
      Ok &= Analysable(P);
      if (!L->contains(P))
        S.Entries.push_back(P);
    }
    if (Ok && !S.Entries.empty() && S.ByDepth.size() > 1)
      Todo.push_back(std::move(S));
  }
  // Each split touches only its own header's predecessors, and a block that
  // is a predecessor of two headers is redirected only at its edge to each.
  for (Split &S : Todo) {
    SmallVector<MachineBasicBlock *, 4> In = S.Entries;
    auto Innermost = std::prev(S.ByDepth.end());
    for (auto It = S.ByDepth.begin(); It != Innermost; ++It) {
      MachineBasicBlock *NB = newJumpTo(MF, S.Header);
      for (MachineBasicBlock *X : In)
        redirect(MF, X, S.Header, NB);
      for (MachineBasicBlock *X : It->second)
        redirect(MF, X, S.Header, NB);
      In.assign(1, NB);
    }
  }
  return !Todo.empty();
}

bool CCVReconvLayout::relayout(MachineFunction &MF,
                               MachinePostDominatorTree &PDT) {
  if (MF.getJumpTableInfo() && !MF.getJumpTableInfo()->isEmpty())
    return false;
  DenseMap<MachineBasicBlock *, unsigned> Idx;
  DenseMap<MachineBasicBlock *, MachineBasicBlock *> OldNext;
  auto Snapshot = [&]() {
    Idx.clear();
    OldNext.clear();
    unsigned N = 0;
    for (MachineBasicBlock &B : MF) {
      Idx[&B] = N++;
      auto Next = std::next(B.getIterator());
      OldNext[&B] = Next == MF.end() ? nullptr : &*Next;
      if (B.hasAddressTaken() || B.isEHPad())
        return false;
      MachineBasicBlock *T = nullptr, *F = nullptr;
      SmallVector<MachineOperand, 2> Cond;
      if (TII->analyzeBranch(B, T, F, Cond) && B.canFallThrough())
        return false; // falls through past a terminator we cannot rewrite
    }
    return true;
  };
  if (!Snapshot())
    return false;

  std::vector<MachineBasicBlock *> Out;
  if (!order(nullptr, &MF.front(), Idx, Out) || Out.size() != MF.size())
    return false;
  // The order exists (the CFG is reducible).
  // Separating nests and merging latches keep it so.
  bool Merged = false;
  auto Recompute = [&]() {
    Merged = true;
    MachineDominatorTree MDT(MF);
    MLI->releaseMemory();
    MLI->calculate(MDT);
    PDT.getBase().recalculate(MF);
  };
  if (MergeLatches && ccvOptOn(SeparateNests) && separateNests(MF))
    Recompute();
  if (MergeLatches && mergeLatches(MF))
    Recompute();
  if (Merged) {
    Out.clear();
    if (!Snapshot() || !order(nullptr, &MF.front(), Idx, Out) ||
        Out.size() != MF.size())
      report_fatal_error("ccv-reconv-layout: no order after merging latches");
  }
  bool Same = !Merged;
  for (unsigned I = 0; I != Out.size(); ++I)
    Same &= Idx[Out[I]] == I;
  if (Same)
    return false;

  for (unsigned I = 1; I != Out.size(); ++I)
    Out[I]->moveAfter(Out[I - 1]);
  for (MachineBasicBlock *B : Out) {
    MachineBasicBlock *T = nullptr, *F = nullptr;
    SmallVector<MachineOperand, 2> Cond;
    if (!TII->analyzeBranch(*B, T, F, Cond))
      B->updateTerminator(OldNext[B]);
  }
  return true;
}

bool CCVReconvLayout::runOnMachineFunction(MachineFunction &MF) {
  MLI = &getAnalysis<MachineLoopInfo>();
  TII = MF.getSubtarget().getInstrInfo();
  auto &PDT = getAnalysis<MachinePostDominatorTree>();

  bool Changed = false;
  bool Kept = false;
  if (ccvOptOn(ReconvLayout)) {
    Changed = relayout(MF, PDT);
    // relayout returns false both when the order already held and when it
    // could not run; the report below says which by its violations.
    Kept = !Changed;
  }
  if (LayoutReport) {
    Counts C = measure(MF, PDT);
    errs() << "ccv-layout: " << MF.getName() << " branches=" << C.Branches
           << " region-bad=" << C.RegionBad << " loops=" << C.Loops
           << " exit-bad=" << C.ExitBad << " exit-back=" << C.ExitBack
           << " latch-bad=" << C.LatchBad << " nest-bad=" << C.NestBad
           << (ccvOptOn(ReconvLayout) ? (Kept ? " kept" : " moved") : " off")
           << "\n";
  }
  // Moving blocks leaves the CFG as it was; merging latches changes it, and
  // the trees were recalculated then. Nothing after this pass reads block
  // order from an analysis.
  return Changed;
}

namespace llvm {
FunctionPass *createCCVReconvLayout() { return new CCVReconvLayout(); }
} // namespace llvm

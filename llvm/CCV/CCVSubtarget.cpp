//===-- CCVSubtarget.cpp --------------------------------------------------===//
#include "CCVSubtarget.h"
#include "llvm/Support/CommandLine.h"

#define GET_SUBTARGETINFO_TARGET_DESC
#define GET_SUBTARGETINFO_CTOR
#include "CCVGenSubtargetInfo.inc"

using namespace llvm;

void CCVSubtarget::anchor() {}

CCVSubtarget::CCVSubtarget(const Triple &TT, StringRef CPU, StringRef FS,
                           const TargetMachine &TM, unsigned NarrowRegs)
    : CCVGenSubtargetInfo(TT, CPU, /*TuneCPU=*/CPU, FS), NarrowRegs(NarrowRegs),
      InstrInfo(),
      FrameLowering(), TLInfo(TM, *this) {}

// PF-73 (4): schedule each block on the core's latencies before allocation.
static cl::opt<bool> SchedOpt(
    "ccv-sched", cl::init(false), cl::Hidden,
    cl::desc("PF-73 (4): run the machine scheduler on CCVModel"));

bool CCVSubtarget::enableMachineScheduler() const { return ccvOptOn(SchedOpt); }

// PF-73 (4): the same model after allocation, where it can add no spill.
static cl::opt<bool> PostSchedOpt(
    "ccv-sched-post", cl::init(false), cl::Hidden,
    cl::desc("PF-73 (4): run the post-RA machine scheduler on CCVModel"));
bool CCVSubtarget::enablePostRAScheduler() const { return ccvOptOn(PostSchedOpt); }
bool CCVSubtarget::enablePostRAMachineScheduler() const {
  return ccvOptOn(PostSchedOpt);
}

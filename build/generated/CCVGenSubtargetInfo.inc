/*===- TableGen'erated file -------------------------------------*- C++ -*-===*\
|*                                                                            *|
|* Subtarget Enumeration Source Fragment                                      *|
|*                                                                            *|
|* Automatically generated file, do not edit!                                 *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/


#ifdef GET_SUBTARGETINFO_ENUM
#undef GET_SUBTARGETINFO_ENUM

namespace llvm {
} // end namespace llvm

#endif // GET_SUBTARGETINFO_ENUM


#ifdef GET_SUBTARGETINFO_MACRO
#undef GET_SUBTARGETINFO_MACRO
#endif // GET_SUBTARGETINFO_MACRO


#ifdef GET_SUBTARGETINFO_MC_DESC
#undef GET_SUBTARGETINFO_MC_DESC

namespace llvm {

#ifdef DBGFIELD
#error "<target>GenSubtargetInfo.inc requires a DBGFIELD macro"
#endif
#if !defined(NDEBUG) || defined(LLVM_ENABLE_DUMP)
#define DBGFIELD(x) x,
#else
#define DBGFIELD(x)
#endif

// ===============================================================
// Data tables for the new per-operand machine model.

// {ProcResourceIdx, ReleaseAtCycle, AcquireAtCycle}
extern const llvm::MCWriteProcResEntry CCVWriteProcResTable[] = {
  { 0,  0,  0 }, // Invalid
  { 1,  1,   0}, // #1
  { 4,  1,   0}, // #2
  { 3,  1,   0}, // #3
  { 2,  1,   0} // #4
}; // CCVWriteProcResTable

// {Cycles, WriteResourceID}
extern const llvm::MCWriteLatencyEntry CCVWriteLatencyTable[] = {
  { 0,  0}, // Invalid
  { 4,  0}, // #1 WriteCCVLane
  {12,  0}, // #2 CCVWrSfu
  { 3,  0}, // #3 CCVWrRcu
  { 5,  0}, // #4 CCVWrColl
  {14,  0}, // #5 CCVWrLoad
  { 1,  0}, // #6 CCVWrStore
  {16,  0} // #7 CCVWrAtom
}; // CCVWriteLatencyTable

// {UseIdx, WriteResourceID, Cycles}
extern const llvm::MCReadAdvanceEntry CCVReadAdvanceTable[] = {
  {0,  0,  0}, // Invalid
}; // CCVReadAdvanceTable

// {Name, NumMicroOps, BeginGroup, EndGroup, RetireOOO, WriteProcResIdx,#, WriteLatencyIdx,#, ReadAdvanceIdx,#}
static const llvm::MCSchedClassDesc CCVModelSchedClasses[] = {
  {DBGFIELD("InvalidSchedClass")  8191, false, false, false, 0, 0,  0, 0,  0, 0},
  {DBGFIELD("WriteCCVLane")       1, false, false, false,  1, 1,  1, 1,  0, 0}, // #1
  {DBGFIELD("RCP_F32_RCP_F32_P_RCP_U32_RSQRT_F32_SQRT_F32_SIN_F32_COS_F32_EX2_F32_LG2_F32") 1, false, false, false,  2, 1,  2, 1,  0, 0}, // #2
  {DBGFIELD("POR_PAND_PXOR_PMOV_PMOV_IMM_PSEUDO_PAND_PSEUDO_PMOV_PSEUDO_POR_PSEUDO_PXOR_MOVI_MOVI48_C_MOVI_BRA_BRA_PRED_C_BRA_PSEUDO_BRA_PRED") 1, false, false, false,  3, 1,  3, 1,  0, 0}, // #3
  {DBGFIELD("SHFL_BFLY_SHFL_BFLY_R_SHFL_DOWN_SHFL_DOWN_R_SHFL_IDX_SHFL_IDX_R_SHFL_UP_SHFL_UP_R_VOTE_ALL_VOTE_ANY_C_VOTE_ALL_C_VOTE_ANY_BALLOT_C_BALLOT_UNBALLOT") 1, false, false, false,  3, 1,  4, 1,  0, 0}, // #4
  {DBGFIELD("LD_GLOBAL_LD_GLOBAL_IDX_LD_GLOBAL_IDX_W16_LD_GLOBAL_IDX_W8_LD_GLOBAL_P_LD_GLOBAL_SLOT_LD_GLOBAL_SLOT_W16_LD_GLOBAL_SLOT_W8_LD_GLOBAL_W16_LD_GLOBAL_W8_LD_LOCAL_LD_PRED_G_LD_PRED_LOCAL_LD_PRED_S_LD_SHARED_LD_SHARED_IDX_LD_SHARED_W16_LD_SHARED_W8_C_LD_GLOBAL_C_LD_SHARED_SZ_GLOBAL_LD_S16_SZ_GLOBAL_LD_S16_W16_SZ_GLOBAL_LD_S8_SZ_GLOBAL_LD_S8_W16_SZ_GLOBAL_LD_U16_SZ_GLOBAL_LD_U16_W16_SZ_GLOBAL_LD_U8_SZ_GLOBAL_LD_U8_W16_SZ_SHARED_LD_S16_SZ_SHARED_LD_S8_SZ_SHARED_LD_U16_SZ_SHARED_LD_U8_PSEUDO_LD_PRED") 1, false, false, false,  4, 1,  5, 1,  0, 0}, // #5
  {DBGFIELD("ST_GLOBAL_ST_GLOBAL_IDX_ST_GLOBAL_IDX_W16_ST_GLOBAL_IDX_W8_ST_GLOBAL_SLOT_ST_GLOBAL_SLOT_W16_ST_GLOBAL_SLOT_W8_ST_GLOBAL_W16_ST_GLOBAL_W8_ST_LOCAL_ST_PRED_G_ST_PRED_LOCAL_ST_PRED_S_ST_SHARED_ST_SHARED_IDX_ST_SHARED_W16_ST_SHARED_W8_C_ST_GLOBAL_C_ST_SHARED_SZ_GLOBAL_ST_16_SZ_GLOBAL_ST_16_W16_SZ_GLOBAL_ST_8_SZ_GLOBAL_ST_8_W16_SZ_SHARED_ST_16_SZ_SHARED_ST_8_PSEUDO_ST_PRED") 1, false, false, false,  4, 1,  6, 1,  0, 0}, // #6
  {DBGFIELD("ATOM_ADD_F_G_ATOM_ADD_F_S_ATOM_ADD_G_ATOM_ADD_S_ATOM_AND_G_ATOM_AND_S_ATOM_EXCH_G_ATOM_EXCH_S_ATOM_MAX_S_G_ATOM_MAX_S_S_ATOM_MAX_U_G_ATOM_MAX_U_S_ATOM_MIN_S_G_ATOM_MIN_S_S_ATOM_MIN_U_G_ATOM_MIN_U_S_ATOM_OR_G_ATOM_OR_S_ATOM_XOR_G_ATOM_XOR_S_CAS_G_CAS_S_PSEUDO_CAS_G_PSEUDO_CAS_S") 1, false, false, false,  4, 1,  7, 1,  0, 0}, // #7
}; // CCVModelSchedClasses

#undef DBGFIELD

static const llvm::MCSchedModel NoSchedModel = {
  MCSchedModel::DefaultIssueWidth,
  MCSchedModel::DefaultMicroOpBufferSize,
  MCSchedModel::DefaultLoopMicroOpBufferSize,
  MCSchedModel::DefaultLoadLatency,
  MCSchedModel::DefaultHighLatency,
  MCSchedModel::DefaultMispredictPenalty,
  false, // PostRAScheduler
  false, // CompleteModel
  false, // EnableIntervals
  0, // Processor ID
  nullptr, nullptr, 0, 0, // No instruction-level machine model.
  nullptr, // No Itinerary
  nullptr // No extra processor descriptor
};

static const unsigned CCVModelProcResourceSubUnits[] = {
  0,  // Invalid
};

// {Name, NumUnits, SuperIdx, BufferSize, SubUnitsIdxBegin}
static const llvm::MCProcResourceDesc CCVModelProcResources[] = {
  {"InvalidUnit", 0, 0, 0, 0},
  {"CCVLaneUnit",     1, 0, -1, nullptr}, // #1
  {"CCVMiuUnit",      4, 0, -1, nullptr}, // #2
  {"CCVRcuUnit",      1, 0, -1, nullptr}, // #3
  {"CCVSfuUnit",      1, 0, -1, nullptr}, // #4
};

static const llvm::MCSchedModel CCVModel = {
  4, // IssueWidth
  36, // MicroOpBufferSize
  MCSchedModel::DefaultLoopMicroOpBufferSize,
  14, // LoadLatency
  MCSchedModel::DefaultHighLatency,
  15, // MispredictPenalty
  false, // PostRAScheduler
  false, // CompleteModel
  false, // EnableIntervals
  1, // Processor ID
  CCVModelProcResources,
  CCVModelSchedClasses,
  5,
  8,
  nullptr, // No Itinerary
  nullptr // No extra processor descriptor
};

// Sorted (by key) array of values for CPU subtype.
extern const llvm::SubtargetSubTypeKV CCVSubTypeKV[] = {
 { "generic", { { { 0x0ULL, 0x0ULL, 0x0ULL, 0x0ULL, 0x0ULL, } } }, { { { 0x0ULL, 0x0ULL, 0x0ULL, 0x0ULL, 0x0ULL, } } }, &CCVModel },
};

namespace CCV_MC {
unsigned resolveVariantSchedClassImpl(unsigned SchedClass,
    const MCInst *MI, const MCInstrInfo *MCII, unsigned CPUID) {
  // Don't know how to resolve this scheduling class.
  return 0;
}
} // end namespace CCV_MC

struct CCVGenMCSubtargetInfo : public MCSubtargetInfo {
  CCVGenMCSubtargetInfo(const Triple &TT,
    StringRef CPU, StringRef TuneCPU, StringRef FS,
    ArrayRef<SubtargetFeatureKV> PF,
    ArrayRef<SubtargetSubTypeKV> PD,
    const MCWriteProcResEntry *WPR,
    const MCWriteLatencyEntry *WL,
    const MCReadAdvanceEntry *RA, const InstrStage *IS,
    const unsigned *OC, const unsigned *FP) :
      MCSubtargetInfo(TT, CPU, TuneCPU, FS, PF, PD,
                      WPR, WL, RA, IS, OC, FP) { }

  unsigned resolveVariantSchedClass(unsigned SchedClass,
      const MCInst *MI, const MCInstrInfo *MCII,
      unsigned CPUID) const override {
    return CCV_MC::resolveVariantSchedClassImpl(SchedClass, MI, MCII, CPUID);
  }
};

static inline MCSubtargetInfo *createCCVMCSubtargetInfoImpl(const Triple &TT, StringRef CPU, StringRef TuneCPU, StringRef FS) {
  return new CCVGenMCSubtargetInfo(TT, CPU, TuneCPU, FS, std::nullopt, CCVSubTypeKV, 
                      CCVWriteProcResTable, CCVWriteLatencyTable, CCVReadAdvanceTable, 
                      nullptr, nullptr, nullptr);
}

} // end namespace llvm

#endif // GET_SUBTARGETINFO_MC_DESC


#ifdef GET_SUBTARGETINFO_TARGET_DESC
#undef GET_SUBTARGETINFO_TARGET_DESC

#include "llvm/Support/Debug.h"
#include "llvm/Support/raw_ostream.h"

// ParseSubtargetFeatures - Parses features string setting specified
// subtarget options.
void llvm::CCVSubtarget::ParseSubtargetFeatures(StringRef CPU, StringRef TuneCPU, StringRef FS) {
  LLVM_DEBUG(dbgs() << "\nFeatures:" << FS);
  LLVM_DEBUG(dbgs() << "\nCPU:" << CPU);
  LLVM_DEBUG(dbgs() << "\nTuneCPU:" << TuneCPU << "\n\n");
}
#endif // GET_SUBTARGETINFO_TARGET_DESC


#ifdef GET_SUBTARGETINFO_HEADER
#undef GET_SUBTARGETINFO_HEADER

namespace llvm {
class DFAPacketizer;
namespace CCV_MC {
unsigned resolveVariantSchedClassImpl(unsigned SchedClass, const MCInst *MI, const MCInstrInfo *MCII, unsigned CPUID);
} // end namespace CCV_MC

struct CCVGenSubtargetInfo : public TargetSubtargetInfo {
  explicit CCVGenSubtargetInfo(const Triple &TT, StringRef CPU, StringRef TuneCPU, StringRef FS);
public:
  unsigned resolveSchedClass(unsigned SchedClass,  const MachineInstr *DefMI, const TargetSchedModel *SchedModel) const override;
  unsigned resolveVariantSchedClass(unsigned SchedClass, const MCInst *MI, const MCInstrInfo *MCII, unsigned CPUID) const override;
  DFAPacketizer *createDFAPacketizer(const InstrItineraryData *IID) const;
};
} // end namespace llvm

#endif // GET_SUBTARGETINFO_HEADER


#ifdef GET_SUBTARGETINFO_CTOR
#undef GET_SUBTARGETINFO_CTOR

#include "llvm/CodeGen/TargetSchedule.h"

namespace llvm {
extern const llvm::SubtargetFeatureKV CCVFeatureKV[];
extern const llvm::SubtargetSubTypeKV CCVSubTypeKV[];
extern const llvm::MCWriteProcResEntry CCVWriteProcResTable[];
extern const llvm::MCWriteLatencyEntry CCVWriteLatencyTable[];
extern const llvm::MCReadAdvanceEntry CCVReadAdvanceTable[];
CCVGenSubtargetInfo::CCVGenSubtargetInfo(const Triple &TT, StringRef CPU, StringRef TuneCPU, StringRef FS)
  : TargetSubtargetInfo(TT, CPU, TuneCPU, FS, std::nullopt, ArrayRef(CCVSubTypeKV, 1), 
                        CCVWriteProcResTable, CCVWriteLatencyTable, CCVReadAdvanceTable, 
                        nullptr, nullptr, nullptr) {}

unsigned CCVGenSubtargetInfo
::resolveSchedClass(unsigned SchedClass, const MachineInstr *MI, const TargetSchedModel *SchedModel) const {
  report_fatal_error("Expected a variant SchedClass");
} // CCVGenSubtargetInfo::resolveSchedClass

unsigned CCVGenSubtargetInfo
::resolveVariantSchedClass(unsigned SchedClass, const MCInst *MI, const MCInstrInfo *MCII, unsigned CPUID) const {
  return CCV_MC::resolveVariantSchedClassImpl(SchedClass, MI, MCII, CPUID);
} // CCVGenSubtargetInfo::resolveVariantSchedClass

} // end namespace llvm

#endif // GET_SUBTARGETINFO_CTOR


#ifdef GET_STIPREDICATE_DECLS_FOR_MC_ANALYSIS
#undef GET_STIPREDICATE_DECLS_FOR_MC_ANALYSIS

#endif // GET_STIPREDICATE_DECLS_FOR_MC_ANALYSIS


#ifdef GET_STIPREDICATE_DEFS_FOR_MC_ANALYSIS
#undef GET_STIPREDICATE_DEFS_FOR_MC_ANALYSIS

#endif // GET_STIPREDICATE_DEFS_FOR_MC_ANALYSIS


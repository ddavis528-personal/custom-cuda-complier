//===-- CCVSchedule.td - Machine model for the CCV core ------*- tablegen -*-===//
//
// PF-73 (4): the core's issue latencies, from custom-cuda-core's
// params/ccv_params.json and the lat_class each op gets in DEC's sched_attr
// (sim/skel/stub.h, schedAttrOf). A latency here is issue to the earliest
// issue of a dependant:
//   lane       CCV_LAT_LANE_BYP   4  (lane-local bypass; 7 without it)
//   RCU        CCV_LAT_RCU        3  (predicate logic, immediates, branches)
//   SFU        CCV_LAT_SFU       12
//   collective CCV_LAT_COLLECTIVE 5  (shfl, vote, ballot)
//   L1 load    CCV_LAT_L1_WAKE   14  (an L1 hit; FA-42: a load waiting at MIU
//                                      is the commonest retire-head stall)
//   atomic     CCV_LAT_L1_CMPL   16  (wakes on completion, A-46)
// Rename and retire take CCV_ISSUE_WIDTH 4 uops a cycle; a full-width lane op
// takes the whole lane array for a cycle (OI-28), so the lane is one unit.
// The ROB holds CCV_P_ROB_DEPTH 36. MIU has CCV_MIU_PIPES 4.
//
// Only the machine scheduler reads this, and only under -ccv-sched (on unless
// -ccv-opt-base): the base twins do not change.
//===----------------------------------------------------------------------===//

// Every CCV instruction is a lane op unless an InstRW below says otherwise.
def WriteCCVLane : SchedWrite;

def CCVModel : SchedMachineModel {
  let IssueWidth = 4;
  let MicroOpBufferSize = 36;
  let LoadLatency = 14;
  let MispredictPenalty = 15;   // CCV_LAT_RCU_KILL_DRAIN
  let CompleteModel = 0;
}

let SchedModel = CCVModel in {
  def CCVLaneUnit : ProcResource<1>;
  def CCVSfuUnit  : ProcResource<1>;
  def CCVRcuUnit  : ProcResource<1>;
  def CCVMiuUnit  : ProcResource<4>;

  def : WriteRes<WriteCCVLane, [CCVLaneUnit]> { let Latency = 4; }

  def CCVWrSfu   : SchedWriteRes<[CCVSfuUnit]>  { let Latency = 12; }
  def CCVWrRcu   : SchedWriteRes<[CCVRcuUnit]>  { let Latency = 3; }
  def CCVWrColl  : SchedWriteRes<[CCVRcuUnit]>  { let Latency = 5; }
  def CCVWrLoad  : SchedWriteRes<[CCVMiuUnit]>  { let Latency = 14; }
  def CCVWrStore : SchedWriteRes<[CCVMiuUnit]>  { let Latency = 1; }
  def CCVWrAtom  : SchedWriteRes<[CCVMiuUnit]>  { let Latency = 16; }

  def : InstRW<[CCVWrSfu], (instregex "^RCP_", "^RSQRT_", "^SQRT_F32",
                                      "^SIN_F32", "^COS_F32", "^EX2_F32",
                                      "^LG2_F32")>;
  def : InstRW<[CCVWrRcu], (instregex "^POR$", "^PAND$", "^PXOR$", "^PMOV",
                                      "^PSEUDO_P(AND|OR|XOR|MOV)$",
                                      "^MOVI", "^C_MOVI$",
                                      "^BRA", "^C_BRA$", "^PSEUDO_BRA_PRED$")>;
  def : InstRW<[CCVWrColl], (instregex "^SHFL_", "^VOTE_", "^C_VOTE_",
                                       "^BALLOT$", "^C_BALLOT$", "^UNBALLOT$")>;
  def : InstRW<[CCVWrLoad], (instregex "^LD_", "^C_LD_", "^SZ_.*_LD_",
                                       "^PSEUDO_LD_PRED$")>;
  def : InstRW<[CCVWrStore], (instregex "^ST_", "^C_ST_", "^SZ_.*_ST_",
                                        "^PSEUDO_ST_PRED$")>;
  def : InstRW<[CCVWrAtom], (instregex "^ATOM_", "^CAS_", "^PSEUDO_CAS_")>;
}

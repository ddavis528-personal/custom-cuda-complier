//===-- CCVInstrInfo.td - CCV instruction definitions -------*- tablegen -*-===//
//
// Instruction set for docs/isa-operation-map-and-encoding.md (ISA 1.10).
// Coverage goal for Step 1 is one instruction per format plus everything the
// worked prologue in §5.5 needs -- not full opcode-map coverage. Opcode values
// are taken from §3 and §4; where the spec lists a range without fixing points,
// the assignment here is the first free point and is marked ASSIGNED.
//
//===----------------------------------------------------------------------===//

// ---------------------------------------------------------------------------
// Operand classes
// ---------------------------------------------------------------------------
// Signed fields need an explicit decoder: TableGen's default zero-extends the
// field, which silently turns every negative displacement and every backward
// branch into a huge positive one. See F-39.
class SImm<int n> : Operand<i32> {
  let DecoderMethod = "decodeSImm<" # n # ">";
}
def simm13  : SImm<13>;
def simm10  : SImm<10>;
def simm8   : SImm<8>;
def simm9   : SImm<9>;
def simm16  : SImm<16>;
// B48's 29 bits, sign at Inst[47] (§3 wide-immediate siblings; IS-39).
def simm29  : SImm<29>;
def simm4   : SImm<4>;    // Format M's displacement (O-72)
def simm11  : SImm<11>;   // CAS's displacement (O-72); signed, as F-155 found
def simm21  : SImm<21>;
def simm17  : SImm<17>;
def simm18  : SImm<18>;
def uimm2   : Operand<i32>;
def uimm3   : Operand<i32>;
def uimm4   : Operand<i32>;
def uimm5   : Operand<i32>;
def uimm6   : Operand<i32>;
def uimm8   : Operand<i32>;
def uimm10  : Operand<i32>;
def uimm16  : Operand<i32>;
def uimm17  : Operand<i32>;
def uimm32  : Operand<i32>;
def uimm33  : Operand<i32>;
// 2-bit predicate address + negate (§1). Printed as @p1 / @!p1 rather than as
// a raw field value -- these listings are the verification artifact.
// OperandType lets a consumer that sees only the MCInst -- ccv-sim -oracle --
// find the predicate a guard reads, which is a register read that is not a
// register operand.
def pqual   : Operand<i32> {
  let PrintMethod = "printPredQual";
  let OperandNamespace = "CCVOp";
  let OperandType = "OPERAND_PQUAL";
}
// Branch offsets are halfword-granular and SIGNED -- §3 puts the sign bit at 31
// in both forms. The decoder side needs saying explicitly for the same reason
// the simm classes do (F-39): a backward branch is the common case that the
// default zero-extension gets wrong.
def brtarget21 : Operand<OtherVT> {
  let EncoderMethod = "getBranch21OpValue";
  let DecoderMethod = "decodeSImm<21>";
}
// A call's target: a function symbol, resolved by fixup_ccv_call17 as a
// halfword offset from the instruction after the call, like a branch (F-21).
def calltarget17 : Operand<i32> {
  let EncoderMethod = "getCall17OpValue";
  let DecoderMethod = "decodeSImm<17>";
}
def brtarget18 : Operand<OtherVT> {
  let EncoderMethod = "getBranch18OpValue";
  let DecoderMethod = "decodeSImm<18>";
}
def brtarget8 : Operand<OtherVT> {
  let EncoderMethod = "getBranch8OpValue";
  let DecoderMethod = "decodeSImm<8>";
}
def psrc    : Operand<i32> {  // same shape, used by predicate logic
  let OperandNamespace = "CCVOp";
  let OperandType = "OPERAND_PSRC";
}
def pmask4  : Operand<i32> {  // 4-bit predicate bitmask for ld.pred/st.pred
  let OperandNamespace = "CCVOp";
  let OperandType = "OPERAND_PMASK4";
}
def pidx2   : Operand<i32>;   // 2-bit predicate address, read side, no negate
def srdsel  : Operand<i32>;   // srd selector

// ---------------------------------------------------------------------------
// Format A -- ALU register-register. §4 integer map, points 0-31.
// ---------------------------------------------------------------------------
// §4 lists 26 operations for points 0-31 but assigns no numbers. The numbering
// below is the order §4 lists them in, which is what `add` = 0 and `mad.lo` = 5
// already assumed. See O-28: this is now load-bearing in the encoder, the
// decoder and the simulator, so it is spec, not a backend detail.
class AluOpc {
  int ADD = 0;      int SUB = 1;      int MUL_LO = 2;   int MUL_HI_S = 3;
  int MUL_HI_U = 4; int MAD_LO = 5;   int MAD_HI_S = 6; int AND = 7;
  int OR = 8;       int XOR = 9;      int ANDN = 10;    int SHL = 11;
  int SHR = 12;     int SRA = 13;     int MIN_S = 14;   int MIN_U = 15;
  int MAX_S = 16;   int MAX_U = 17;   int MOV = 18;     int SEL = 19;
  int ABS = 20;     int NEG = 21;     int POPC = 22;    int CLZ = 23;
  int BREV = 24;    int PRMT = 25;    int MAD_HI_U = 26;   // O-105
}
def aluOpc : AluOpc;

// Two-source integer. Format A is three-source, so rs2 goes unread and is tied
// to rs0 by the pattern rather than left as a second live value.
multiclass AluRR<int opc, string mnem> {
  def NAME : FormatA<opc, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     mnem#" $rd, $rs0, $rs1">;
}
let isReMaterializable = 1 in
defm ADD : AluRR<aluOpc.ADD, "add">;
defm SUB     : AluRR<aluOpc.SUB,   "sub">;
// §4 point 2. The ISA has always allocated a three-address multiply; the backend
// had only the compressed two-address C_MUL_LO and the three-source MADLO, so
// every `a * b` with a destination distinct from both sources was selected as
// `movi rz, 0` + `mad.lo` -- a materialized zero to fill an addend nobody wanted.
defm MUL_LO  : AluRR<aluOpc.MUL_LO, "mul.lo">;
defm AND     : AluRR<aluOpc.AND,   "and">;
defm OR      : AluRR<aluOpc.OR,    "or">;
defm XOR     : AluRR<aluOpc.XOR,   "xor">;
defm ANDN    : AluRR<aluOpc.ANDN,  "andn">;
defm SHL     : AluRR<aluOpc.SHL,   "shl">;
defm SHR     : AluRR<aluOpc.SHR,   "shr">;
defm SRA     : AluRR<aluOpc.SRA,   "sra">;
defm MIN_S   : AluRR<aluOpc.MIN_S, "min.s">;
defm MIN_U   : AluRR<aluOpc.MIN_U, "min.u">;
defm MAX_S   : AluRR<aluOpc.MAX_S, "max.s">;
defm MAX_U   : AluRR<aluOpc.MAX_U, "max.u">;
defm MUL_HI_S : AluRR<aluOpc.MUL_HI_S, "mul.hi.s">;
defm MUL_HI_U : AluRR<aluOpc.MUL_HI_U, "mul.hi.u">;

// ---------------------------------------------------------------------------
// 16-bit variants. §1, F-3.
//
// These ENCODE IDENTICALLY to their 32-bit namesakes -- invariant 1 says no
// instruction carries a width field, and `add` is opcode 0 whatever the
// register width happens to be. They are separate MachineInstr opcodes purely
// so the width survives instruction selection and register allocation and
// reaches CCVInsertChwidth, which is the only thing that needs to know.
//
// The width itself is carried by the OPERAND REGISTER CLASSES (GPR16 vs GPR),
// not by a per-instruction flag. Per operand is the correct granularity and
// the only one that works: a 16-bit store takes a 16-bit data register and a
// 32-bit base address, and §4's `mad.lo` takes narrow sources with a wide
// destination. A per-instruction width tag was tried first and set the mode on
// the store's address register.
//
// ccv-roundtrip encodes and decodes both; the decoder produces the 32-bit
// opcode for either, which is correct -- the bits genuinely do not distinguish
// them, and nothing downstream of emission needs to.
// isCodeGenOnly: they share an encoding with their 32-bit namesakes, so the
// disassembler and any future asm matcher must not see them. Without it
// `-gen-disassembler` cannot decode uniquely -- and it did not fail the build,
// it silently dropped BOTH the variant and the base, so `add` stopped
// decoding at all. The gate's strongest property is that unique decodability
// is checked by construction; this is the escape hatch for the one case where
// two MachineInstr opcodes legitimately mean the same bits.
multiclass AluRR16<int opc, string mnem> {
  def NAME : FormatA<opc, (outs GPR16:$rd),
                     (ins GPR16:$rs0, GPR16:$rs1, GPR16:$rs2),
                     mnem#" $rd, $rs0, $rs1">;
}
let isCodeGenOnly = 1 in {
  defm ADD_W16   : AluRR16<aluOpc.ADD,   "add">;
  defm SUB_W16   : AluRR16<aluOpc.SUB,   "sub">;
  defm AND_W16   : AluRR16<aluOpc.AND,   "and">;
  defm OR_W16    : AluRR16<aluOpc.OR,    "or">;
  defm XOR_W16   : AluRR16<aluOpc.XOR,   "xor">;
  defm MIN_S_W16 : AluRR16<aluOpc.MIN_S, "min.s">;
  defm MAX_S_W16 : AluRR16<aluOpc.MAX_S, "max.s">;
  def ADDI_W16 : FormatB<0, (outs GPR16:$rd), (ins GPR16:$rs0, simm13:$imm),
                         "add $rd, $rs0, $imm">;
}

def MADLO : FormatA<aluOpc.MAD_LO, (outs GPR:$rd),
                    (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                    "mad.lo $rd, $rs0, $rs1, $rs2">;

// O-105 (IS-35): rd = hi(rs0 * rs1) + rs2 modulo 2^w, the product signed or
// unsigned per suffix, every operand at the operating width (O-104's high
// half, bits 2w-1:w). Assembler and simulator only; nothing selects them yet.
def MADHI_S : FormatA<aluOpc.MAD_HI_S, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                      "mad.hi.s $rd, $rs0, $rs1, $rs2">;
def MADHI_U : FormatA<aluOpc.MAD_HI_U, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                      "mad.hi.u $rd, $rs0, $rs1, $rs2">;

// O-107 (IS-36 option A, DA rev 182): PTX's default prmt.b32, at 32 bits only;
// another operating width raises F-WIDTH. Assembler and simulator only until a
// kernel's __byte_perm asks for selection (LI-41).
def PRMT : FormatA<aluOpc.PRMT, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                   "prmt $rd, $rs0, $rs1, $rs2">;

// One-source integer. rs1 and rs2 go unread.
multiclass AluR<int opc, string mnem> {
  def NAME : FormatA<opc, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     mnem#" $rd, $rs0">;
}
defm NEG  : AluR<aluOpc.NEG,  "neg">;
defm ABS  : AluR<aluOpc.ABS,  "abs">;
defm POPC : AluR<aluOpc.POPC, "popc">;
defm CLZ  : AluR<aluOpc.CLZ,  "clz">;
defm BREV : AluR<aluOpc.BREV, "brev">;

// FP lives at points 32-63: eight operations in a block per format code, so the
// opcode is 32 + 8*fmt + op. That is what `ffma.f0` = 35 already assumed
// (32 + 0 + 3), and it is why Format K can carry `fadd.f0`/`fadd.f1` as
// adjacent points. See O-28.
class FpOp {
  int FADD = 0; int FSUB = 1; int FMUL = 2; int FFMA = 3;
  int FMIN = 4; int FMAX = 5; int FNEG = 6; int FABS = 7;
}
def fpOp : FpOp;
class FpOpc<int op, int fmt> { int V = !add(32, !add(!mul(8, fmt), op)); }

multiclass FpRR<int op, string mnem> {
  def NAME : FormatA<FpOpc<op, 0>.V, (outs GPR:$rd),
                     (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     mnem#".f0 $rd, $rs0, $rs1">;
}
defm FADD : FpRR<fpOp.FADD, "fadd">;
defm FSUB : FpRR<fpOp.FSUB, "fsub">;
defm FMUL : FpRR<fpOp.FMUL, "fmul">;
defm FMIN : FpRR<fpOp.FMIN, "fmin">;
defm FMAX : FpRR<fpOp.FMAX, "fmax">;
def FNEG_F0 : FormatA<FpOpc<fpOp.FNEG, 0>.V, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2), "fneg.f0 $rd, $rs0">;
def FABS_F0 : FormatA<FpOpc<fpOp.FABS, 0>.V, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2), "fabs.f0 $rd, $rs0">;
// Format code 01's block, points 40-47: BF16 at 16 bits, E5M2 at 8, reserved
// at 32 and 4 (F-FORMAT). Defined for the simulator and the assembler; nothing
// selects them yet (CP-6).
multiclass FpRR1<int op, string mnem> {
  def NAME : FormatA<FpOpc<op, 1>.V, (outs GPR:$rd),
                     (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     mnem#".f1 $rd, $rs0, $rs1">;
}
defm FADD_F1 : FpRR1<fpOp.FADD, "fadd">;
defm FSUB_F1 : FpRR1<fpOp.FSUB, "fsub">;
defm FMUL_F1 : FpRR1<fpOp.FMUL, "fmul">;
defm FMIN_F1 : FpRR1<fpOp.FMIN, "fmin">;
defm FMAX_F1 : FpRR1<fpOp.FMAX, "fmax">;
def FFMA_F1 : FormatA<FpOpc<fpOp.FFMA, 1>.V, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                      "ffma.f1 $rd, $rs0, $rs1, $rs2">;
// The same at chwidth 8, for CCVFormFP8's `float(a) op float(b)` converted
// back (CP-6, stage 4): E4M3 in format code 0, E5M2 in 1. Codegen-only width
// variants, as ADD_W16 is: the encoding is their namesake's, and the GPR8
// operands carry the width to CCVInsertChwidth.
multiclass FpRRW8<int op, int fmt, string mnem> {
  def NAME : FormatA<FpOpc<op, fmt>.V, (outs GPR8:$rd),
                     (ins GPR8:$rs0, GPR8:$rs1, GPR8:$rs2),
                     mnem#".f"#fmt#" $rd, $rs0, $rs1">;
}
let isCodeGenOnly = 1, hasSideEffects = 0 in {
  defm FADD_W8    : FpRRW8<fpOp.FADD, 0, "fadd">;
  defm FSUB_W8    : FpRRW8<fpOp.FSUB, 0, "fsub">;
  defm FMUL_W8    : FpRRW8<fpOp.FMUL, 0, "fmul">;
  defm FADD_F1_W8 : FpRRW8<fpOp.FADD, 1, "fadd">;
  defm FSUB_F1_W8 : FpRRW8<fpOp.FSUB, 1, "fsub">;
  defm FMUL_F1_W8 : FpRRW8<fpOp.FMUL, 1, "fmul">;
}
def FNEG_F1 : FormatA<FpOpc<fpOp.FNEG, 1>.V, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2), "fneg.f1 $rd, $rs0">;
def FABS_F1 : FormatA<FpOpc<fpOp.FABS, 1>.V, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2), "fabs.f1 $rd, $rs0">;

// §4 reserves 128-255 for conversions and 256+ for SFU. Both were empty, which
// is why integer division fell back to a 32-iteration shift-subtract loop: the
// float-reciprocal algorithm every GPU uses needs exactly these two things.
// Only the points actually needed are assigned; the rest of both ranges stays
// reserved rather than being filled in speculatively. See O-31.
// Conversions, §4 points 64-127. The block is a product, and the arithmetic is
// normative (O-34, extending O-28 to the third range that needed a rule rather
// than a list):
//
//     opcode = 64 + 16*dest + 4*src + round
//
// `dest` and `src` are 2-bit FORMAT CODES, read against each register's
// `chwidth` exactly as `fadd.f0`'s format code is -- 00/01 are the two FP
// interpretations at that width, 10 is signed integer, 11 is unsigned. The
// instruction therefore names no width, which is invariant 1, and which the
// superseded eight-base scheme (`cvt2fp32`, `cvt2fp16`, ...) did not satisfy:
// those bases differed only in element width.
//
// dest and src are adjacent so the pair forms one 4-bit field naming the
// conversion path, which is what a converter datapath selects on; rounding is
// rounding-logic control and sits in the low bits.
class FmtCode { int FP0 = 0; int FP1 = 1; int SINT = 2; int UINT = 3; }
def fmtCode : FmtCode;
class Round { int RN = 0; int RZ = 1; int RM = 2; int RP = 3; }
def round : Round;
class CvtOpc<int dest, int src, int rnd> {
  int V = !add(64, !add(!mul(16, dest), !add(!mul(4, src), rnd)));
}
multiclass Cvt<int opc, string mnem> {
  def NAME : FormatA<opc, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     mnem#" $rd, $rs0">;
  // Inside A′'s 7-bit reach now, so conversions can be masked to lane 0 (O-33).
  def NAME#_P : FormatAp<opc, (outs GPR:$rd),
                         (ins pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                         "@$pq "#mnem#" $rd, $rs0">;
}
defm CVT_F32_S32 : Cvt<CvtOpc<fmtCode.FP0,  fmtCode.SINT, round.RN>.V, "cvt.f32.s32">;
defm CVT_F32_U32 : Cvt<CvtOpc<fmtCode.FP0,  fmtCode.UINT, round.RN>.V, "cvt.f32.u32">;
defm CVT_S32_F32 : Cvt<CvtOpc<fmtCode.SINT, fmtCode.FP0,  round.RZ>.V, "cvt.s32.f32">;
defm CVT_U32_F32 : Cvt<CvtOpc<fmtCode.UINT, fmtCode.FP0,  round.RZ>.V, "cvt.u32.f32">;

// Every other point of the product, so the simulator and the assembler reach the
// whole block (CP-6). An integer-to-integer point is defined at `rn` only; the
// other three round nothing and are reserved (F-ILLEGAL). The five above, and
// CVT_SEXT below, keep their names. Mnemonics give the format codes, since the
// widths come from the registers: fp0, fp1, s, u.
foreach d = [0, 1, 2, 3] in
  foreach s = [0, 1, 2, 3] in
    foreach r = [0, 1, 2, 3] in {
      defvar Named = !or(!and(!eq(d, 0), !eq(s, 2), !eq(r, 0)),
                         !and(!eq(d, 0), !eq(s, 3), !eq(r, 0)),
                         !and(!eq(d, 2), !eq(s, 0), !eq(r, 1)),
                         !and(!eq(d, 3), !eq(s, 0), !eq(r, 1)),
                         !and(!eq(d, 2), !eq(s, 2), !eq(r, 0)));
      defvar IntInt = !and(!ge(d, 2), !ge(s, 2));
      defvar Code = ["fp0", "fp1", "s", "u"];
      defvar Rnd = ["rn", "rz", "rm", "rp"];
      if !not(!or(Named, !and(IntInt, !ne(r, 0)))) then
        defm CVT_D#d#_S#s#_R#r
            : Cvt<CvtOpc<d, s, r>.V,
                  "cvt."#!if(IntInt, "", Rnd[r]#".")#Code[d]#"."#Code[s]>;
    }

// The conversions CUDA's FP8 and FP16 types reach (CP-6, stage 2), at the
// widths their operands live at, named <namesake>_W<dest bits>_<source bits>:
// CVT_D0_S0_R0_W8_32 is FP32 to E4M3. Each encodes exactly as its namesake;
// what differs is the operand classes, which CCVInsertChwidth reads as widths,
// as it does ADD_W16's, and ccv-roundtrip accepts the decode as the namesake. CCVExpandPTXAsm builds them from the inline
// PTX in cuda_fp8.hpp and cuda_fp16.hpp, and the W4 pair from the
// `ccv.cvt` templates CCVFoldFP4 writes for cuda_fp4.hpp. `rd` is earlyclobber for CVT_SEXT's
// reason: it is at a different width from the sources.
multiclass CvtW<int d, int s, RegisterClass RD, RegisterClass RS, string mnem> {
  def NAME : FormatA<CvtOpc<d, s, round.RN>.V, (outs RD:$rd),
                     (ins RS:$rs0, RS:$rs1, RS:$rs2), mnem#" $rd, $rs0">;
}
// hasSideEffects = 0: they have no pattern, and TableGen assumes a patternless
// instruction has unmodeled side effects (F-158), which keeps a dead one.
let isCodeGenOnly = 1, hasSideEffects = 0, Constraints = "@earlyclobber $rd" in {
  defm CVT_D0_S0_R0_W8_32  : CvtW<0, 0, GPR8,  GPR,   "cvt.rn.fp0.fp0">;
  defm CVT_D1_S0_R0_W8_32  : CvtW<1, 0, GPR8,  GPR,   "cvt.rn.fp1.fp0">;
  defm CVT_D0_S0_R0_W4_32  : CvtW<0, 0, GPR4,  GPR,   "cvt.rn.fp0.fp0">;
  defm CVT_D0_S0_R0_W16_8  : CvtW<0, 0, GPR16, GPR8,  "cvt.rn.fp0.fp0">;
  defm CVT_D0_S1_R0_W16_8  : CvtW<0, 1, GPR16, GPR8,  "cvt.rn.fp0.fp1">;
  defm CVT_D0_S0_R0_W32_16 : CvtW<0, 0, GPR,   GPR16, "cvt.rn.fp0.fp0">;
  defm CVT_D0_S0_R0_W16_32 : CvtW<0, 0, GPR16, GPR,   "cvt.rn.fp0.fp0">;
  defm CVT_D0_S0_R0_W32_8  : CvtW<0, 0, GPR,   GPR8,  "cvt.rn.fp0.fp0">;
  defm CVT_D0_S0_R0_W32_4  : CvtW<0, 0, GPR,   GPR4,  "cvt.rn.fp0.fp0">;
  defm CVT_D0_S1_R0_W32_8  : CvtW<0, 1, GPR,   GPR8,  "cvt.rn.fp0.fp1">;
}

// Sign-extension, and O-34 already specified it without meaning to.
//
// Both format codes are "signed integer"; the WIDTHS come from the registers'
// `chwidth`, not from the opcode. So one point -- 64 + 16*2 + 4*2 + 0 = 104 --
// is s8→s32, s16→s32 and s4→s32 alike, and the mnemonic cannot name the widths
// because the encoding does not carry them. That is the disassembly cost O-34
// accepted, showing up in practice.
//
// It is why `sext` is one instruction where the obvious lowering is three:
// widening clears the exposed bits (O-38), which is a ZERO-extension, and
// getting a sign back would otherwise need `shl`+`sra` through a register --
// §3's shift-immediate forms carry four bits and cannot express a shift by 16.
//
// `rd` is earlyclobber because it is at a different `chwidth` from `rs0`, and
// one physical register cannot be at two widths at once. Without it the
// coalescer is free to assign them the same register.
let Constraints = "@earlyclobber $rd" in
def CVT_SEXT : FormatA<CvtOpc<fmtCode.SINT, fmtCode.SINT, round.RN>.V,
                       (outs GPR:$rd), (ins GPR16:$rs0, GPR16:$rs1, GPR16:$rs2),
                       "cvt.sint.sint $rd, $rs0">;

// SFU, §4 point 256+. `rcp` is the one the division algorithm needs; the rest
// of the classic set is here because they share the unit and CUDA requires
// them, and because assigning them together fixes the numbering once (O-28).
class SfuOpc { int RCP = 256; int RSQRT = 257; int SQRT = 258;
               int EX2 = 259; int LG2 = 260; int SIN = 261; int COS = 262;
               int RCP_U32 = 263; }
def sfuOpc : SfuOpc;
multiclass Sfu<int opc, string mnem> {
  def NAME : FormatA<opc, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     mnem#" $rd, $rs0">;
}
defm RCP_F32   : Sfu<sfuOpc.RCP,   "rcp.f32">;

// The predicated reciprocal, Format A′ long (O-37). §4 puts the SFU at 256+,
// outside A′'s 7-bit reach, so this is the only way `rcp.f32` can carry a
// qualifier -- and it is the last instruction in the warp-uniform division
// sequence that could not be masked to lane 0 (F-56).
def RCP_F32_P : FormatAp48<sfuOpc.RCP, (outs GPR:$rd),
                           (ins pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                           "@$pq rcp.f32 $rd, $rs0">;
defm RSQRT_F32 : Sfu<sfuOpc.RSQRT, "rsqrt.f32">;
defm SQRT_F32  : Sfu<sfuOpc.SQRT,  "sqrt.f32">;
defm EX2_F32   : Sfu<sfuOpc.EX2,   "ex2.f32">;
defm LG2_F32   : Sfu<sfuOpc.LG2,   "lg2.f32">;
defm SIN_F32   : Sfu<sfuOpc.SIN,   "sin.f32">;
defm COS_F32   : Sfu<sfuOpc.COS,   "cos.f32">;

// Integer reciprocal seed, §4 point 263 (O-35).
//
// `rcp.u32 rd, rs` returns an UNDER-ESTIMATE of floor(2^32 / rs) with 16 bits
// of RELATIVE accuracy:
//
//     floor(2^32/rs) * (1 - 2^-16)  <=  rd  <=  floor(2^32/rs)
//
// Two halves of that contract, both load-bearing:
//
//  - RELATIVE, not absolute. A reciprocal unit produces N correct leading bits,
//    so the absolute error scales with the result and a large divisor -- whose
//    reciprocal is small -- is cheap to get right.
//
//  - NEVER AN OVER-ESTIMATE. The Newton step that follows converges only from
//    below: if the seed exceeds 2^32/d then e*d wraps past 2^32 and the
//    correction term becomes huge instead of small, pushing the estimate
//    further out. This is the same requirement that makes the fp32 path scale
//    by 0x4F7FFFFE rather than by 2^32 (O-31); it is now the hardware's to
//    honour rather than the compiler's to engineer around.
//
// 16 bits is not a guess. tools/model-rcp.py runs the sequence against exact
// integer division over the edge cases and a large sample, at every accuracy
// from 1 bit up, and 16 is the least that is exact -- which is what one Newton
// step doubling to 32 predicts. See O-35.
defm RCP_U32   : Sfu<sfuOpc.RCP_U32, "rcp.u32">;

def FFMA_F0 : FormatA<FpOpc<fpOp.FFMA, 0>.V, (outs GPR:$rd),
                      (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                      "ffma.f0 $rd, $rs0, $rs1, $rs2">;
// dp4/dp8 live at 48-63, signedness per operand. All operands are chwidth=32.
//
// That range is what `32 + 8*format + op` would generate for FP format codes
// 10 and 11, which are reserved at every `chwidth` and hold nothing. Taking it
// keeps dp inside A′'s reach AND leaves 64-127 for conversions -- the two do
// not have to compete (O-34). The price is that the FP formula's domain is now
// format in {00, 01}: an FP instruction emitted at code 10 or 11 would silently
// alias a dp opcode. tools/check-encoding.py rejects that.
def DP4_SS : FormatA<48, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     "dp4.ss $rd, $rs0, $rs1, $rs2">;

// The other seven integer dot-product points (§4 48-51, 56-59; LI-41). The
// suffix's first letter is rs0's signedness, the second rs1's; dp8 is 8xINT4
// per lane. Assembler and simulator only; only dp4.ss is selected (F-121).
class DpInt<int opc, string mnem>
    : FormatA<opc, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
              mnem#" $rd, $rs0, $rs1, $rs2">;
def DP4_SU : DpInt<49, "dp4.su">;
def DP4_US : DpInt<50, "dp4.us">;
def DP4_UU : DpInt<51, "dp4.uu">;
def DP8_SS : DpInt<56, "dp8.ss">;
def DP8_SU : DpInt<57, "dp8.su">;
def DP8_US : DpInt<58, "dp8.us">;
def DP8_UU : DpInt<59, "dp8.uu">;

// O-44: the FP packed dot products. Four of the eight free points at 48-63.
//
// `dp2` is two BF16 or FP16 per lane; `dp4.e4m3`/`dp4.e5m2` are four FP8, which
// fill a 32-bit lane exactly as four INT8 do -- so the FP8 forms are ordinary
// two-source Format A instructions and need no operand model beyond integer
// dp4's. Only the 16-bit types are lane-constrained.
//
// All four accumulate into FP32 and all four sum their products EXACTLY,
// rounding once into the accumulator (§4, normative). Integer dp4 needed no
// such rule because its reduction cannot round; this one can, and two
// implementations rounding differently would produce a convergence drift
// rather than a test failure.
//
// NOT in Format J. Its subop field is two bits and all four points are
// allocated, so none of these has a compressed accumulate form -- the
// proposal that asked for them priced it as though Format J had room.
def DP2_BF16  : FormatA<52, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                        "dp2.bf16 $rd, $rs0, $rs1, $rs2">;
def DP2_F16   : FormatA<53, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                        "dp2.f16 $rd, $rs0, $rs1, $rs2">;
def DP4_E4M3  : FormatA<54, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                        "dp4.e4m3 $rd, $rs0, $rs1, $rs2">;
def DP4_E5M2  : FormatA<55, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rs2),
                        "dp4.e5m2 $rd, $rs0, $rs1, $rs2">;

// Predicated twins, Format A′ (O-33). These are what mask-and-broadcast
// selects: a warp-uniform computation runs with only lane 0 active and the
// result is broadcast, so lanes 1-31 never switch.
//
// §4 puts A′'s opcode at SEVEN bits, so only points 0-127 are reachable this
// way. O-34 moved conversions into that range, so the division sequence's two
// `cvt`s can now be masked. `rcp.f32` still cannot: the SFU is at 256+ and
// 128-255 is Format A only, so relocating the SFU there would not help. One
// instruction of the division sequence therefore still burns all 32 lanes --
// see F-56.
multiclass AluRRP<int opc, string mnem> {
  def NAME : FormatAp<opc, (outs GPR:$rd),
                      (ins pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                      "@$pq "#mnem#" $rd, $rs0, $rs1">;
}
defm ADD_P   : AluRRP<aluOpc.ADD,   "add">;
defm SUB_P   : AluRRP<aluOpc.SUB,   "sub">;
defm AND_P   : AluRRP<aluOpc.AND,   "and">;
defm OR_P    : AluRRP<aluOpc.OR,    "or">;
defm XOR_P   : AluRRP<aluOpc.XOR,   "xor">;
defm SHL_P   : AluRRP<aluOpc.SHL,   "shl">;
defm SHR_P   : AluRRP<aluOpc.SHR,   "shr">;
defm SRA_P   : AluRRP<aluOpc.SRA,   "sra">;
defm MIN_S_P : AluRRP<aluOpc.MIN_S, "min.s">;
defm MIN_U_P : AluRRP<aluOpc.MIN_U, "min.u">;
defm MAX_S_P : AluRRP<aluOpc.MAX_S, "max.s">;
defm MAX_U_P : AluRRP<aluOpc.MAX_U, "max.u">;
defm MUL_HI_S_P : AluRRP<aluOpc.MUL_HI_S, "mul.hi.s">;
defm MUL_HI_U_P : AluRRP<aluOpc.MUL_HI_U, "mul.hi.u">;

// §4 point 18, Format A′. A predicated move writes only the lanes the
// qualifier selects and preserves the rest (invariant 10), which is exactly
// `sel rd, a, rd` -- see PSEUDO_PMOV below and F-58.
let Constraints = "$rd = $false" in
def MOV_P : FormatAp<aluOpc.MOV, (outs GPR:$rd),
                     (ins GPR:$false, pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                     "@$pq mov $rd, $rs0">;

def MADLO_P : FormatAp<aluOpc.MAD_LO, (outs GPR:$rd),
                       (ins pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                       "@$pq mad.lo $rd, $rs0, $rs1, $rs2">;

// FP: 32 + 8*format + op (O-28), all inside A′'s reach at format code 0.
multiclass FpRRP<int op, string mnem> {
  def NAME : FormatAp<FpOpc<op, 0>.V, (outs GPR:$rd),
                      (ins pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                      "@$pq "#mnem#".f0 $rd, $rs0, $rs1">;
}
defm FADD_P : FpRRP<fpOp.FADD, "fadd">;
defm FSUB_P : FpRRP<fpOp.FSUB, "fsub">;
defm FMUL_P : FpRRP<fpOp.FMUL, "fmul">;

// §4 point 19. `sel` is predicated in shape but not in semantics: it writes rd
// unconditionally and the qualifier chooses which source, where every other
// predicated instruction writes only the lanes the qualifier selects and
// preserves the rest (invariant 10). That difference is exactly why it needs an
// opcode of its own rather than being `@p mov` plus `@!p mov`.
def SEL : FormatAp<aluOpc.SEL, (outs GPR:$rd),
                   (ins pqual:$pq, GPR:$rs0, GPR:$rs1, GPR:$rs2),
                   "@$pq sel $rd, $rs0, $rs1">;
// Format A'' (tag 0010) and B'' (tag 0101) define no operation for the first
// build: every point is reserved and decodes F-ILLEGAL (DA rev 192, on
// IS-37 and LI-43 (1)). ADD_PP and ADDI_PP, which named point 0 of each with
// nothing saying what pd holds, are gone; FormatApp and FormatBpp stay in
// CCVInstrFormats.td because the formats and fields stay defined.

// ---------------------------------------------------------------------------
// Format B -- ALU register-immediate, and its 48-bit sibling.
// ---------------------------------------------------------------------------
def ADDI   : FormatB<0,  (outs GPR:$rd), (ins GPR:$rs0, simm13:$imm),
                     "add $rd, $rs0, $imm">;
def ADDI48 : FormatB48<0, (outs GPR:$rd), (ins GPR:$rs0, simm29:$imm),
                       "add $rd, $rs0, $imm">;
def ADDI_P : FormatBp<0, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, simm10:$imm),
                      "@$pq add $rd, $rs0, $imm">;

// O-41's projection: Format B point n is §4 point n with the second source
// replaced by the immediate. The numbering is not invented here -- it is §4's,
// which is the whole point of the rule: a decoder shares one map and nothing new
// has to be remembered. `addi` above at point 0 against `add` at §4 point 0 was
// already this, applied unaided.
//
// Shift amounts are `uimm5`: a 13-bit signed field would encode shifts nobody
// can name. The ISA does not take a count modulo 32 (O-110, O-113, ISA 1.10):
// a count is unsigned, an immediate count is the field's whole value, and a
// count >= the width gives 0 for shl/shr and the sign for sra. uimm5 only
// says what the compiler selects; the encoder and ccv-sim take any value.
// The two tiers take DIFFERENT immediate widths and the multiclass has to say
// so: B has a contiguous 13 bits at `[31:19]`, but B′ splits its field around
// the predicate qualifier at `[29:27]` and keeps only 10 (`[26:19]` ++
// `[31:30]`) -- which is why `ADDI_P` above is `simm10` where `ADDI` is
// `simm13`. Passing one type to both silently encoded a 13-bit constant into a
// 10-bit field, and the round-trip check caught it on all six affected forms.
multiclass BAlu<int opc, string mnem, Operand imm = simm13,
                Operand immP = simm10> {
  def NAME    : FormatB<opc, (outs GPR:$rd), (ins GPR:$rs0, imm:$imm),
                        mnem#" $rd, $rs0, $imm">;
  def _P      : FormatBp<opc, (outs GPR:$rd),
                         (ins pqual:$pq, GPR:$rs0, immP:$imm),
                         "@$pq "#mnem#" $rd, $rs0, $imm">;
}
defm SUBI  : BAlu<1,  "sub">;
defm MULI  : BAlu<2,  "mul.lo">;
defm ANDI  : BAlu<7,  "and">;
defm ORI   : BAlu<8,  "or">;
defm XORI  : BAlu<9,  "xor">;
defm ANDNI : BAlu<10, "andn">;
defm SHLI  : BAlu<11, "shl", uimm5, uimm5>;
defm SHRI  : BAlu<12, "shr", uimm5, uimm5>;
defm SRAI  : BAlu<13, "sra", uimm5, uimm5>;

// packi reads its destination -- the one rd-as-source deviation in Format B.
// packi.z clears the slots it does not write (v1.3, O-21). ASSIGNED: 20, 21.
let Constraints = "$rd = $rd_in" in
def PACKI : FormatB<20, (outs GPR:$rd), (ins GPR:$rd_in, GPR:$rs0, uimm3:$imm),
                    "packi $rd, $rs0, $imm">;
def PACKI_Z : FormatB<21, (outs GPR:$rd), (ins GPR:$rs0, uimm3:$imm),
                      "packi.z $rd, $rs0, $imm">;
def UNPACKI : FormatB<22, (outs GPR:$rd), (ins GPR:$rs0, uimm3:$imm),
                      "unpacki $rd, $rs0, $imm">;

// ---------------------------------------------------------------------------
// Format C / C' -- compare. Predicate destination is mandatory.
// ---------------------------------------------------------------------------
// §3 allocates one 5-bit opcode map shared by C and C', so a mnemonic means the
// same opcode value whichever way its second operand arrives. That matters:
// the register form is reachable by swapping operands, but the immediate form
// is not -- `setp.ge rs0, #imm` cannot be expressed as `setp.le #imm, rs0` --
// so gt/ge need real points even though the selector never picks them for
// register-register. See O-26.
//
// 16 points, not the 18 of §3's original count: integer eq/ne compare bit
// patterns and are sign-agnostic, so they are not duplicated across the signed
// and unsigned classes.
class SetpOpc {
  int LT = 0;  int LE = 1;  int EQ = 2;  int NE = 3;  int GT = 4;  int GE = 5;
  int LT_U = 6;  int LE_U = 7;  int GT_U = 8;  int GE_U = 9;
  int LT_F = 10; int LE_F = 11; int EQ_F = 12; int NE_F = 13;
  int GT_F = 14; int GE_F = 15;
}
def setpOpc : SetpOpc;

// Unpredicated (Format C", O-32) alongside the two predicated forms. Same
// opcode map -- O-26 made it shared, so a mnemonic is one opcode value in all
// three formats.
multiclass Setp<int opc, string suffix> {
  def NAME    : FormatC<opc, (outs PR:$pd, GPR:$rd),
                        (ins pqual:$pq, GPR:$rs0, GPR:$rs1),
                        "@$pq setp."#suffix#" $pd, $rs0, $rs1">;
  def NAME#_I : FormatCp<opc, (outs PR:$pd, GPR:$rd),
                         (ins pqual:$pq, GPR:$rs0, simm8:$imm),
                         "@$pq setp."#suffix#" $pd, $rs0, $imm">;
  def NAME#_NP : FormatCu<opc, 0, (outs PR:$pd, GPR:$rd),
                         (ins GPR:$rs0, GPR:$rs1),
                         "setp."#suffix#" $pd, $rs0, $rs1">;
  def NAME#_NPI : FormatCu<opc, 1, (outs PR:$pd, GPR:$rd),
                          (ins GPR:$rs0, simm8:$imm),
                          "setp."#suffix#" $pd, $rs0, $imm">;
}

// Signed integer, and the sign-agnostic equalities.
defm SETP_LT : Setp<setpOpc.LT, "lt">;
defm SETP_LE : Setp<setpOpc.LE, "le">;
defm SETP_EQ : Setp<setpOpc.EQ, "eq">;
defm SETP_NE : Setp<setpOpc.NE, "ne">;
defm SETP_GT : Setp<setpOpc.GT, "gt">;
defm SETP_GE : Setp<setpOpc.GE, "ge">;
// Unsigned integer. No eq/ne: they would be the same instruction.
defm SETP_LT_U : Setp<setpOpc.LT_U, "lt.u">;
defm SETP_LE_U : Setp<setpOpc.LE_U, "le.u">;
defm SETP_GT_U : Setp<setpOpc.GT_U, "gt.u">;
defm SETP_GE_U : Setp<setpOpc.GE_U, "ge.u">;
// FP32. eq/ne are an exact complementary pair: `eq.f` is ordered-equal and
// `ne.f` is unordered-or-not-equal, so exactly one holds for any operand pair
// including NaN. The remaining orderings are reachable by negating a qualifier.
defm SETP_LT_F : Setp<setpOpc.LT_F, "lt.f">;
defm SETP_LE_F : Setp<setpOpc.LE_F, "le.f">;
defm SETP_EQ_F : Setp<setpOpc.EQ_F, "eq.f">;
defm SETP_NE_F : Setp<setpOpc.NE_F, "ne.f">;
defm SETP_GT_F : Setp<setpOpc.GT_F, "gt.f">;
defm SETP_GE_F : Setp<setpOpc.GE_F, "ge.f">;
// Format code 01 (BF16 at 16 bits, E5M2 at 8): bit [23] of the register forms,
// C and C" (O-65). The immediate forms have no free bit and keep code 00, so a
// format-1 compare against a constant takes the register form. Defined for
// the simulator and the assembler; nothing selects them yet (CP-6).
multiclass SetpF1<int opc, string suffix> {
  let fmt = 1 in {
  def NAME    : FormatC<opc, (outs PR:$pd, GPR:$rd),
                        (ins pqual:$pq, GPR:$rs0, GPR:$rs1),
                        "@$pq setp."#suffix#"1 $pd, $rs0, $rs1">;
  def NAME#_NP : FormatCu<opc, 0, (outs PR:$pd, GPR:$rd),
                         (ins GPR:$rs0, GPR:$rs1),
                         "setp."#suffix#"1 $pd, $rs0, $rs1">;
  }
}
defm SETP_LT_F1 : SetpF1<setpOpc.LT_F, "lt.f">;
defm SETP_LE_F1 : SetpF1<setpOpc.LE_F, "le.f">;
defm SETP_EQ_F1 : SetpF1<setpOpc.EQ_F, "eq.f">;
defm SETP_NE_F1 : SetpF1<setpOpc.NE_F, "ne.f">;
defm SETP_GT_F1 : SetpF1<setpOpc.GT_F, "gt.f">;
defm SETP_GE_F1 : SetpF1<setpOpc.GE_F, "ge.f">;

// ---------------------------------------------------------------------------
// Format D -- load / store. §3 opcode map.
// 00000-00011 base+offset, 00100-00111 base+index, 01000-01011 predicate
// transfer (v1.3, O-19), 01100+ reserved for span.
// ---------------------------------------------------------------------------
// mayLoad/mayStore have to be stated explicitly here: these are selected in
// C++ from CCVISD nodes rather than from TableGen patterns, so there is nothing
// for TableGen to infer them from, and every memory instruction was marked as
// having no memory effect. Nothing has depended on it -- no scheduler is
// enabled -- but it is wrong for anything that reorders, and it made the
// simulator's counters classify every global access as ALU.
//
// State them on each def, never as a `let` wrapping a group: the first F-50
// fix did the latter and each `let` bound to the NEXT def or block, so
// LD_GLOBAL, LD_GLOBAL_P, the compressed pair and the atomics were left with no
// memory effect and three narrow stores were marked as loads (F-153). ccv-sim
// -oracle now refuses a step whose memory traffic disagrees with the flags.
let isCodeGenOnly = 1 in {
  let mayLoad = 1 in
  def LD_SHARED_W16 : FormatD<0b00010, (outs GPR16:$rdata),
                             (ins GPR:$rbase, simm13:$off),
                             "ld.shared $rdata, [$rbase + $off]">;
  let mayStore = 1 in
  def ST_SHARED_W16 : FormatD<0b00011, (outs),
                             (ins GPR16:$rdata, GPR:$rbase, simm13:$off),
                             "st.shared $rdata, [$rbase + $off]">;
  // No earlyclobber here: §3 lets the destination share a register with the
  // base or the index, read at 32 bits whatever its `chwidth` (O-39), so
  //
  //     chwidth   r2, 1
  //     ld.global r2, [r3, r2, 0, 0]
  //
  // is defined. CCVNarrowUses keeps them apart anyway (F-198), by marking the
  // destination early-clobber per instruction: a sliced register (OI-29) holds
  // nothing above its element for that 32-bit read to take.
  let mayLoad = 1 in
  def LD_GLOBAL_IDX_W16 : FormatDidx<0b00100, (outs GPR16:$rdata),
                             (ins GPR:$rbase, GPR:$rindex, uimm2:$scale,
                              simm8:$disp),
                             "ld.global $rdata, [$rbase, $rindex, $scale, $disp]">;
  let mayStore = 1 in
  def ST_GLOBAL_IDX_W16 : FormatDidx<0b00101, (outs),
                             (ins GPR16:$rdata, GPR:$rbase, GPR:$rindex,
                              uimm2:$scale, simm8:$disp),
                             "st.global $rdata, [$rbase, $rindex, $scale, $disp]">;
  let mayLoad = 1 in
  def LD_GLOBAL_W16 : FormatD<0b00000, (outs GPR16:$rdata),
                             (ins GPR:$rbase, simm13:$off),
                             "ld.global $rdata, [$rbase + $off]">;
  let mayStore = 1 in
  def ST_GLOBAL_W16 : FormatD<0b00001, (outs),
                             (ins GPR16:$rdata, GPR:$rbase, simm13:$off),
                             "st.global $rdata, [$rbase + $off]">;
}

// The 8-bit twins (F-161): a byte load or store, the transfer size taken from
// rdata's chwidth = 8. Same encodings as the 32-bit forms, isCodeGenOnly for
// the reason the 16-bit twins are.
let isCodeGenOnly = 1 in {
  let mayLoad = 1 in
  def LD_SHARED_W8 : FormatD<0b00010, (outs GPR8:$rdata),
                             (ins GPR:$rbase, simm13:$off),
                             "ld.shared $rdata, [$rbase + $off]">;
  let mayStore = 1 in
  def ST_SHARED_W8 : FormatD<0b00011, (outs),
                             (ins GPR8:$rdata, GPR:$rbase, simm13:$off),
                             "st.shared $rdata, [$rbase + $off]">;
  let mayLoad = 1 in
  def LD_GLOBAL_IDX_W8 : FormatDidx<0b00100, (outs GPR8:$rdata),
                             (ins GPR:$rbase, GPR:$rindex, uimm2:$scale,
                              simm8:$disp),
                             "ld.global $rdata, [$rbase, $rindex, $scale, $disp]">;
  let mayStore = 1 in
  def ST_GLOBAL_IDX_W8 : FormatDidx<0b00101, (outs),
                             (ins GPR8:$rdata, GPR:$rbase, GPR:$rindex,
                              uimm2:$scale, simm8:$disp),
                             "st.global $rdata, [$rbase, $rindex, $scale, $disp]">;
  let mayLoad = 1 in
  def LD_GLOBAL_W8 : FormatD<0b00000, (outs GPR8:$rdata),
                             (ins GPR:$rbase, simm13:$off),
                             "ld.global $rdata, [$rbase + $off]">;
  let mayStore = 1 in
  def ST_GLOBAL_W8 : FormatD<0b00001, (outs),
                             (ins GPR8:$rdata, GPR:$rbase, simm13:$off),
                             "st.global $rdata, [$rbase + $off]">;
}

// O-45: the window base comes from a launch-block slot, so it never occupies a
// GPR. Two points, not four: `.shared` is flat 32-bit and has no window (§5.1),
// and `.const` is where the launch block itself lives.
//
// Slot k is the 32-bit word at launch-block byte offset 32 + 4k, which is where
// CCVLowerKernelArgs puts a pointer argument's window index. Four-byte
// granularity because §5.2's block mixes 8-byte pointer slots with 4-byte
// scalars and only a byte offset addresses both.
let mayLoad = 1 in
def LD_GLOBAL_SLOT : FormatDslot<0b01100, (outs GPR:$rdata),
                         (ins uimm4:$slot, GPR:$rindex, uimm2:$scale,
                          simm8:$disp),
                         "ld.global $rdata, [#$slot, $rindex, $scale, $disp]">;
let mayStore = 1 in
def ST_GLOBAL_SLOT : FormatDslot<0b01101, (outs),
                         (ins GPR:$rdata, uimm4:$slot, GPR:$rindex,
                          uimm2:$scale, simm8:$disp),
                         "st.global $rdata, [#$slot, $rindex, $scale, $disp]">;

// The width twins. Every other Format D form has them and this one has to as
// well: §3 takes transfer size from `rdata`'s chwidth, so a 16-bit access whose
// destination is not in GPR16 gets widened before the access and moves four
// bytes for a two-byte element. Adding the addressing mode without these
// reintroduced F-125 in a new place, and tools/check-narrow.sh caught it on the
// guard word past the array -- which is the only thing that would have.
let isCodeGenOnly = 1 in {
  let mayLoad = 1 in
  def LD_GLOBAL_SLOT_W16 : FormatDslot<0b01100, (outs GPR16:$rdata),
                           (ins uimm4:$slot, GPR:$rindex, uimm2:$scale,
                            simm8:$disp),
                           "ld.global $rdata, [#$slot, $rindex, $scale, $disp]">;
  let mayStore = 1 in
  def ST_GLOBAL_SLOT_W16 : FormatDslot<0b01101, (outs),
                           (ins GPR16:$rdata, uimm4:$slot, GPR:$rindex,
                            uimm2:$scale, simm8:$disp),
                           "st.global $rdata, [#$slot, $rindex, $scale, $disp]">;
  let mayLoad = 1 in
  def LD_GLOBAL_SLOT_W8 : FormatDslot<0b01100, (outs GPR8:$rdata),
                           (ins uimm4:$slot, GPR:$rindex, uimm2:$scale,
                            simm8:$disp),
                           "ld.global $rdata, [#$slot, $rindex, $scale, $disp]">;
  let mayStore = 1 in
  def ST_GLOBAL_SLOT_W8 : FormatDslot<0b01101, (outs),
                           (ins GPR8:$rdata, uimm4:$slot, GPR:$rindex,
                            uimm2:$scale, simm8:$disp),
                           "st.global $rdata, [#$slot, $rindex, $scale, $disp]">;
}

let mayLoad = 1 in
def LD_GLOBAL  : FormatD<0b00000, (outs GPR:$rdata), (ins GPR:$rbase, simm13:$off),
                         "ld.global $rdata, [$rbase + $off]">;
let mayStore = 1 in
def ST_GLOBAL  : FormatD<0b00001, (outs), (ins GPR:$rdata, GPR:$rbase, simm13:$off),
                         "st.global $rdata, [$rbase + $off]">;
let mayLoad = 1 in
def LD_SHARED  : FormatD<0b00010, (outs GPR:$rdata), (ins GPR:$rbase, simm13:$off),
                         "ld.shared $rdata, [$rbase + $off]">;
let mayStore = 1 in
def ST_SHARED  : FormatD<0b00011, (outs), (ins GPR:$rdata, GPR:$rbase, simm13:$off),
                         "st.shared $rdata, [$rbase + $off]">;

// Base+index. For .global the AGU computes (rbase << 16) + (rindex << scale)
// + disp; the shift comes from the address space, not from a field. §5.1.
let mayLoad = 1 in
def LD_GLOBAL_IDX : FormatDidx<0b00100, (outs GPR:$rdata),
                               (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                               "ld.global $rdata, [$rbase, $rindex, $scale, $disp]">;
let mayStore = 1 in
def ST_GLOBAL_IDX : FormatDidx<0b00101, (outs),
                               (ins GPR:$rdata, GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                               "st.global $rdata, [$rbase, $rindex, $scale, $disp]">;

// .shared does not shift (§5.1): the AGU computes rbase + (rindex << scale) +
// disp, a plain three-input add. Chwidth-derived scaling applies unconditionally
// here -- there is no window offset to fold into the index, which is the reason
// O-7 fires for .shared and only for aligned .global.
let mayLoad = 1 in
def LD_SHARED_IDX : FormatDidx<0b00110, (outs GPR:$rdata),
                               (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                               "ld.shared $rdata, [$rbase, $rindex, $scale, $disp]">;
let mayStore = 1 in
def ST_SHARED_IDX : FormatDidx<0b00111, (outs),
                               (ins GPR:$rdata, GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                               "st.shared $rdata, [$rbase, $rindex, $scale, $disp]">;

// Sized loads and stores (O-80, DA tab rev 90): the opcode names the transfer,
// so `rdata` keeps its width (32 in scalar code) and a byte or halfword access
// needs no `chwidth`, which code that may be diverged cannot have (O-78). Base
// + index layout at every point; .global shifts the base by 16 as the other
// .global forms do, .shared does not. Scale-enable scales `rindex` by the
// transfer size. A load zero- or sign-extends to `rdata`'s width.
multiclass SizedMem<bits<5> ld8u, bits<5> ld8s, bits<5> ld16u, bits<5> ld16s,
                    bits<5> st8, bits<5> st16, string sp> {
  let mayLoad = 1 in {
  def _LD_U8  : FormatDidx<ld8u, (outs GPR:$rdata),
                  (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                  "ld."#sp#".u8 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _LD_S8  : FormatDidx<ld8s, (outs GPR:$rdata),
                  (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                  "ld."#sp#".s8 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _LD_U16 : FormatDidx<ld16u, (outs GPR:$rdata),
                  (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                  "ld."#sp#".u16 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _LD_S16 : FormatDidx<ld16s, (outs GPR:$rdata),
                  (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                  "ld."#sp#".s16 $rdata, [$rbase, $rindex, $scale, $disp]">;
  }
  let mayStore = 1 in {
  def _ST_8   : FormatDidx<st8, (outs),
                  (ins GPR:$rdata, GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                  "st."#sp#".8 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _ST_16  : FormatDidx<st16, (outs),
                  (ins GPR:$rdata, GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                  "st."#sp#".16 $rdata, [$rbase, $rindex, $scale, $disp]">;
  }
}
defm SZ_GLOBAL : SizedMem<0b10100, 0b10101, 0b10110, 0b10111, 0b11000, 0b11001, "global">;
defm SZ_SHARED : SizedMem<0b11010, 0b11011, 0b11100, 0b11101, 0b11110, 0b11111, "shared">;

// F-200: the same forms with a 16-bit rdata, for a narrow kernel, whose 16-bit
// integers live in R8-R13 at width 16. O-80 extends a load to rdata's width,
// so a halfword or byte loads straight into the narrow register, with no move
// between the partitions. Encoded identically, so isCodeGenOnly, as the W16
// twins are.
multiclass SizedMem16<bits<5> ld8u, bits<5> ld8s, bits<5> ld16u, bits<5> ld16s,
                      bits<5> st8, bits<5> st16, string sp> {
  let isCodeGenOnly = 1 in {
  let mayLoad = 1 in {
  def _LD_U8_W16  : FormatDidx<ld8u, (outs GPR16:$rdata),
                      (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                      "ld."#sp#".u8 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _LD_S8_W16  : FormatDidx<ld8s, (outs GPR16:$rdata),
                      (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                      "ld."#sp#".s8 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _LD_U16_W16 : FormatDidx<ld16u, (outs GPR16:$rdata),
                      (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                      "ld."#sp#".u16 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _LD_S16_W16 : FormatDidx<ld16s, (outs GPR16:$rdata),
                      (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                      "ld."#sp#".s16 $rdata, [$rbase, $rindex, $scale, $disp]">;
  }
  let mayStore = 1 in {
  def _ST_8_W16   : FormatDidx<st8, (outs),
                      (ins GPR16:$rdata, GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                      "st."#sp#".8 $rdata, [$rbase, $rindex, $scale, $disp]">;
  def _ST_16_W16  : FormatDidx<st16, (outs),
                      (ins GPR16:$rdata, GPR:$rbase, GPR:$rindex, uimm2:$scale, simm8:$disp),
                      "st."#sp#".16 $rdata, [$rbase, $rindex, $scale, $disp]">;
  }
  }
}
defm SZ_GLOBAL : SizedMem16<0b10100, 0b10101, 0b10110, 0b10111, 0b11000, 0b11001, "global">;

// Predicate transfer (v1.3, O-19). [14:11] is a predicate mask, not rdata.
let mayLoad = 1 in
def LD_PRED_G : FormatD<0b01000, (outs), (ins pmask4:$rdata, GPR:$rbase, simm13:$off),
                        "ld.pred $rdata, [$rbase + $off]">;
let mayStore = 1 in
def ST_PRED_G : FormatD<0b01001, (outs), (ins pmask4:$rdata, GPR:$rbase, simm13:$off),
                        "st.pred $rdata, [$rbase + $off]">;
let mayLoad = 1 in
def LD_PRED_S : FormatD<0b01010, (outs), (ins pmask4:$rdata, GPR:$rbase, simm13:$off),
                        "ld.pred.shared $rdata, [$rbase + $off]">;
let mayStore = 1 in
def ST_PRED_S : FormatD<0b01011, (outs), (ins pmask4:$rdata, GPR:$rbase, simm13:$off),
                        "st.pred.shared $rdata, [$rbase + $off]">;

// The interleaved spill space (O-69): a warp's spill frame, lanes four bytes
// apart, addressed by an unsigned 17-bit byte offset and no base register.
// The .pred forms are ld.pred/st.pred in this space: warp-scoped, word i of
// the 16-byte predicate frame at offset + 4i. 32 bits only (no D′, no 48-bit
// sibling).
let mayLoad = 1 in
def LD_LOCAL : FormatDlocal<0b10000, (outs GPR:$rdata), (ins uimm17:$off),
                            "ld.local $rdata, [$off]">;
let mayStore = 1 in
def ST_LOCAL : FormatDlocal<0b10001, (outs), (ins GPR:$rdata, uimm17:$off),
                            "st.local $rdata, [$off]">;
let mayLoad = 1 in
def LD_PRED_LOCAL : FormatDlocal<0b10010, (outs), (ins pmask4:$rdata, uimm17:$off),
                                 "ld.pred.local $rdata, [$off]">;
let mayStore = 1 in
def ST_PRED_LOCAL : FormatDlocal<0b10011, (outs), (ins pmask4:$rdata, uimm17:$off),
                                 "st.pred.local $rdata, [$off]">;

let mayLoad = 1 in
def LD_GLOBAL_P : FormatDp<0b00000, (outs GPR:$rdata),
                           (ins pqual:$pq, GPR:$rbase, simm10:$off),
                           "@$pq ld.global $rdata, [$rbase + $off]">;

// ---------------------------------------------------------------------------
// Format M / M' -- atomics.
// ---------------------------------------------------------------------------
// O-72: the base + index address of Format D, so an atomic reaches a computed
// element. O-73's numbers: the nine operations in §3's order at 0-8 for
// .global and 16-24 for .shared, and CAS, in the 48-bit space, at 16 and 17.
// O-76 adds add.f32 at 9 and 25: same-address lanes in ascending lane order,
// each rounded as fadd rounds.
class AtomOp<string n, string m, int o> {
  string Name = n; string Mnem = m; int Opc = o;
}
class AtomSpace<string n, string m, int o> {
  string Name = n; string Mnem = m; int Base = o;
}
let mayLoad = 1, mayStore = 1, hasSideEffects = 1 in {
foreach a = [AtomOp<"ADD", "add", 0>, AtomOp<"MIN_S", "min.s", 1>,
             AtomOp<"MIN_U", "min.u", 2>, AtomOp<"MAX_S", "max.s", 3>,
             AtomOp<"MAX_U", "max.u", 4>, AtomOp<"AND", "and", 5>,
             AtomOp<"OR", "or", 6>, AtomOp<"XOR", "xor", 7>,
             AtomOp<"EXCH", "exch", 8>, AtomOp<"ADD_F", "add.f32", 9>] in
  foreach sp = [AtomSpace<"G", "global", 0>, AtomSpace<"S", "shared", 16>] in
    def ATOM_#a.Name#_#sp.Name
        : FormatM<!add(a.Opc, sp.Base), (outs GPR:$rd),
                  (ins GPR:$rbase, GPR:$rindex, uimm2:$scale, simm4:$disp, GPR:$rs1),
                  "atom."#a.Mnem#"."#sp.Mnem#" $rd, [$rbase, $rindex, $scale, $disp], $rs1">;
def CAS_G : FormatMp<16, (outs GPR:$rd, PR:$pd),
                     (ins pqual:$pq, GPR:$rbase, GPR:$rindex, uimm2:$scale,
                      simm11:$disp, GPR:$rs1, GPR:$rs2),
                     "@$pq cas.global $rd, [$rbase, $rindex, $scale, $disp], $rs1, $rs2, $pd">;
def CAS_S : FormatMp<17, (outs GPR:$rd, PR:$pd),
                     (ins pqual:$pq, GPR:$rbase, GPR:$rindex, uimm2:$scale,
                      simm11:$disp, GPR:$rs1, GPR:$rs2),
                     "@$pq cas.shared $rd, [$rbase, $rindex, $scale, $disp], $rs1, $rs2, $pd">;
}

// ---------------------------------------------------------------------------
// Format E -- control flow, barrier.
// ---------------------------------------------------------------------------
let isBranch = 1, isTerminator = 1, isBarrier = 1 in
def BRA : FormatEbra<0b00000, (outs), (ins brtarget21:$off), "bra $off">;

let isBranch = 1, isTerminator = 1 in
def BRA_PRED : FormatEbrap<0b00001, (outs), (ins pqual:$pq, brtarget18:$off),
                           "@$pq bra $off">;

let isCall = 1 in
def CALL : FormatEcall<0b00010, (outs GPR:$rd), (ins calltarget17:$off), "call $rd, $off">;

def BAR_INIT : FormatEbarinit<0b00011, (outs), (ins uimm6:$barid, uimm10:$count),
                              "bar.init $barid, $count">;

// O-27: wait for a named barrier to reach a phase the instruction names, rather
// than the one this warp last arrived in. Hardware epoch tracking answers
// "has my own arrival retired", which is the whole of __syncthreads() and none
// of a pipelined producer/consumer, where a warp arrives at one barrier and
// waits on another. The phase comes from a predicate so software can flip it
// per stage.
let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
def BAR_WAIT_PHASE : FormatEbarwait<0b00100, (outs),
                                    (ins pqual:$pq, uimm6:$barid, pidx2:$ps),
                                    "@$pq bar.wait.phase $barid, $ps">;

// O-97 (§5.12; PF-63..65): waits that idle the warp. All three are hints --
// a wake may come early, and an implementation that treats them as no-ops is
// correct -- so software re-reads what it waits on. Each reads its operands
// from the lowest lane its qualifier leaves executing. monitor is a memory
// operation in program order (ordered as a load is) and raises F-ADDR where a
// load would; mwait waits on the line it armed. Nothing selects them: they are
// reached from assembly until a workload asks for an intrinsic.
let hasSideEffects = 1 in {
def NANOWAIT : FormatEwait<0b00101, (outs), (ins pqual:$pq, GPR:$rs),
                           "@$pq nanowait $rs">;
let mayLoad = 1 in
def MONITOR : FormatEmon<0b00110, (outs), (ins pqual:$pq, GPR:$rbase, GPR:$rindex),
                         "@$pq monitor $rbase, $rindex">;
def MWAIT : FormatEwait<0b00111, (outs), (ins pqual:$pq, GPR:$rs),
                        "@$pq mwait $rs">;
}

// ---------------------------------------------------------------------------
// Format F -- wide immediate. The 48-bit form materializes any 32-bit constant
// in one instruction, which is what the prologue uses for the launch base.
// ---------------------------------------------------------------------------
let isReMaterializable = 1, isAsCheapAsAMove = 1 in {
def MOVI   : FormatF<0,   (outs GPR:$rd), (ins uimm17:$imm), "movi $rd, $imm">;
def MOVI48 : FormatF48<0, (outs GPR:$rd), (ins uimm33:$imm), "f48 $rd, $imm">;
}

// ---------------------------------------------------------------------------
// Format G -- warp-collective. unballot added in v1.3 (O-14).
// ASSIGNED: shfl.idx 0, shfl.up 1, shfl.down 2, shfl.bfly 3, vote.any 4,
// vote.all 5, ballot 8, unballot 9; bit 4 is the index-source bit, so the
// register-index shuffles are 16-19 (O-85, DA 2026-11-02: the opcode map
// names "each with an immediate/register index-source bit" but fixes no
// points). What each computes is §3's "What the collectives compute" (O-85);
// ccv-sim implements it.
// ---------------------------------------------------------------------------
def SHFL_IDX : FormatGshfl<0, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, uimm5:$lane),
                           "@$pq shfl.idx $rd, $rs0, $lane">;
def SHFL_UP  : FormatGshfl<1, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, uimm5:$lane),
                           "@$pq shfl.up $rd, $rs0, $lane">;
def SHFL_DOWN : FormatGshfl<2, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, uimm5:$lane),
                            "@$pq shfl.down $rd, $rs0, $lane">;
def SHFL_BFLY : FormatGshfl<3, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, uimm5:$lane),
                            "@$pq shfl.bfly $rd, $rs0, $lane">;
def SHFL_IDX_R : FormatGshflR<16, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, GPR:$rs1),
                              "@$pq shfl.idx $rd, $rs0, $rs1">;
def SHFL_UP_R  : FormatGshflR<17, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, GPR:$rs1),
                              "@$pq shfl.up $rd, $rs0, $rs1">;
def SHFL_DOWN_R : FormatGshflR<18, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, GPR:$rs1),
                               "@$pq shfl.down $rd, $rs0, $rs1">;
def SHFL_BFLY_R : FormatGshflR<19, (outs GPR:$rd), (ins pqual:$pq, GPR:$rs0, GPR:$rs1),
                               "@$pq shfl.bfly $rd, $rs0, $rs1">;
def VOTE_ANY : FormatGvote<4, (outs PR:$pd), (ins pqual:$pq, psrc:$ps),
                           "@$pq vote.any $pd, $ps">;
def VOTE_ALL : FormatGvote<5, (outs PR:$pd), (ins pqual:$pq, psrc:$ps),
                           "@$pq vote.all $pd, $ps">;
def BALLOT   : FormatGballot<8, (outs GPR:$rd), (ins pqual:$pq, psrc:$ps),
                             "@$pq ballot $rd, $ps">;
def UNBALLOT : FormatGunballot<9, (outs PR:$pd), (ins pqual:$pq, GPR:$rs0),
                               "@$pq unballot $pd, $rs0">;

// ---------------------------------------------------------------------------
// Format I -- metadata. Subops live at different lengths (invariant 7).
// ---------------------------------------------------------------------------
let hasSideEffects = 1 in
def CHWIDTH_MULTI : FormatIchw<(outs), (ins uimm16:$regmask, uimm2:$width),
                               "chwidth.multi $regmask, $width">;
def PMOV_IMM : FormatIpmov<(outs PR:$pd), (ins uimm32:$lanemask),
                           "pmov $pd, $lanemask">;

// ---------------------------------------------------------------------------
// Format J -- compressed accumulate. rd is read and written.
// ---------------------------------------------------------------------------
// The ins list the accumulator last, (rs0, rs1, rd_in), as FFMA_F0, MADLO and
// DP4_SS list theirs: DEC takes source order from this list, and LANE reads
// the accumulator on port 2 (RA 324, FA rev 289). Encoding and syntax name
// fields, not positions, so neither changes.
let Constraints = "$rd = $rd_in" in {
def FFMA_ACC_F0 : FormatJ<0b00, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rd_in),
                          "ffma.acc.f0 $rd, $rs0, $rs1">;
def FFMA_ACC_F1 : FormatJ<0b01, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rd_in),
                          "ffma.acc.f1 $rd, $rs0, $rs1">;
def DP4_ACC     : FormatJ<0b10, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rd_in),
                          "dp4.acc $rd, $rs0, $rs1">;
def MAD_ACC     : FormatJ<0b11, (outs GPR:$rd), (ins GPR:$rs0, GPR:$rs1, GPR:$rd_in),
                          "mad.acc $rd, $rs0, $rs1">;
}

// ---------------------------------------------------------------------------
// Format K -- compressed. Opcode map from §3.
// ---------------------------------------------------------------------------
// §3 points 0-23, in the order §3 lists them. `add` = 0, `shl` = 7, `fadd.f0`
// = 18 and `mov` = 14 were already assigned and the order reproduces all four.
let Constraints = "$rd = $rd_in" in {
multiclass CAlu<int opc, string mnem> {
  def NAME : FormatKrr<opc, (outs GPR:$rd), (ins GPR:$rd_in, GPR:$rs),
                       mnem#" $rd, $rs">;
}
defm C_ADD    : CAlu<0,  "add">;
defm C_SUB    : CAlu<1,  "sub">;
defm C_MUL_LO : CAlu<2,  "mul.lo">;
defm C_AND    : CAlu<3,  "and">;
defm C_OR     : CAlu<4,  "or">;
defm C_XOR    : CAlu<5,  "xor">;
defm C_ANDN   : CAlu<6,  "andn">;
defm C_SHL    : CAlu<7,  "shl">;
defm C_SHR    : CAlu<8,  "shr">;
defm C_SRA    : CAlu<9,  "sra">;
defm C_MIN_S  : CAlu<10, "min.s">;
defm C_MIN_U  : CAlu<11, "min.u">;
defm C_MAX_S  : CAlu<12, "max.s">;
defm C_MAX_U  : CAlu<13, "max.u">;
// PF-73 (1): the float forms commute (canonical NaN, O-66; -0 orders below +0,
// O-56), and when the tied source stays live the two-address pass converts
// them, and the shifts below, to their three-address twins instead of copying
// (CCVInstrInfo::convertToThreeAddress).
let isCommutable = 1, isConvertibleToThreeAddress = 1 in
defm C_FADD   : CAlu<18, "fadd">;
defm C_FADD_F1 : CAlu<19, "fadd.f1">;
let isCommutable = 1, isConvertibleToThreeAddress = 1 in
defm C_FMUL   : CAlu<20, "fmul">;
defm C_FMUL_F1 : CAlu<21, "fmul.f1">;
let isCommutable = 1, isConvertibleToThreeAddress = 1 in
defm C_FMIN   : CAlu<22, "fmin">;
let isCommutable = 1, isConvertibleToThreeAddress = 1 in
defm C_FMAX   : CAlu<23, "fmax">;

// Reg-immediate, points 32-47, 4-bit unsigned immediate. `add` = 32 and
// `shl` = 37 were already assigned; the set is a selection rather than a
// mirror of 0-15, which is what those two numbers imply. See O-28.
multiclass CAluI<int opc, string mnem> {
  def NAME : FormatKri<opc, (outs GPR:$rd), (ins GPR:$rd_in, uimm4:$imm),
                       mnem#" $rd, $imm">;
}
defm C_ADDI : CAluI<32, "add">;
defm C_SUBI : CAluI<33, "sub">;
defm C_ANDI : CAluI<34, "and">;
defm C_ORI  : CAluI<35, "or">;
defm C_XORI : CAluI<36, "xor">;
let isConvertibleToThreeAddress = 1 in
defm C_SHLI : CAluI<37, "shl">;
let isConvertibleToThreeAddress = 1 in
defm C_SHRI : CAluI<38, "shr">;
let isConvertibleToThreeAddress = 1 in
defm C_SRAI : CAluI<39, "sra">;
// 40-41 compare signed against the immediate, which is the same unsigned
// 0-15 as the rest of the range (CP-112 asks IS to confirm).
defm C_MIN_SI : CAluI<40, "min.s">;
defm C_MAX_SI : CAluI<41, "max.s">;
}
// Point 42: small constant materialization. Not destructive: rd is written
// with the immediate, zero-extended, at its width, as `movi` does.
def C_MOVI : FormatKri<42, (outs GPR:$rd), (ins uimm4:$imm), "mov $rd, $imm">;
// Points 43-47 are reserved.
def C_NEG  : FormatKrr<15, (outs GPR:$rd), (ins GPR:$rs), "neg $rd, $rs">;
def C_NOT  : FormatKrr<16, (outs GPR:$rd), (ins GPR:$rs), "not $rd, $rs">;
def C_ABS  : FormatKrr<17, (outs GPR:$rd), (ins GPR:$rs), "abs $rd, $rs">;
def C_MOV  : FormatKrr<14, (outs GPR:$rd), (ins GPR:$rs), "mov $rd, $rs">;

// Compressed load/store, implicit zero offset (points 24-27).
let mayLoad = 1 in {
def C_LD_GLOBAL : FormatKmem<24, (outs GPR:$rd), (ins GPR:$rbase), "ld.global $rd, [$rbase]">;
def C_LD_SHARED : FormatKmem<26, (outs GPR:$rd), (ins GPR:$rbase), "ld.shared $rd, [$rbase]">;
}
let mayStore = 1 in {
def C_ST_GLOBAL : FormatKmem<25, (outs), (ins GPR:$rd, GPR:$rbase), "st.global $rd, [$rbase]">;
def C_ST_SHARED : FormatKmem<27, (outs), (ins GPR:$rd, GPR:$rbase), "st.shared $rd, [$rbase]">;
}

// srd -- identity / dynamic state read (v1.3, O-18). Point 28.
//
// isReMaterializable here is INERT, and knowingly left so (F-158). srd is
// selected by hand, so it has no pattern, and TableGen assumes a patternless
// instruction has unmodeled side effects, which vetoes rematerialization:
// sgemm spills %ctatid to the frame and reloads it. Stating hasSideEffects = 0
// makes remat real, and it is not a clean win -- sgemm 4x4 loses 13 frame
// transfers, but igemm 1x1 gains a 14-mov register rotation inside its loop
// body, where the allocator's eviction chain lands. F-158 has the numbers;
// the choice is open.
//
// If it is flipped: that is right for selectors 0-3 only. O-97 allocated
// %clock and %globaltimer (4-7), which change between reads; the compiler
// emits no srd 4-7 today, and one that did would need its own def with side
// effects.
let isReMaterializable = 1 in
def SRD : FormatKsrd<28, (outs GPR:$rd), (ins srdsel:$sel), "srd $rd, $sel">;

// Small-operand control ops (points 48-56).
// §1: element width is per-logical-register STATE, not an instruction field
// (invariant 1). These are the two instructions that set it. `chwidth`
// reinterprets the register's existing contents and drains in-flight dependents
// on it, so the compiler may only place one where the register is dead -- see
// CCVInsertChwidth and F-3.
let hasSideEffects = 1 in
def C_CHWIDTH : FormatKchw<48, (outs), (ins GPR:$rd, uimm2:$width),
                           "chwidth $rd, $width">;
// §3 point 49. The payload is the 8-bit signed halfword offset, so this is a
// branch operand rather than a raw immediate. Whether it fits is a layout
// question, so the assembler relaxes it to Format E's `bra` when it does not.
let isBranch = 1, isTerminator = 1, isBarrier = 1 in
def C_BRA : FormatKbra<49, (outs), (ins brtarget8:$off), "bra.short $off">;
// §3 point 50: the offset takes all eight bits, so the link register is R14,
// implicitly (the ABI's). ±256 B; the compiler emits `call` (F-223).
let isCall = 1, Defs = [R14] in
def C_CALL : FormatKbra<50, (outs), (ins brtarget8:$off), "call.short $off">;
let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in {
def C_BAR_ARRIVE : FormatKraw<51, (outs), (ins uimm8:$payload), "bar.arrive $payload">;
def C_BAR_WAIT   : FormatKraw<52, (outs), (ins uimm8:$payload), "bar.wait $payload">;
}
let isReturn = 1, isTerminator = 1 in
def C_RET     : FormatKraw<53, (outs), (ins uimm8:$payload), "ret $payload">;
let isTerminator = 1, isBarrier = 1 in
def C_EXIT    : FormatKraw<54, (outs), (ins uimm8:$payload), "exit">;
def C_RECONV  : FormatKraw<55, (outs), (ins uimm8:$payload), "reconv.hint $payload">;
// A fence orders memory and has no other effect, which is exactly what must
// not let it be deleted as dead.
let hasSideEffects = 1, mayLoad = 1, mayStore = 1 in
def C_FENCE   : FormatKraw<56, (outs), (ins uimm8:$payload), "fence $payload">;

// Predicate logic (v1.3, O-20). Points 60-63. Three points reach every
// two-input boolean function; the fourth buys rename-time copy elision.
// Unguarded collectives (points 57-59): the guard is true (O-85), so the
// participating lanes are the issue mask. The predicated forms are Format G.
let hasSideEffects = 1 in {
def C_VOTE_ANY : FormatKvote<57, (outs PR:$pd), (ins psrc:$ps), "vote.any $pd, $ps">;
def C_VOTE_ALL : FormatKvote<58, (outs PR:$pd), (ins psrc:$ps), "vote.all $pd, $ps">;
def C_BALLOT   : FormatKballot<59, (outs GPR:$rd), (ins psrc:$ps), "ballot $rd, $ps">;
}

def PAND : FormatKplog<60, (outs PR:$pd), (ins psrc:$ps0, psrc:$ps1), "pand $pd, $ps0, $ps1">;
def POR  : FormatKplog<61, (outs PR:$pd), (ins psrc:$ps0, psrc:$ps1), "por $pd, $ps0, $ps1">;
def PXOR : FormatKplog<62, (outs PR:$pd), (ins psrc:$ps0, psrc:$ps1), "pxor $pd, $ps0, $ps1">;
def PMOV : FormatKplog<63, (outs PR:$pd), (ins psrc:$ps0, psrc:$ps1), "pmov $pd, $ps0">;


// ---------------------------------------------------------------------------
// Codegen pseudos -- see the note above. None of these encode; each expands to
// a real instruction in CCVExpandPseudos, after register allocation.
// ---------------------------------------------------------------------------
let isPseudo = 1, isCodeGenOnly = 1, Size = 0 in {

  // PSEUDO_PTRUE and the ten PSEUDO_SETP_* forms were here until F-116 removed
  // them. O-24 required a true guard before every compare, because Formats
  // C/C' carry a mandatory qualifier -- so a compare manufactured its own with
  // `por pd, !pd, pd` and the pseudo existed to keep the guard tied to the
  // destination, holding the effective predicate file at four. O-32 added
  // Format C", the unpredicated compare, and ISel selects it directly. Nothing
  // has emitted these since; F-111's audit found the expansion arms still in
  // place, looking exactly like producers of the ten predicated Format C
  // compares and keeping them alive in a reachability check that only asked
  // one question deep.
  //
  // The Format C instructions themselves stay. They are §3 encodings, the
  // assembler and the round-trip check cover them, and they are what lane-0
  // masking of a compare would select once F-119 gives it a way to broadcast a
  // predicate. It is the COMPILER's scaffolding that is gone, not the ISA's.

  // $neg is the qualifier's negate bit (§1). Carrying it lets the generic
  // branch folder invert a condition rather than adding an instruction.
  // A narrow use's own copy of a value also read wider (F-169), made before
  // allocation by CCVNarrowUses. Not a COPY, so nothing folds it back into its
  // source; CCVInsertChwidth makes it a move, if the two did not land in one
  // register, and then, if $w is not 0, narrows $rd to width code $w
  // (F-195): where the narrow value is read at 32 bits, which counts on a
  // widening to clear the high bits (O-38), the register must be narrow.
  def PSEUDO_NARROW : CCVInst<0, (outs GPR:$rd), (ins GPR:$rs, i32imm:$w),
                              "# narrow $rd, $rs, $w">;

  // `trunc i32 -> i16` (F-195). It was a COPY, and LLVM's copy folding takes a
  // COPY into GPR16 and back out as the original value, so a 16-bit shift
  // done through the 32-bit instruction read the i32's high bits. A pseudo
  // nothing folds, expanded with PSEUDO_NARROW: a move if needed, then, when
  // $narrow is 1, the narrowing chwidth that makes the high bits not part of
  // the value. CCVNarrowUses clears $narrow where nothing reads the value at
  // 32 bits through a widening copy, the only reader that sees those bits.
  def PSEUDO_TRUNC16 : CCVInst<0, (outs GPR16:$rd), (ins GPR:$rs, i32imm:$narrow),
                               "# trunc16 $rd, $rs, $narrow">;

  // O-33's broadcast. Tied because the shuffle is in-place: lanes 1-31 read
  // lane 0's copy of the SAME register, and lane 0 keeps its own value because
  // the qualifier excludes it (invariant 10). That is what makes one
  // instruction a complete broadcast rather than needing a second to fix up
  // lane 0.
  let Constraints = "$rd = $rd_in" in
  def PSEUDO_BCAST : CCVInst<0, (outs GPR:$rd), (ins GPR:$rd_in),
                             "# broadcast $rd from lane 0">;

  // Predicate logic, same register-vs-qualifier problem: §3's pand/por/pxor
  // take their sources as 3-bit qualifier-shaped fields (2-bit address plus a
  // negate bit), but allocation has to see registers.
  foreach op = ["AND", "OR", "XOR"] in
    def PSEUDO_P#op : CCVInst<0, (outs PR:$pd), (ins PR:$ps0, PR:$ps1),
                              "# p"#op#" $pd, $ps0, $ps1">;

  // The condition arrives as a predicate REGISTER, which is what allocation has
  // to see; §3 encodes it as a qualifier immediate. Same two-representation
  // problem as the compares, solved the same way.
  // `rd = cond ? a : false`, written two-address so that `rd` and the false
  // source coalesce. That is what turns a select into a PREDICATED WRITE
  // rather than a `sel`: invariant 10 preserves the excluded lanes, so the
  // false arm needs no instruction and no lane activation.
  //
  // Every select the compiler generates across the benchmark set is this
  // shape -- `sel rd, a, rd`, a conditional overwrite -- so `sel` itself
  // (§4 point 19) currently buys nothing. It earns its point only on a general
  // three-register select, which nothing has emitted yet. See F-58.
  //
  // PF-73 (1): when the false arm stays live past the select, the tie costs a
  // copy. Then the two-address pass converts the pseudo to PSEUDO_SEL, `sel`'s
  // general three-register form (CCVInstrInfo::convertToThreeAddress).
  let Constraints = "$rd = $false", isConvertibleToThreeAddress = 1 in
  def PSEUDO_PMOV : CCVInst<0, (outs GPR:$rd),
                            (ins GPR:$false, PR:$cond, GPR:$a),
                            "# @$cond mov $rd, $a">;
  def PSEUDO_SEL : CCVInst<0, (outs GPR:$rd),
                           (ins PR:$cond, GPR:$a, GPR:$false),
                           "# sel $rd, $cond, $a, $false">;

  // `rd = cond ? x + imm : x`, two-address like PSEUDO_PMOV: x plus or minus a
  // predicate (`add x, zext c`) is one predicated add, not a 0/1 materialized
  // and added. It is the carry of a 64-bit add and the borrow of a subtract
  // (IS-13 (2)), and §5.7's pointer-store carry.
  // O-72's CAS, guarded by a predicate REGISTER the allocator can see, as
  // PSEUDO_PMOV's condition is; §3 encodes the guard as a qualifier.
  let mayLoad = 1, mayStore = 1, hasSideEffects = 1 in
  foreach sp = ["G", "S"] in
    def PSEUDO_CAS_#sp : CCVInst<0, (outs GPR:$rd, PR:$pd),
                                 (ins PR:$guard, GPR:$rbase, GPR:$rindex,
                                  uimm2:$scale, simm11:$disp, GPR:$cmp,
                                  GPR:$swap),
                                 "# @$guard cas $rd, $pd">;

  let Constraints = "$rd = $false" in
  def PSEUDO_PADDI : CCVInst<0, (outs GPR:$rd),
                             (ins GPR:$false, PR:$cond, simm10:$imm),
                             "# @$cond add $rd, $rd, $imm">;

  // The calling sequence (F-21; proposals/calling-convention.md). The call
  // frame is static (§2 of the proposal), so the call-sequence markers adjust
  // nothing and are erased; they exist because the DAG brackets every call.
  def ADJCALLSTACKDOWN : CCVInst<0, (outs), (ins i32imm:$amt1, i32imm:$amt2),
                                 "# adjcallstackdown $amt1">;
  def ADJCALLSTACKUP   : CCVInst<0, (outs), (ins i32imm:$amt1, i32imm:$amt2),
                                 "# adjcallstackup $amt1">;
  // A direct call on the conventional link register, R14 -- the register
  // §3's call.short uses implicitly. Expanded to `call R14, f`.
  let isCall = 1, Defs = [R14] in
  def PSEUDO_CALL : CCVInst<0, (outs), (ins calltarget17:$func, variable_ops),
                            "# call $func">;
  // A device function's return, through R14. In between, the link value is an
  // ordinary live-in the allocator keeps wherever suits, which is how §3's
  // two-link-register nesting needs no spill; it is copied back to R14 for the
  // return, out of reach of the epilogue's callee-saved restores.
  let isReturn = 1, isTerminator = 1, isBarrier = 1 in
  def PSEUDO_RET : CCVInst<0, (outs), (ins GPR:$link, variable_ops),
                           "# ret $link">;

  // A predicate spill and reload. §3's ld.pred/st.pred name the predicate as a
  // MASK immediate, so the instruction has no register operand: a reload built
  // from it during allocation, when the predicate is still virtual, defined
  // nothing, and every predicate spill failed with "ran out of registers"
  // (the CoreMark-derived port: four predicates live across one branch, with
  // P3 reserved). The register is an operand here and becomes the mask after
  // allocation, like a qualifier. The frame index is operand 1 in both, the
  // displacement straight after it.
  let mayStore = 1 in
  def PSEUDO_ST_PRED : CCVInst<0, (outs), (ins PR:$p, GPR:$rbase, simm13:$off),
                               "# st.pred $p, [$rbase + $off]">;
  let mayLoad = 1 in
  def PSEUDO_LD_PRED : CCVInst<0, (outs PR:$p), (ins GPR:$rbase, simm13:$off),
                               "# ld.pred $p, [$rbase + $off]">;

  // IS-25: __ccv_privbase's floor, the kernel's frame extent F, and a constant
  // size's check against it. Both wait for the kernel's frame layout, which
  // turns the first into a movi of F and drops the second
  // (CCVFrameLowering's expandPrivFloor).
  def PSEUDO_PRIVFLOOR : CCVInst<0, (outs GPR:$rd), (ins), "# privfloor $rd">;
  let hasSideEffects = 1 in
  def PSEUDO_PRIVCHECK : CCVInst<0, (outs), (ins i32imm:$start),
                                 "# privcheck $start">;

  let isBranch = 1, isTerminator = 1 in
  def PSEUDO_BRA_PRED : CCVInst<0, (outs),
                                (ins PR:$guard, i32imm:$neg, brtarget18:$off),
                                "# @$guard($neg) bra $off">;
}

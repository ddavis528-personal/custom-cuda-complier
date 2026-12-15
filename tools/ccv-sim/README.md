# ccv-sim — functional simulator

Executes one warp of the ISA in
[`../../docs/isa-v1.7-operation-map-and-encoding.md`](../../docs/isa-v1.7-operation-map-and-encoding.md).

## What it models, and what it does not

**Decoding is not re-implemented.** The simulator drives the disassembler that
`gen-disassembler` produces, so this code is *semantics only*. That split is
deliberate (roadmap F-6): the encoder and decoder check each other through
`ccv-roundtrip`, and the simulator checks what instructions compute.

**Per-thread PCs are real, not approximated.** Each lane carries its own PC.
The main loop picks the lowest PC among active lanes and issues for every lane
sitting there; nothing forces convergence, and there is no mask stack or bracket
instruction. Lanes that diverge regroup if and when their PCs coincide — which
is observable: under divergence the mask narrows for the guarded body and comes
back to `ffffffff` at `exit`.

Lowest-PC-first is a scheduling policy, not semantics. Any order gives the same
results; this one is just deterministic.

**Register and predicate shapes follow the ISA.** A GPR is 32 lanes, one element
per lane (§1). A predicate is 32 bits, one per lane, at every `chwidth`
(invariant 5). Predicates live in their own namespace.

**Not modelled:** timing, occupancy, the coalescer, rename, or anything else
microarchitectural. This answers "does it compute the right answer," which is
what Step 1 could not.

**Lane gating is counted, not simulated.** `-counters` reports lane-activations
separately from lane-instructions, which is the number O-33 exists to move. It
is an accounting of what the predicate masks say, not a claim about what the RTL
will do — see O-33 for the hardware property it assumes.

## Coverage

Formats A/A′, B/B′, C/C′/C″, D/D′, E, F, G, I, J and K, as listed in
`Interp.cpp`: integer and FP ALU with their predicated twins, the full compare
family across all four encodings, global and shared memory in both addressing
modes, barriers, `shfl.idx`, `srd`, conversions and the SFU points O-31 added.
`srd #2` (`%lanectx`, O-64) is `(context << 5) | lane`, with warp *w* of the CTA
(`-warp`) in context *w* unless `-context N` names the one the core's dispatcher
gives it (TI-35; the oracle's `init` then carries `lane_context`); selector 3 is
`%privoff` (O-83), 4-7 are O-97's clocks, which read 0 (TI-802), and 8-15 are
F-ILLEGAL. O-97's `nanowait`, `monitor` and `mwait` are hints and run as no-ops;
`monitor` checks its line's address as a load would (F-ADDR).
An instruction without semantics stops the run and names itself rather than
silently doing nothing.

**`chwidth` and narrow width, partially.** `chwidth`/`chwidth.multi` set the
state, and the integer ALU, `ADDI`, global and shared load/store, `CVT_SEXT` and
both compare forms read and write their operands at the register's width —
including transfer size, which §3 inherits from `rdata`'s `chwidth`. Everything
else is 32-bit-only, and an instruction that has not been made width-aware
**refuses to execute** when any GPR it touches is narrow rather than quietly
computing a 32-bit answer for 16-bit data. Unimplemented is a stop that names
itself; a silent wrong answer in narrow arithmetic is exactly what would not
show up in a result comparison.

The compares were the last addition and they are the cautionary one. A compare's
operands are read at their element width — signed relations sign-extending,
unsigned zero-extending — and a narrow *floating-point* compare decodes both at
`rs0`'s width in the format bit `[23]` names (O-65; an immediate is read in
format `00`). **Mixed widths follow O-67:** an operation works at its operating
width, the destination's `chwidth` or `rs0`'s for a compare, and every other
source is its raw field zero-extended or truncated to it, never converted. Format C's materialization destination `rd` is exempt from
the width guard, since these semantics never write it; that exemption is what
lets the compiler leave a dead `rd` narrow instead of spending a `chwidth`
restoring a register no one reads (F-89). **The order matters:** the semantics
were made width-correct first and the whitelist entry added second. Doing it the
other way round is how `ld.shared` came to vouch for itself while still calling
`read32` (F-67).

**Not implemented:** atomics (Format M), `packi`/`unpacki`, `dp4`/`dp8`,
`call`/`ret`, and the floating-point and shuffle paths at narrow width. None is
reachable from any kernel that compiles today.

## Running

```
python3 tools/ccv-as.py build/generated/CCV.json test/elementwise.s kernel.bin
build/ccv-sim kernel.bin -poke 0x20000=32 -peek 0x50000 -trace
```

`-poke addr=value` seeds memory before the run and `-peek addr` reads it after;
both take hex or decimal. `-trace` prints the issue mask and disassembly of each
group, which is the quickest way to see divergence.

`-counters` reports issue groups, lane-instructions, lane-activations, per-thread
work, SIMT efficiency, dynamic bits per instruction, a breakdown by class with
spill traffic separated, and **element-work instructions by width**. It is named
`-counters` rather than `-stats` because LLVM's own `-stats` option is already in
the namespace.

The by-width counter exists for O-40, which gives narrow element work a higher
retire rate: what that is worth is bounded by how much of the stream is narrow,
and nothing measured that before. Width is taken from the instruction's GPR
operands rather than an opcode table — element width is per-register state, so
the registers are the authority — and where operands disagree the narrowest
wins, because that is the datapath slice the operation occupies. Two operands
are excluded, both for the same reason: `chwidth` itself is pipeline control
rather than element work, and Format C's `rd` is a register the compare never
writes. Counting the latter made a 32-bit comparison read as narrow work once
per loop iteration and overstated a published speedup (F-91).

Narrow FP (CP-6) is exact: `NarrowFP.h` decodes every format of §4's table to
sign × integer × 2^e and rounds once, saturating at 8 and 4 bits (O-53, O-56).
FP32-only executions keep host arithmetic, with a NaN result made canonical:
every format's NaN is NVIDIA's (O-66), FP32 `0x7FFFFFFF`, FP16 and BF16 `0x7FFF`,
E4M3 and E5M2 `0x7F`. `-fp-cases FILE` evaluates single lanes, compares
included, for `tools/check-narrow-fp.py`.

`-warp W` runs warp W of a CTA of `-threads` threads: lane L is thread
32W + L, and lanes [0, min(32, T - 32W)) are live. A CTA's warps share
`.shared` and barriers, which one warp's run cannot model, so a barrier in a
CTA of more than 32 threads stops the run. The oracle's `init` carries
`warp_in_cta` when W is not 0 (TI-29).

`-cta` runs every warp of the CTA instead: they share memory, `.shared` and the
barriers, and issue in turn, one issue group each, warp 0 first. A barrier
completes once every live lane of every warp has arrived. Warp w is context w,
or `-context` + w. `-oracle FILE` then writes one record file per warp, FILE
for warp 0 and FILE's `.jsonl` as `.<w>.jsonl` for warp w. Each holds that warp's
records in its issue order, carries `warp_in_cta`, and ends in its own
registers and the CTA's memory; a fault's record is in the faulting warp's
file (TI-29, F-190, CP-30).

`-oracle FILE` writes one JSON record per issue group for the CCV core's Stage 3
skeleton, which takes *what* each instruction does from here and models only
*when*. A record holds the bytes, the issue mask, every register the group reads
with its value before the step (guard and predicate-logic sources included,
though they are encoded as fields), its immediate operands in operand order
(`imms`: displacements, scale enables, ALU immediates, branch offsets), its
predicate qualifiers as encoded (`quals`: guard, logic sources, masks --
index plus negate, which `uses` cannot show), every
register it writes with its value
after, and each memory access attributed to its lane (a predicate transfer is
warp-scoped, one word per predicate at lane 0's address, and is attributed to
lane 0, whose `rbase` forms it, whether or not lane 0 executes). The file opens with an
`init` record (code, launch geometry, seeded memory) and closes with a `final`
one (all GPRs and predicates, and every memory word the run touched). It is
strict rather than approximate: a step whose accesses cannot be matched one per
active lane, or whose memory traffic its descriptor does not declare (F-153),
stops the run.

`tools/run-tests.sh` drives the whole thing and checks results; `tools/bench.py`
and `tools/sweep-tiles.sh` use the counters.

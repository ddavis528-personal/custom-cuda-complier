#!/usr/bin/env bash
# Step 1 gate: the machine description must generate cleanly through every
# TableGen backend, and must satisfy the encoding invariants in
# docs/isa-v1.3-operation-map-and-encoding.md §7.
#
# The disassembler generator is the load-bearing one: it fails if the encoding
# is not uniquely decodable, which is a property no amount of reading the bit
# maps will establish.
set -euo pipefail
cd "$(dirname "$0")/.."

INC=${LLVM_INCLUDEDIR:-$(llvm-config --includedir)}
TD=llvm/CCV/CCV.td
OUT=$(mktemp -d); trap 'rm -rf "$OUT"' EXIT

fail=0
for g in gen-register-info gen-instr-info gen-emitter gen-disassembler \
         gen-asm-writer gen-dag-isel gen-callingconv; do
  printf '  %-20s ' "$g"
  if llvm-tblgen -I "$INC" -I llvm/CCV --$g "$TD" -o "$OUT/$g.inc" 2>"$OUT/$g.err"; then
    printf 'ok (%s lines)\n' "$(wc -l < "$OUT/$g.inc")"
  else
    printf 'FAIL\n'; sed 's/^/      /' "$OUT/$g.err" | head -8; fail=1
  fi
done

echo
llvm-tblgen -I "$INC" -I llvm/CCV --dump-json "$TD" -o "$OUT/ccv.json" 2>/dev/null
python3 tools/check-encoding.py "$OUT/ccv.json" || fail=1

echo "  worked-listing arithmetic"
python3 tools/check-listings.py docs/isa-v1.9-operation-map-and-encoding.md || fail=1

# Spec listing against real codegen. check-listings.py only proves the spec is
# internally consistent; it cannot notice the listing drifting from the machine,
# which is how an extra branch and a pessimistic register count both survived.
# Spec listings against real codegen, regenerated here rather than read from the
# tree: the .s files are gitignored, so reading them would make this check skip
# silently on a fresh clone.
SPEC=docs/isa-v1.9-operation-map-and-encoding.md
if [ -x build/ccv-llc ] && [ -f build/CCVLowerKernelArgs.so ]; then
  for pair in "5.5:test/cuda/vadd.cu" "5.6:test/cuda/vadd-aligned.cu"; do
    sec=${pair%%:*}; src=${pair#*:}
    echo "  §$sec listing vs codegen"
    if ./tools/cuda-to-asm.sh "$src" "$OUT/$sec.s"; then
      python3 tools/check-spec-vs-codegen.py "$SPEC" "$sec" "$OUT/$sec.s" || fail=1
    else
      echo "      could not compile $src"; fail=1
    fi
  done
else
  echo "  (build/ccv-llc or the kernel-arg plugin not built -- skipping listing provenance)"
fi

# O-45 made the launch-block ABI a fourth-copy problem: the AGU model in the
# simulator needs the base and the argument offset that CCVLowerKernelArgs owns,
# and the ISel matcher needs them again. A constant that disagrees with itself
# produces a kernel reading the wrong argument, which looks like nothing.
echo "  launch-block ABI constants agree"
./tools/check-launch-abi.sh || fail=1

# O-44's FP packed dot products cannot be reached from CUDA -- the backend has
# no bfloat, half or FP8 type -- so nothing would notice if their semantics were
# wrong. §4 makes the rounding rule normative; this executes it against a
# reference computed in exact rationals.
if [ -x build/ccv-sim ]; then
  echo "  FP packed dot product, exact-sum reference"
  ./tools/check-dp-fp.sh || fail=1
fi

# F-134: sgemm had never been executed. Every check it passed -- instruction
# counts, spill counts, the tile sweep, the register-pressure argument the GPR
# decision rests on -- was a check on its text, and the first time it ran it
# hung. It is the most complex kernel here and the one most of the architecture
# conclusions lean on, so it executes in the gate now.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  sgemm executes and computes a matrix product"
  ./tools/check-sgemm.sh || fail=1
fi

# F-131 gave local arrays a lowering path through Format D base+index off the
# frame pointer. The two addressing forms it selects -- constant index and
# dynamic index -- are each plausible whatever the frame offset and the
# scale-enable bit happen to be, so the check reads back through one what the
# same kernel wrote through the other.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  local array addressed two ways"
  ./tools/check-local-array.sh || fail=1
fi

# IS-1 settled that natural element alignment is required and assigned CP the
# obligation of proving the unaligned-ABI fold preserves it. Two of the fold's
# three terms are the compiler's and are proved here; the third, `roffset`, is
# the launch ABI's, and the odd-roffset rows show exactly what it costs when it
# is not held. F-150.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  element alignment through the unaligned fold"
  ./tools/check-align.sh || fail=1
fi

# F-147: a by-value parameter struct was classified as a pointer, so the kernel
# read every field from whatever window the struct's first four bytes named. It
# compiled, assembled and round-tripped. Only execution sees that, and only with
# field values that would name a real window if they were misread as one.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  by-value struct argument reads the launch block"
  ./tools/check-byval.sh || fail=1
fi

# CP-4: the launch-slot stride is 8 bytes and the ABI front-loads pointer
# arguments, so sixteen slots reach sixteen pointers. Both halves are executed,
# because a wrongly laid-out argument area compiles and reads the wrong memory
# -- the F-147 shape again, from the other direction.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  launch-slot reach and the pointer-first ABI rule"
  ./tools/check-slot-reach.sh || fail=1
fi

# F-21: device-function calls, executed under every callee-saved set CP-9
# leaves open, with the static frame layout checked in the code and three
# controls that must each be caught.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  device-function calls (F-21)"
  ./tools/check-calls.sh || fail=1
fi

# CP-3 (ISA v1.9 §5.7, O-54): pointers in memory are the host's flat 64-bit
# address, split on load and joined with a carry on store, executed across
# 4 GiB with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  pointers in memory (CP-3)"
  ./tools/check-ptrmem.sh || fail=1
fi

# F-230: a constant offset shared by two addresses, and a negated compare
# (sext i1), the two selection gaps the front end found, executed with controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  shared constant offsets and negated compares (F-230)"
  ./tools/check-cseoff.sh || fail=1
fi

# O-72: CUDA atomics on computed addresses, .global and .shared, integer and
# float (a CAS loop), executed against Python, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  atomics (O-72)"
  ./tools/check-atomics.sh || fail=1
fi

# TI-29: every warp of a CTA in one ccv-sim run (-cta), sharing .shared and
# the barriers: a tree sum across four warps, with a control.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  a CTA's warps (TI-29)"
  ./tools/check-cta.sh || fail=1
fi

# O-74: named barriers with a thread count, a warp-specialised producer/
# consumer kernel on five warps, with a control.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  counted barriers (O-74)"
  ./tools/check-barcount.sh || fail=1
fi

# CP-85 (WA-1, WA-4, WA-6): each kernel's .ccv_kinfo entry (.shared bytes and
# barriers, through calls) and ccv-sim's F-SHARED and fault warp, with controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  kernel admission record and F-SHARED (CP-85)"
  ./tools/check-kinfo.sh || fail=1
  # WA-15 (1), (2), (7): a grid's oracle and manifest, one -cta run per CTA.
  echo "  grid oracles and manifests (WA-15, CP-87)"
  ./tools/check-grid.sh || fail=1
fi

# F-195: a truncation to 16 bits read back at 32 bits, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  16-bit truncations (F-195)"
  ./tools/check-trunc16.sh || fail=1
fi

# IS-13 (2): 64-bit integers through 32-bit pairs, every operation executed
# against C's semantics, with a control; and the add.cc/addc measurement.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  64-bit integers (IS-13)"
  ./tools/check-int64.sh || fail=1
fi

# F-22: pointers as values -- phis, selects, compares, NULL, a frame object's
# address -- executed across a window boundary, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  pointers as values (F-22)"
  ./tools/check-ptrlist.sh || fail=1
fi

# O-61 (CP-10): a module's globals as one data image, relocated at load and
# reached through launch-block word 28, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  a module's data image (O-61)"
  ./tools/check-globals.sh || fail=1
fi

# O-83: interleaved per-thread memory through __ccv_privbase, executed, and
# CoreMark-derived with its blocks there, with the contiguous-layout control.
# IS-25: the frames at the region's bottom, the data clear of them, and the
# warning where a frame pointer reaches another thread.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  interleaved per-thread memory and frames (O-83, IS-25)"
  ./tools/check-privbase.sh || fail=1
  ./tools/check-frame-escape.sh || fail=1
fi

# F-161: byte memory access at chwidth 8, and F-164's narrow store after a
# widening use, executed, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  byte memory access (F-161, F-164)"
  ./tools/check-bytes.sh || fail=1
fi

# TI-30: kernels exported for the core's skeleton, as ccv-as source with
# their launches, each launch checked against a reference.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  exported kernels (TI-30)"
  EXP=$(mktemp -d)
  LAYLOG=$(mktemp -d)
  python3 tools/export-kernels.py --layout-log "$LAYLOG/opt.log" "$EXP" || fail=1
  rm -rf "$EXP"
fi

# PF-73 (AR 619 (c)): the base twins, every PF-73 flag off, exported and
# checked byte for byte against the images before PF-73.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  base twins (PF-73)"
  EXP=$(mktemp -d)
  python3 tools/export-kernels.py --base --layout-log "$LAYLOG/base.log" "$EXP" >/dev/null || fail=1
  python3 tools/check-base-twins.py "$EXP" || fail=1
  rm -rf "$EXP"
fi

# PF-73, AR 623: layout for reconvergence. Every exported kernel's branches
# have their post-dominators above their regions and its loops their exits
# above their bodies, from the two exports above; the base export, without
# the pass, is the control that must show violations.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  reconvergence layout (PF-73, AR 623)"
  python3 tools/check-layout.py "$LAYLOG/opt.log" "$LAYLOG/base.log" || fail=1
  rm -rf "$LAYLOG"
fi

# CP-6: narrow FP in ccv-sim against an independent reference on exact
# rationals, bit for bit; --quick samples one 8-bit pair in seven (the full
# run, every pair, is `tools/check-narrow-fp.py`, about five minutes).
if [ -x build/ccv-sim ]; then
  echo "  narrow FP (CP-6)"
  python3 tools/check-narrow-fp.py --quick || fail=1
fi

# CP-6, stage 2: cuda_fp8.h's conversions, which arrive as inline PTX, made
# native and executed against the same reference, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  FP8 conversions from cuda_fp8.h (CP-6)"
  ./tools/check-fp8.sh || fail=1
fi

# CP-6 stage 2b: FP4 both ways and __NV_NOSAT FP8, from NVIDIA's headers'
# software path, against NVIDIA's code compiled for the host, with a control.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  FP4 and __NV_NOSAT conversions (CP-6 stage 2b)"
  ./tools/check-fp4.sh || fail=1
fi

# AR-20: CoreMark's list, matrix and state, unmodified, on 32 lanes; each lane's
# CRCs against CoreMark's published values and the host's, with two controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  CoreMark-derived workload (AR-20)"
  ./tools/check-coremark-derived.sh || fail=1
fi

# AR 608 (3): the BVH path tracer, per-pixel threads that diverge, bit-exact
# with the host, and F-228's pred/GPR spill-slot invariant, with controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  BVH path tracer (AR 608, F-227, F-228)"
  ./tools/check-pathtrace.sh || fail=1
fi

# AR 609/610: the cut-down compiler front end, bit-exact with the host and an
# independent reference, on one thread and on 32 diverging ones, with controls.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  compiler front end (AR 609, F-231)"
  ./tools/check-frontend.sh || fail=1
fi

# F-227: every selected fcmp relation over every operand class, with a control.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  float compares, ordered and unordered (F-227)"
  ./tools/check-fcmp.sh || fail=1
fi

# PF-73 (1): a tied source that stays live costs no copy, with -ccv-opt-base
# (the code before PF-73) as the control.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  two-address copies (PF-73 (1))"
  ./tools/check-three-addr.sh || fail=1
fi

# PF-73 (5): short divergent arms become selects, a private stack's stores
# through its spare element; -ccv-opt-base is the control, and the unguarded
# form must be caught.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  if-conversion (PF-73 (5))"
  ./tools/check-if-convert.sh || fail=1
fi

# PF-73 (4): the two schedules on the core's latencies, off by default; the
# machine verifier under both, and the predicate spills' implicit operands,
# whose bare form (-ccv-pred-bare) the verifier must reject.
if [ -x build/ccv-llc ]; then
  echo "  scheduling on CCVModel (PF-73 (4))"
  ./tools/check-sched.sh || fail=1
fi

# O-60: forward progress between diverged lanes. A spin-wait on a lane at a
# higher PC must hang under strict min-PC (the control) and finish under the
# oracle's fairness rule.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  forward progress between diverged lanes (O-60)"
  ./tools/check-spinwait.sh || fail=1
fi

# F-143's fused-kernel corpus executes. F-134's lesson applies with full force
# here: a corpus assembled to settle an architectural question has to be one
# whose kernels are known to work, or the question is being settled from the
# compiler's opinion of itself. This is also the regression test for F-145 --
# `rope` ran forever before the co-issue condition was added to O-33's masking.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  the fused corpus executes and computes the right numbers"
  python3 tools/check-fusion.py || fail=1
fi

# F-141 made the SFU group reachable from CUDA through the intrinsics a kernel
# actually uses. Five patterns into one instruction family is where two entries
# get crossed, and a crossed entry compiles, encodes, disassembles and round
# trips perfectly. This also stands as the regression test for F-142: the kernel
# writes `o[i*5+k]`, which is the constant-displacement shape that used to
# segfault the compiler.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  each SFU intrinsic computes its own function"
  ./tools/check-sfu.sh || fail=1
fi

# F-121 formed the four-byte dot product in a DAG combine, which is the
# compiler asserting that a tree of shifts, sign-extends, multiplies and adds
# means `dp4`. A combine that picks the wrong byte or drops the accumulator
# emits a perfectly valid instruction computing the wrong number, and no
# encoding check can see that.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  dp4 against a four-MAC reference"
  ./tools/check-dp4.sh || fail=1
fi

# F-111: every instruction the description defines must be producible. The
# encoding checks above prove the bits are decodable and that the assembler and
# the disassembler agree -- both properties of the ENCODING. Whether the
# COMPILER can ever emit it had no check, and three reviews in a row found an
# encoding that nothing selected.
echo "  every instruction has a production path"
python3 tools/check-unselected.py || fail=1

# And the gate has to catch the bugs it was written for, so remove each
# production path in turn and require the failure.
echo "  the production-path gate catches its own cases"
./tools/check-unselected-mutation.sh || fail=1

# Documentation structure: paths that resolve, findings and decisions that are
# defined where they are cited, no finding tracked twice. Prose staleness is not
# computable; this is the half that is.
echo "  documentation structure"
python3 tools/check-docs.py || fail=1

# Cross-table consistency inside the spec: the summary tables must agree with the
# bit maps they summarize, and the prose counts must agree with the tables above
# them. An external review found Format F given two immediate widths, stale since
# 1.2 in a table nothing downstream read. Prose review missed that class three
# times; it is mechanical, so it stops being the reviewer's job.
echo "  spec cross-table consistency"
python3 tools/check-spec-tables.py || fail=1

# The walkthrough regenerates its listings and says "nothing here is
# transcribed". The prose beside them is not regenerated, and it drifted three
# instructions behind the compiler before anything noticed.
echo "  walkthrough prose vs its own listings"
python3 tools/check-walkthrough.py || fail=1

# docs/walkthrough.md is assembled from generated artifacts and claims "nothing
# here is transcribed". Regenerate it and require the tree copy to match, so the
# claim is checked rather than trusted.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  walkthrough document vs toolchain"
  cp docs/walkthrough.md "$OUT/walkthrough.before"
  if ./tools/make-walkthrough.sh >/dev/null 2>&1 \
     && python3 tools/gen-walkthrough-doc.py >/dev/null 2>&1; then
    if diff -q "$OUT/walkthrough.before" docs/walkthrough.md >/dev/null; then
      echo "  PASS  docs/walkthrough.md matches the toolchain"
    else
      echo "  FAIL  docs/walkthrough.md is stale -- regenerated copy differs"
      diff "$OUT/walkthrough.before" docs/walkthrough.md | head -20
      fail=1
    fi
  else
    echo "  FAIL  could not regenerate the walkthrough"; fail=1
  fi
fi

# docs/benchmarks.md carries measured tables. Regenerate and compare, for the
# same reason the spec listings are regenerated: a hand-copied number is only
# as current as whoever last remembered to copy it, and four of them were not.
if [ -x build/ccv-llc ] && [ -x build/ccv-sim ]; then
  echo "  benchmark document vs tools"
  python3 tools/check-bench-doc.py || fail=1
fi

# Round trip, if the MC layer has been built. The encoder and the disassembler
# come from different TableGen backends, so a disagreement means the encoding is
# ambiguous or the tables are inconsistent -- not visible from reading §3.
if [ -x build/ccv-roundtrip ]; then
  echo "  encode -> decode round trip"
  ./build/ccv-roundtrip || fail=1
else
  echo "  (build/ccv-roundtrip not built -- see llvm/CCV/README.md; skipping round trip)"
fi

if [ -x build/ccv-sim ]; then
  echo
  ./tools/run-tests.sh || fail=1
fi

echo
if [ $fail -eq 0 ]; then
  echo "  ================  VERIFY: PASS  ================"
else
  echo "  ================  VERIFY: FAIL  ================"
fi
exit $fail

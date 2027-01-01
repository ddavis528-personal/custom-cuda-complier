#!/usr/bin/env bash
# A static snapshot of the compiler repository, browsable on GitHub, WITH what
# the build generates -- and a built simulator other repositories can run.
#
#   tools/make-release.sh [--branch=release] [--push]
#
# The development branch keeps generated files out of git: each has one source
# of truth here, and a stale checked-in copy is a second truth that drifts. A
# snapshot is a SEPARATE branch, never merged back, holding:
#
#   - the source tree at one commit, exactly;
#   - build/generated/: TableGen's output at its real path, including
#     CCV.json, the instruction description tools/ccv-as.py assembles from;
#   - release/bin/ccv-sim: the built functional simulator, with its dynamic
#     dependencies recorded. It links LLVM statically and needs only system
#     libraries, so a sibling repository (custom-cuda-core) can pin a
#     snapshot commit and run ccv-sim from it, rather than keeping ccv-sim's
#     output as checked-in checkpoint data;
#   - release/bench/: tools/bench.py (text and --json) and both sweeps --
#     what docs/benchmarks.md is checked against;
#   - release/asm/: the compiled CCV assembly of every CUDA kernel in test/;
#   - release/verify.log, and SNAPSHOT.md: source commit, date, tool
#     versions, gate result, and a sha256 manifest of release/.
#
# One commit per snapshot on the release branch, parented on the previous
# one. The COMMIT is the identity: it is tagged snapshot-<date>-<sha7> where
# the remote accepts tags, and nothing depends on that. The gate must pass.
set -uo pipefail
cd "$(dirname "$0")/.."
BRANCH=release
PUSH=0
for a in "$@"; do
  case "$a" in
    --branch=*) BRANCH=${a#--branch=} ;;
    --push)     PUSH=1 ;;
    *) echo "usage: $0 [--branch=<name>] [--push]" >&2; exit 2 ;;
  esac
done
MAXFILE=$((5 * 1024 * 1024))
MAXTOTAL=$((30 * 1024 * 1024))

die() { echo "make-release: $*" >&2; exit 1; }

[ -z "$(git status --porcelain --untracked-files=no)" ] ||
  die "the working tree has uncommitted changes; a snapshot must be a commit"
SHA=$(git rev-parse HEAD)
SHA7=$(git rev-parse --short=7 HEAD)
SRCBRANCH=$(git rev-parse --abbrev-ref HEAD)
DATE=$(date -u +%Y-%m-%d)
TAG="snapshot-$DATE-$SHA7"
git rev-parse -q --verify "refs/tags/$TAG" >/dev/null &&
  die "$TAG exists: this commit has been snapshotted today already"

# -- 1. the gate, on exactly this commit -----------------------------------
echo "make-release: running the gate on $SRCBRANCH@$SHA7"
mkdir -p build
if ! ./tools/verify.sh >build/release-verify.log 2>&1; then
  tail -5 build/release-verify.log >&2
  die "tools/verify.sh failed; no snapshot of a red tree (log: build/release-verify.log)"
fi
[ -x build/ccv-sim ] && [ -f build/generated/CCV.json ] ||
  die "no build/ccv-sim or build/generated/CCV.json after the gate"

# -- 2. artifacts ----------------------------------------------------------
STAGE=$(mktemp -d)
WT=$(mktemp -d)
LAYLOG=$(mktemp -d)
trap 'rm -rf "$STAGE" "$LAYLOG"; git worktree remove --force "$WT" >/dev/null 2>&1; rm -rf "$WT"' EXIT
git archive "$SHA" | tar -x -C "$STAGE"
A="$STAGE/release"
mkdir -p "$STAGE/build/generated" "$A/bin" "$A/bench" "$A/asm"
cp -p build/generated/* "$STAGE/build/generated/"
cp build/release-verify.log "$A/verify.log"
cp build/ccv-sim "$A/bin/ccv-sim"
{
  echo "ccv-sim built from $SRCBRANCH@$SHA on $(uname -m), $(ldd --version 2>&1 | head -1)"
  echo
  echo "Dynamic dependencies (LLVM is linked statically):"
  ldd build/ccv-sim | sed 's/ (0x[0-9a-f]*)//'
} >"$A/bin/ccv-sim.txt"

python3 tools/bench.py >"$A/bench/bench.txt" 2>&1 || die "tools/bench.py failed"
python3 tools/bench.py --json >"$A/bench/bench.json" 2>/dev/null || die "bench --json failed"
./tools/sweep-tiles.sh >"$A/bench/sweep-tiles.txt" 2>&1 || die "sweep-tiles failed"
./tools/sweep-decode.sh >"$A/bench/sweep-decode.txt" 2>&1 || die "sweep-decode failed"
python3 tools/sweep-coremark.py >"$A/bench/sweep-coremark.txt" 2>&1 || die "sweep-coremark failed"
python3 tools/sweep-frames.py >"$A/bench/sweep-frames.txt" 2>&1 || die "sweep-frames failed"

# Every CUDA kernel in the repo, compiled. A kernel that does not compile at
# its default parameters is listed, not hidden.
ASM_FAILED=""
for cu in test/bench/*.cu test/cuda/*.cu; do
  name="$(basename "$(dirname "$cu")")-$(basename "$cu" .cu)"
  # -Itest/bench: the shared portable.h, as tools/sweep-decode.sh passes it.
  if ! CCV_CFLAGS="-Itest/bench" ./tools/cuda-to-asm.sh "$cu" "$A/asm/$name.s" >/dev/null 2>&1; then
    rm -f "$A/asm/$name.s"
    ASM_FAILED="$ASM_FAILED $cu"
  fi
done

python3 tools/export-kernels.py "$A/kernels" >/dev/null || die "export-kernels failed"
# PF-73 (AR 619 (c)): the code before PF-73 beside the optimized set, checked
# byte for byte against the images it shipped, each shared input kept once.
python3 tools/export-kernels.py --base --layout-log "$LAYLOG/base.log" "$A/kernels-base" >/dev/null || die "export-kernels --base failed"
python3 tools/check-base-twins.py "$A/kernels-base" --strip "$A/kernels" || die "base twins moved"
# PF-73 (5) (AR 647; FA rev 273): the kernels -ccv-if-convert changes, each
# checked against its reference, beside the default set, for FI to price.
python3 tools/export-kernels.py --ifcvt --layout-log "$LAYLOG/ifcvt.log" "$A/kernels-ifcvt" >/dev/null || die "export-kernels --ifcvt failed"
python3 tools/strip-twins.py "$A/kernels-ifcvt" "$A/kernels" -ccv-if-convert "If-converted kernels (PF-73 (5))" || die "if-converted set failed"
# PF-73 (4) (FA rev 280; CP-138): the five heavy benches under two schedules,
# for FI to price; without kernel.s, which would take release/ past its cap.
python3 tools/export-kernels.py --sched-post --layout-log "$LAYLOG/sched-post.log" "$A/kernels-sched-post" >/dev/null || die "export-kernels --sched-post failed"
python3 tools/strip-twins.py "$A/kernels-sched-post" "$A/kernels" -ccv-sched-post "Scheduled after allocation (PF-73 (4))" --no-asm || die "sched-post set failed"
python3 tools/export-kernels.py --sched-tdpost --layout-log "$LAYLOG/sched-tdpost.log" "$A/kernels-sched-tdpost" >/dev/null || die "export-kernels --sched-tdpost failed"
python3 tools/strip-twins.py "$A/kernels-sched-tdpost" "$A/kernels" "-ccv-sched -misched-topdown -ccv-sched-post -misched-postra" "Scheduled top-down before and after allocation (PF-73 (4))" --no-asm || die "sched-tdpost set failed"
# CP-154 (FA rev 298): top-down without block placement's tail duplication,
# coremark-derived and coremark-derived-pl only, for FI to price.
python3 tools/export-kernels.py --sched-tdpost-nt --layout-log "$LAYLOG/sched-tdpost-nt.log" "$A/kernels-sched-tdpost-nt" >/dev/null || die "export-kernels --sched-tdpost-nt failed"
python3 tools/strip-twins.py "$A/kernels-sched-tdpost-nt" "$A/kernels" "-ccv-sched -misched-topdown -ccv-sched-post -misched-postra -tail-dup-placement=false" "Top-down before and after allocation, without tail duplication in placement (CP-154)" --no-asm || die "sched-tdpost-nt set failed"

# AR 656 (PF-76; CP-146): workloads with enough CTAs to fill a core's 32 warp
# contexts, for IPC at occupancy, each with its operations by class.
python3 tools/export-kernels.py --layout-log "$LAYLOG/occ.log" --occ "$A/kernels-occ" >/dev/null || die "export-kernels --occ failed"

# FA rev 298 (CP-155): every set exported for pricing is held to the
# reconvergence layout (AR 623) as the default set is in the gate, against the
# base set's log as its control; each set carries the result in LAYOUT.txt.
# A failure stops the release, but in kernels-sched-tdpost/, whose
# coremark-derived images fail it (CP-154) and are kept as priced, the record.
for s in ifcvt sched-post sched-tdpost sched-tdpost-nt occ; do
  if python3 tools/check-layout.py "$LAYLOG/$s.log" "$LAYLOG/base.log" >"$A/kernels-$s/LAYOUT.txt" 2>&1; then
    :
  elif [ "$s" = sched-tdpost ]; then
    echo "make-release: kernels-$s/ breaks the reconvergence layout (CP-154), recorded in LAYOUT.txt"
  else
    cat "$A/kernels-$s/LAYOUT.txt"; die "kernels-$s/ breaks the reconvergence layout"
  fi
done

big=$(find "$A" -type f -size +"$MAXFILE"c)
[ -z "$big" ] || die "artifact over the $((MAXFILE / 1024 / 1024)) MB cap: $big"
total=$(du -sb "$A" | cut -f1)
[ "$total" -le "$MAXTOTAL" ] || die "release/ is $total bytes, over the cap"

ver() { "$@" 2>&1 | head -1; }
{
  echo "# Snapshot $TAG"
  echo
  echo "**A generated, read-only snapshot. Do not edit or merge it.** The source"
  echo "is \`$SRCBRANCH\` at \`$SHA\`; this branch is rebuilt from source by"
  echo "\`tools/make-release.sh\`, and nothing here flows back."
  echo
  echo "Beyond the source tree at that commit:"
  echo
  echo "- **\`build/generated/\`:** TableGen's output, including \`CCV.json\`,"
  echo "  which \`tools/ccv-as.py\` assembles from. A build product on the"
  echo "  development branch."
  echo "- **\`release/bin/ccv-sim\`:** the built functional simulator"
  echo "  (\`ccv-sim.txt\` records its system-library dependencies). A pinned"
  echo "  snapshot commit is how another repository runs it."
  echo "- **\`release/bench/\`:** \`tools/bench.py\` and both sweeps -- the"
  echo "  numbers \`docs/benchmarks.md\` is checked against -- and the"
  echo "  CoreMark-derived workload's run shapes and callee-saved sweep (AR-20),"
  echo "  and frame sizes, frame traffic and indexed stores (AR-23, PF-43)."
  echo "- **\`release/asm/\`:** every CUDA kernel under \`test/\`, compiled."
  echo "- **\`release/kernels/\`:** kernels for a consumer without \`ccv-llc\`"
  echo "  (TI-30): ccv-as source, the image, the launch as \`-poke\` lines, and"
  echo "  the opcodes issued, each launch checked against a reference."
  echo "- **\`release/kernels-base/\`:** the same kernels compiled with every"
  echo "  PF-73 optimization off (\`-ccv-opt-base\`), byte for byte the images"
  echo "  before PF-73, to compare against \`kernels/\` (AR 619 (c))."
  echo "- **\`release/kernels-ifcvt/\`:** the kernels PF-73 (5)'s if-conversion"
  echo "  (\`-ccv-if-convert\`, off by default) changes, compiled with it and each"
  echo "  checked against its reference, to compare against \`kernels/\` (AR 647)."
  echo "  \`kernels/\` itself builds pathtrace, pathtrace-spp1, pathtrace-prod and"
  echo "  pathtrace-prod-mw with it on, per kernel (Daniel, FA rev 287), so they"
  echo "  are not repeated here."
  echo "- **\`release/kernels-sched-post/\`, \`release/kernels-sched-tdpost/\`:** the five"
  echo "  heavy benches under PF-73 (4)'s schedules (off by default): after"
  echo "  allocation (\`-ccv-sched-post\`), and top-down before and after it; each"
  echo "  checked against its reference; images without kernel.s (FA rev 280)."
  echo "  The pathtrace kernels in both are if-converted, as in \`kernels/\` (CP-147)."
  echo "  \`kernels/\` itself builds frontend top-down before and after allocation,"
  echo "  per kernel (Daniel, DA rev 181; AR 663), so \`kernels-sched-tdpost/\`"
  echo "  does not repeat it. The coremark-derived images in"
  echo "  \`kernels-sched-tdpost/\` break the reconvergence layout (its LAYOUT.txt;"
  echo "  CP-154)."
  echo "- **\`release/kernels-sched-tdpost-nt/\`:** coremark-derived and"
  echo "  coremark-derived-pl top-down before and after allocation, without block"
  echo "  placement's tail duplication (\`-tail-dup-placement=false\`), which keeps"
  echo "  their layout whole, for FI to price (CP-154, FA rev 298). \`kernels/\`"
  echo "  builds coremark-derived so (AR 669; FI-43), so only the -pl twin is here."
  echo "- Each comparison set's \`LAYOUT.txt\` is \`tools/check-layout.py\` on its"
  echo "  compiles (FA rev 298)."
  echo "- **\`release/kernels-occ/\`:** workloads launched with enough CTAs to"
  echo "  fill a core's 32 warp contexts (AR 656, PF-76), as 8 resident CTAs of"
  echo "  four warps, 128 threads (AR 660): sgemm, transpose, a CTA reduction, a"
  echo "  5-point stencil, the STREAM triad, a 256-bin histogram (a partial"
  echo "  histogram a CTA) and the production path tracer over a grid. Every CTA"
  echo "  takes the same launch words and writes only its own (TI-1058)."
  echo "  For the MLC (AR 753, DA rev 199), triad-36mib and transpose-n2048"
  echo "  stream 36 and 32 MiB, past four cores' 8 MiB; sgemm-n768's 6.75 MiB"
  echo "  lies between a loaded core's 2 MiB of MLC and one alone's 8 MiB."
  echo "  Their inputs are \`tile\` lines in \`launch.txt\`: a 4,093-word file"
  echo "  repeated over the array (\`ccv-sim -tile\`), as raw files would take"
  echo "  release/ past its cap."
  echo "  \`launch.txt\` says \`resident\` CTAs and each CTA's warp context; every"
  echo "  CTA is checked bit for bit and fails without its inputs. \`ops.txt\` adds \`class\` lines: operations by"
  echo "  class over the launch, from \`ccv-sim -op-classes\` (CP-146), counted in"
  echo "  lanes after predication, as nvprof's flop_count counts an FMA:"
  echo
  echo "  | Class | Instructions | Operations a lane |"
  echo "  |---|---|---|"
  echo "  | fp32/fp16/bf16/fp8-ops | fadd, fsub, fmul | 1 |"
  echo "  | | ffma | 2 |"
  echo "  | | dp2 (fp16, bf16) | 4 |"
  echo "  | | dp4 (e4m3, e5m2) | 8 |"
  echo "  | int-ops | integer ALU, setp, packing | 1 |"
  echo "  | | madlo, madhi, mad.acc | 2 |"
  echo "  | | dp4 (int8), dp4.acc | 8 |"
  echo "  | fp-other | fmin, fmax, fneg, fabs, float setp | 1 |"
  echo "  | sfu | rcp (f32, u32), rsqrt, sqrt, sin, cos, ex2, lg2 | 1 |"
  echo "  | thread-instrs | every instruction | 1 |"
  echo
  echo "  The format is the narrowest operand width (16 bits: fp16, or bf16 by the"
  echo "  format bit). Loads, stores, moves, sel, conversions, branches and atomics"
  echo "  are in no class but thread-instrs; an op's class follows the unit that"
  echo "  executes it (AR 659). The ISA has no FP64, so fp64-ops is 0."
  echo "- **\`release/verify.log\`:** the gate."
  echo
  echo "| | |"
  echo "|---|---|"
  echo "| Source | \`$SRCBRANCH\` @ \`$SHA\` |"
  echo "| Built | $DATE (UTC) |"
  echo "| Gate | \`tools/verify.sh\`: $(grep -o 'VERIFY: [A-Z]*' build/release-verify.log | tail -1) |"
  echo "| clang | $(ver clang --version) |"
  echo "| LLVM | $(ver llvm-config --version) |"
  echo "| Platform | $(uname -m), $(ldd --version 2>&1 | head -1) |"
  if [ -n "$ASM_FAILED" ]; then
    echo "| Kernels not compiled at default parameters |$ASM_FAILED |"
  fi
  echo
  echo "## Manifest of release/"
  echo
  echo '```'
  (cd "$STAGE" && find release -type f | sort | xargs sha256sum)
  echo '```'
} >"$STAGE/SNAPSHOT.md"

# -- 3. commit it on the release branch --------------------------------------
PARENT=$(git rev-parse -q --verify "refs/heads/$BRANCH" ||
         git rev-parse -q --verify "refs/remotes/origin/$BRANCH" || true)
rm -rf "$WT"
git worktree add --detach "$WT" "$SHA" >/dev/null 2>&1 || die "worktree failed"
(
  cd "$WT"
  git rm -rq --cached . >/dev/null
  find . -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
  cp -a "$STAGE"/. .
  git add -A -f .
  TREE=$(git write-tree)
  MSG=$(printf 'Snapshot of %s@%s\n\nGenerated by tools/make-release.sh: the source tree at %s,\nbuild/generated/, a built ccv-sim, and the artifacts under release/.\nRead-only; never merged back.\n' "$SRCBRANCH" "$SHA7" "$SHA")
  if [ -n "$PARENT" ]; then
    NEW=$(git commit-tree "$TREE" -p "$PARENT" -m "$MSG")
  else
    NEW=$(git commit-tree "$TREE" -m "$MSG")
  fi
  git update-ref "refs/heads/$BRANCH" "$NEW"
  git tag "$TAG" "$NEW"
) || die "commit failed"

NFILES=$(git ls-tree -r --name-only "$BRANCH" | wc -l)
echo "make-release: $TAG on branch $BRANCH at $(git rev-parse --short "$BRANCH") ($NFILES files, release/ $((total / 1024)) KB)"
if [ "$PUSH" = 1 ]; then
  git push -u origin "$BRANCH" || die "push of $BRANCH failed; the snapshot is local"
  echo "make-release: pushed $BRANCH ($(git rev-parse "$BRANCH"))"
  if git push origin "refs/tags/$TAG" >/dev/null 2>&1; then
    echo "make-release: pushed $TAG"
  else
    echo "make-release: the remote refused $TAG; it is local only"
  fi
else
  echo "make-release: local only; publish with --push"
fi

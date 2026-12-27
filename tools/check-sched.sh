#!/usr/bin/env bash
# PF-73 (4) (CP-138): scheduling on CCVModel, the core's latencies.
#
# -ccv-sched (before allocation) and -ccv-sched-post (after it) are off by
# default. Each must change the code of at least one input here, and
# -ccv-opt-base must turn each off again, byte for byte.
#
# A predicate spill, reload or copy names its predicate in a mask or qualifier
# immediate, so each carries the register as an implicit operand: without it
# the post-RA scheduler moved a write of Pi above its spill (frontend). The
# machine verifier, run under both schedules, must pass every input; the
# negative control, -ccv-pred-bare, builds the same instructions without the
# operand, and the verifier must reject it on every input, or the check could
# not see the operand go.
#
# MaskUniform's lane-0 forms name p3 in a qualifier immediate too; P3 is
# reserved and written once, by `pmov p3, 1` at the top of the entry block,
# which is a scheduling boundary (the post-RA scheduler hoisted `@p3 ld.global`
# above it in pathtrace-prod). test/accept/mask-uniform.ll under each schedule
# must read p3 only after the write; the negative control, -ccv-p3-unbounded,
# drops the boundary, and an `@p3` op must cross it.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
IN="test/accept/predicate-pressure.ll test/accept/fcmp-all.ll test/accept/fdiv-all.ll test/accept/sqrt-rcp.ll"
fail=0; moved_pre=0; moved_post=0
for f in $IN; do
  n=$(basename "$f" .ll)
  for v in "def:" "pre:-ccv-sched" "post:-ccv-sched-post" "both:-ccv-sched -ccv-sched-post"; do
    k=${v%%:*}; fl=${v#*:}
    if build/ccv-llc "$f" -o "$TMP/$n.$k.s" -verify-machineinstrs $fl > "$TMP/$n.$k.err" 2>&1 &&
       ! grep -q 'Bad machine code' "$TMP/$n.$k.err"; then :; else
      echo "  FAIL  $n with '$fl': the machine verifier rejects it"; fail=1
    fi
  done
  build/ccv-llc "$f" -o "$TMP/$n.base.s" -ccv-opt-base || fail=1
  build/ccv-llc "$f" -o "$TMP/$n.baseon.s" -ccv-opt-base -ccv-sched -ccv-sched-post || fail=1
  cmp -s "$TMP/$n.base.s" "$TMP/$n.baseon.s" ||
    { echo "  FAIL  $n: -ccv-opt-base leaves a schedule on"; fail=1; }
  cmp -s "$TMP/$n.def.s" "$TMP/$n.pre.s" || moved_pre=$((moved_pre + 1))
  cmp -s "$TMP/$n.def.s" "$TMP/$n.post.s" || moved_post=$((moved_post + 1))
  # The verifier aborts on what it rejects; a subshell keeps the shell's notice out.
  { build/ccv-llc "$f" -o /dev/null -verify-machineinstrs -ccv-pred-bare > "$TMP/$n.neg.err" 2>&1; } 2>/dev/null
  grep -q 'Bad machine code' "$TMP/$n.neg.err" ||
    { echo "  FAIL  $n: the verifier accepts -ccv-pred-bare, so it cannot see the implicit operand go"; fail=1; }
done
p3_early() {   # functions in $1 whose first p3-qualified op precedes `pmov p3, 1`
  awk '/^[_A-Za-z][A-Za-z0-9_]*:$/ { s = 1; next }
       s && /^\tpmov p3, 1$/ { s = 0 }
       s && /^\t@!?p3 / { n++; s = 0 }
       END { print n + 0 }' "$1"
}
M=test/accept/mask-uniform.ll
for fl in "-ccv-sched" "-ccv-sched-post" "-ccv-sched-post -misched-postra" "-ccv-sched -misched-topdown -ccv-sched-post -misched-postra"; do
  build/ccv-llc $M -o "$TMP/m.s" $fl || fail=1
  [ "$(p3_early "$TMP/m.s")" = 0 ] ||
    { echo "  FAIL  mask-uniform with '$fl': a p3-qualified op runs before \`pmov p3, 1\`"; fail=1; }
done
build/ccv-llc $M -o "$TMP/mneg.s" -ccv-sched-post -misched-postra -ccv-p3-unbounded || fail=1
[ "$(p3_early "$TMP/mneg.s")" != 0 ] ||
  { echo "  FAIL  -ccv-p3-unbounded keeps p3 ordered, so the check cannot see the boundary go"; fail=1; }
[ "$moved_pre" -gt 0 ] || { echo "  FAIL  -ccv-sched changes no input: the check cannot see it run"; fail=1; }
[ "$moved_post" -gt 0 ] || { echo "  FAIL  -ccv-sched-post changes no input: the check cannot see it run"; fail=1; }
[ "$fail" = 0 ] && echo "  ok    sched: verifier clean on 4 inputs under both schedules; -ccv-sched moves $moved_pre, -ccv-sched-post $moved_post; -ccv-opt-base undoes both; -ccv-pred-bare rejected on all 4; p3 written before read under 4 schedules, crossed with -ccv-p3-unbounded"
exit $fail

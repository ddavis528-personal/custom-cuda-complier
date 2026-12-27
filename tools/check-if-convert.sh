#!/usr/bin/env bash
# PF-73 (5): if-conversion (AR 643, CP-132).
#
# test/accept/if-convert.ll walks a private stack in a loop: a push, a pop
# and a top rewrite, picked by two divergent branches with short arms.
# -ccv-if-convert (off by default since CP-133) flattens both, and only the
# loop's own branch, a uniform one and a divergent arm with a global store
# are left. The control,
# -ccv-opt-base, keeps every branch. Both run 96 lanes of seeds and must agree
# word for word, the result and the global store alike.
#
# The negative control, -ccv-if-convert-unguarded, flattens the same arms but
# lets a store run whether or not its arm was taken; it must disagree, or the
# check could not see a store that escaped its spare element.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for v in "on:-ccv-if-convert" "ctl:-ccv-opt-base" "neg:-ccv-if-convert -ccv-if-convert-unguarded"; do
  n=${v%%:*}; f=${v#*:}
  build/ccv-llc test/accept/if-convert.ll -o "$TMP/$n.s" $f || exit 1
  build/ccv-llc test/accept/if-convert.ll -o "$TMP/$n.o" -obj $f || exit 1
  llvm-objcopy -O binary --only-section=.text "$TMP/$n.o" "$TMP/$n.bin" || exit 1
done
python3 - "$TMP" <<'PY'
import random, re, subprocess, sys
tmp = sys.argv[1]
def branches(n):
    return sum(1 for l in open(f"{tmp}/{n}.s") if re.match(r"\t(@!?p\d )?bra", l))
fail = []
on, ctl, neg = branches("on"), branches("ctl"), branches("neg")
if on != 3:
    fail.append(f"with -ccv-if-convert: {on} branches, not the loop's, the uniform one "
                f"and the global store's")
if ctl < on + 4:
    fail.append(f"the control has {ctl} branches, so the check cannot see the arms go")
LAUNCH, WIN = 0x20000, 0x30000
rng = random.Random(20261226)
seeds = [0, 0xFFFFFFFF, 3, 0x33333333, 0xCCCCCCCC] + [rng.getrandbits(32) for _ in range(91)]
def run(binf):
    got = []
    for g in range(0, len(seeds), 32):
        ch = seeds[g:g + 32]
        pk = ["-poke", f"{hex(LAUNCH)}=32", "-poke", f"{hex(LAUNCH + 24)}=256",
              "-poke", f"{hex(LAUNCH + 0x20)}={WIN >> 16}"]
        for i, a in enumerate(ch):
            pk += ["-poke", f"{hex(WIN + i * 4)}={a}", "-poke", f"{hex(WIN + (128 + i) * 4)}=0"]
        pe = [x for i in range(len(ch)) for x in
              ("-peek", hex(WIN + (192 + i) * 4), "-peek", hex(WIN + (128 + i) * 4))]
        r = subprocess.run(["build/ccv-sim", binf, "-threads", str(len(ch)), *pk, *pe],
                           capture_output=True, text=True)
        v = [int(x) for x in re.findall(r"= (\d+)", r.stdout)]
        if len(v) != 2 * len(ch):
            print("  FAIL  the simulator did not run: " + (r.stderr or r.stdout).strip()[-200:])
            sys.exit(1)
        got += v
    return got
a, b, c = run(f"{tmp}/on.bin"), run(f"{tmp}/ctl.bin"), run(f"{tmp}/neg.bin")
bad = [i for i, (x, y) in enumerate(zip(a, b)) if x != y]
if bad:
    fail.append(f"{len(bad)} of {len(a)} words differ from -ccv-opt-base, first at "
                f"seed {seeds[bad[0] // 2]:#x}")
if c == b:
    fail.append("the unguarded control agrees with -ccv-opt-base: the check cannot "
                "see a store that runs when its arm was not taken")
for f in fail:
    print("  FAIL  " + f)
if not fail:
    nb = sum(x != y for x, y in zip(c, b))
    print(f"  ok    if-convert: {on} branches against the control's {ctl}; "
          f"{len(seeds)} lanes agree with -ccv-opt-base; unguarded, {nb} words differ")
sys.exit(1 if fail else 0)
PY

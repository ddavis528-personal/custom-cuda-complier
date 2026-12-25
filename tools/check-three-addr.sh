#!/usr/bin/env bash
# PF-73 (1): two-address copies (AR 619 (c)).
#
# test/accept/three-addr.ll keeps every tied source live past its operation:
# fadd, fmul and a shift by a uimm4 keep their first operand, and a select
# keeps both arms. Compiled as it ships, the two-address pass converts each to
# its three-address twin and the select becomes `sel`, with no `mov` left;
# with -ccv-three-addr-sel=false (the default before the reconvergence layout,
# CP-124) only the select's pair is left. The control, -ccv-opt-base, is the code before PF-73: a
# `mov` before each. All three run over every operand class, and must agree
# bit for bit.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for v in "ok:-ccv-three-addr-sel=false" "sel:" "ctl:-ccv-opt-base"; do
  n=${v%%:*}; f=${v#*:}
  build/ccv-llc test/accept/three-addr.ll -o "$TMP/$n.s" $f || exit 1
  build/ccv-llc test/accept/three-addr.ll -o "$TMP/$n.o" -obj $f || exit 1
  llvm-objcopy -O binary --only-section=.text "$TMP/$n.o" "$TMP/$n.bin" || exit 1
done
python3 - "$TMP" <<'PY'
import random, re, subprocess, sys
tmp = sys.argv[1]
def ops(n):
    return [l.split()[0] for l in open(f"{tmp}/{n}.s")
            if l.startswith("\t") and not l.lstrip().startswith((".", "#", ";"))]
ok, sel, ctl = ops("ok"), ops("sel"), ops("ctl")
fail = []
sels = sum(" sel " in l for l in open(f"{tmp}/sel.s"))
if ok.count("mov") != 1 or len(ok) + 3 > len(ctl):
    fail.append(f"three-address forms not taken: {len(ok)} instructions, "
                f"{ok.count('mov')} mov, against the control's {len(ctl)}")
if sel.count("mov") or sels != 1 or len(sel) + 1 != len(ok):
    fail.append(f"as it ships: {sels} sel and {sel.count('mov')} mov")
if ctl.count("mov") < 3:
    fail.append("the control has no copies, so the check cannot see one")
LAUNCH, WIN = 0x20000, 0x30000
edge = [0, 0x80000000, 1, 0x80000001, 0x007FFFFF, 0x3F800000, 0xBF800000,
        0x7F7FFFFF, 0xFF7FFFFF, 0x7F800000, 0xFF800000, 0x7FC00000, 0xFFC00000]
rng = random.Random(20261225)
pairs = [(a, b) for a in edge for b in edge]
pairs += [(rng.getrandbits(32), rng.getrandbits(32)) for _ in range(32 * 6)]
def run(binf):
    got = []
    for g in range(0, len(pairs), 32):
        ch = pairs[g:g + 32]
        pk = ["-poke", f"{hex(LAUNCH)}=32", "-poke", f"{hex(LAUNCH + 24)}=256",
              "-poke", f"{hex(LAUNCH + 0x20)}={WIN >> 16}"]
        for i, (a, b) in enumerate(ch):
            pk += ["-poke", f"{hex(WIN + i * 4)}={a}", "-poke", f"{hex(WIN + (256 + i) * 4)}={b}"]
        pe = [x for i in range(len(ch)) for x in ("-peek", hex(WIN + (512 + i) * 4))]
        r = subprocess.run(["build/ccv-sim", binf, "-threads", str(len(ch)), *pk, *pe],
                           capture_output=True, text=True)
        v = [int(x) for x in re.findall(r"= (\d+)", r.stdout)]
        if len(v) != len(ch):
            print("  FAIL  the simulator did not run: " + (r.stderr or r.stdout).strip()[-200:])
            sys.exit(1)
        got += v
    return got
a, b, c = run(f"{tmp}/ok.bin"), run(f"{tmp}/ctl.bin"), run(f"{tmp}/sel.bin")
bad = [p for p, x, y, z in zip(pairs, a, b, c) if not x == y == z]
if bad:
    fail.append(f"{len(bad)} of {len(pairs)} operand pairs differ from the control, "
                f"first ({bad[0][0]:#x}, {bad[0][1]:#x})")
for f in fail:
    print("  FAIL  " + f)
if not fail:
    print(f"  ok    three-address: {len(sel)} instructions against {len(ctl)}, "
          f"{len(ok)} without sel; {len(pairs)} operand pairs agree with -ccv-opt-base")
sys.exit(1 if fail else 0)
PY

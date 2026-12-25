#!/usr/bin/env bash
# Every selected fcmp relation, executed over every operand class (F-227).
#
# test/accept/fcmp-all.ll packs olt ole ogt oge oeq une ult ule ugt uge of
# (a, b) into one word; each is checked against IEEE's relation on the
# decoded operands: signed zeros, subnormals, infinities and NaNs, and above
# all negatives, where a compare of the bit patterns as unsigned integers is
# wrong. Its control, ccv-llc -ccv-test-fp-unsigned-cc, selects the unordered
# relations by condition code alone, as before F-227.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for v in "ok:" "ctl:-ccv-test-fp-unsigned-cc"; do
  n=${v%%:*}; f=${v#*:}
  build/ccv-llc test/accept/fcmp-all.ll -o "$TMP/$n.o" -obj $f || exit 1
  llvm-objcopy -O binary --only-section=.text "$TMP/$n.o" "$TMP/$n.bin" || exit 1
done
python3 - "$TMP" <<'PY'
import random, re, struct, subprocess, sys
tmp = sys.argv[1]
LAUNCH, WIN = 0x20000, 0x30000
def f(x):
    return struct.unpack("<f", struct.pack("<I", x))[0]
def ref(a, b):
    x, y = f(a), f(b)
    un = x != x or y != y
    o = [x < y, x <= y, x > y, x >= y, x == y]
    rel = o + [un or x != y, un or x < y, un or x <= y, un or x > y, un or x >= y]
    return sum(int(r) << k for k, r in enumerate(rel))
edge = [0, 0x80000000, 1, 0x80000001, 0x007FFFFF, 0x807FFFFF, 0x3F800000,
        0xBF800000, 0x40000000, 0xC0000000, 0x7F7FFFFF, 0xFF7FFFFF, 0x7F800000,
        0xFF800000, 0x7FC00000, 0xFFC00000, 0x7F800001, 0x3F800001, 0xBF800001]
rng = random.Random(20261224)
pairs = [(a, b) for a in edge for b in edge]
pairs += [(rng.getrandbits(32), rng.getrandbits(32)) for _ in range(32 * 8)]
pairs += [(a, a ^ 0x80000000) for a, _ in pairs[-64:]]
want = [ref(a, b) for a, b in pairs]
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
names = "olt ole ogt oge oeq une ult ule ugt uge".split()
got = run(f"{tmp}/ok.bin")
bad = [(p, g, w) for p, g, w in zip(pairs, got, want) if g != w]
if bad:
    (a, b), g, w = bad[0]
    d = [names[k] for k in range(10) if (g ^ w) >> k & 1]
    print(f"  FAIL  {len(bad)}/{len(pairs)} operand pairs wrong; first {a:08x} {b:08x}: {' '.join(d)}")
else:
    print(f"  PASS  {len(pairs)} operand pairs, ten relations each, every operand class")
n = sum(g != w for g, w in zip(run(f"{tmp}/ctl.bin"), want))
print(f"  PASS  control -ccv-test-fp-unsigned-cc is caught: {n} pairs wrong" if n
      else "  FAIL  control -ccv-test-fp-unsigned-cc still agreed")
sys.exit(bool(bad) or not n)
PY

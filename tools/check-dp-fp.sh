#!/usr/bin/env bash
# O-44's FP packed dot products compute what they say, and round once (F-137).
#
# These four cannot be reached from CUDA: the backend has no bfloat, half or
# FP8 type, so nothing forms them and nothing would notice if their semantics
# were wrong. They are hand-assembled here and executed against a reference
# written from §4's rule -- products summed exactly, one rounding into the
# accumulator -- computed independently in Python's arbitrary-precision
# fractions rather than in the same floating point the simulator uses.
#
# The rounding rule is the point. A per-product-rounding implementation agrees
# with this one on most inputs and disagrees on the ones chosen below, which is
# exactly the failure §4 calls an O-28-class gap: identical binaries, different
# numbers, visible as a convergence drift rather than as a test failure.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

python3 - "$TMP" <<'PY'
import json, struct, subprocess, sys, re
from fractions import Fraction
TMP = sys.argv[1]
LAUNCH, OUT = 0x20000, 0x30000

def f2i(x): return struct.unpack("<I", struct.pack("<f", x))[0]
def i2f(x): return struct.unpack("<f", struct.pack("<I", x))[0]

def bf16(x):                       # float -> bf16 bits (round to nearest even)
    b = f2i(x)
    lo = b & 0xffff
    up = 1 if (lo > 0x8000 or (lo == 0x8000 and (b >> 16) & 1)) else 0
    return ((b >> 16) + up) & 0xffff
def bf16_val(h): return i2f(h << 16)

# The discriminating cases are about the SUMMATION, not the products. A product
# of two BF16 values has at most 16 mantissa bits and is therefore exact in
# FP32 whatever the rule -- so rounding each product changes nothing, and a
# first version of this test mutated exactly that and passed. What the rule
# actually decides is whether the addends are summed at full width and rounded
# once, or rounded at each step.
#
# 2^24 is where FP32 runs out of integers: 2^24 + 1 is not representable and
# rounds back to 2^24, so a step-rounded sum loses both products, while the
# exact sum 2^24 + 2 is representable and survives. The last case looks like it
# should agree under both rules and does not: +1 then -1 step-rounds to
# 2^24 - 1, because the first addition rounds to even and the second then has a
# full ulp to give back. Written down because the comment here first claimed
# the opposite.
cases = [
    (1.0, 1.0, 1.0, 1.0, 0.0),
    (1.5, 2.5, -0.75, 4.0, 1.25),
    (1.0, 1.0, 1.0, 1.0, 16777216.0),        # 2^24: step-rounding loses both
    (1.0, 1.0, 1.0, 1.0, 16777218.0),        # 2^24+2: and here it loses one
    (1.0, 1.0, -1.0, 1.0, 16777216.0),       # +1 then -1 is NOT a no-op at 2^24
]

# IS-30: terms more than 127 bits apart. A sum that aligns them in a fixed
# 128-bit window jams the small product into a sticky bit; when the accumulator
# then cancels the large one, the sticky survives as a nonzero result (ccv-sim
# gave 0x00800000 for the first). Raw bits: (rs0, rs1, acc), lane 0 the low half.
raw = [
    (0x0D803F80, 0x0D803F80, 0xBF800000),    # 1 + 2^-200 - 1: exactly +0 in FP32
    (0x1C803F80, 0x1C803F80, 0xBF800000),    # 1 + 2^-140 - 1: the subnormal 2^-140
    (0x1C803F80, 0x9C803F80, 0xBF800000),    # 1 - 2^-140 - 1: its negative
    (0x3F801C80, 0x3F801C80, 0xBF800000),    # the same with the lanes swapped
]

def round32(x):                    # an exact Fraction -> FP32 bits, RN-even
    if x == 0:
        return None
    s, a = (0x80000000 if x < 0 else 0), abs(x)
    e = a.numerator.bit_length() - a.denominator.bit_length()
    if Fraction(2) ** e > a: e -= 1
    if Fraction(2) ** (e + 1) <= a: e += 1
    lsb = max(e, -126) - 23
    q = a / Fraction(2) ** lsb
    m = q.numerator // q.denominator
    r = q - m
    if r > Fraction(1, 2) or (r == Fraction(1, 2) and m & 1): m += 1
    if m >> 24: m >>= 1; lsb += 1
    if m == 0: return s
    be = lsb + 23 + 127 if m >> 23 else 0
    return s | 0x7f800000 if be >= 255 else s | (be << 23) | (m & 0x7fffff)

def fval(bits):                    # FP32 or BF16 (as the top half) bits, finite
    return Fraction(i2f(bits))

asm, want = [], []
# r0 holds the output window; r1/r2 the packed operands; r3 the accumulator.
asm.append("MOVI48 R0, 3")
for i, (a0, b0, a1, b1, acc) in enumerate(cases):
    pa = bf16(a0) | (bf16(a1) << 16)
    pb = bf16(b0) | (bf16(b1) << 16)
    asm.append(f"MOVI48 R1, {pa}")
    asm.append(f"MOVI48 R2, {pb}")
    asm.append(f"MOVI48 R3, {f2i(acc)}")
    asm.append("DP2_BF16 R3, R1, R2, R3")
    asm.append(f"ST_GLOBAL R3, R0, {i * 4}")
    # Reference: exact rational sum, rounded once to FP32.
    exact = (Fraction(bf16_val(bf16(a0))) * Fraction(bf16_val(bf16(b0))) +
             Fraction(bf16_val(bf16(a1))) * Fraction(bf16_val(bf16(b1))) +
             Fraction(acc))
    want.append(round32(exact))
for j, (pa, pb, acc) in enumerate(raw):
    i = len(cases) + j
    asm.append(f"MOVI48 R1, {pa}")
    asm.append(f"MOVI48 R2, {pb}")
    asm.append(f"MOVI48 R3, {acc}")
    asm.append("DP2_BF16 R3, R1, R2, R3")
    asm.append(f"ST_GLOBAL R3, R0, {i * 4}")
    exact = sum(fval((pa >> k & 0xffff) << 16) * fval((pb >> k & 0xffff) << 16)
                for k in (0, 16)) + fval(acc)
    w = round32(exact)
    want.append(w if w is not None else 0)   # +0: the terms' signs differ
asm.append("C_EXIT 0")

open(f"{TMP}/t.s", "w").write("\n".join(asm) + "\n")
r = subprocess.run([sys.executable, "tools/ccv-as.py", "build/generated/CCV.json",
                    f"{TMP}/t.s", f"{TMP}/t.bin"], capture_output=True, text=True)
if r.returncode:
    print("  FAIL  could not assemble the dp2 test")
    print("  " + (r.stderr.strip() or r.stdout.strip())[:300]); sys.exit(1)

def run(*flags):
    peeks = [x for i in range(len(want)) for x in ("-peek", hex(OUT + i * 4))]
    r = subprocess.run(["build/ccv-sim", f"{TMP}/t.bin", "-poke", f"{hex(LAUNCH)}=32",
                        *peeks, *flags], capture_output=True, text=True)
    got = [int(x) for x in re.findall(r"= (\d+)", r.stdout)]
    if len(got) != len(want):
        print(f"  FAIL  simulator returned {len(got)} words, expected {len(want)}")
        print("  " + (r.stderr.strip() or r.stdout.strip())[:300]); sys.exit(1)
    return got

# Compared as bits, so a zero's sign counts.
bad = 0
for i, (g, w) in enumerate(zip(run(), want)):
    if g != w:
        print(f"  FAIL  case {i}: dp2.bf16 = {g:#010x}, want {w:#010x} (exact sum, one rounding)")
        bad = 1
if bad:
    sys.exit(1)
print(f"  PASS  dp2.bf16: {len(want)} cases match an exactly-summed reference, bit for bit")

# The control: the chained sum IS-30 found must get every wide-span case wrong.
got = run("-ccv-test-dp-chained")
caught = [i for i in range(len(cases), len(want)) if got[i] != want[i]]
if len(caught) != len(raw):
    print(f"  FAIL  control -ccv-test-dp-chained gets wide-span cases "
          f"{sorted(set(range(len(cases), len(want))) - set(caught))} right")
    sys.exit(1)
print(f"  PASS  control -ccv-test-dp-chained is caught: {len(raw)} wide-span cases wrong")
PY

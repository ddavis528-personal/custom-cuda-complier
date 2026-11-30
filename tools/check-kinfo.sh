#!/usr/bin/env bash
# CP-85 (WA-1, WA-4, WA-6): what the host needs to admit a kernel, and
# ccv-sim's F-SHARED.
#
# .ccv_kinfo: test/kinfo/two-kernels.ll holds three kernels, one reaching
# its .shared and a barrier only through a call. Its header must be version 1
# with 12-byte entries, one per kernel; each entry's offset must be that
# kernel's symbol in .text; and its .shared bytes and barrier count must be
# what the file's comment derives by hand, rounded to the 128-byte granule.
# A .shared alignment past 128 bytes is a diagnostic (test/reject/
# shared-align-256.ll, run by run-tests.sh), and 128 is accepted.
#
# F-SHARED: test/kinfo/shared-bound.ll stores thread t's index at buf[t], 64
# words, so its entry asks 256 bytes. Under ccv-sim -cta -shared-bytes at that
# value, 64 threads run clean; 96 put warp 2's stores past the allocation,
# which must raise F-SHARED in warp 2's record file, every lane, at 256, with
# "warp": 2 in the record and no fault in warps 0 and 1. At 320 bytes, warp
# 2's lanes 16 to 31 alone fault, at 320.
#
# -all-faults (WA-15 (3)): the same kernel, 96 threads in 128 bytes, faults in
# warps 1 and 2, each with its own record, and not in warp 0.
#
# Launch limits (WA-15 (6)): ccv-sim refuses over 1024 threads or over 128 KB
# of .shared and runs the limits themselves; the compiler's half, a kernel
# needing over 128 KB, is test/reject/shared-over-128k.ll (run-tests.sh).
#
# Controls, each of which must fail the check it controls:
#   ccv-llc -ccv-test-shared-no-reach, the .shared need of a kernel's own
#     objects only (kernel ka's 384 becomes 256);
#   ccv-llc -ccv-test-kinfo-barriers-no-reach, the barrier IDs of a kernel's
#     own code only (ka's 4 becomes 0);
#   the 96-thread run with no -shared-bytes, which must run clean, since
#     .shared is unbounded without it;
#   ccv-sim -ccv-test-no-launch-limits, which must run both refused launches;
#   the 64-thread run at one granule less, 128 bytes, which must fault, so the
#     entry's 256 is no larger than the kernel needs.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for t in build/ccv-llc build/ccv-sim; do
  [ -e "$t" ] || { echo "  $t not built"; exit 1; }
done
fail=0

kinfo() {   # <ll> <stem> [llc flags...]: object, .text and .ccv_kinfo
  local ll=$1 stem=$2; shift 2
  build/ccv-llc "$ll" -o "$stem.o" -obj "$@" 2>"$TMP/err" ||
    { echo "  FAIL  $(basename "$ll") did not compile: $(head -1 "$TMP/err")"; return 1; }
  llvm-objcopy -O binary --only-section=.text "$stem.o" "$stem.bin" &&
  llvm-objcopy -O binary --only-section=.ccv_kinfo "$stem.o" "$stem.kinfo" &&
  llvm-nm "$stem.o" > "$stem.nm"
}

kinfo test/kinfo/two-kernels.ll "$TMP/t" || exit 1
kinfo test/kinfo/two-kernels.ll "$TMP/tns" -ccv-test-shared-no-reach || exit 1
kinfo test/kinfo/two-kernels.ll "$TMP/tnb" -ccv-test-kinfo-barriers-no-reach || exit 1
kinfo test/kinfo/shared-bound.ll "$TMP/s" || exit 1

python3 - "$TMP" <<'PY' || fail=1
import json, re, struct, subprocess, sys
tmp = sys.argv[1]
fail = 0

def entries(stem):
    raw = open(f"{stem}.kinfo", "rb").read()
    if len(raw) < 8:
        return None, "no .ccv_kinfo section"
    version, esize, n = struct.unpack_from("<HHI", raw)
    if (version, esize) != (1, 12) or len(raw) != 8 + n * esize:
        return None, f"header {version}/{esize}/{n} for {len(raw)} bytes"
    return [struct.unpack_from("<IIBBBB", raw, 8 + i * esize) for i in range(n)], ""

def syms(stem):
    return {l.split()[2]: int(l.split()[0], 16) for l in open(f"{stem}.nm")
            if l.split()[1:2] == ["T"]}

WANT = {"ka": (384, 4), "kb": (512, 1), "kc": (0, 0)}

def judge(stem):
    """'' if the record is exactly WANT, else what is wrong."""
    es, why = entries(stem)
    if es is None:
        return why
    s = syms(stem)
    if sorted(e[0] for e in es) != sorted(s.values()) or len(es) != len(WANT):
        return f"entries at {[e[0] for e in es]}, kernels at {s}"
    got = {k: next((e[1], e[2]) for e in es if e[0] == v) for k, v in s.items()}
    if any(e[3:] != (0, 0, 0) for e in es):
        return "padding not zero"
    bad = [f"{k} {got[k]} not {WANT[k]}" for k in WANT if got.get(k) != WANT[k]]
    return "; ".join(bad)

why = judge(f"{tmp}/t")
if why:
    print(f"  FAIL  .ccv_kinfo of two-kernels.ll: {why}"); fail = 1
else:
    print("  PASS  .ccv_kinfo: version 1, one 12-byte entry per kernel at its .text "
          "offset; .shared bytes and barriers through calls (ka 384/4, kb 512/1, kc 0/0)")
for stem, what in (("tns", "-ccv-test-shared-no-reach"),
                   ("tnb", "-ccv-test-kinfo-barriers-no-reach")):
    why = judge(f"{tmp}/{stem}")
    if why:
        print(f"  PASS  control {what} is caught: {why}")
    else:
        print(f"  FAIL  control {what} still gives the expected record"); fail = 1

es, why = entries(f"{tmp}/s")
need = es[0][1] if es else None
if need != 256:
    print(f"  FAIL  shared-bound.ll's entry asks {need}, not 256 {why}"); fail = 1

def sim(threads, *extra, oracle=None):
    args = ["build/ccv-sim", f"{tmp}/s.bin", "-threads", str(threads), "-cta", *extra]
    if oracle:
        args += ["-oracle", oracle]
    r = subprocess.run(args, capture_output=True, text=True)
    m = re.search(r"FAULT (\S+)\s+pc=\S+\s+lanes=(\S+)\s+addr=(\S+)\s+cta=\d+ warp=(\d+)", r.stdout)
    return r.returncode, m.groups() if m else None

rc, f = sim(64, "-shared-bytes", "256")
if rc == 0 and f is None:
    print("  PASS  64 threads inside 256 .shared bytes run clean")
else:
    print(f"  FAIL  64 threads inside 256 bytes: rc {rc}, {f}"); fail = 1

o = f"{tmp}/o.jsonl"
rc, f = sim(96, "-shared-bytes", "256", oracle=o)
recs = {w: [json.loads(l) for l in open(o if w == 0 else f"{tmp}/o.{w}.jsonl")]
        for w in range(3)}
rec = [r["fault"] for r in recs[2] if "fault" in r]
clean = not any("fault" in r for w in (0, 1) for r in recs[w])
want = {"cause": "F-SHARED", "lanes": 0xffffffff, "addr": 256, "cta": 0, "warp": 2}
if (rc == 3 and f == ("F-SHARED", "ffffffff", "0x100", "2") and len(rec) == 1
        and all(rec[0].get(k) == v for k, v in want.items()) and clean):
    print("  PASS  96 threads in 256 bytes: warp 2 raises F-SHARED, every lane, at 256; "
          "its record says warp 2, and warps 0 and 1 run clean")
else:
    print(f"  FAIL  96 threads in 256 bytes: rc {rc}, line {f}, record {rec}, "
          f"warps 0-1 clean {clean}"); fail = 1

rc, f = sim(96, "-shared-bytes", "320")
if rc == 3 and f == ("F-SHARED", "ffff0000", "0x140", "2"):
    print("  PASS  96 threads in 320 bytes: warp 2's lanes 16-31 alone fault, at 320")
else:
    print(f"  FAIL  96 threads in 320 bytes: rc {rc}, {f}"); fail = 1

rc, f = sim(96)
if rc == 0 and f is None:
    print("  PASS  control: unbounded (no -shared-bytes), the same run is clean")
else:
    print(f"  FAIL  control: unbounded still faults: rc {rc}, {f}"); fail = 1

# WA-15 (3): -all-faults runs every warp to its own end or fault. At 128
# bytes, warps 1 and 2 each fault, at 128 and 256, and warp 0 does not. Its
# control, -ccv-test-all-faults-stop, ends the CTA at the first fault, which
# must leave warp 2 with no record; and without -cta it is refused.
def faults(*extra):
    o = f"{tmp}/af.jsonl"
    r = subprocess.run(["build/ccv-sim", f"{tmp}/s.bin", "-threads", "96", "-cta",
                        "-shared-bytes", "128", "-all-faults", "-oracle", o, *extra],
                       capture_output=True, text=True)
    got = {}
    for w in range(3):
        for l in open(o if w == 0 else f"{tmp}/af.{w}.jsonl"):
            if l.startswith('{"fault"'):
                got[w] = json.loads(l)["fault"]["addr"]
    return r.returncode, got
rc, got = faults()
if rc == 3 and got == {1: 128, 2: 256}:
    print("  PASS  -all-faults: warps 1 and 2 each raise F-SHARED, at 128 and 256, and warp 0 runs clean")
else:
    print(f"  FAIL  -all-faults: rc {rc}, faults {got}"); fail = 1
rc, got = faults("-ccv-test-all-faults-stop")
if got != {1: 128, 2: 256}:
    print(f"  PASS  control -ccv-test-all-faults-stop is caught: faults {got}")
else:
    print("  FAIL  control -ccv-test-all-faults-stop still gives both faults"); fail = 1
r = subprocess.run(["build/ccv-sim", f"{tmp}/s.bin", "-threads", "96", "-all-faults"],
                   capture_output=True, text=True)
if r.returncode == 1 and "needs -cta" in r.stderr:
    print("  PASS  -all-faults without -cta is refused")
else:
    print(f"  FAIL  -all-faults without -cta: rc {r.returncode}"); fail = 1

# WA-15 (6): a launch no core can admit is refused, not simulated: over 1024
# threads, or over 128 KB of .shared. The limits themselves are accepted. Its
# control, -ccv-test-no-launch-limits, must run both.
def launch(threads, shared, *extra):
    r = subprocess.run(["build/ccv-sim", f"{tmp}/s.bin", "-threads", str(threads), "-cta",
                        "-shared-bytes", str(shared), "-max-steps", "1000000", *extra],
                       capture_output=True, text=True)
    return r.returncode, r.stderr
bad = []
for T, S, ok in ((1025, 256, False), (64, 131073, False), (1024, 131072, True)):
    rc, err = launch(T, S)
    if ok != (rc == 0) or (not ok and "no core can admit" not in err):
        bad.append(f"{T} threads, {S} bytes: rc {rc} {err.strip()[:60]}")
if bad:
    print(f"  FAIL  launch limits: {bad[0]}"); fail = 1
else:
    print("  PASS  ccv-sim refuses 1025 threads and 131073 .shared bytes, and runs "
          "1024 threads in 131072")
# Admitted, either runs or faults (1025 threads overrun 256 bytes), but is
# not refused.
if all(r[0] in (0, 3) and "no core can admit" not in r[1]
       for r in (launch(T, S, "-ccv-test-no-launch-limits") for T, S in ((1025, 256), (64, 131073)))):
    print("  PASS  control -ccv-test-no-launch-limits runs both, so the refusals are live")
else:
    print("  FAIL  control -ccv-test-no-launch-limits still refuses"); fail = 1

rc, f = sim(64, "-shared-bytes", "128")
if rc == 3 and f and f[0] == "F-SHARED":
    print("  PASS  control: one granule less than the entry asks (128) faults")
else:
    print(f"  FAIL  control: 128 bytes did not fault: rc {rc}, {f}"); fail = 1
sys.exit(fail)
PY
exit $fail

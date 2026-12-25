#!/usr/bin/env bash
# Two instruction-selection gaps the CP front end found, executed (F-230).
#
# (1) A constant offset shared by two addresses.
# test/cuda/cseoff.cu stores through p + K and then p + K + i. The p + K node
# serves both addresses, so the DAG combiner cannot move K to the top of the
# second: it arrives as ((window << 16) + offset) + K) + index. matchBaseIdx
# looked for a constant only at the top or on the window term, so the shape
# went unmatched and its 64-bit add reached the type legalizer, which
# segfaulted the compiler (the CP front end's symbol arena, AR 609). Both
# widths are checked, with K inside and beyond every displacement field, and
# every byte around each store must be left alone.
#
# (2) A negated compare, `sext i1 -> i32`, which had no selection and aborted
# the compile (the front end's expression parser). Each lane stores
# -(t % 3 == 1).
#
# Controls, each of which must fail: the inner constant matched but dropped,
# and the sign extension selected as a zero extension.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

CCV_CFLAGS=-Itest/bench ./tools/cuda-to-asm.sh test/cuda/cseoff.cu "$TMP/c.s" "$TMP/c" \
  >/dev/null 2>&1 || { echo "  FAIL  cseoff.cu did not compile"; exit 1; }

# Runs the kernel compiled with the given ccv-llc flags. Prints "ok <groups>",
# or what went wrong.
run() {
  build/ccv-llc "$TMP/c-lowered.ll" -o "$TMP/c.o" -obj "$@" 2>"$TMP/llc.err" ||
    { echo "compile failed: $(head -1 "$TMP/llc.err")"; return; }
  llvm-objcopy -O binary --only-section=.text "$TMP/c.o" "$TMP/c.bin" || return
  local entry; entry=$(llvm-nm "$TMP/c.o" | awk '/ T _Z6cseoff/ {print "0x"$1}')
  [ -n "$entry" ] || { echo "no entry symbol"; return; }
  python3 - "$TMP/c.bin" "$entry" <<'PY'
import subprocess, sys
N = 32
BYTES, WORDS = 0x30000, 0x40000                          # windows 3 and 4
want = {}
for t in range(N):
    b = BYTES + 512 * t + 300
    i = 1 + (t & 7)
    want[b] = t & 0xff
    want[b + i] = (t + 1) & 0xff
    w = WORDS + 4096 * t + 25000
    j = 1 + (t & 15)
    want[w] = t
    want[w + 4 * j] = t + 2
    want[WORDS + 4096 * t + 400] = 0xffffffff if t % 3 == 1 else 0
# The bytes in a store's neighbourhood that it must not touch.
look = set()
for t in range(N):
    for d in range(-4, 13):
        look.add(BYTES + 512 * t + 300 + d)
    for d in range(-1, 18):
        look.add(WORDS + 4096 * t + 25000 + 4 * d)
    look.add(WORDS + 4096 * t + 400)
args = ["-poke", "0x20000=32",
        "-poke", "0x20020=3", "-poke", "0x20024=0",      # bytes
        "-poke", "0x20028=4", "-poke", "0x2002c=0"]      # words
for a in sorted({x & ~3 for x in look}):
    args += ["-peek", f"{a:#x}"]
r = subprocess.run(["build/ccv-sim", sys.argv[1], "-entry", sys.argv[2], "-threads", str(N)] + args, capture_output=True, text=True)
if r.returncode:
    print("did not run:", (r.stderr or r.stdout).strip().splitlines()[0]); sys.exit()
mem = {}
for line in r.stdout.splitlines():
    if line.strip().startswith("[0x"):
        a, v = line.split("=")
        mem[int(a.strip()[1:-1], 16)] = int(v.split()[0]) & 0xffffffff
def byte(a):
    return (mem.get(a & ~3, 0) >> (8 * (a & 3))) & 0xff
bad = []
for a in sorted(look):
    if a >= WORDS:
        have, exp = mem.get(a, 0), want.get(a, 0)
    else:
        have, exp = byte(a), want.get(a, 0)
    if have != exp:
        bad.append(f"[{a:#x}] = {have:#x}, want {exp:#x}")
if bad:
    print(f"{len(bad)} wrong; first: {bad[0]}")
else:
    print("ok", next((l.split()[1] for l in r.stdout.splitlines() if "executed" in l), "?"))
PY
}

fail=0
out=$(run)
case "$out" in
  ok*) echo "  PASS  cseoff.cu: 64 byte and 64 word stores through a shared constant offset, 32 negated compares (${out#ok } issue groups)" ;;
  *)   echo "  FAIL  cseoff.cu: $out"; fail=1 ;;
esac
for c in -ccv-test-drop-inner-disp -ccv-test-sext-i1-as-zext; do
  out=$(run $c)
  case "$out" in
    ok*) echo "  FAIL  control $c still stored every value right"; fail=1 ;;
    *" wrong; "*) echo "  PASS  control $c is caught: $out" ;;
    *)   echo "  FAIL  control $c broke something else: $out"; fail=1 ;;
  esac
done
exit $fail

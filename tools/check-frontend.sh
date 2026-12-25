#!/usr/bin/env bash
# The cut-down compiler front end (AR 609, test/frontend), executed: a
# small-C-subset compiler to stack bytecode with explicit stacks, per-thread
# source and real calls and returns.
#
# - src_data.h is what gen-src.py writes.
# - The host build (host.c over frontend.h) and the independent reference
#   (ref-compile.py: recursive descent over a tree) agree byte for byte on every
#   file's code and result words, and no file is rejected (result word 3).
# - The device agrees with the host byte for byte: 32 threads compiling 2 files
#   each (thread t starts at file t mod 8, so the warp's lanes parse different
#   sources and diverge), and 1 thread compiling 4.
#
# Controls, each of which must fail: the reference without constant folding
# against the host; the device compiled with the F-230 inner constant dropped
# (the symbol arena's `p[K + i]`); and with `-(a == b)` selected as 1 for -1.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
D=test/frontend

python3 "$D/gen-src.py" > "$TMP/src_data.h" && cmp -s "$TMP/src_data.h" "$D/src_data.h" ||
  { echo "  FAIL  $D/src_data.h is not what gen-src.py writes"; exit 1; }
cc -O1 -I"$D" -o "$TMP/host" "$D/host.c" 2>"$TMP/hcc.err" ||
  { echo "  FAIL  the host front end did not build: $(head -1 "$TMP/hcc.err")"; exit 1; }
CCV_CFLAGS="-Itest/bench -I$D" ./tools/cuda-to-ir.sh "$D/kernel.cu" "$TMP/k.ll" >/dev/null 2>"$TMP/cc.err" ||
  { echo "  FAIL  kernel.cu did not compile: $(head -1 "$TMP/cc.err")"; exit 1; }
opt -load-pass-plugin=build/CCVLowerKernelArgs.so \
    -passes='function(infer-address-spaces),ccv-lower-kernel-args,function(instcombine,gvn,simplifycfg)' \
    -S "$TMP/k.ll" -o "$TMP/kl.ll" 2>/dev/null || { echo "  FAIL  the kernel did not lower"; exit 1; }

fail=0
NF=8
"$TMP/host" $NF 32 > "$TMP/host.txt"
python3 "$D/ref-compile.py" "$D/src_data.h" $NF 32 > "$TMP/ref.txt"
python3 "$D/ref-compile.py" "$D/src_data.h" $NF 32 --no-fold > "$TMP/ref-nofold.txt"
rej=$(awk '$1 == "r" && $5 != 0' "$TMP/host.txt" | wc -l)
files=$(grep -c '^r ' "$TMP/host.txt")
if ! cmp -s "$TMP/host.txt" "$TMP/ref.txt"; then
  echo "  FAIL  host and reference differ: $(diff "$TMP/host.txt" "$TMP/ref.txt" | head -2 | tr '\n' ' ')"; fail=1
elif [ "$rej" != 0 ]; then
  echo "  FAIL  the front end rejected $rej of $files files"; fail=1
else
  echo "  PASS  front end: host and independent reference agree on all $NF files' code and results ($files compiles, none rejected)"
fi
if cmp -s "$TMP/host.txt" "$TMP/ref-nofold.txt"; then
  echo "  FAIL  control: the reference without constant folding still matched"; fail=1
else
  echo "  PASS  control: the reference without constant folding is caught"
fi

run() {  # run NFILES NT [ccv-llc flags]: "ok GROUPS SIMT DIVERGENT" or what went wrong
  local nf=$1 nt=$2; shift 2
  build/ccv-llc "$TMP/kl.ll" -o "$TMP/k.o" -obj "$@" 2>"$TMP/llc.err" ||
    { echo "compile failed: $(head -1 "$TMP/llc.err")"; return; }
  for s in text ccv_data ccv_reloc ccv_info; do
    llvm-objcopy -O binary --only-section=.$s "$TMP/k.o" "$TMP/$s.bin" || return
  done
  local entry; entry=$(llvm-nm "$TMP/k.o" | awk '/ T _Z8frontend/ {print "0x"$1}')
  [ -n "$entry" ] || { echo "no entry symbol"; return; }
  "$TMP/host" "$nf" "$nt" > "$TMP/want"
  python3 - "$TMP" "$entry" "$nf" "$nt" <<'PY'
import os, re, struct, subprocess, sys
tmp, entry = sys.argv[1], sys.argv[2]
NF, NT = map(int, sys.argv[3:5])
CODE, RESW, WS, CM, RS = 0x10, 0x30, 0x40, 4096, 8
a = ["build/ccv-sim", f"{tmp}/text.bin", "-entry", entry, "-threads", str(NT),
     "-data", f"{tmp}/ccv_data.bin", "-data-info", f"{tmp}/ccv_info.bin",
     "-max-steps", "400000000", "-counters",
     "-poke", f"0x20000={NT}", "-poke", "0x20018=256",
     "-poke", f"0x20020={CODE}", "-poke", "0x20024=0", "-poke", f"0x20028={RESW}", "-poke", "0x2002c=0",
     "-poke", f"0x20030={WS}", "-poke", "0x20034=0", "-poke", f"0x20038={NF}",
     "-dump", f"{CODE << 16:#x},{CM * NF * NT},{tmp}/code.bin",
     "-dump", f"{RESW << 16:#x},{4 * RS * NF * NT},{tmp}/res.bin"]
if os.path.getsize(f"{tmp}/ccv_reloc.bin"):
    a += ["-data-reloc", f"{tmp}/ccv_reloc.bin"]
r = subprocess.run(a, capture_output=True, text=True)
if r.returncode:
    lines = (r.stdout + r.stderr).strip().splitlines()
    print("did not run:", next((l.strip() for l in lines if "FAULT" in l), lines[-1] if lines else "?"))
    sys.exit()
code = open(f"{tmp}/code.bin", "rb").read()
res = struct.unpack(f"<{RS * NF * NT}i", open(f"{tmp}/res.bin", "rb").read())
got = []
for i in range(NF * NT):
    rr = res[i * RS:(i + 1) * RS]
    got.append("r " + " ".join(map(str, rr)))
    n = min(max(rr[0], 0), CM)
    got += [code[i * CM + b:i * CM + min(n, b + 32)].hex() for b in range(0, n, 32)]
want = open(f"{tmp}/want").read().split("\n")[:-1]
bad = [i for i in range(min(len(got), len(want))) if got[i] != want[i]]
if len(got) != len(want) or bad:
    i = bad[0] if bad else min(len(got), len(want))
    print(f"{len(bad) + abs(len(got) - len(want))} of {len(want)} lines wrong; first line {i}: "
          f"{got[i] if i < len(got) else '-'}, want {want[i] if i < len(want) else '-'}")
    sys.exit()
o = r.stdout
print("ok", re.search(r"executed (\d+) issue groups", o).group(1),
      re.search(r"SIMT efficiency\s+([\d.]+)%", o).group(1), re.search(r"\((\d+) divergent", o).group(1))
PY
}

for c in "2 32" "4 1"; do
  set -- $c
  out=$(run $1 $2)
  read -r tag g s d <<< "$out"
  if [ "$tag" != ok ]; then
    echo "  FAIL  front end, $2 threads x $1 files: $out"; fail=1
  elif [ "$2" -gt 1 ] && [ "$d" -eq 0 ]; then
    echo "  FAIL  front end on $2 threads does not diverge"; fail=1
  else
    echo "  PASS  front end, $2 thread$([ "$2" = 1 ] || echo s) x $1 files: every code byte and result word bit-exact with the host ($g issue groups, SIMT efficiency $s%, $d divergent controls)"
  fi
done
for c in -ccv-test-drop-inner-disp -ccv-test-sext-i1-as-zext; do
  out=$(run 2 32 $c)
  case "$out" in
    ok*) echo "  FAIL  control $c still compiled every file right"; fail=1 ;;
    *" lines wrong; "*|"did not run"*) echo "  PASS  control $c is caught: $out" ;;
    *)   echo "  FAIL  control $c broke something else: $out"; fail=1 ;;
  esac
done
exit $fail

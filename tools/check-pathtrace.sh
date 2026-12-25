#!/usr/bin/env bash
# The BVH path tracer, executed: test/pathtrace (AR 608 (3), CP-117 (b)).
#
# A smallpt-class tracer over a 64-sphere BVH, one thread per pixel column of
# the launch, so every lane walks its own rays: its own BVH nodes, bounces,
# materials and Russian-roulette exits, and the warp diverges on all of them.
# Every pixel's three float sums and every thread's BVH-node visit count must
# equal, bit for bit, what test/pathtrace/host.c computes from the same
# pathtrace.h on the host. scene_data.h must be what gen-scene.py writes.
#
# The claim of divergence is checked too: the run must report divergent
# control and a SIMT efficiency under half.
#
# F-228: a predicate spill is warp-scoped (it writes lane 0's cell under the
# issue mask), so it never shares a spill slot with a GPR spill, which is a
# lane's own. Checked on the assembly, every pred-spill cell against every
# GPR-spill cell. Controls, which must fail: -ccv-test-pred-slot-sharing lets
# stack-slot colouring share them again (an overlap, and wrong visit counts or
# pixels at 32 threads); -ccv-test-fp-unsigned-cc selects the unordered float
# compares as unsigned integer ones, as before F-227, and the box test, which
# is `!(t0 <= t1)`, then misses.
#
# The production form (AR 612, kernel-prod.cu: pathtrace.h with PT_PROD; the
# branch-free slab test, the while-while traversal, warps on 8 x 4 tiles) is
# checked the same way, bit for bit against host.c built with PT_PROD, on one
# warp and on a CTA of two (-cta). Its slab test must compile to fmin and fmax
# (F-232); control -ccv-test-fminmax-libcall leaves them calls to libm's
# fminf and fmaxf, which no module defines, and must not compile.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
D=test/pathtrace
W=16 H=16 SPP=2

python3 "$D/gen-scene.py" > "$TMP/scene_data.h" && cmp -s "$TMP/scene_data.h" "$D/scene_data.h" ||
  { echo "  FAIL  $D/scene_data.h is not what gen-scene.py writes"; exit 1; }
for k in kernel kernel-prod; do
  CCV_CFLAGS="-Itest/bench -I$D -ffp-contract=off" \
    ./tools/cuda-to-ir.sh "$D/$k.cu" "$TMP/$k.ll" >/dev/null 2>"$TMP/cc.err" ||
    { echo "  FAIL  $k.cu did not compile: $(head -1 "$TMP/cc.err")"; exit 1; }
  opt -load-pass-plugin=build/CCVLowerKernelArgs.so \
      -passes='function(infer-address-spaces),ccv-lower-kernel-args,function(instcombine,gvn,simplifycfg)' \
      -S "$TMP/$k.ll" -o "$TMP/$k-l.ll" 2>/dev/null || { echo "  FAIL  $k did not lower"; exit 1; }
done
cc -O1 -ffp-contract=off -fno-math-errno -I"$D" -o "$TMP/host-kernel" "$D/host.c" -lm 2>/dev/null &&
cc -O1 -ffp-contract=off -fno-math-errno -DPT_PROD -I"$D" -o "$TMP/host-kernel-prod" "$D/host.c" -lm 2>/dev/null ||
  { echo "  FAIL  the host reference did not build"; exit 1; }
K=kernel

run() {  # run NT [ccv-llc flags]: "ok GROUPS SIMT DIVERGENT" or what went wrong; $K is the kernel
  local nt=$1; shift
  build/ccv-llc "$TMP/$K-l.ll" -o "$TMP/k.o" -obj "$@" 2>"$TMP/llc.err" ||
    { echo "compile failed: $(head -1 "$TMP/llc.err")"; return; }
  for s in text ccv_data ccv_reloc ccv_info; do
    llvm-objcopy -O binary --only-section=.$s "$TMP/k.o" "$TMP/$s.bin" || return
  done
  local entry; entry=$(llvm-nm "$TMP/k.o" | awk '/ T _Z[0-9]*pathtrace/ {print "0x"$1}')
  "$TMP/host-$K" $W $H $SPP "$nt" > "$TMP/want"
  python3 - "$TMP" "$entry" $W $H $SPP "$nt" <<'PY'
import os, re, struct, subprocess, sys
tmp, entry = sys.argv[1], sys.argv[2]
W, H, SPP, NT = map(int, sys.argv[3:7])
ACC, VIS = 16, 64
a = ["build/ccv-sim", f"{tmp}/text.bin", "-entry", entry, "-threads", str(NT),
     "-data", f"{tmp}/ccv_data.bin", "-data-info", f"{tmp}/ccv_info.bin",
     "-max-steps", "400000000", "-counters"] + (["-cta"] if NT > 32 else []) + [
     "-poke", f"0x20000={NT}", "-poke", "0x20018=256",
     "-poke", f"0x20020={ACC}", "-poke", "0x20024=0", "-poke", f"0x20028={VIS}", "-poke", "0x2002c=0",
     "-poke", f"0x20030={W}", "-poke", f"0x20034={H}", "-poke", f"0x20038={SPP}",
     "-dump", f"{ACC << 16:#x},{12 * W * H},{tmp}/acc.bin", "-dump", f"{VIS << 16:#x},{4 * NT},{tmp}/vis.bin"]
if os.path.getsize(f"{tmp}/ccv_reloc.bin"):
    a += ["-data-reloc", f"{tmp}/ccv_reloc.bin"]
r = subprocess.run(a, capture_output=True, text=True)
if r.returncode:
    lines = (r.stdout + r.stderr).strip().splitlines()
    print("did not run:", next((l.strip() for l in lines if "FAULT" in l), lines[-1] if lines else "?"))
    sys.exit()
acc = open(f"{tmp}/acc.bin", "rb").read()
vis = struct.unpack(f"<{NT}i", open(f"{tmp}/vis.bin", "rb").read())
got = [" ".join(f"{x:08x}" for x in struct.unpack_from("<3I", acc, 12 * p)) for p in range(W * H)]
got += [f"v {v}" for v in vis]
want = open(f"{tmp}/want").read().split("\n")[:-1]
bad = [i for i in range(len(want)) if got[i] != want[i]]
if len(want) != W * H + NT or bad:
    i = bad[0] if bad else 0
    print(f"{len(bad)} of {len(want)} words wrong; first line {i}: {got[i]}, want {want[i] if want else '?'}")
    sys.exit()
o = r.stdout
g = re.search(r"executed (\d+) issue groups", o).group(1)
s = re.search(r"SIMT efficiency\s+([\d.]+)%", o).group(1)
d = re.search(r"\((\d+) divergent", o).group(1)
print("ok", g, s, d)
PY
}

fail=0
for nt in 32 8; do
  out=$(run $nt)
  read -r tag g s d <<< "$out"
  if [ "$tag" != ok ]; then
    echo "  FAIL  path tracer on $nt threads: $out"; fail=1
  elif [ "$d" -gt 0 ] && python3 -c "import sys; sys.exit(not $s < 50)"; then
    echo "  PASS  path tracer, ${W}x$H at $SPP spp on $nt threads: every pixel and visit count bit-exact with the host ($g issue groups, SIMT efficiency $s%, $d divergent controls)"
  else
    echo "  FAIL  path tracer on $nt threads does not diverge ($s% SIMT efficiency, $d divergent controls)"; fail=1
  fi
done
for c in -ccv-test-pred-slot-sharing -ccv-test-fp-unsigned-cc; do
  out=$(run 32 $c)
  case "$out" in
    ok*) echo "  FAIL  control $c still computed every word right"; fail=1 ;;
    *" words wrong; "*|"did not run"*) echo "  PASS  control $c is caught: $out" ;;
    *)   echo "  FAIL  control $c broke something else: $out"; fail=1 ;;
  esac
done

# F-228 on the assembly: no pred-spill cell (slot + 4i for each predicate i of
# the mask) is a GPR-spill cell.
overlap() {
  build/ccv-llc "$TMP/kernel-l.ll" -o "$TMP/k.s" "$@" 2>/dev/null || { echo x; return; }
  python3 - "$TMP/k.s" <<'PY'
import re, sys
pred, gpr = set(), set()
for l in open(sys.argv[1]):
    m = re.search(r"\b(?:st|ld)\.pred\.local (\d+), \[(\d+)\]", l)
    if m:
        pred |= {int(m[2]) + 4 * i for i in range(4) if int(m[1]) >> i & 1}
    m = re.search(r"\b(?:st|ld)\.local(?:\.\w+)? r\d+, \[(\d+)\]", l)
    if m:
        gpr.add(int(m[1]) // 4 * 4)
print(len(pred), len(gpr), len(pred & gpr))
PY
}
read -r np ng no <<< "$(overlap)"
read -r cp cg co <<< "$(overlap -ccv-test-pred-slot-sharing)"
if [ "$np" = x ] || [ "$cp" = x ]; then
  echo "  FAIL  the kernel did not compile to assembly"; fail=1
elif [ "$np" -gt 0 ] && [ "$no" = 0 ] && [ "$co" -gt 0 ]; then
  echo "  PASS  no predicate spill shares a GPR spill's cell ($np pred cells, $ng GPR cells); control -ccv-test-pred-slot-sharing shares $co"
else
  echo "  FAIL  pred and GPR spill cells: $np, $ng, $no shared; under the control $cp, $cg, $co shared"; fail=1
fi
# The production form (AR 612): one warp and a CTA of two, bit for bit.
K=kernel-prod
for nt in 32 64; do
  out=$(run $nt)
  read -r tag g s d <<< "$out"
  if [ "$tag" != ok ]; then
    echo "  FAIL  production tracer on $nt threads: $out"; fail=1
  elif [ "$d" -gt 0 ]; then
    echo "  PASS  production tracer, ${W}x$H at $SPP spp on $nt threads ($((nt / 32)) warps): every pixel and visit count bit-exact with the host ($g issue groups, SIMT efficiency $s%, $d divergent controls)"
  else
    echo "  FAIL  production tracer on $nt threads does not diverge ($s% SIMT efficiency, $d divergent controls)"; fail=1
  fi
done
# F-232: the slab test is fmin and fmax, and without them it does not compile.
nmm=$(build/ccv-llc "$TMP/kernel-prod-l.ll" -o - 2>/dev/null | grep -cE '\bf(min|max)\b')
out=$(run 32 -ccv-test-fminmax-libcall)
if [ "${nmm:-0}" -lt 24 ]; then
  echo "  FAIL  the production slab test compiled to ${nmm:-0} fmin/fmax, want at least 24"; fail=1
elif [[ "$out" == "compile failed"* ]]; then
  echo "  PASS  the production slab test is $nmm fmin/fmax; control -ccv-test-fminmax-libcall is caught: $out"
else
  echo "  FAIL  control -ccv-test-fminmax-libcall: $out"; fail=1
fi
exit $fail

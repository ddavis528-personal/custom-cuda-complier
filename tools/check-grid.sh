#!/usr/bin/env bash
# WA-15 (1), (2) and (7), WA's re:CP-87: tools/ccv-grid.py, a grid's oracle
# from one ccv-sim -cta run per CTA, with a manifest per grid.
#
# test/grid/grid.cu's gridtag gives every thread a word of its own, so:
#   two grids in flight, A of 12 CTAs of 96 threads (more CTAs than RAU's 8
#     slots) and B of 10 CTAs of 64, must give every word of both, exactly;
#   each grid's manifest must list every warp once, with the ctaid, the index
#     in its CTA, the threads and the record file whose init says the same;
#   each grid's launch.txt must reproduce one of its CTAs' records exactly;
#   the same two grids listed the other way round give the same final memory;
#   a grid whose out lies in context-private space (O-69, O-83) leaves the
#     grid's memory empty, since that space is a context's, not the grid's.
#   a grid of test/kinfo/shared-bound.ll, 2 CTAs of 96 threads in 128 bytes
#     of .shared, lists F-SHARED for warps 1 and 2 of each CTA and none for
#     warp 0, whose words are still the grid's (ccv-sim -all-faults).
# And it must refuse what would depend on the order a core dispatches in:
#   gridclash, two CTAs writing one word differently;
#   gridpeek, a grid reading the words another grid writes.
#
# Controls, each of which must fail the check it controls:
#   --ccv-test-first-wins, which keeps one CTA's value where two differ, must
#     let gridclash through;
#   --ccv-test-no-read-check must let gridpeek through.
set -uo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for t in build/ccv-llc build/ccv-sim build/CCVLowerKernelArgs.so; do
  [ -e "$t" ] || { echo "  $t not built"; exit 1; }
done
CCV_CFLAGS=-Itest/bench ./tools/cuda-to-ir.sh test/grid/grid.cu "$TMP/g.ll" >/dev/null || exit 1
opt -load-pass-plugin=build/CCVLowerKernelArgs.so \
    -passes='function(infer-address-spaces),ccv-lower-kernel-args,function(instcombine,gvn,simplifycfg)' \
    -S "$TMP/g.ll" -o "$TMP/g.low.ll" 2>/dev/null || exit 1
build/ccv-llc "$TMP/g.low.ll" -o "$TMP/g.o" -obj 2>"$TMP/err" ||
  { echo "  FAIL  grid.cu did not compile: $(head -1 "$TMP/err")"; exit 1; }
llvm-objcopy -O binary --only-section=.text "$TMP/g.o" "$TMP/g.bin"
llvm-nm "$TMP/g.o" > "$TMP/g.nm"
build/ccv-llc test/kinfo/shared-bound.ll -o "$TMP/sb.o" -obj &&
  llvm-objcopy -O binary --only-section=.text "$TMP/sb.o" "$TMP/sb.bin" || exit 1

python3 - "$TMP" <<'PY'
import json, os, subprocess, sys
tmp = sys.argv[1]
ent = {l.split()[2]: "0x" + l.split()[0] for l in open(f"{tmp}/g.nm") if " T " in l}
E = lambda name: next(v for k, v in ent.items() if name in k)
L = 0x20000
fail = 0

def launch(*ptrs):
    a = ["-poke", f"{L + 24:#x}=256"]
    for i, win in enumerate(ptrs):
        a += ["-poke", f"{L + 32 + 8 * i:#x}={win}", "-poke", f"{L + 36 + 8 * i:#x}=0"]
    return a

def grid(name, kern, T, N, *ptrs):
    return {"name": name, "kernel": "g.bin", "threads": T, "ctas": N,
            "args": ["-entry", E(kern), *launch(*ptrs)]}

def run(tag, grids, *flags):
    spec = f"{tmp}/{tag}.json"
    json.dump({"grids": grids}, open(spec, "w"))
    r = subprocess.run([sys.executable, "tools/ccv-grid.py", spec, "-o", f"{tmp}/{tag}", *flags],
                       capture_output=True, text=True)
    return r.returncode, r.stderr.strip()

def mem(tag):
    return {w: v for w, v in json.load(open(f"{tmp}/{tag}/grids.json"))["mem"]}

A = grid("a", "gridtag", 96, 12, 3)
B = grid("b", "gridtag", 64, 10, 5)
want = {}
for win, T, N in ((3, 96, 12), (5, 64, 10)):
    for c in range(N):
        for t in range(T):
            want[(win << 16) + 4 * (256 * c + t)] = c * 1000 + t + 1

rc, err = run("ab", [A, B])
if rc or mem("ab") != want:
    print(f"  FAIL  two grids: rc {rc} {err}; "
          f"{len(mem('ab')) if not rc else 0} words, want {len(want)}"); fail = 1
else:
    print(f"  PASS  two grids in flight, 12 CTAs of 96 threads and 10 of 64: "
          f"all {len(want)} words exact")

why = []
for g, T, N in (("a", 96, 12), ("b", 64, 10)):
    m = json.load(open(f"{tmp}/ab/{g}/grid.json"))
    keys = [(w["ctaid"], w["warp_in_cta"]) for w in m["warps"]]
    W = (T + 31) // 32
    if sorted(keys) != [(c, w) for c in range(N) for w in range(W)]:
        why.append(f"{g}: warps {keys[:4]}..."); continue
    for w in m["warps"]:
        init = json.loads(open(f"{tmp}/ab/{g}/{w['record']}").readline())["init"]
        lo = 32 * w["warp_in_cta"]
        if (init["ctaid"], init.get("warp_in_cta", 0)) != (w["ctaid"], w["warp_in_cta"]) \
                or w["threads"] != [lo, min(lo + 32, T)] or w["fault"] is not None:
            why.append(f"{g}: {w}"); break
if why:
    print(f"  FAIL  manifests: {why[0]}"); fail = 1
else:
    print("  PASS  each grid's manifest lists every warp once: its ctaid, its index in "
          "the CTA, its threads and a record file whose init agrees")

# launch.txt alone reproduces a CTA: grid a's CTA 9, warp 2's records.
lt = open(f"{tmp}/ab/a/launch.txt").read().splitlines()
args = [tok for l in lt if l.startswith("arg ") for tok in l[4:].split(" ")]
T = next(l.split()[1] for l in lt if l.startswith("threads "))
subprocess.run(["build/ccv-sim", f"{tmp}/g.bin", "-threads", T, "-cta", "-all-faults", "-ctaid", "9",
                "-oracle", f"{tmp}/re.jsonl", *args], capture_output=True)
same = open(f"{tmp}/re.2.jsonl").read() == open(f"{tmp}/ab/a/cta9/oracle.2.jsonl").read()
print(f"  {'PASS' if same else 'FAIL'}  grid a's launch.txt alone reproduces CTA 9's warp 2 "
      "record exactly")
fail |= not same

rc, err = run("ba", [B, A])
if rc or mem("ba") != want:
    print(f"  FAIL  the grids the other way round: rc {rc} {err}"); fail = 1
else:
    print("  PASS  the same grids listed the other way round give the same memory")

rc, err = run("priv", [grid("p", "gridtag", 64, 2, 256 + 4096)])
if rc or mem("priv"):
    print(f"  FAIL  context-private space: rc {rc} {err}, {len(mem('priv')) if not rc else '-'} words")
    fail = 1
else:
    print("  PASS  a grid writing only context-private space (window local_base + "
          "CCV_LANE_CONTEXTS) leaves the grid's memory empty")

fg = {"name": "f", "kernel": "sb.bin", "threads": 96, "ctas": 2, "args": ["-shared-bytes", "128"]}
rc, err = run("fault", [fg])
if rc:
    print(f"  FAIL  a faulting grid: rc {rc} {err}"); fail = 1
else:
    ws = json.load(open(f"{tmp}/fault/f/grid.json"))["warps"]
    got = {(w["ctaid"], w["warp_in_cta"]): (w["fault"] or {}).get("addr") for w in ws}
    want_f = {(c, w): (None, 128, 256)[w] for c in range(2) for w in range(3)}
    print(f"  {'PASS' if got == want_f else 'FAIL'}  a grid in 128 .shared bytes: F-SHARED for "
          f"warps 1 and 2 of each CTA, at 128 and 256, none for warp 0"
          + ("" if got == want_f else f": {got}"))
    fail |= got != want_f

clash = [grid("c", "gridclash", 32, 2, 3)]
rc, err = run("clash", clash)
if rc == 1 and "written differently" in err:
    print(f"  PASS  gridclash is refused: {err.removeprefix('ccv-grid: ')[:90]}")
else:
    print(f"  FAIL  gridclash: rc {rc} {err}"); fail = 1
rc, err = run("clash-c", clash, "--ccv-test-first-wins")
if rc == 0:
    print("  PASS  control --ccv-test-first-wins lets gridclash through, so the check is live")
else:
    print(f"  FAIL  control --ccv-test-first-wins still refused: {err}"); fail = 1

peek = [grid("a", "gridtag", 32, 2, 3), grid("q", "gridpeek", 32, 2, 7, 3)]
rc, err = run("peek", peek)
if rc == 1 and "reads word" in err:
    print(f"  PASS  gridpeek over grid a's output is refused: {err.removeprefix('ccv-grid: ')[:90]}")
else:
    print(f"  FAIL  gridpeek: rc {rc} {err}"); fail = 1
rc, err = run("peek-c", peek, "--ccv-test-no-read-check")
if rc == 0:
    print("  PASS  control --ccv-test-no-read-check lets gridpeek through, so the check is live")
else:
    print(f"  FAIL  control --ccv-test-no-read-check still refused: {err}"); fail = 1
sys.exit(fail)
PY

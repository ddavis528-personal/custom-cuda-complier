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
#   a grid of test/kinfo/shared-bound.ll, 2 CTAs of 96 threads, takes its
#     256 bytes of .shared from the object's .ccv_kinfo (WA-25 (8)) and lists
#     F-SHARED at 256 for warp 2 of each CTA, none for warps 0 and 1
#     (ccv-sim -all-faults); shared_bytes 384 raises it and nothing faults;
#     shared_bytes 128, below the kernel's need, is refused;
#   each manifest gives every warp its context (WA-25 (12)), and grids.json
#     lists every store once, (grid, ctaid, warp, seq, addr, bytes, value)
#     (WA-25 (10));
#   a grid writing only the launch block's window leaves the grid's memory
#     empty: §5.2 makes that block CTA-private (WA-25 (9));
#   every fault in grid.json carries its grid's launch tag (O-90), and two
#     grids sharing a tag are refused;
#   a grid marked "expect": "launch_error threads" of 2048 threads is not run
#     and its manifest names the cause (WA-25 (15)); one that fits is refused.
# And it must refuse what would depend on the order a core dispatches in:
#   gridclash, two CTAs writing one word differently;
#   gridpeek, a grid reading the words another grid writes;
#   two grids whose code images overlap with different contents (WA-25 (9)).
#
# Controls, each of which must fail the check it controls:
#   --ccv-test-first-wins, which keeps one CTA's value where two differ, must
#     let gridclash through;
#   --ccv-test-no-read-check must let gridpeek through;
#   --ccv-test-no-image-check must let the overlapping grids through;
#   --ccv-test-no-tag-check must let two grids share a tag;
#   --ccv-test-no-kinfo, which drops kinfo's -shared-bytes, must lose warp 2's
#     F-SHARED.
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
    return {"name": name, "kernel": "g.bin", "object": "g.o", "threads": T, "ctas": N,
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
key = lambda k: next(l.split()[1] for l in lt if l.startswith(k + " "))
want_lt = ("shared", "barriers", "text_base", "launch_base")
if [l.split()[0] for l in lt if l.split()[0] in want_lt] != list(want_lt) \
        or key("text_base") != "0x1000" or key("launch_base") != "0x20000":
    print(f"  FAIL  grid a's launch.txt lacks {want_lt}: {lt}"); fail = 1
subprocess.run(["build/ccv-sim", f"{tmp}/g.bin", "-threads", key("threads"), "-cta", "-all-faults",
                "-ctaid", "9", "-shared-bytes", key("shared"), "-barriers", key("barriers"),
                "-oracle", f"{tmp}/re.jsonl", *args], capture_output=True)
same = open(f"{tmp}/re.2.jsonl").read() == open(f"{tmp}/ab/a/cta9/oracle.2.jsonl").read()
print(f"  {'PASS' if same else 'FAIL'}  grid a's launch.txt alone (shared, barriers, text_base, "
      "launch_base, args) reproduces CTA 9's warp 2 record exactly")
fail |= not same

g = json.load(open(f"{tmp}/ab/grids.json"))
ctx = all(w["context"] == w["warp_in_cta"] for n in ("a", "b")
          for w in json.load(open(f"{tmp}/ab/{n}/grid.json"))["warps"])
st = {(s[4], s[6]) for s in g["stores"]}
keys = {(s[0], s[1], s[2], s[3], s[4]) for s in g["stores"]}
ok = ctx and len(g["stores"]) == len(want) and st == set(want.items()) and len(keys) == len(want) \
    and all(s[5] == 4 for s in g["stores"])
print(f"  {'PASS' if ok else 'FAIL'}  every warp's context is recorded, and grids.json lists "
      f"each of the {len(want)} stores once with its grid, CTA, warp, seq, bytes and value")
fail |= not ok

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

rc, err = run("w2", [grid("l", "gridtag", 32, 2, 2)])
if rc or mem("w2"):
    print(f"  FAIL  the launch block's window: rc {rc} {err}, {len(mem('w2')) if not rc else '-'} words")
    fail = 1
else:
    print("  PASS  a grid writing only the launch block's window (2, CTA-private by §5.2) "
          "leaves the grid's memory empty")

def faults(tag, *flags, **extra):
    fg = {"name": "f", "kernel": "sb.bin", "object": "sb.o", "threads": 96, "ctas": 2, **extra}
    rc, err = run(tag, [fg], *flags)
    if rc:
        return rc, err
    m = json.load(open(f"{tmp}/{tag}/f/grid.json"))
    return m["shared"], {(w["ctaid"], w["warp_in_cta"]): (w["fault"] or {}).get("addr")
                         for w in m["warps"]}

none = {(c, w): None for c in range(2) for w in range(3)}
want_f = {**none, (0, 2): 256, (1, 2): 256}
got = faults("fault")
print(f"  {'PASS' if got == (256, want_f) else 'FAIL'}  a grid of shared-bound takes 256 .shared "
      "bytes from its .ccv_kinfo: F-SHARED at 256 for warp 2 of each CTA, none for warps 0 and 1"
      + ("" if got == (256, want_f) else f": {got}"))
fail |= got != (256, want_f)
got = faults("fault-up", shared_bytes=384)
print(f"  {'PASS' if got == (384, none) else 'FAIL'}  shared_bytes 384 raises the allocation "
      "and no warp faults" + ("" if got == (384, none) else f": {got}"))
fail |= got != (384, none)
rc, err = faults("fault-down", shared_bytes=128)
if rc == 1 and "may only raise" in err:
    print(f"  PASS  shared_bytes 128, below the kernel's need, is refused")
else:
    print(f"  FAIL  shared_bytes 128: {rc} {err}"); fail = 1
m = json.load(open(f"{tmp}/fault/f/grid.json"))
tagged = m["tag"] == 0 and all(w["fault"]["grid_tag"] == 0 for w in m["warps"] if w["fault"])
two = [{**grid("a", "gridtag", 32, 1, 3), "tag": 7},
       {"name": "f", "kernel": "sb.bin", "object": "sb.o", "threads": 96, "ctas": 1,
        "args": ["-code-base", "0x8000"], "tag": 0x9abc}]
rc, err = run("tags", two)
mf = json.load(open(f"{tmp}/tags/f/grid.json")) if rc == 0 else {"warps": []}
lt = open(f"{tmp}/tags/f/launch.txt").read() if rc == 0 else ""
tagged &= rc == 0 and [w["fault"]["grid_tag"] for w in mf["warps"] if w["fault"]] == [0x9abc] \
    and f"tag {0x9abc}" in lt.splitlines()
print(f"  {'PASS' if tagged else 'FAIL'}  every fault carries its grid's launch tag (O-90), "
      "the spec's or the grid's position, and launch.txt names it" + ("" if tagged else f": {rc} {err}"))
fail |= not tagged
dup = [{**grid("a", "gridtag", 32, 1, 3), "tag": 5}, {**grid("b", "gridtag", 32, 1, 5), "tag": 5}]
rc, err = run("dup", dup)
if rc == 1 and "share a launch tag" in err:
    print("  PASS  two grids sharing a launch tag are refused")
else:
    print(f"  FAIL  a shared launch tag: rc {rc} {err}"); fail = 1
rc, err = run("dup-c", dup, "--ccv-test-no-tag-check")
if rc == 0:
    print("  PASS  control --ccv-test-no-tag-check lets them through, so the check is live")
else:
    print(f"  FAIL  control --ccv-test-no-tag-check still refused: {err}"); fail = 1
got = faults("fault-c", "--ccv-test-no-kinfo")
if got[1] == want_f:
    print(f"  FAIL  control --ccv-test-no-kinfo still faults warp 2"); fail = 1
else:
    print("  PASS  control --ccv-test-no-kinfo loses warp 2's F-SHARED, so kinfo is what bounds it")

big = {"name": "big", "expect": "launch_error threads", "threads": 2048, "ctas": 1}
rc, err = run("lerr", [grid("a", "gridtag", 32, 1, 3), big])
m = json.load(open(f"{tmp}/lerr/big/grid.json")) if rc == 0 else {}
if rc or m.get("launch_error") != "threads" or m.get("warps") != [] or len(mem("lerr")) != 32:
    print(f"  FAIL  launch_error threads: rc {rc} {err} {m}"); fail = 1
else:
    print("  PASS  a 2048-thread grid marked launch_error threads is not run; its manifest names the cause")
rc, err = run("lerr-c", [{**big, "threads": 1024}])
if rc == 1 and "the launch fits" in err:
    print("  PASS  launch_error threads on a 1024-thread grid, which fits, is refused")
else:
    print(f"  FAIL  launch_error on a grid that fits: rc {rc} {err}"); fail = 1

over = [grid("a", "gridtag", 32, 1, 3),
        {"name": "f", "kernel": "sb.bin", "object": "sb.o", "threads": 32, "ctas": 1}]
rc, err = run("img", over)
if rc == 1 and "images overlap" in err:
    print(f"  PASS  two kernels at one text base are refused: {err.removeprefix('ccv-grid: ')[:80]}")
else:
    print(f"  FAIL  overlapping images: rc {rc} {err}"); fail = 1
rc, err = run("img-c", over, "--ccv-test-no-image-check")
if rc == 0:
    print("  PASS  control --ccv-test-no-image-check lets them through, so the check is live")
else:
    print(f"  FAIL  control --ccv-test-no-image-check still refused: {err}"); fail = 1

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

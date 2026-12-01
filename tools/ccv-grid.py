#!/usr/bin/env python3
"""ccv-grid: a grid's oracle, from one ccv-sim -cta run per CTA (WA-15 (1),
(2) and (7); WA's re:CP-87; WA-25 (8), (9), (10), (12), (15), CP-89).

ccv-sim runs one CTA. A grid is N of them, N free to exceed RAU's eight CTA
slots, and a run may hold several grids in flight, each with its own kernel,
thread count and launch. Every CTA of every grid runs from its grid's initial
memory, so the oracle is the same whatever order a core dispatches them in --
provided no CTA reads a .global word another CTA writes, and no two CTAs leave
the same word different. Either would make the result depend on that order,
and ccv-grid refuses it rather than pick one order's answer.

Input, a JSON spec:

  {"grids": [{"name": "a", "kernel": "kernel.bin", "object": "kernel.o",
              "threads": 96, "ctas": 12, "shared_bytes": 4096,
              "args": ["-entry", "0x40", "-code-base", "0x1000",
                       "-poke", "0x20018=256", ...]},
             {"name": "big", "expect": "launch_error threads", "threads": 2048,
              "ctas": 1}, ...]}

"object" is the kernel's object file: ccv-grid reads the entry's .ccv_kinfo
record (CP-85), writes its .shared bytes and barriers into launch.txt and
passes them to ccv-sim as -shared-bytes and -barriers, so a CTA faults at its
region's end as on the core (WA-25 (8)). "shared_bytes" may raise the .shared
allocation past the kernel's need, for over-size controls, never lower it.
"args" are ccv-sim's, as for one CTA, less those ccv-grid supplies: -threads,
-cta, -ctaid, -oracle, -all-faults, -shared-bytes and -barriers. -all-faults:
a fault ends its warp's context, not the CTA (§12.6), so every warp that faults
has a record and the others run on.

"tag" is the grid's launch tag, the host's name for the launch (O-90; default
the grid's position in the spec), unique among the run's grids. ccv-sim runs
one CTA and knows no grid, so ccv-grid stamps the tag onto each warp's fault
in grid.json as "grid_tag", beside the ctaid and warp_in_cta the record names.

"expect": "launch_error <cause>" marks a launch no core can admit (WA-25
(15)): ccv-sim is not run, and grid.json names the cause and holds no warps.
For the causes ccv-grid can judge -- threads (over 1024) and shared (over
128 KB) -- the grid must really be over; any other cause is taken as given.

Output, under -o DIR:

  DIR/<name>/launch.txt        the grid's launch: kernel, threads, warps, ctas,
                               shared, barriers, text_base, launch_base and its
                               ccv-sim arguments, a line each (WA-15 (7))
  DIR/<name>/cta<c>/oracle.jsonl, oracle.<w>.jsonl
                               ccv-sim's records, a file per warp (CP-30)
  DIR/<name>/grid.json         the manifest: per warp, its ctaid, its index in
                               the CTA, the hardware context its records assume
                               (§5.3, §5.9; WA-25 (12)), its threads, its record
                               file and its fault (WA-15 (2)); the grid's
                               text_base, launch_base and initial image ranges
                               (WA-25 (9)); the .global words it wrote
  DIR/grids.json               every grid's manifest path; the run's final
                               memory, the words written over all grids; and
                               every .global store, in each warp's program
                               order, as [grid, ctaid, warp_in_cta, seq, addr,
                               bytes, value] (WA-25 (10)), so a checker can
                               accept a killed warp's retired prefix

Each grid's records key a warp by (grid, ctaid, warp_in_cta), never its
context, which a core binds as timing allows (WA-25 (a)).

Two parts of .global belong to no grid and are left out of the final memory
and the order checks: each warp's context-private space (O-69's spill frames
and O-83's regions, at and past window local_base + CCV_LANE_CONTEXTS), and the
launch block's window, which §5.2 makes CTA-private at one fixed address, so
every CTA of every grid has its own. The grids' code and initial images do
share one memory: two grids whose images overlap with different contents are
refused, as two kernels at one text base would be (WA-25 (9)).

Exit status: 0, the oracle is written, faults or not (each warp's fault is in
grid.json); 1, a tool error, overlapping images, or an order-dependent grid,
which names the word and the CTAs.

Test controls, for tools/check-grid.sh:
  --ccv-test-no-read-check    skip the check that no CTA reads another's word
  --ccv-test-first-wins       keep the first CTA's value where two differ
  --ccv-test-no-image-check   skip the check that grids' images agree
  --ccv-test-no-kinfo         run without the kernel's -shared-bytes
  --ccv-test-no-tag-check     let two grids share a launch tag
"""
import argparse, json, os, shutil, struct, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SIM = os.path.join(ROOT, "build", "ccv-sim")
LAUNCH = 0x20000          # the launch block (§5.2; ccv-sim's kLaunchBase)
LAUNCH_WIN = range(LAUNCH, LAUNCH + 0x10000)
CODE_BASE = 0x1000        # ccv-sim's default -code-base
OWN = {"-threads", "-cta", "-ctaid", "-oracle", "-all-faults", "-shared-bytes",
       "-barriers"}
MAX_THREADS, MAX_SHARED = 1024, 128 * 1024


def die(msg):
    print(f"ccv-grid: {msg}", file=sys.stderr)
    sys.exit(1)


def opt(args, name, default):
    """The value ccv-sim would take for option name from args."""
    v = default
    for i, a in enumerate(args):
        if a == name and i + 1 < len(args):
            v = int(args[i + 1], 0)
        elif a.startswith(name + "="):
            v = int(a.split("=", 1)[1], 0)
    return v


def kinfo(obj, entry):
    """(.shared bytes, barriers) from obj's .ccv_kinfo entry for the kernel at
    .text offset entry (CP-85, version 1)."""
    out = obj + ".ccv-grid.kinfo"
    r = subprocess.run(["llvm-objcopy", "-O", "binary", "--only-section=.ccv_kinfo",
                        obj, out], capture_output=True, text=True)
    if r.returncode:
        die(f"{obj}: cannot read .ccv_kinfo: {r.stderr.strip()}")
    raw = open(out, "rb").read()
    os.remove(out)
    if len(raw) < 8:
        die(f"{obj} has no .ccv_kinfo")
    version, esize, n = struct.unpack_from("<HHI", raw)
    if version != 1 or esize != 12 or len(raw) != 8 + n * esize:
        die(f"{obj}'s .ccv_kinfo is not version 1 as written")
    for i in range(n):
        off, shared, bars = struct.unpack_from("<IIB", raw, 8 + i * esize)
        if off == entry:
            return shared, bars
    die(f"{obj}'s .ccv_kinfo has no kernel at .text offset {entry:#x}")


def private_floor(init_mem, args):
    """The first byte of context-private space: (local_base + CCV_LANE_CONTEXTS)
    << 16, from the launch block's word 24 as the run's pokes set it."""
    base = dict((a, v) for a, v in init_mem).get(LAUNCH + 24, 0)
    return (base + opt(args, "-lane-contexts", 4096)) << 16


def ranges(words):
    """Word addresses as [start, end) byte ranges."""
    out = []
    for w in sorted(words):
        if out and out[-1][1] == w:
            out[-1][1] = w + 4
        else:
            out.append([w, w + 4])
    return out


def pairs(args):
    """ccv-sim's arguments a line each: an option with its value, if it has one."""
    out = []
    for x in args:
        if out and out[-1].startswith("-") and " " not in out[-1] and not x.startswith("-"):
            out[-1] += " " + x
        else:
            out.append(x)
    return out


def run_cta(g, cta, d):
    os.makedirs(d, exist_ok=True)
    o = os.path.join(d, "oracle.jsonl")
    cmd = [SIM, g["kernel"], "-threads", str(g["threads"]), "-cta", "-all-faults",
           "-ctaid", str(cta), "-oracle", o, *g["sim"], *g.get("args", [])]
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode not in (0, 3):           # 3: a fault the ISA defines
        die(f"grid {g['name']} CTA {cta}: ccv-sim failed: "
            f"{(r.stderr or r.stdout).strip().splitlines()[:1]}")
    warps = (g["threads"] + 31) // 32
    files = [o] + [os.path.join(d, f"oracle.{w}.jsonl") for w in range(1, warps)]
    return [[json.loads(l) for l in open(f)] for f in files], files


def launch_error(g, gd):
    """WA-25 (15): a never-fit grid, named and not run."""
    cause = g["expect"].split(None, 1)[1].strip() if len(g["expect"].split()) > 1 else ""
    if not g["expect"].startswith("launch_error") or not cause:
        die(f"grid {g['name']}: expect must read 'launch_error <cause>'")
    over = {"threads": g["threads"] > MAX_THREADS,
            "shared": int(g.get("shared_bytes", 0)) > MAX_SHARED}
    if cause in over and not over[cause]:
        die(f"grid {g['name']}: expects launch_error {cause}, but the launch fits")
    os.makedirs(gd)
    manifest = {"grid": g["name"], "tag": g["tag"], "threads": g["threads"], "ctas": g["ctas"],
                "launch_error": cause, "warps": []}
    open(os.path.join(gd, "grid.json"), "w").write(json.dumps(manifest, indent=1) + "\n")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("spec")
    ap.add_argument("-o", required=True, dest="out")
    for c in ("no-read-check", "first-wins", "no-image-check", "no-kinfo", "no-tag-check"):
        ap.add_argument(f"--ccv-test-{c}", action="store_true")
    a = ap.parse_args()
    spec = json.load(open(a.spec))
    grids = spec.get("grids") or die("the spec has no grids")
    names = [g.get("name") for g in grids]
    if len(set(names)) != len(names) or not all(names):
        die("every grid needs a name of its own")
    here = os.path.dirname(os.path.abspath(a.spec))
    path = lambda p: p if os.path.isabs(p) else os.path.join(here, p)
    for i, g in enumerate(grids):
        g["tag"] = int(g.get("tag", i))
        if not 0 <= g["tag"] < 1 << 32:
            die(f"grid {g['name']}: tag must be a 32-bit unsigned value")
    tags = [g["tag"] for g in grids]
    if len(set(tags)) != len(tags) and not a.ccv_test_no_tag_check:
        die("two grids share a launch tag; a fault record could not say whose it is (O-90)")
    for g in grids:
        if not (1 <= int(g["threads"]) and int(g["ctas"]) >= 1):
            die(f"grid {g['name']}: threads and ctas must be at least 1")
        if "expect" in g:
            continue
        bad = [x for x in g.get("args", []) if x.split("=")[0] in OWN]
        if bad:
            die(f"grid {g['name']}: {bad[0]} is ccv-grid's to set")
        if "object" not in g:
            die(f"grid {g['name']}: the spec needs the kernel's object, for its .ccv_kinfo")
        g["given"] = g["kernel"]
        g["kernel"] = path(g["kernel"])
        args = g.get("args", [])
        need, g["barriers"] = kinfo(path(g["object"]), opt(args, "-entry", 0))
        g["shared"] = int(g.get("shared_bytes", need))
        if g["shared"] < need:
            die(f"grid {g['name']}: shared_bytes {g['shared']} is below the kernel's "
                f"need, {need}; it may only raise it")
        g["sim"] = ([] if a.ccv_test_no_kinfo else ["-shared-bytes", str(g["shared"])]) + \
            ["-barriers", str(g["barriers"])]
        g["text_base"] = opt(args, "-code-base", CODE_BASE)
    if os.path.exists(a.out):
        shutil.rmtree(a.out)
    os.makedirs(a.out)

    writes = {}     # word -> {(grid, cta): final value}
    reads = {}      # word -> set of (grid, cta)
    image = {}      # word -> (value, grid): every grid's code and initial memory
    stores = []
    summary = {"grids": [], "mem": [], "stores": stores}

    def place(word, value, gname):
        had = image.setdefault(word, (value, gname))
        if had[0] != value and not a.ccv_test_no_image_check:
            die(f"images overlap: word {word:#x} is {had[0]:#x} in grid {had[1]}'s "
                f"image and {value:#x} in grid {gname}'s")

    for g in grids:
        gd = os.path.join(a.out, g["name"])
        summary["grids"].append(os.path.join(g["name"], "grid.json"))
        if "expect" in g:
            launch_error(g, gd)
            continue
        warps = (g["threads"] + 31) // 32
        code = open(g["kernel"], "rb").read()
        code += b"\0" * (-len(code) % 4)
        for i in range(0, len(code), 4):
            place(g["text_base"] + i, struct.unpack_from("<I", code, i)[0], g["name"])
        manifest = {"grid": g["name"], "tag": g["tag"], "kernel": g["given"], "object": g["object"],
                    "threads": g["threads"], "warps_per_cta": warps, "ctas": g["ctas"],
                    "shared": g["shared"], "barriers": g["barriers"],
                    "text_base": g["text_base"], "text_bytes": len(code),
                    "launch_base": LAUNCH, "image": [], "args": g.get("args", []),
                    "warps": [], "mem": []}
        mine = {}
        for cta in range(g["ctas"]):
            cd = os.path.join(gd, f"cta{cta}")
            recs, files = run_cta(g, cta, cd)
            init_mem = recs[0][0]["init"]["mem"]
            floor = private_floor(init_mem, g.get("args", []))
            grids_own = lambda addr: addr < floor and addr not in LAUNCH_WIN
            if cta == 0:
                words = [w for w, v in init_mem if grids_own(w)]
                for w, v in init_mem:
                    if grids_own(w):
                        place(w, v, g["name"])
                manifest["image"] = ranges(words)
            wrote = set()
            for w, rs in enumerate(recs):
                init = rs[0]["init"]
                if init["ctaid"] != cta or init.get("warp_in_cta", 0) != w:
                    die(f"grid {g['name']} CTA {cta} warp {w}: its record says "
                        f"CTA {init['ctaid']} warp {init.get('warp_in_cta', 0)}")
                fault = next((r["fault"] for r in rs if "fault" in r), None)
                if fault is not None:            # O-90: the record names the grid too
                    fault = {**fault, "grid_tag": g["tag"]}
                lo = 32 * w
                manifest["warps"].append({
                    "ctaid": cta, "warp_in_cta": w,
                    "context": init.get("lane_context", w),
                    "threads": [lo, min(lo + 32, g["threads"])],
                    "record": os.path.relpath(files[w], gd), "fault": fault})
                for r in rs:
                    for m in r.get("mem", []) if "seq" in r else []:
                        if m["space"] != "global" or not grids_own(m["addr"]):
                            continue
                        word = m["addr"] & ~3
                        if m["w"]:
                            if "val" in m:
                                wrote.add(word)
                                stores.append([g["name"], cta, w, r["seq"], m["addr"],
                                               m["bytes"], m["val"]])
                        else:
                            reads.setdefault(word, set()).add((g["name"], cta))
            final = dict(map(tuple, recs[0][-1]["final"]["mem"]))
            for word in wrote:
                writes.setdefault(word, {})[(g["name"], cta)] = final[word]
                mine[word] = final[word]
        manifest["mem"] = sorted([w, v] for w, v in mine.items())
        open(os.path.join(gd, "grid.json"), "w").write(json.dumps(manifest, indent=1) + "\n")
        with open(os.path.join(gd, "launch.txt"), "w") as f:
            f.write(f"# {g['name']}: ccv-sim kernel.bin -threads {g['threads']} -cta -all-faults "
                    f"-ctaid <c>\n# -shared-bytes <shared> -barriers <barriers>, for c in "
                    f"0..{g['ctas'] - 1}, followed by the args below;\n# each CTA's records are "
                    "cta<c>/oracle.jsonl and oracle.<w>.jsonl (tools/ccv-grid.py).\n")
            f.write(f"kernel {g['given']}\nthreads {g['threads']}\nwarps {warps}\n"
                    f"ctas {g['ctas']}\ntag {g['tag']}\nshared {g['shared']}\nbarriers {g['barriers']}\n"
                    f"text_base {g['text_base']:#x}\nlaunch_base {LAUNCH:#x}\n")
            f.writelines(f"arg {x}\n" for x in pairs(g.get("args", [])))

    for word, by in sorted(writes.items()):
        vals = set(by.values())
        if len(vals) > 1 and not a.ccv_test_first_wins:
            who = ", ".join(f"{gn} CTA {c} leaves {v:#x}" for (gn, c), v in sorted(by.items()))
            die(f"order-dependent: word {word:#x} is written differently ({who})")
        if not a.ccv_test_no_read_check:
            for who in sorted(reads.get(word, ())):
                others = [k for k in by if k != who]
                if others:
                    die(f"order-dependent: {who[0]} CTA {who[1]} reads word {word:#x}, "
                        f"which {others[0][0]} CTA {others[0][1]} writes")
        summary["mem"].append([word, next(iter(by.values()))])
    open(os.path.join(a.out, "grids.json"), "w").write(json.dumps(summary, indent=1) + "\n")


if __name__ == "__main__":
    main()

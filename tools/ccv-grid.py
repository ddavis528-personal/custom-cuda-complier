#!/usr/bin/env python3
"""ccv-grid: a grid's oracle, from one ccv-sim -cta run per CTA (WA-15 (1),
(2) and (7); WA's re:CP-87).

ccv-sim runs one CTA. A grid is N of them, N free to exceed RAU's eight CTA
slots, and a run may hold several grids in flight, each with its own kernel,
thread count and launch. Every CTA of every grid runs from its grid's initial
memory, so the oracle is the same whatever order a core dispatches them in --
provided no CTA reads a .global word another CTA writes, and no two CTAs leave
the same word different. Either would make the result depend on that order,
and ccv-grid refuses it rather than pick one order's answer.

Input, a JSON spec:

  {"grids": [{"name": "a", "kernel": "kernel.bin", "threads": 96, "ctas": 12,
              "args": ["-entry", "0x40", "-poke", "0x20018=256", ...]}, ...]}

"args" are ccv-sim's, as for one CTA, less -threads, -cta, -ctaid, -oracle and
-all-faults, which ccv-grid supplies: a fault ends its warp's context, not the
CTA, so every warp that faults has a record, and the others run on. Output, under -o DIR:

  DIR/<name>/launch.txt        the grid's launch: kernel, threads, warps, ctas
                               and its ccv-sim arguments, a line each (WA-15 (7))
  DIR/<name>/cta<c>/oracle.jsonl, oracle.<w>.jsonl
                               ccv-sim's records, a file per warp (CP-30)
  DIR/<name>/grid.json         the manifest: per warp, its ctaid, its index in
                               the CTA, its threads and its record file, and
                               its fault if it raised one (WA-15 (2)); and the
                               .global words the grid wrote, with their values
  DIR/grids.json               every grid's manifest path, and the run's final
                               memory: the words written, over all grids

The final memory is .global outside each warp's context-private space (O-69's
spill frames and O-83's regions, at and past window local_base +
CCV_LANE_CONTEXTS), which belongs to a hardware context, not to the grid, and
is in each warp's own records. Exit status: 0, the oracle is written; 1, a
tool error or an order-dependent grid, which names the word and the CTAs.

Test controls, for tools/check-grid.sh:
  --ccv-test-no-read-check    skip the check that no CTA reads another's word
  --ccv-test-first-wins       keep the first CTA's value where two differ
"""
import argparse, json, os, shutil, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SIM = os.path.join(ROOT, "build", "ccv-sim")
LAUNCH = 0x20000          # the launch block (ccv-sim's kLaunchBase)
OWN = {"-threads", "-cta", "-ctaid", "-oracle", "-all-faults"}


def die(msg):
    print(f"ccv-grid: {msg}", file=sys.stderr)
    sys.exit(1)


def private_floor(init_mem, args):
    """The first byte of context-private space: (local_base + CCV_LANE_CONTEXTS)
    << 16, from the launch block's word 24 as the run's pokes set it."""
    base = dict((a, v) for a, v in init_mem).get(LAUNCH + 24, 0)
    contexts = 4096
    for i, a in enumerate(args):
        if a.startswith("-lane-contexts"):
            contexts = int(a.split("=", 1)[1] if "=" in a else args[i + 1], 0)
    return (base + contexts) << 16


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
    # -all-faults: a fault ends its warp's context, not the CTA (§12.6), so
    # every warp that faults has its record (WA-15 (3)).
    cmd = [SIM, g["kernel"], "-threads", str(g["threads"]), "-cta", "-all-faults",
           "-ctaid", str(cta), "-oracle", o, *g.get("args", [])]
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode not in (0, 3):           # 3: a fault the ISA defines
        die(f"grid {g['name']} CTA {cta}: ccv-sim failed: "
            f"{(r.stderr or r.stdout).strip().splitlines()[:1]}")
    warps = (g["threads"] + 31) // 32
    files = [o] + [os.path.join(d, f"oracle.{w}.jsonl") for w in range(1, warps)]
    return [[json.loads(l) for l in open(f)] for f in files], files


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("spec")
    ap.add_argument("-o", required=True, dest="out")
    ap.add_argument("--ccv-test-no-read-check", action="store_true")
    ap.add_argument("--ccv-test-first-wins", action="store_true")
    a = ap.parse_args()
    spec = json.load(open(a.spec))
    grids = spec.get("grids") or die("the spec has no grids")
    names = [g.get("name") for g in grids]
    if len(set(names)) != len(names) or not all(names):
        die("every grid needs a name of its own")
    for g in grids:
        bad = [x for x in g.get("args", []) if x.split("=")[0] in OWN]
        if bad:
            die(f"grid {g['name']}: {bad[0]} is ccv-grid's to set")
        if not (1 <= int(g["threads"]) and int(g["ctas"]) >= 1):
            die(f"grid {g['name']}: threads and ctas must be at least 1")
        g["given"] = g["kernel"]
        g["kernel"] = os.path.abspath(os.path.join(os.path.dirname(a.spec), g["kernel"])) \
            if not os.path.isabs(g["kernel"]) else g["kernel"]
    if os.path.exists(a.out):
        shutil.rmtree(a.out)
    os.makedirs(a.out)

    writes = {}     # word -> {(grid, cta): final value}
    reads = {}      # word -> set of (grid, cta)
    summary = {"grids": [], "mem": []}
    for g in grids:
        gd = os.path.join(a.out, g["name"])
        warps = (g["threads"] + 31) // 32
        manifest = {"grid": g["name"], "kernel": g["given"], "threads": g["threads"],
                    "warps_per_cta": warps, "ctas": g["ctas"], "args": g.get("args", []),
                    "warps": [], "mem": []}
        mine = {}
        for cta in range(g["ctas"]):
            cd = os.path.join(gd, f"cta{cta}")
            recs, files = run_cta(g, cta, cd)
            floor = private_floor(recs[0][0]["init"]["mem"], g.get("args", []))
            shared = lambda addr: addr < floor
            wrote = set()
            for w, rs in enumerate(recs):
                init = rs[0]["init"]
                if init["ctaid"] != cta or init.get("warp_in_cta", 0) != w:
                    die(f"grid {g['name']} CTA {cta} warp {w}: its record says "
                        f"CTA {init['ctaid']} warp {init.get('warp_in_cta', 0)}")
                fault = next((r["fault"] for r in rs if "fault" in r), None)
                lo = 32 * w
                manifest["warps"].append({
                    "ctaid": cta, "warp_in_cta": w,
                    "threads": [lo, min(lo + 32, g["threads"])],
                    "record": os.path.relpath(files[w], gd), "fault": fault})
                for r in rs:
                    for m in r.get("mem", []) if "seq" in r else []:
                        if m["space"] != "global" or not shared(m["addr"]):
                            continue
                        word = m["addr"] & ~3
                        if m["w"]:
                            if "val" in m:
                                wrote.add(word)
                        else:
                            reads.setdefault(word, set()).add((g["name"], cta))
            final = dict(map(tuple, recs[0][-1]["final"]["mem"]))
            for word in wrote:
                writes.setdefault(word, {})[(g["name"], cta)] = final[word]
                mine[word] = final[word]
        manifest["mem"] = sorted([w, v] for w, v in mine.items())
        open(os.path.join(gd, "grid.json"), "w").write(json.dumps(manifest, indent=1) + "\n")
        with open(os.path.join(gd, "launch.txt"), "w") as f:
            f.write(f"# {g['name']}: ccv-sim kernel.bin -threads {g['threads']} -cta -all-faults -ctaid <c>,\n"
                    f"# for c in 0..{g['ctas'] - 1}, followed by the args below; each CTA's\n"
                    "# records are cta<c>/oracle.jsonl and oracle.<w>.jsonl (tools/ccv-grid.py).\n")
            f.write(f"kernel {g['given']}\nthreads {g['threads']}\nwarps {warps}\n"
                    f"ctas {g['ctas']}\n")
            f.writelines(f"arg {x}\n" for x in pairs(g.get("args", [])))
        summary["grids"].append(os.path.join(g["name"], "grid.json"))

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

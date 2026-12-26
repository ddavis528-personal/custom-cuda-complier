#!/usr/bin/env python3
"""
PF-73, AR 623: the reconvergence layout invariant, per kernel.

Reads two layout logs from tools/export-kernels.py --layout-log, one from the
default export and one from the base export (-ccv-opt-base, layout off), each
line a function:

  <compile> ccv-layout: <function> branches=N region-bad=N loops=N
            exit-bad=N exit-back=N latch-bad=N nest-bad=N moved|kept|off

llvm/CCV/CCVReconvLayout.cpp defines the counts: region-bad, branches whose
post-dominator sits below a block of their region; exit-bad, loop exits that
sit above a block of their loop; latch-bad, loops with more than one latch or
whose latch is not their highest block (FA rev 235); nest-bad, machine loops
whose latches close more than one loop of the IR's nest (an outer loop's
header folded into an inner one's, CP-126).

  - Every function of the default export must have all four at 0.
  - Control: the base export, compiled from the same sources without the pass,
    must show violations, in pathtrace-prod's kernel among others, or this
    check could not tell a layout that holds from one it never measured.

Usage: check-layout.py <default-log> <base-log>
"""
import re, sys

LINE = re.compile(r"^(\S+) ccv-layout: (\S+) branches=(\d+) region-bad=(\d+) "
                  r"loops=(\d+) exit-bad=(\d+) exit-back=(\d+) latch-bad=(\d+) "
                  r"nest-bad=(\d+) (moved|kept|off)$")


def read(path):
    rows = []
    for line in open(path):
        m = LINE.match(line.rstrip("\n"))
        if not m:
            sys.exit(f"check-layout: {path}: not a layout line: {line!r}")
        c, f, br, rb, lp, eb, ebk, lb, nb, st = m.groups()
        rows.append((c, f, int(br), int(rb), int(lp), int(eb), int(ebk), st, int(lb),
                     int(nb)))
    if not rows:
        sys.exit(f"check-layout: {path} holds no layout lines")
    return rows


def main():
    opt, base = read(sys.argv[1]), read(sys.argv[2])
    bad = 0
    for c, f, br, rb, lp, eb, ebk, st, lb, nb in opt:
        if st == "off":
            print(f"  FAIL  {c} {f}: the layout pass is off in the default export")
            bad = 1
        elif rb or eb or lb or nb:
            print(f"  FAIL  {c} {f}: {rb} of {br} branches' post-dominators and "
                  f"{eb} loop exits sit above their regions, {lb} of {lp} "
                  f"loops lack one latch at their top, and {nb} close more than "
                  f"one source loop ({st})")
            bad = 1
    branches = sum(r[2] for r in opt)
    loops = sum(r[4] for r in opt)
    comps = len({r[0] for r in opt})
    if not bad:
        print(f"  PASS  {len(opt)} functions in {comps} compiles: every one of "
              f"{branches} branches' post-dominators and {loops} loops' exits "
              f"sits above its region, and each loop has one latch at its top "
              f"and closes one source loop")

    if any(r[7] != "off" for r in base):
        print("  FAIL  control: the base export ran the layout pass")
        bad = 1
    viol = [r for r in base if r[3] or r[5] or r[8]]
    pt = [r for r in viol if "pathtrace_prod" in r[1]]
    if not viol or not pt:
        print("  FAIL  control: without the pass the check finds no violation "
              f"({len(viol)} functions, {len(pt)} in pathtrace-prod's kernel)")
        bad = 1
    else:
        print(f"  PASS  control: without the pass, {len(viol)} functions violate it "
              f"({sum(r[3] for r in viol)} regions, {sum(r[5] for r in viol)} "
              f"loop exits, {sum(r[8] for r in viol)} latches), pathtrace-prod's "
              "among them")
    if not any(r[8] for r in base):
        print("  FAIL  control: without the pass no loop has two latches, so the "
              "latch half of the check is untested")
        bad = 1
    nest = [r for r in base if r[9]]
    if not any("pathtrace_prod" in r[1] for r in nest):
        print("  FAIL  control: without the pass no loop of pathtrace-prod's "
              "kernel closes two source loops, so the nest half of the check is "
              "untested")
        bad = 1
    else:
        print(f"  PASS  control: without the pass, {sum(r[9] for r in nest)} "
              f"loops in {len(nest)} functions close more than one source loop, "
              "pathtrace-prod's among them")
    return bad


if __name__ == "__main__":
    sys.exit(main())

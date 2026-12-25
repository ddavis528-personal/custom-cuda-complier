#!/usr/bin/env python3
"""
PF-73, AR 623: the reconvergence layout invariant, per kernel.

Reads two layout logs from tools/export-kernels.py --layout-log, one from the
default export and one from the base export (-ccv-opt-base, layout off), each
line a function:

  <compile> ccv-layout: <function> branches=N region-bad=N loops=N
            exit-bad=N exit-back=N moved|kept|off

llvm/CCV/CCVReconvLayout.cpp defines the counts: region-bad, branches whose
post-dominator sits below a block of their region; exit-bad, loop exits that
sit above a block of their loop.

  - Every function of the default export must have both at 0.
  - Control: the base export, compiled from the same sources without the pass,
    must show violations, in pathtrace-prod's kernel among others, or this
    check could not tell a layout that holds from one it never measured.

Usage: check-layout.py <default-log> <base-log>
"""
import re, sys

LINE = re.compile(r"^(\S+) ccv-layout: (\S+) branches=(\d+) region-bad=(\d+) "
                  r"loops=(\d+) exit-bad=(\d+) exit-back=(\d+) (moved|kept|off)$")


def read(path):
    rows = []
    for line in open(path):
        m = LINE.match(line.rstrip("\n"))
        if not m:
            sys.exit(f"check-layout: {path}: not a layout line: {line!r}")
        c, f, br, rb, lp, eb, ebk, st = m.groups()
        rows.append((c, f, int(br), int(rb), int(lp), int(eb), int(ebk), st))
    if not rows:
        sys.exit(f"check-layout: {path} holds no layout lines")
    return rows


def main():
    opt, base = read(sys.argv[1]), read(sys.argv[2])
    bad = 0
    for c, f, br, rb, lp, eb, ebk, st in opt:
        if st == "off":
            print(f"  FAIL  {c} {f}: the layout pass is off in the default export")
            bad = 1
        elif rb or eb:
            print(f"  FAIL  {c} {f}: {rb} of {br} branches' post-dominators and "
                  f"{eb} loop exits sit above their regions ({st})")
            bad = 1
    branches = sum(r[2] for r in opt)
    loops = sum(r[4] for r in opt)
    comps = len({r[0] for r in opt})
    if not bad:
        print(f"  PASS  {len(opt)} functions in {comps} compiles: every one of "
              f"{branches} branches' post-dominators and {loops} loops' exits "
              f"sits above its region")

    if any(r[7] != "off" for r in base):
        print("  FAIL  control: the base export ran the layout pass")
        bad = 1
    viol = [r for r in base if r[3] or r[5]]
    pt = [r for r in viol if "pathtrace_prod" in r[1]]
    if not viol or not pt:
        print("  FAIL  control: without the pass the check finds no violation "
              f"({len(viol)} functions, {len(pt)} in pathtrace-prod's kernel)")
        bad = 1
    else:
        print(f"  PASS  control: without the pass, {len(viol)} functions violate it "
              f"({sum(r[3] for r in viol)} regions, {sum(r[5] for r in viol)} "
              "loop exits), pathtrace-prod's among them")
    return bad


if __name__ == "__main__":
    sys.exit(main())

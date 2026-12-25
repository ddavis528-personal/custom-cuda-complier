#!/usr/bin/env python3
"""
PF-73 (AR 619 (c)): the -base twins are the code before PF-73, byte for byte.

AR asked that each PF-73 optimization ship with the current form kept as an
export beside the optimized one, so the two can be compared. The base set is
export-kernels.py --base, every PF-73 flag off (-ccv-opt-base). This checks
that every kernel.bin in it is the image the release before PF-73 (6c7179e,
source 358bd86) shipped, from tools/pf73-base.sha256: the same kernels, none
missing and none extra, each the same bytes. A change that moves a base image
is not PF-73's, and updating the list says so in its commit.

With --strip REF, a file of the base set that is byte-identical to the same
path under REF (the optimized set) and is an input, not the kernel or its
launch, is deleted, so the release carries each input once; the base set's
README says where they are.

Usage: check-base-twins.py <base-dir> [--strip <opt-dir>]
"""
import filecmp, hashlib, os, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KEEP = {"kernel.s", "kernel.bin", "kernel.o", "launch.txt", "ops.txt", "grid-spec.json"}


def main():
    a = sys.argv[1:]
    base = a[0]
    ref = a[2] if len(a) > 2 and a[1] == "--strip" else None
    want = {}
    for line in open(os.path.join(ROOT, "tools/pf73-base.sha256")):
        h, p = line.split()
        want[p] = h
    got = {}
    for d, _, fs in os.walk(base):
        for f in fs:
            if f == "kernel.bin":
                p = os.path.relpath(os.path.join(d, f), base)
                got[p] = hashlib.sha256(open(os.path.join(d, f), "rb").read()).hexdigest()
    bad = [f"{p}: missing" for p in sorted(set(want) - set(got))]
    bad += [f"{p}: not in tools/pf73-base.sha256" for p in sorted(set(got) - set(want))]
    bad += [f"{p}: differs from the image before PF-73" for p in sorted(set(got) & set(want))
            if got[p] != want[p]]
    for b in bad:
        print("  FAIL  base twin " + b)
    if bad:
        return 1
    print(f"  ok    {len(got)} base twins, each the image before PF-73 byte for byte")
    if ref:
        n = 0
        for d, _, fs in os.walk(base):
            for f in fs:
                p = os.path.join(d, f)
                q = os.path.join(ref, os.path.relpath(p, base))
                if f not in KEEP and os.path.isfile(q) and filecmp.cmp(p, q, shallow=False):
                    os.remove(p)
                    n += 1
        with open(os.path.join(base, "README.md"), "w") as fh:
            fh.write(
                "# Base twins (PF-73, AR 619 (c))\n\n"
                "Each kernel as the compiler built it before PF-73's optimizations\n"
                "(`ccv-llc -ccv-opt-base`), byte for byte the images of release 6c7179e,\n"
                "beside the optimized set in `../kernels/`, so the two can be compared.\n"
                "Inputs a launch.txt loads that are the same in both sets are kept\n"
                f"once, in `../kernels/<kernel>/` ({n} files); run a base kernel with its\n"
                "own kernel.bin and launch.txt and the inputs from there.\n")
    return 0


sys.exit(main())

#!/usr/bin/env python3
"""
PF-73 (5) (AR 647; FA rev 273): keep, of an export set built with one
optimization on, only the kernels it changes, beside the default set.

make-release.sh builds export-kernels.py --ifcvt into release/kernels-ifcvt/.
Most kernels have no branch if-conversion takes, and their images are the
default set's byte for byte; this deletes each such kernel's directory. In
each kernel kept, a file that is an input (not the kernel, its launch or its
opcode counts) and is byte-identical to the same path in the default set is
deleted too, so the release carries each input once; the README written here
lists what was kept and says where the inputs are.

It fails if no kernel changed: the set would be empty, and a pass that
converts nothing in any export is not the one the set was asked for.

Usage: strip-twins.py <set-dir> <default-dir> <flag> <what> [--no-asm]

--no-asm deletes each kept kernel's kernel.s, to keep release/ under its
cap (PF-73 (4)'s sets, CP-138); tools/ccv-dis.py disassembles kernel.bin.
"""
import filecmp, os, shutil, sys

KEEP = {"kernel.s", "kernel.bin", "kernel.o", "launch.txt", "ops.txt", "grid-spec.json"}


def main():
    tw, ref, flag, what = sys.argv[1:5]
    no_asm = sys.argv[5:] == ["--no-asm"]
    kept, dropped, inputs = [], 0, 0
    for k in sorted(os.listdir(tw)):
        d, r = os.path.join(tw, k), os.path.join(ref, k)
        if not os.path.isdir(d):
            continue
        b, rb = os.path.join(d, "kernel.bin"), os.path.join(r, "kernel.bin")
        if not os.path.isfile(rb):
            print(f"  FAIL  {k}: not in {ref}")
            return 1
        if filecmp.cmp(b, rb, shallow=False):
            shutil.rmtree(d)
            dropped += 1
            continue
        kept.append(k)
        if no_asm:
            os.remove(os.path.join(d, "kernel.s"))
        for dd, _, fs in os.walk(d):
            for f in fs:
                p = os.path.join(dd, f)
                q = os.path.join(r, os.path.relpath(p, d))
                if f not in KEEP and os.path.isfile(q) and filecmp.cmp(p, q, shallow=False):
                    os.remove(p)
                    inputs += 1
    if not kept:
        print(f"  FAIL  {flag}: no kernel differs from {ref}")
        return 1
    with open(os.path.join(tw, "README.md"), "w") as fh:
        fh.write(f"# {what} (`ccv-llc {flag}`)\n\n"
                 f"The kernels whose image `{flag}` changes, each compiled with it and\n"
                 "its launch checked against the same reference as the default set in\n"
                 f"`../kernels/`. The other {dropped} kernels are the default set's images\n"
                 "byte for byte and are not repeated. Inputs a launch.txt loads that are\n"
                 f"the same in both sets are kept once, in `../kernels/<kernel>/` ({inputs}\n"
                 "files); run a kernel here with its own kernel.bin and launch.txt and the\n"
                 "inputs from there.\n\n"
                 + ("Each kernel.s is left out to keep release/ under its size cap;\n"
                    "`tools/ccv-dis.py` disassembles kernel.bin.\n\n" if no_asm else "")
                 + "".join(f"- `{k}`\n" for k in kept))
    print(f"  ok    {flag}: {len(kept)} kernels changed, {dropped} identical dropped, {inputs} inputs shared")
    return 0


sys.exit(main())

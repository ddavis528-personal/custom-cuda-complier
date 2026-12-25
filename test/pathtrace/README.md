# The BVH path tracer (AR 608 (3))

A performance workload whose threads diverge: a smallpt-class path tracer over
a bounding-volume hierarchy. Daniel (DA 164): the 97% rule applies to
performance workloads, measured over each one's warm region; this is the first
added beyond CoreMark (CP-117 (b)).

- `gen-scene.py` writes `scene_data.h`: 64 spheres from a fixed LCG (sphere 0
  is the light; the rest diffuse, mirror or glass) and their BVH (median
  split, depth-first, a leaf of at most 2), as hex floats in module data.
  `tools/check-pathtrace.sh` fails if the two differ.
- `pathtrace.h` is the renderer, shared by the device (`kernel.cu`) and the
  host (`host.c`): wang-hash and xorshift32 random numbers, slab-tested boxes
  with a 24-deep stack, a box of walls, depth 8, Russian roulette from depth 3.
  No recursion, no doubles, no libc.
- `kernel.cu`: `pathtrace(acc, visits, w, h, spp)`. Thread t renders pixels
  t, t+T, ..., one sample of every pixel per pass (sample-major), adding three
  float sums per pixel to `acc`, and writes the BVH nodes it visited to
  `visits[t]`.
- `host.c w h spp threads` prints what the kernel must write, bit for bit:
  each pixel's three sums as hex words, then `v N` a thread. Build it with
  `-ffp-contract=off -fno-math-errno`, as the kernel is compiled with
  `-ffp-contract=off`.

Every lane takes its own path through the BVH, its own bounce count and its
own materials, so the warp diverges throughout: on 32 lanes ccv-sim reports a
SIMT efficiency near 17%.

## Warm region

The loop is sample-major and each sample's seed depends only on the pixel and
the sample index, so the first pass is the same at any sample count. `render`
runs the first pass apart from the loop over samples 2..spp (`pass` inlined
twice), so that loop's first instruction issues only once sample 1 is done:
it is the warm boundary, FA's F17 (8). `tools/export-kernels.py` finds it as
the first pc where the 1-spp and 4-spp runs part (`warm_scan`), checks it never
issues in the 1-spp run, and writes it to `pathtrace`'s launch.txt as
`warm <record pc>` with the warm region's control records (82,632 from 0x4ac6
at this build; F17 (8) needs 20,000, and the export fails under that).
`pathtrace-spp1` (the same image and launch at 1 spp) is the cold region alone,
so the difference of the two runs cross-checks it.

## Checks

`tools/check-pathtrace.sh`, in `tools/verify.sh`. Controls: `-ccv-test-pred-
slot-sharing` (F-228) and `-ccv-test-fp-unsigned-cc` (F-227), each of which
the tracer found.

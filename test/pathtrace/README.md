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
`warm <record pc>` with the warm region's control records (75,488 from 0x4af6
at this build; F17 (8) needs 20,000, and the export fails under that).
`pathtrace-spp1` (the same image and launch at 1 spp) is the cold region alone,
so the difference of the two runs cross-checks it.

## The production form (AR 612)

`kernel-prod.cu` defines `PT_PROD` and compiles the same `pathtrace.h` into
`pathtrace_prod(acc, visits, w, h, spp)`, the tracer as a production renderer
would write it (Daniel, DA 167: the 97% binds for realistic performance
workloads). What changed from CP-118's port:

- **The box test is branch-free.** `o * inv` is computed once a ray; each slab
  is one `fmaf(b, inv, -o*inv)` per bound and a min and a max, the entry
  clamped by 0 and the exit by the ray's best t. It compiles to `fmin`/`fmax`
  (F-232), no branches. CP-118's test swapped each slab's bounds on a compare.
- **The traversal is Aila-Laine's while-while loop.** A sentinel on the
  stack; an inner loop over inner nodes that tests both children, descends
  into the nearer hit and pushes the farther; then a leaf loop over the
  spheres. CP-118's loop popped one node a step, tested it and pushed both
  children unordered. Nearer-first visits about 40% fewer nodes.
- **Warps take tiles.** Warp k renders 8 x 4 pixel tiles k, k + warps, ...
  (lane l at (l mod 8, l / 8) in its tile), so a warp's rays are coherent, as
  a production launch maps them; CP-118 gave thread t pixels t, t + T, ....
  `w` must be a multiple of 8, `h` of 4 and the threads of 32.
- **If-conversion is the compiler's own:** clang -O2's SimplifyCFG makes
  selects where it would anyway, and nothing was if-converted for the sake of
  a branch. CCV has no machine-level if-conversion of short branches (as
  ptxas's predication would do), and none was added.
- **Two shapes from one image:** `pathtrace-prod` (one warp, 16x16) and
  `pathtrace-prod-mw` (a CTA of four warps, 32x32, `-cta`), both at 4 spp, so
  each warp renders 256 pixels in both. The sample loop and its warm boundary
  are as above: `warm` is the first record pc of the loop over samples 2..spp;
  the multi-warp form counts each warp's control records from its own first
  issue there and checks no warp issues it at 1 spp.

`host.c` built with `-DPT_PROD` is its reference. SIMT efficiency on one
warp at 4 spp is 11.2%, against CP-118's 16.8%; the production form with
CP-118's strided pixels (measured, not exported) is 13.6%, so most of the drop
is the while-while loops, whose trip counts differ lane to lane, and not the
tiles. It issues more groups (4.04M against 3.05M) for fewer node visits.

**The predicated twin (AR 621, FA rev 227).** With `-DPT_PRED` as well, the
inner-node step pushes, descends and pops with no branch of its own: the
farther child is stored at `sp`, the first free slot, every time and kept
(`sp += 1`) only when both children are hit; a miss of both pops (`sp -= 1`),
and the slot at the new `sp` is read every time (the stack has one slot spare
for the read when nothing pops). The descent is one flag, right when only it
is hit or both are and it is nearer, so each pick is a single select: a nested
`?:` comes out of clang -O2 as branches, with the pop's load sunk into one of
them. Exported as `pathtrace-prod-pred` and `pathtrace-prod-pred-mw`, the same
shapes and warm boundary; `host.c -DPT_PROD -DPT_PRED` must print exactly what
`-DPT_PROD` does, so the twin renders the same image from the same visits. It
has no `--base` form. At 548a464's layout and 33c866c's nest separation: warm
control records 48,305 to 28,118 on one warp (-42%) and 187,742 to 109,695 on
four (-42%); issue groups 1.741M to 1.724M (-1.0%) and 6.692M to 6.661M
(-0.5%).

## Checks

`tools/check-pathtrace.sh`, in `tools/verify.sh`. Controls: `-ccv-test-pred-
slot-sharing` (F-228) and `-ccv-test-fp-unsigned-cc` (F-227), each of which
the tracer found, and `-ccv-test-fminmax-libcall` (F-232), which the
production form found. The production form runs on one warp and on a CTA of
two, bit-exact with `host.c -DPT_PROD`.

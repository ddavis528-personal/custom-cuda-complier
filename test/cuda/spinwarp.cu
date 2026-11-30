// WA-16 (3): forward progress across warps, the control RAU's fallback
// demotion is checked with. One CTA of eight warps. Warp 7 does its own work
// and then sets a .global flag; every other warp waits for that flag, warp 0
// at once and warps 1 to 6 after computing in registers. None of warps 0 to 6
// touches memory but the flag, so none would yield on an MLC miss or a
// barrier, and none can finish before warp 7 has run. On a core where four
// warps hold tier 1, warp 7 queued behind four of them is never issued
// without a fallback demotion: they spin forever and the run hits its cycle
// cap. With one, warp 7 runs and sets the flag, and every warp finishes.
// Warps wait on the flag alone, so no ordering between one warp's .global
// stores is assumed.
//
// out[t], for t in warps 1 to 7, is that thread's LCG after its iterations;
// for warp 0's lanes it is 1 if its spin loop saw the flag clear at least
// once, so a run where warp 7 had already finished does not pass for a wait.
#include "portable.h"

#define LCG(x) ((x) * 1664525u + 1013904223u)

__global__ void spinwarp(volatile int *flag, int *out) {
  unsigned t = TID_X, w = t >> 5;
  unsigned x = t, n = w == 0 ? 0 : w == 7 ? 64 : 256 * w;
  for (unsigned i = 0; i < n; ++i)
    x = LCG(x);
  if (w == 7) {
    out[t] = int(x);
    *flag = 1;
    return;
  }
  unsigned spins = 0;
  while (*flag == 0)
    ++spins;
  out[t] = w == 0 ? int(spins > 0) : int(x);
}

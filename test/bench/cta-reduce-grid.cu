// test/cuda/cta-reduce.cu over a grid (AR 656, TI-1058): CTA c reduces
// in[128 c ...] into out[128 c ...], its pointers from %ctaid, so every CTA
// reads one launch block. Four warps: a Collatz step count a thread, summed
// through .shared with a barrier a level.
#include "portable.h"

__global__ void cta_reduce(const unsigned *ALIGNED in, unsigned *ALIGNED out) {
  __shared__ unsigned s[128];
  int t = TID_X, g = CTAID_X * 128 + t;
  unsigned v = in[g], steps = 0;
  while (v > 1) {
    v = v & 1 ? 3 * v + 1 : v >> 1;
    ++steps;
  }
  s[t] = steps;
  __syncthreads();
  for (int k = 64; k > 0; k >>= 1) {
    if (t < k)
      s[t] += s[t + k];
    __syncthreads();
  }
  out[g] = s[0] + (unsigned)t;
}

// A 256-bin histogram (AR 656, PF-76's bench set): each CTA counts its chunk
// into .shared with atom.add, then merges its bins into the global histogram
// with atom.add, the privatised form every GPU programming guide gives.
#include "portable.h"

#define BINS 256

__global__ void histogram(unsigned *ALIGNED hist, const unsigned *ALIGNED in,
                          int chunk) {
  __shared__ unsigned sh[BINS];
  for (int b = TID_X; b < BINS; b += NTID_X)
    sh[b] = 0;
  SYNC();
  int end = (CTAID_X + 1) * chunk;
  for (int i = CTAID_X * chunk + TID_X; i < end; i += NTID_X)
    __atomic_fetch_add(&sh[in[i] & (BINS - 1)], 1u, __ATOMIC_RELAXED);
  SYNC();
  for (int b = TID_X; b < BINS; b += NTID_X)
    if (sh[b])
      __atomic_fetch_add(&hist[b], sh[b], __ATOMIC_RELAXED);
}

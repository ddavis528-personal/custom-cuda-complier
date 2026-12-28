// A 256-bin histogram (AR 656, PF-76's bench set): each CTA counts its chunk
// into .shared with atom.add, then stores its bins as a partial histogram at
// hist + 256 * ctaid, the privatised form's first pass; a second pass (or the
// host) sums the partials. No atomic crosses CTAs, so each CTA's result is its
// own (TI-1058: the skeleton checks each CTA alone).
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
    hist[CTAID_X * BINS + b] = sh[b];
}

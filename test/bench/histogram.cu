// A 256-bin histogram (AR 656, PF-76's bench set): each warp counts its share
// of the CTA's chunk into its own .shared sub-histogram with atom.add, then the
// CTA sums the warps' sub-histograms and stores the result as a partial
// histogram at hist + 256 * ctaid, the privatised form's first pass; a second
// pass (or the host) sums the partials. No atomic crosses CTAs, so each CTA's
// result is its own (TI-1058: the skeleton checks each CTA alone), and none
// crosses warps (TI-1063): every atomic returns its old value (the ISA has no
// non-returning form and no zero register, O-43), and within one warp the
// lanes' order on a word is fixed, so those values do not depend on how the
// warps interleave. Up to MAXW warps a CTA.
#include "portable.h"

#define BINS 256
#define MAXW 4

__global__ void histogram(unsigned *ALIGNED hist, const unsigned *ALIGNED in,
                          int chunk) {
  __shared__ unsigned sh[MAXW][BINS];
  int warps = NTID_X >> 5;
  for (int b = TID_X; b < MAXW * BINS; b += NTID_X)
    sh[0][b] = 0;
  SYNC();
  unsigned *mine = sh[TID_X >> 5];
  int end = (CTAID_X + 1) * chunk;
  for (int i = CTAID_X * chunk + TID_X; i < end; i += NTID_X)
    __atomic_fetch_add(&mine[in[i] & (BINS - 1)], 1u, __ATOMIC_RELAXED);
  SYNC();
  for (int b = TID_X; b < BINS; b += NTID_X) {
    unsigned s = 0;
    for (int w = 0; w < warps; ++w)
      s += sh[w][b];
    hist[CTAID_X * BINS + b] = s;
  }
}

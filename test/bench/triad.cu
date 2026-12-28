// The STREAM triad (AR 656, PF-76's bench set): a = b + s * c. A CTA takes a
// contiguous chunk and its threads stride through it, so each warp access is
// one line of each array, as STREAM's is on a GPU.
#include "portable.h"

__global__ void triad(float *ALIGNED a, const float *ALIGNED b,
                      const float *ALIGNED c, float s, int chunk) {
  int end = (CTAID_X + 1) * chunk;
  for (int i = CTAID_X * chunk + TID_X; i < end; i += NTID_X)
    a[i] = b[i] + s * c[i];
}

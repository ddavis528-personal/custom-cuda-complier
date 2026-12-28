// A 2-D 5-point stencil (AR 656, PF-76's bench set): out = 0.5 in + 0.125 of
// the four neighbours, the edges copied. A CTA takes a row and its threads
// stride across it, so the reads of a row's neighbours above and below are
// other CTAs' rows: the L1 sharing a real stencil has.
#include "portable.h"

__global__ void stencil5(float *ALIGNED out, const float *ALIGNED in, int nx,
                         int ny) {
  int y = CTAID_X;
  for (int x = TID_X; x < nx; x += NTID_X) {
    int i = y * nx + x;
    if (x == 0 || y == 0 || x == nx - 1 || y == ny - 1)
      out[i] = in[i];
    else
      out[i] = 0.5f * in[i] +
               0.125f * (in[i - 1] + in[i + 1] + in[i - nx] + in[i + nx]);
  }
}

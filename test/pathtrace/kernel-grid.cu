#include "portable.h"
#define CCV_HD __device__
#define CCV_DATA __device__
#define PT_PROD
#include "pathtrace.h"

// The production path tracer (kernel-prod.cu) over a grid of CTAs (AR 656,
// CP-146): thread t of the launch is CTA c's thread TID_X + c * NTID_X, and
// nt is the launch's thread count, so each one-warp CTA renders its own
// tiles of one image and the CTAs fill a core's warp contexts. kernel-prod.cu
// stays the one-CTA form the existing exports ship.
__global__ void pathtrace_grid(float *acc, int *visits, int w, int h, int spp,
                               int nt) {
  int t = CTAID_X * NTID_X + TID_X;
  visits[t] = render(acc, t, nt, w, h, spp);
}

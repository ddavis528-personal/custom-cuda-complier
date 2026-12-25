#include "portable.h"
#define CCV_HD __device__
#define CCV_DATA __device__
#define PT_PROD
#include "pathtrace.h"

// The path tracer in production form (AR 612): pathtrace.h with PT_PROD, its
// branch-free box test, while-while traversal and tiled warps. The same
// signature as kernel.cu; one kernel serves the one-warp and multi-warp
// shapes, which differ only in the launch.
__global__ void pathtrace_prod(float *acc, int *visits, int w, int h, int spp) {
  int t = TID_X;
  visits[t] = render(acc, t, NTID_X, w, h, spp);
}

#include "portable.h"
#define CCV_HD __device__
#define CCV_DATA __device__
#include "pathtrace.h"

// The path tracer (AR 608 (3)): each thread renders its pixels of a w x h
// image at spp samples, into acc (3 floats a pixel, zeroed by the launch),
// and writes the BVH nodes it visited to visits[t].
__global__ void pathtrace(float *acc, int *visits, int w, int h, int spp) {
  int t = TID_X;
  visits[t] = render(acc, t, NTID_X, w, h, spp);
}

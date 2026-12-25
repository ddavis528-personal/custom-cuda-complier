// The path tracer's host reference: the same source, the same float32 bits.
// Usage: host <w> <h> <spp> <threads>. Prints each pixel's r g b sums as hex
// words, a line a pixel, then each thread's BVH node visits.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "pathtrace.h"

int main(int argc, char **argv) {
  if (argc != 5) return 2;
  int w = atoi(argv[1]), h = atoi(argv[2]), spp = atoi(argv[3]), nt = atoi(argv[4]);
  float *acc = calloc(3 * (size_t)w * h, sizeof(float));
  int *v = calloc(nt, sizeof(int));
  for (int t = 0; t < nt; ++t) v[t] = render(acc, t, nt, w, h, spp);
  for (int p = 0; p < w * h; ++p) {
    unsigned u[3];
    memcpy(u, &acc[3 * p], sizeof u);
    printf("%08x %08x %08x\n", u[0], u[1], u[2]);
  }
  for (int t = 0; t < nt; ++t) printf("v %d\n", v[t]);
  return 0;
}

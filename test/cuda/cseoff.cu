// Two instruction-selection gaps the CP front end (AR 609) found, executed by
// tools/check-cseoff.sh (F-230).
#include "portable.h"

// Two stores through one pointer: one at p + K, one at p + K + i. The p + K
// node is shared by both addresses, so the combiner leaves its constant in
// the middle of the second: ((window + offset) + K) + i.
__device__ __attribute__((noinline)) void put(unsigned char *p, int i, int v) {
  unsigned char *b = p + 300;
  b[0] = v;
  b[i] = v + 1;
}
__device__ __attribute__((noinline)) void putw(int *p, int i, int v) {
  int *b = p + 6250;              // 25,000 bytes: past every displacement field
  b[0] = v;
  b[i] = v + 2;
}
// A compare's result negated: `sext i1 -> i32`, 0 or -1.
__device__ __attribute__((noinline)) int mask(int a, int b) { return -(a == b); }

__global__ void cseoff(unsigned char *bytes, int *words) {
  int t = TID_X;
  words[t * 1024 + 100] = mask(t % 3, 1);
  put(bytes + t * 512, 1 + (t & 7), t);
  putw(words + t * 1024, 1 + (t & 15), t);
}

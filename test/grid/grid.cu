// tools/check-grid.sh: kernels for tools/ccv-grid.py (WA-15 (1), (2), (7)).
//
// gridtag: thread t of CTA c writes c * 1000 + t + 1 at out[256 c + t], so
// every CTA owns its own words and the grid's final memory is the same in
// any dispatch order. 256 is a stride past any thread count the check uses.
//
// gridclash: thread t of every CTA writes c + 1 at out[t], so two CTAs leave
// the same word different; ccv-grid must refuse it as order-dependent.
//
// gridpeek: thread t of CTA c reads in[t] and writes it plus c at out[256 c +
// t]. Run over a grid whose in is gridtag's out, it reads what the other
// grid writes, which is order-dependent across grids, and must be refused.
#include "portable.h"

__global__ void gridtag(int *out) {
  out[CTAID_X * 256 + TID_X] = CTAID_X * 1000 + TID_X + 1;
}

__global__ void gridclash(int *out) {
  out[TID_X] = CTAID_X + 1;
}

__global__ void gridpeek(int *out, const int *in) {
  out[CTAID_X * 256 + TID_X] = in[TID_X] + CTAID_X;
}

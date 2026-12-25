// The front end's host reference: the same source, the same bytes.
// Usage: host <nfiles> <threads>. Prints, for each thread and file, the RES
// result words, then the file's code_len bytes of code as hex, 32 a line.
#include <stdio.h>
#include <stdlib.h>
#include "frontend.h"

int main(int argc, char **argv) {
  if (argc != 3) return 2;
  int nf = atoi(argv[1]), nt = atoi(argv[2]);
  _Static_assert(sizeof(Work) <= 32768, "Work outgrew WS_BYTES");
  Work *w = calloc(1, sizeof(Work));
  unsigned char *code = calloc((size_t)nt * nf, CODE_MAX);
  int *res = calloc((size_t)nt * nf, RES * sizeof(int));
  for (int t = 0; t < nt; ++t)
    compile_all(w, t, nf, code + (size_t)t * nf * CODE_MAX, res + (size_t)t * nf * RES);
  for (int i = 0; i < nt * nf; ++i) {
    int *r = res + i * RES;
    printf("r");
    for (int k = 0; k < RES; ++k) printf(" %d", r[k]);
    printf("\n");
    int n = r[0] < CODE_MAX ? r[0] : CODE_MAX;     // past code_len are a fold's leftovers
    for (int b = 0; b < n; b += 32) {
      for (int k = b; k < n && k < b + 32; ++k) printf("%02x", code[(size_t)i * CODE_MAX + k]);
      printf("\n");
    }
  }
  return 0;
}

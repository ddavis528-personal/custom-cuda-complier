#include "portable.h"
#define CCV_HD __device__
#define CCV_DATA __device__
#include "frontend.h"

// The cut-down compiler front end (AR 609, CP-118): each thread compiles
// nfiles of the fixed source files, starting at file t, with its own WS_BYTES
// of workspace in ws, into its own nfiles * CODE_MAX bytes of code, and writes
// RES result words a file.
#define WS_BYTES 32768
__global__ void frontend(unsigned char *code, int *res, unsigned char *ws, int nfiles) {
  int t = TID_X;
  compile_all((Work *)(ws + t * WS_BYTES), t, nfiles, code + t * nfiles * CODE_MAX,
              res + t * nfiles * RES);
}

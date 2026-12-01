// WA-25 (11): the M0 bins no other exported kernel reaches, one kernel each,
// chosen by -DM0_<X> so each object holds one kernel at .text offset 0.
// tools/export-kernels.py runs each as a grid through tools/ccv-grid.py and
// checks every .global word it leaves against a reference.
//
// m0spm (M0_A), SPM fill: 128 threads, 16 KB of .shared per CTA, 9 CTAs, so
//   eight fill a core's 128 KB of SPM and a ninth waits. Thread t writes
//   buf[i * 128 + t] = c * 65536 + i * 128 + t for i < 32, and after the
//   barrier sums column 127 - t into out[c * 128 + t].
// m0spm128 (M0_B): a CTA of all 128 KB of .shared, 256 threads, 2 CTAs, the
//   second waiting for the whole SPM. Thread t writes buf[i * 256 + t] =
//   (i ^ 3t) + c for i < 128, and sums column 255 - t into out[c * 256 + t].
// m0bar16 (M0_C), barrier fill: 64 threads, 5 CTAs. Each CTA syncs once on
//   every barrier ID 0 to 15, so .ccv_kinfo asks for 16 and a fifth CTA waits
//   for four CTAs' 64 barriers (admit_wait_bar). Step k writes x into
//   s[k & 1][t], syncs on barrier k, and takes x = 3x + s[k & 1][63 - t].
// m0bar1024 (M0_D): one CTA of 1024 threads with bar.sync. s[t] = 7t + c;
//   then out[c * 1024 + t] = s[1023 - t] + s[(t + 1) & 1023].
// m0fault (M0_E): a 4-warp CTA, 2 CTAs, in which warp 1 faults. Every thread
//   writes out[c * 256 + t] = t + 1; warp 1 then stores .shared at word
//   t + off, off a launch argument (1024) past its 128 bytes, and raises
//   F-SHARED; every other warp then writes out[c * 256 + 128 + t] = t + 2,
//   which warp 1 never reaches.
// m0dirty (M0_F): a CTA that reads .shared before writing it. 128 threads,
//   16 KB, 9 CTAs, so the ninth lands in an SPM another CTA wrote. Thread t
//   reads buf[32 t] into out[c * 128 + t] and then writes the whole of its
//   column. The ISA's reading (WA-25 (14), IS-28 (A)) decides what the first
//   read sees; ccv-sim's .shared starts at zero, so the reference is 0.
// m0last (M0_G): a .shared store as each warp's last instruction before exit
//   (WA-19). 128 threads, 2 CTAs: out[c * 128 + t] = t + 1, then a volatile
//   s[t] = t, which nothing reads, so nothing may drop it.
#include "portable.h"

#define BAR(id) asm volatile("bar.sync " #id ", 64;" ::: "memory")

#if defined(M0_A) || defined(M0_F)
#define SPM_WORDS 4096
#elif defined(M0_B)
#define SPM_WORDS 32768
#endif

#ifdef M0_A
__global__ void m0spm(unsigned *out) {
  __shared__ unsigned buf[SPM_WORDS];
  unsigned t = TID_X, c = CTAID_X;
  for (unsigned i = 0; i < 32; ++i)
    buf[i * 128 + t] = c * 65536 + i * 128 + t;
  SYNC();
  unsigned acc = 0;
  for (unsigned i = 0; i < 32; ++i)
    acc += buf[i * 128 + (127 - t)];
  out[c * 128 + t] = acc;
}
#endif

#ifdef M0_B
__global__ void m0spm128(unsigned *out) {
  __shared__ unsigned buf[SPM_WORDS];
  unsigned t = TID_X, c = CTAID_X;
  for (unsigned i = 0; i < 128; ++i)
    buf[i * 256 + t] = (i ^ (3 * t)) + c;
  SYNC();
  unsigned acc = 0;
  for (unsigned i = 0; i < 128; ++i)
    acc += buf[i * 256 + (255 - t)];
  out[c * 256 + t] = acc;
}
#endif

#ifdef M0_C
#define STEP(k) s[(k) & 1][t] = x; BAR(k); x = 3 * x + s[(k) & 1][63 - t];
__global__ void m0bar16(unsigned *out) {
  __shared__ unsigned s[2][64];
  unsigned t = TID_X, c = CTAID_X, x = t + 100 * c;
  STEP(0) STEP(1) STEP(2) STEP(3) STEP(4) STEP(5) STEP(6) STEP(7)
  STEP(8) STEP(9) STEP(10) STEP(11) STEP(12) STEP(13) STEP(14) STEP(15)
  out[c * 64 + t] = x;
}
#endif

#ifdef M0_D
__global__ void m0bar1024(unsigned *out) {
  __shared__ unsigned s[1024];
  unsigned t = TID_X, c = CTAID_X;
  s[t] = 7 * t + c;
  SYNC();
  out[c * 1024 + t] = s[1023 - t] + s[(t + 1) & 1023];
}
#endif

#ifdef M0_E
__global__ void m0fault(unsigned *out, unsigned off) {
  __shared__ unsigned s[32];
  unsigned t = TID_X, c = CTAID_X;
  out[c * 256 + t] = t + 1;
  if (t >> 5 == 1)
    ((volatile unsigned *)s)[t + off] = t;        // past the 128 bytes: F-SHARED
  else if (t < 32)
    ((volatile unsigned *)s)[t] = t;
  out[c * 256 + 128 + t] = t + 2;
}
#endif

#ifdef M0_F
__global__ void m0dirty(unsigned *out) {
  __shared__ unsigned buf[SPM_WORDS];
  unsigned t = TID_X, c = CTAID_X;
  out[c * 128 + t] = ((volatile unsigned *)buf)[32 * t];
  for (unsigned i = 0; i < 32; ++i)
    ((volatile unsigned *)buf)[32 * t + i] = c * 65536 + 32 * t + i + 1;
}
#endif

#ifdef M0_G
__global__ void m0last(unsigned *out) {
  __shared__ unsigned s[128];
  unsigned t = TID_X, c = CTAID_X;
  out[c * 128 + t] = t + 1;
  ((volatile unsigned *)s)[t] = t;
}
#endif

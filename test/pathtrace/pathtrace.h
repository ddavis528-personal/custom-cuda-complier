// A smallpt-class path tracer over a BVH, for the device and for the host
// (AR 608 (3)). Every function is inlined into one loop; nothing recurses,
// since CCV's frames are fixed (recursion is a compile error), so the
// radiance walk is smallpt's iterative form and the BVH walk keeps its own
// stack. All arithmetic is float32 and IEEE: the build turns contraction off
// and every fused multiply-add is written as fmaf, so the device's result and
// the host reference's are the same bits.
#ifndef PATHTRACE_H
#define PATHTRACE_H
#ifndef CCV_HD
#define CCV_HD
#endif
#ifndef CCV_DATA
#define CCV_DATA
#endif
#include "scene_data.h"

#define MAXDEPTH 8
#define STACK 24
#define EPS 1e-4f

typedef struct { float x, y, z; } V;

static CCV_HD inline V vec(float x, float y, float z) { V r = {x, y, z}; return r; }
static CCV_HD inline V add(V a, V b) { return vec(a.x + b.x, a.y + b.y, a.z + b.z); }
static CCV_HD inline V sub(V a, V b) { return vec(a.x - b.x, a.y - b.y, a.z - b.z); }
static CCV_HD inline V mul(V a, V b) { return vec(a.x * b.x, a.y * b.y, a.z * b.z); }
static CCV_HD inline V scl(V a, float s) { return vec(a.x * s, a.y * s, a.z * s); }
// a + b * s, fused.
static CCV_HD inline V mad(V a, V b, float s) {
  return vec(__builtin_fmaf(b.x, s, a.x), __builtin_fmaf(b.y, s, a.y), __builtin_fmaf(b.z, s, a.z));
}
static CCV_HD inline float dot(V a, V b) {
  return __builtin_fmaf(a.z, b.z, __builtin_fmaf(a.y, b.y, a.x * b.x));
}
static CCV_HD inline V cross(V a, V b) {
  return vec(a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x);
}
static CCV_HD inline V norm(V a) { return scl(a, 1.0f / __builtin_sqrtf(dot(a, a))); }

// xorshift32, seeded per pixel and sample by a Wang hash; 24 bits a draw.
static CCV_HD inline unsigned wang(unsigned s) {
  s = (s ^ 61u) ^ (s >> 16); s *= 9u; s ^= s >> 4; s *= 0x27d4eb2du; s ^= s >> 15;
  return s ? s : 1u;
}
static CCV_HD inline float rnd(unsigned *s) {
  unsigned x = *s; x ^= x << 13; x ^= x >> 17; x ^= x << 5; *s = x;
  return (float)(x >> 8) * (1.0f / 16777216.0f);
}

static CCV_HD inline int hit_box(const float *b, V o, V inv, float tmax) {
  float t0 = 0.0f, t1 = tmax;
  float lo, hi, a, c;
  lo = (b[0] - o.x) * inv.x; hi = (b[3] - o.x) * inv.x;
  a = lo < hi ? lo : hi; c = lo < hi ? hi : lo; t0 = a > t0 ? a : t0; t1 = c < t1 ? c : t1;
  lo = (b[1] - o.y) * inv.y; hi = (b[4] - o.y) * inv.y;
  a = lo < hi ? lo : hi; c = lo < hi ? hi : lo; t0 = a > t0 ? a : t0; t1 = c < t1 ? c : t1;
  lo = (b[2] - o.z) * inv.z; hi = (b[5] - o.z) * inv.z;
  a = lo < hi ? lo : hi; c = lo < hi ? hi : lo; t0 = a > t0 ? a : t0; t1 = c < t1 ? c : t1;
  return t0 <= t1;
}

// The nearest sphere along o + t d, t in (EPS, *t), through the BVH; -1 if none.
static CCV_HD inline int trace_bvh(V o, V d, float *t, int *visits) {
  int stack[STACK], sp = 0, n = 0, best = -1;
  V inv = vec(1.0f / d.x, 1.0f / d.y, 1.0f / d.z);
  for (;;) {
    ++*visits;
    if (hit_box(node_f[n], o, inv, *t)) {
      int a = node_i[n][0], cnt = node_i[n][1];
      if (cnt) {
        for (int i = a; i < a + cnt; ++i) {
          V oc = sub(o, vec(sph_f[i][0], sph_f[i][1], sph_f[i][2]));
          float b = dot(oc, d), r = sph_f[i][3];
          float disc = __builtin_fmaf(b, b, -__builtin_fmaf(r, -r, dot(oc, oc)));
          if (disc > 0.0f) {
            float s = __builtin_sqrtf(disc), u = -b - s;
            if (u <= EPS) u = s - b;
            if (u > EPS && u < *t) { *t = u; best = i; }
          }
        }
      } else {
        // Nearer child first: along d's sign on the split axis's longest extent.
        int l = n + 1, r = a;
        const float *bl = node_f[l], *br = node_f[r];
        float cl = dot(d, vec(bl[0] + bl[3], bl[1] + bl[4], bl[2] + bl[5]));
        float cr = dot(d, vec(br[0] + br[3], br[1] + br[4], br[2] + br[5]));
        if (cl > cr) { int x = l; l = r; r = x; }
        if (sp < STACK) stack[sp++] = r;
        n = l;
        continue;
      }
    }
    if (!sp) return best;
    n = stack[--sp];
  }
}

#ifdef PT_PROD
// The production form (AR 612, DA rev 167). The box test is the branch-free
// slab test production GPU tracers use (Aila and Laine 2009, and its
// descendants): each slab's entry and exit as one fused multiply-add on the
// ray's precomputed origin-over-direction, then min/max chains, with no
// compare until the one that answers hit or miss. *tn gets the entry distance,
// by which the traversal orders the two children.
static CCV_HD inline int box_t(const float *b, V oi, V inv, float tmax, float *tn) {
  float x0 = __builtin_fmaf(b[0], inv.x, -oi.x), x1 = __builtin_fmaf(b[3], inv.x, -oi.x);
  float y0 = __builtin_fmaf(b[1], inv.y, -oi.y), y1 = __builtin_fmaf(b[4], inv.y, -oi.y);
  float z0 = __builtin_fmaf(b[2], inv.z, -oi.z), z1 = __builtin_fmaf(b[5], inv.z, -oi.z);
  float lo = __builtin_fmaxf(__builtin_fmaxf(__builtin_fminf(x0, x1), __builtin_fminf(y0, y1)),
                             __builtin_fmaxf(__builtin_fminf(z0, z1), 0.0f));
  float hi = __builtin_fminf(__builtin_fminf(__builtin_fmaxf(x0, x1), __builtin_fmaxf(y0, y1)),
                             __builtin_fminf(__builtin_fmaxf(z0, z1), tmax));
  *tn = lo;
  return lo <= hi;
}

// The nearest sphere along o + t d, t in (EPS, *t); -1 if none. Aila and
// Laine's while-while loop: the inner loop walks inner nodes, testing both
// children's boxes, descending into the nearer hit child and pushing the
// farther, and popping when neither is hit, until it holds a leaf; the second
// loop intersects leaves until it pops an inner node. The stack's bottom is a
// sentinel, so an empty stack needs no test of its own. *visits counts the
// nodes the loops hold.
#define SENTINEL (-1)
static CCV_HD inline int trace_bvh_prod(V o, V d, float *t, int *visits) {
#ifdef PT_PRED
  int stack[STACK + 1], sp = 1, n = 0, best = -1;   // + 1: the free slot read
#else
  int stack[STACK], sp = 1, n = 0, best = -1;
#endif
  stack[0] = SENTINEL;
  V inv = vec(1.0f / d.x, 1.0f / d.y, 1.0f / d.z);
  V oi = mul(o, inv);
  while (n != SENTINEL) {
    while (n != SENTINEL && node_i[n][1] == 0) {         // an inner node
      ++*visits;
      int l = n + 1, r = node_i[n][0];
      float tl, tr;
      int hl = box_t(node_f[l], oi, inv, *t, &tl);
      int hr = box_t(node_f[r], oi, inv, *t, &tr);
#ifdef PT_PRED
      // The predicated form (AR 621, FA rev 227): no branch but the loop's.
      // The farther child is stored at sp, the first free slot, every time,
      // and kept only when both children are hit; a miss of both pops. The
      // slot read is then the one below sp after the pop, and otherwise a
      // free slot, read and discarded (stack has one slot spare for it).
      // The descent's choice is one flag, so each pick is a single select
      // (a nested ?: comes out of clang as branches, the pop's load sunk
      // into one): right when only it is hit, or both are and it is nearer.
      int both = hl & hr, any = hl | hr, rnear = tr < tl;
      int to_r = (hl ^ 1) | (both & rnear);
      stack[sp] = rnear ? l : r;
      sp += both - (any ^ 1);
      int top = stack[sp];
      int pick = to_r ? r : l;
      n = any ? pick : top;
#else
      if (hl && hr) {
        int near = tr < tl ? r : l;
        stack[sp++] = tr < tl ? l : r;
        n = near;
      } else if (hl | hr) {
        n = hl ? l : r;
      } else {
        n = stack[--sp];
      }
#endif
    }
    while (n != SENTINEL && node_i[n][1] != 0) {         // a leaf
      ++*visits;
      int a = node_i[n][0], cnt = node_i[n][1];
      for (int i = a; i < a + cnt; ++i) {
        V oc = sub(o, vec(sph_f[i][0], sph_f[i][1], sph_f[i][2]));
        float b = dot(oc, d), r = sph_f[i][3];
        float disc = __builtin_fmaf(b, b, -__builtin_fmaf(r, -r, dot(oc, oc)));
        if (disc > 0.0f) {
          float s = __builtin_sqrtf(disc), u = -b - s;
          if (u <= EPS) u = s - b;
          if (u > EPS && u < *t) { *t = u; best = i; }
        }
      }
      n = stack[--sp];
    }
  }
  return best;
}
#define TRACE_BVH trace_bvh_prod
#else
#define TRACE_BVH trace_bvh
#endif

// The box's walls: x = -1 red, x = +1 green, y = -1, y = +1, z = -1 and z = +4
// white. Returns the nearer of the wall hit and *t (always some wall: the box
// is closed), its normal and colour.
static CCV_HD inline int trace_walls(V o, V d, float *t, V *n, V *col) {
  int w = -1;
  float u;
  if (d.x < 0.0f) { u = (-1.0f - o.x) / d.x; if (u < *t) { *t = u; w = 0; } }
  else            { u = ( 1.0f - o.x) / d.x; if (u < *t) { *t = u; w = 1; } }
  if (d.y < 0.0f) { u = (-1.0f - o.y) / d.y; if (u < *t) { *t = u; w = 2; } }
  else            { u = ( 1.0f - o.y) / d.y; if (u < *t) { *t = u; w = 3; } }
  if (d.z < 0.0f) { u = (-1.0f - o.z) / d.z; if (u < *t) { *t = u; w = 4; } }
  else            { u = ( 4.0f - o.z) / d.z; if (u < *t) { *t = u; w = 5; } }
  switch (w) {
  case 0: *n = vec(1, 0, 0);  *col = vec(0.75f, 0.25f, 0.25f); break;
  case 1: *n = vec(-1, 0, 0); *col = vec(0.25f, 0.75f, 0.25f); break;
  case 2: *n = vec(0, 1, 0);  *col = vec(0.75f, 0.75f, 0.75f); break;
  case 3: *n = vec(0, -1, 0); *col = vec(0.75f, 0.75f, 0.75f); break;
  case 4: *n = vec(0, 0, 1);  *col = vec(0.75f, 0.75f, 0.75f); break;
  case 5: *n = vec(0, 0, -1); *col = vec(0.0f, 0.0f, 0.0f); break;
  }
  return w;
}

// One camera path through pixel (px, py) of a w x h image; *visits counts
// the BVH nodes visited, for the report.
static CCV_HD inline V radiance(int px, int py, int w, int h, unsigned *s, int *visits) {
  float fx = ((float)px + rnd(s)) / (float)w * 2.0f - 1.0f;
  float fy = 1.0f - ((float)py + rnd(s)) / (float)h * 2.0f;
  V o = vec(0.0f, 0.0f, 3.6f);
  V d = norm(vec(fx * 0.5f, fy * 0.5f, -1.0f));
  V L = vec(0, 0, 0), T = vec(1, 1, 1);
  for (int depth = 0; depth < MAXDEPTH; ++depth) {
    float t = 1e30f;
    V n, f, e = vec(0, 0, 0);
    int mat = 0;
    int id = TRACE_BVH(o, d, &t, visits);
    if (trace_walls(o, d, &t, &n, &f) < 0) {
      n = norm(sub(mad(o, d, t), vec(sph_f[id][0], sph_f[id][1], sph_f[id][2])));
      f = vec(sph_f[id][4], sph_f[id][5], sph_f[id][6]);
      e = vec(sph_f[id][7], sph_f[id][8], sph_f[id][9]);
      mat = sph_mat[id];
    }
    V x = mad(o, d, t);
    L = add(L, mul(T, e));
    if (e.x > 0.0f) break;                      // a light ends the path
    float into = dot(n, d);
    V nl = into < 0.0f ? n : scl(n, -1.0f);
    if (depth >= 3) {                           // Russian roulette
      float p = f.x > f.y && f.x > f.z ? f.x : f.y > f.z ? f.y : f.z;
      if (rnd(s) >= p) break;
      f = scl(f, 1.0f / p);
    }
    T = mul(T, f);
    if (mat == 0) {                             // diffuse: cosine-weighted
      float a, b, r2;
      do { a = 2.0f * rnd(s) - 1.0f; b = 2.0f * rnd(s) - 1.0f; r2 = __builtin_fmaf(a, a, b * b); }
      while (r2 >= 1.0f);
      V u = norm(cross(__builtin_fabsf(nl.x) > 0.1f ? vec(0, 1, 0) : vec(1, 0, 0), nl));
      V v = cross(nl, u);
      d = norm(mad(mad(scl(u, a), v, b), nl, __builtin_sqrtf(1.0f - r2)));
      o = mad(x, nl, EPS);
    } else if (mat == 1) {                      // mirror
      d = mad(d, n, -2.0f * dot(n, d));
      o = mad(x, nl, EPS);
    } else {                                    // glass, Schlick's Fresnel
      V refl = mad(d, n, -2.0f * dot(n, d));
      int in = into < 0.0f;
      float nnt = in ? 1.0f / 1.5f : 1.5f, ddn = dot(d, nl);
      float cos2t = 1.0f - nnt * nnt * (1.0f - ddn * ddn);
      if (cos2t < 0.0f) { d = refl; o = mad(x, nl, EPS); continue; }
      V tdir = norm(sub(scl(d, nnt), scl(n, (in ? 1.0f : -1.0f) * (ddn * nnt + __builtin_sqrtf(cos2t)))));
      float c = 1.0f - (in ? -ddn : dot(tdir, n));
      float c2 = c * c, Re = 0.04f + 0.96f * c2 * c2 * c;
      float P = 0.25f + 0.5f * Re;
      if (rnd(s) < P) { T = scl(T, Re / P); d = refl; o = mad(x, nl, EPS); }
      else { T = scl(T, (1.0f - Re) / (1.0f - P)); d = tdir; o = mad(x, nl, -EPS); }
    }
  }
  return L;
}

#ifdef PT_PROD
// The production form's pixel mapping (AR 612): a warp renders 8 x 4 tiles,
// lane l pixel (l % 8, l / 8) of its tile, and the warps of the launch take
// the tiles in turn, as production tracers give a warp a compact screen tile
// so its rays start coherent. w must be a multiple of 8, h of 4, nt of 32.
static CCV_HD inline int pass(float *acc, int t, int nt, int w, int h, int k) {
  int visits = 0, tw = w / 8, lane = t & 31;
  for (int tile = t >> 5; tile < tw * (h / 4); tile += nt >> 5) {
    int px = (tile % tw) * 8 + (lane & 7), py = (tile / tw) * 4 + (lane >> 3), p = py * w + px;
    unsigned s = wang((unsigned)p * 9781u + (unsigned)k * 6271u + 1u);
    V c = radiance(px, py, w, h, &s, &visits);
    acc[3 * p + 0] += c.x;
    acc[3 * p + 1] += c.y;
    acc[3 * p + 2] += c.z;
  }
  return visits;
}
#else
// One pass: thread t of nt renders sample k of pixels t, t + nt, ... of a
// w x h image, and returns the BVH nodes it visited. render inlines it twice,
// so the first pass and the rest are separate code (inlined: as a call it
// cost 37% more issue groups, its visit count and frame through memory).
static CCV_HD inline int pass(float *acc, int t, int nt, int w, int h,
                              int k) {
  int visits = 0;
  for (int p = t; p < w * h; p += nt) {
    unsigned s = wang((unsigned)p * 9781u + (unsigned)k * 6271u + 1u);
    V c = radiance(p % w, p / w, w, h, &s, &visits);
    acc[3 * p + 0] += c.x;
    acc[3 * p + 1] += c.y;
    acc[3 * p + 2] += c.z;
  }
  return visits;
}

#endif

// Thread t of nt renders its pixels at spp samples each, sample-major: every
// pixel's sample k before any pixel's k + 1. acc holds each pixel's r, g, b
// sums. The first pass is the cold one and has its own call; the loop over
// samples 2..spp is the warm region (AR 608 (2), FA's F17 (8)), and its first
// instruction, reached only once sample 1 is done, is the boundary the export
// writes to launch.txt.
static CCV_HD inline int render(float *acc, int t, int nt, int w, int h, int spp) {
  int visits = 0;
  if (spp > 0)
    visits += pass(acc, t, nt, w, h, 0);
  for (int k = 1; k < spp; ++k)
    visits += pass(acc, t, nt, w, h, k);
  return visits;
}
#endif

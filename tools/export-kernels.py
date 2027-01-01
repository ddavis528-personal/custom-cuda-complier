#!/usr/bin/env python3
"""
Kernels exported for a consumer with ccv-as and ccv-sim but no ccv-llc (TI-30).

The core's skeleton runs a kernel from ccv-as source plus its launch, the
launch-block words and memory it needs, as -poke lines. For each kernel here
this compiles the CUDA source, disassembles the image to ccv-as syntax
(tools/ccv-dis.py, which checks the source reassembles to the same bytes),
runs every CTA of a fixed launch in ccv-sim, and checks the results against a
Python reference written from the source. Then it writes, per kernel:

  kernel.s     ccv-as source: TableGen opcode names, positional operands
  kernel.bin   the image ccv-as makes from it, which is the compiler's
  launch.txt   threads, the CTAs, and per CTA the -poke lines
  ops.txt      every opcode the kernel issues, with its dynamic count

The M0 grids (WA-25 (11), test/cuda/m0.cu) are exported for tools/ccv-grid.py
instead: kernel.s, kernel.bin, kernel.o (its .ccv_kinfo), grid-spec.json, the
spec ccv-grid runs, and the launch.txt ccv-grid writes from it.

Each CTA is its own run (`-ctaid i`): the kernels are one warp a CTA and the
CTAs share nothing. The CoreMark-derived workload (AR-20) is exported the same
way, with its entry, its module data among the pokes and its .const range, and
checked by replaying launch.txt alone. So is the BVH path tracer (AR 608 (3)),
twice from one image, at 4 samples a pixel and at 1 (its first pass), its
results bit-exact with test/pathtrace/host.c. Results are checked to a relative 1e-5, since ccv-sim's
rsqrt and the fused multiply-adds round differently from Python's doubles.

Usage: export-kernels.py [--base | --ifcvt]
                         [--sched-post | --sched-tdpost | --sched-tdpost-nt]
                         [--layout-log FILE] [--occ] <out-dir>
       (exit 1 if any kernel's results are wrong)

--base compiles with every PF-73 optimization off (-ccv-opt-base), the code
before AR 619 (c), for the base twins (tools/check-base-twins.py).

--ifcvt compiles with PF-73 (5)'s if-conversion on (-ccv-if-convert, off by
default), for the release's kernels-ifcvt/ set (AR 647; FA rev 273), each
launch checked against its reference as in the default set
(tools/strip-twins.py keeps the exports it changes).

--sched-post and --sched-tdpost compile with a PF-73 (4) schedule (both off
by default): -ccv-sched-post, the machine scheduler after allocation; and
-ccv-sched -misched-topdown -ccv-sched-post -misched-postra, top-down before
and after it. Each exports only the five heavy benches (coremark-derived,
coremark-derived-pl, pathtrace, pathtrace-prod, frontend) for FI to price
(FA rev 280, CP-138), each launch checked against its reference.
--sched-tdpost-nt is --sched-tdpost with -tail-dup-placement=false, for
coremark-derived and coremark-derived-pl only (CP-154, FA rev 298).

--layout-log FILE appends each compile's reconvergence-layout report
(-ccv-layout-report, AR 623) to FILE, one line a function, for
tools/check-layout.py; it goes before --occ.
"""
import collections, json, math, os, re, shutil, struct, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JSON = os.path.join(ROOT, "build/generated/CCV.json")
SIM = os.path.join(ROOT, "build/ccv-sim")
LAUNCH = 0x20000


# IS-25 (DA tab rev 97): each kernel's frame extent F, its frames' bytes at the
# bottom of the thread's O-83 region, from the compile that built it. launch.txt
# carries it as 'frame <F>', and the launch sets the region up from it.
FRAME = [0]
KINFO = [(0, 0)]                   # the last compile's kernel: .shared bytes, barriers
# PF-73 (AR 619 (c)): --base compiles every kernel with -ccv-opt-base, the code
# before PF-73's optimizations, for the -base twin set beside the optimized one.
LLC_EXTRA = []
LAYOUT_LOG = [None]                # AR 623: --layout-log's file
# PF-73 (5) per kernel (Daniel, FA rev 287; CP-142): if-conversion stays off by
# default and is on for the pathtrace exports, whose shading branches really
# split the warp (FI: pathtrace-prod -8.6% cycles; coremark32 +2.9%). It rides
# their two compiles: pathtrace (with pathtrace-spp1, the same image) and
# pathtrace-prod (with -mw); not the hand-predicated -pred twin, nor the base set.
PER_KERNEL_IFCVT = ["-ccv-if-convert"]


def ifcvt_flags():
    """The per-kernel if-conversion flag, unless the set already has it or is
    the base set (the images before PF-73, unchanged)."""
    if "-ccv-opt-base" in LLC_EXTRA or "-ccv-if-convert" in LLC_EXTRA:
        return []
    return PER_KERNEL_IFCVT


# PF-73 (4) per kernel (Daniel, DA rev 181; AR 663; FA rev 297): scheduling
# stays off by default and is top-down before and after allocation for
# frontend (-0.27% cycles); every other kernel keeps the default. Not in the
# base set, nor in a PF-73 (4) set, which names its own schedule for every
# kernel. coremark-derived is top-down too, without block placement's tail
# duplication (AR 669; FI-43: -2.88% cycles; CP-154): with it, pre-RA
# scheduling lets tail duplication make core_list_init's and core_bench_list's
# CFGs irreducible, so the reconvergence layout (AR 623) cannot order them.
# coremark-derived-pl and the -priv forms keep the default (AR 640).
PER_KERNEL_TD = ["-ccv-sched", "-misched-topdown", "-ccv-sched-post", "-misched-postra"]
PER_KERNEL_TD_NT = PER_KERNEL_TD + ["-tail-dup-placement=false"]


def td_flags(no_tail_dup=False):
    """The per-kernel top-down schedule, unless the set is the base set or
    one of PF-73 (4)'s schedule sets."""
    if "-ccv-opt-base" in LLC_EXTRA or "-ccv-sched" in LLC_EXTRA or "-ccv-sched-post" in LLC_EXTRA:
        return []
    return PER_KERNEL_TD_NT if no_tail_dup else PER_KERNEL_TD


def kinfo(o):
    """The kernels' .ccv_kinfo entries in object o (CP-85): (entry, .shared
    bytes, barrier count) each, from a version-1 header."""
    subprocess.run(["llvm-objcopy", "-O", "binary", "--only-section=.ccv_kinfo",
                    o, o + ".kinfo"], check=True)
    raw = open(o + ".kinfo", "rb").read()
    version, esize, n = struct.unpack_from("<HHI", raw)
    if version != 1 or esize < 12 or len(raw) < 8 + n * esize:
        sys.exit(f"export-kernels: {o}'s .ccv_kinfo is not version 1 as written")
    return [struct.unpack_from("<IIB", raw, 8 + i * esize) for i in range(n)]


def llc(ll, o, *flags):
    """ccv-llc, as every export compiles, keeping the kernel's frame extent and
    its .ccv_kinfo entry (an export is one kernel)."""
    report = ["-ccv-layout-report"] if LAYOUT_LOG[0] else []
    r = subprocess.run([f"{ROOT}/build/ccv-llc", ll, "-o", o, "-obj", "-ccv-frame-stats",
                        *report, *LLC_EXTRA, *flags], check=True, capture_output=True, text=True)
    if LAYOUT_LOG[0]:
        stem = os.path.splitext(os.path.basename(o))[0]
        with open(LAYOUT_LOG[0], "a") as f:
            for line in re.findall(r"^ccv-layout: .*$", r.stderr, re.M):
                f.write(f"{stem} {line}\n")
    sizes = [int(n) for n in re.findall(r"^  frame \S+: (\d+) bytes", r.stderr, re.M)]
    FRAME[0] = max(sizes, default=0)
    ks = kinfo(o)
    if len(ks) != 1:
        sys.exit(f"export-kernels: {o} has {len(ks)} kernels in .ccv_kinfo, not one")
    KINFO[0] = ks[0][1:]


def frame_line():
    shared, barriers = KINFO[0]
    return (f"# F: the kernel's frame bytes at the bottom of each thread's O-83 region (IS-25).\n"
            f"frame {FRAME[0]}\n"
            f"# The kernel's .ccv_kinfo entry (CP-85, WA-1): its .shared bytes, a multiple of\n"
            f"# 128 (ccv-sim -shared-bytes bounds .shared to it, F-SHARED), and its barriers.\n"
            f"shared {shared}\nbarriers {barriers}\n")


def f2u(x):
    return struct.unpack("<I", struct.pack("<f", x))[0]


def u2f(u):
    return struct.unpack("<f", struct.pack("<I", u & 0xffffffff))[0]


class Launch:
    """One CTA's -poke lines, built from the kernel's argument layout."""

    def __init__(self, threads):
        self.pokes = [(LAUNCH + 0, threads), (LAUNCH + 24, 256)]   # ntid, .local
        self.peeks = []

    def ptr(self, off, window):            # a pointer: window, then offset 0
        self.pokes += [(LAUNCH + off, window), (LAUNCH + off + 4, 0)]

    def word(self, off, v):
        self.pokes.append((LAUNCH + off, v & 0xffffffff))

    def floats(self, window, xs):
        self.pokes += [((window << 16) + 4 * i, f2u(x)) for i, x in enumerate(xs)]

    def ints(self, window, xs):
        self.pokes += [((window << 16) + 4 * i, x & 0xffffffff) for i, x in enumerate(xs)]

    def watch(self, window, n):
        self.peeks += [(window << 16) + 4 * i for i in range(n)]


# --- rope: rotary embedding, query and key heads ---------------------------
def rope(NH=2, NKV=1, HS=64, RD=64, positions=(3, 7), T=32):
    NPOS = 8
    half = RD // 2
    positions = list(positions)
    cache = [math.cos(0.1 * p * (i + 1)) if i < half else math.sin(0.1 * p * (i - half + 1))
             for p in range(NPOS) for i in range(RD)]
    q0 = [((i * 37) % 101 - 50) / 25.0 for i in range(len(positions) * NH * HS)]
    k0 = [((i * 53) % 97 - 48) / 24.0 for i in range(len(positions) * NKV * HS)]
    ctas = []
    for tok in range(len(positions)):
        L = Launch(T)
        L.ptr(32, 3); L.ptr(40, 4); L.ptr(48, 5); L.ptr(56, 6)
        L.word(64, NH); L.word(68, NKV); L.word(72, HS); L.word(76, RD)
        L.ints(3, positions); L.floats(4, q0); L.floats(5, k0); L.floats(6, cache)
        L.watch(4, len(q0)); L.watch(5, len(k0))
        pos = positions[tok]
        q, k = list(q0), list(k0)
        for vec, heads in ((q, NH), (k, NKV)):
            for h in range(heads):
                b = (tok * heads + h) * HS
                for i in range(half):
                    c, s = cache[pos * RD + i], cache[pos * RD + half + i]
                    x, y = vec[b + i], vec[b + half + i]
                    vec[b + i], vec[b + half + i] = x * c - y * s, y * c + x * s
        want = {(4 << 16) + 4 * i: v for i, v in enumerate(q)}
        want.update({(5 << 16) + 4 * i: v for i, v in enumerate(k)})
        ctas.append((L, want))
    return T, ctas


# --- layernorm: one row a CTA, saved mean and rstd ---------------------------
def layernorm():
    T, H, ROWS, EPS = 32, 96, 2, 1e-5
    x = [((i * 29) % 83 - 41) / 16.0 for i in range(ROWS * H)]
    w = [1.0 + ((i * 7) % 11) / 20.0 for i in range(H)]
    bias = [((i * 5) % 13 - 6) / 10.0 for i in range(H)]
    ctas = []
    for row in range(ROWS):
        L = Launch(T)
        for k, win in enumerate((3, 4, 5, 6, 7, 8)):        # out mean rstd in w b
            L.ptr(32 + 8 * k, win)
        L.word(80, f2u(EPS)); L.word(84, H)
        L.floats(6, x); L.floats(7, w); L.floats(8, bias)
        L.watch(3, ROWS * H); L.watch(4, ROWS); L.watch(5, ROWS)
        r = x[row * H:(row + 1) * H]
        m = sum(r) / H
        var = sum(v * v for v in r) / H - m * m
        rstd = 1.0 / math.sqrt(var + EPS)
        want = {(3 << 16) + 4 * (row * H + i): (r[i] - m) * rstd * w[i] + bias[i]
                for i in range(H)}
        want[(4 << 16) + 4 * row] = m
        want[(5 << 16) + 4 * row] = rstd
        ctas.append((L, want))
    return T, ctas


# rope-diverged is check-fusion.py's geometry, rot_dim 8: half is 4, so only
# lanes 0-3 work in each loop and the warp diverges. It is the shape whose
# fairness picks set CCV_FAIR_N (CP's IS-17 sweep, AR's rev 121); the default
# rope, rot_dim 64, keeps all 32 lanes busy and makes none (AR's rev 143).
KERNELS = {"rope": rope,
           "rope-diverged": lambda: rope(2, 1, 8, 8, (1, 1)),
           "layernorm": layernorm}
SOURCE = {"rope-diverged": "rope"}


def build(name, tmp):
    name = SOURCE.get(name, name)
    env = dict(os.environ, CCV_CFLAGS="-Itest/bench -Itest/cuda/fusion")
    subprocess.run(["./tools/cuda-to-asm.sh", f"test/cuda/fusion/{name}.cu",
                    f"{tmp}/{name}.ll.s", f"{tmp}/{name}"],
                   cwd=ROOT, env=env, check=True, capture_output=True)
    llc(f"{tmp}/{name}-lowered.ll", f"{tmp}/{name}.o")
    subprocess.run(["llvm-objcopy", "-O", "binary", "--only-section=.text",
                    f"{tmp}/{name}.o", f"{tmp}/{name}.bin"], check=True)
    for sec in ("ccv_data", "ccv_reloc"):          # module data: none expected
        p = f"{tmp}/{name}.{sec}"
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}",
                        f"{tmp}/{name}.o", p], check=True)
        if os.path.getsize(p):
            sys.exit(f"export-kernels: {name} has module data, which launch.txt "
                     "cannot carry yet")
    nm = subprocess.run(["llvm-nm", f"{tmp}/{name}.o"], capture_output=True,
                        text=True, check=True).stdout
    entry = [l.split()[0] for l in nm.splitlines() if l.split()[1:2] == ["T"]
             and name in l.split()[2]]
    if int(entry[0], 16) != 0:
        sys.exit(f"export-kernels: {name}'s entry is not at offset 0")
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/{name}.bin", "--check"],
                         capture_output=True, text=True, check=True).stdout
    return src, open(f"{tmp}/{name}.bin", "rb").read()


def run(binpath, cta, L, oracle):
    args = [SIM, binpath, "-ctaid", str(cta), "-oracle", oracle]
    for a, v in L.pokes:
        args += ["-poke", f"{a:#x}={v}"]
    for a in L.peeks:
        args += ["-peek", f"{a:#x}"]
    r = subprocess.run(args, capture_output=True, text=True)
    if r.returncode:
        return None, (r.stderr or r.stdout).strip().splitlines()[0]
    got = {}
    for line in r.stdout.splitlines():
        if line.strip().startswith("[0x"):
            a, v = line.split("=")
            got[int(a.strip()[1:-1], 16)] = int(v.split()[0])
    return got, r.stdout


def warm_scan(cold, warm, tmp):
    """FA's warm boundary (F17 (8), AR 608 (2)) for a one-warp performance
    kernel: cold and warm are ccv-sim command lines for the same image, the
    warm one running past the cold region (more iterations, more samples).
    Their oracle records match until the branch that ends the cold run; the
    warm run's next pc is the boundary. It must never issue in the cold run,
    so a warp's first issue there is where its warm region starts. Returns
    (boundary record pc, the warm run's control records from the boundary on
    (every kind but advance: branches, predicated branches, returns, the exit),
    its issue groups from there, and a problem or None); the records stream
    through FIFOs, as a run's trace is gigabytes."""
    fifos = []
    for n in ("cold", "warm"):
        f = f"{tmp}/{n}.fifo"
        if os.path.exists(f):
            os.unlink(f)
        os.mkfifo(f)
        fifos.append(f)
    procs = [subprocess.Popen(a + ["-oracle", f], stdout=subprocess.DEVNULL,
                              stderr=subprocess.DEVNULL) for a, f in zip((cold, warm), fifos)]

    def pc(line):
        i = line.find(b'"pc":')
        return int(line[i + 5:line.index(b",", i)]) if i >= 0 else None

    boundary, res, groups, cold_pcs = None, 0, 0, set()
    with open(fifos[0], "rb", buffering=1 << 20) as c, open(fifos[1], "rb", buffering=1 << 20) as w:
        c.readline(), w.readline()                      # the init records
        for lc, lw in zip(c, w):
            a, b = pc(lc), pc(lw)
            cold_pcs.add(a)
            if a != b:
                boundary = b
                break
        if boundary is not None:
            def count(line):
                i = line.find(b'"kind":"')
                return 0 if line.startswith(b'advance"', i + 8) else 1
            res, groups = count(lw), 1
            for line in w:
                if b'"op":"' in line:
                    res += count(line)
                    groups += 1
        for line in w:
            pass
        for line in c:
            cold_pcs.add(pc(line))
    rcs = [p.wait() for p in procs]
    problem = (f"the runs exited {rcs}" if any(rcs) else
               "the two runs never part" if boundary is None else
               f"the boundary {boundary:#x} issues in the cold run" if boundary in cold_pcs else None)
    return boundary, res, groups, problem


def export_coremark(out, tmp, per_lane=False, priv=False):
    """The CoreMark-derived workload (AR-20): module data, calls, an entry past
    its device functions. Its pokes are the oracle init record's seeded memory
    from a run with the data image, so they are exactly what ccv-sim loads: the
    launch block, the relocated image and word 28. Checked by every lane's
    CRCs against the host build; the control runs without the image.

    per_lane: coremark-derived-pl (AR-24's fourth shape), lane t seeded with t,
    so the lanes take their own paths and the warp diverges; it is the core's
    O-81 control kernel. Lane t's CRCs are the host's at seed t.

    priv: coremark-derived-priv, each thread's block in its O-83 interleaved
    region (-DCCV_PRIV_BASE, __ccv_privbase), so a warp's same-offset access is
    one line (PF-46, DA tab rev 95). Its run needs ccv-sim's defaults
    -lane-contexts 4096 and -priv-windows 1, and the launch's word 24.

    per_lane and priv: coremark-derived-pl-priv, both at once, the per-lane
    seeds' diverging warp with its blocks in the window (AR 358: the perf
    benches price the -priv forms, the pl variants included)."""
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        "sweep", os.path.join(ROOT, "tools/sweep-coremark.py"))
    sw = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(sw)
    name, mod, flag = (("coremark-derived-pl-priv", "pp", "-DCCV_SEED_PER_LANE -DCCV_PRIV_BASE")
                       if per_lane and priv else
                       ("coremark-derived-pl", "pl", "-DCCV_SEED_PER_LANE") if per_lane else
                       ("coremark-derived-priv", "pv", "-DCCV_PRIV_BASE") if priv else
                       ("coremark-derived", "cm", ""))
    sw.build(tmp, flag, mod)
    it, threads, MEMW, OUTW = 1, 32, sw.MEM, sw.OUT
    wants = [subprocess.run([f"{tmp}/host", str(it)] + ([str(t)] if per_lane else []),
                            capture_output=True, text=True, check=True).stdout.strip()
             for t in range(128 if per_lane else 1)]    # AR-20's largest shape
    want = wants[:threads] if per_lane else wants * threads
    o = f"{tmp}/{mod}.o"
    llc(f"{tmp}/{mod}-lowered.ll", o, *(td_flags(no_tail_dup=True) if mod == "cm" else ()))
    for sec in ("text", "ccv_data", "ccv_reloc", "ccv_info"):
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}", o,
                        f"{tmp}/cm.{sec}"], check=True)
    entry = next(int(l.split()[0], 16) for l in subprocess.run(
        ["llvm-nm", o], capture_output=True, text=True, check=True).stdout.splitlines()
        if " T _Z8coremark" in l)
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/cm.text", "--check"],
                         capture_output=True, text=True, check=True).stdout
    launch = [(LAUNCH + 0, threads), (LAUNCH + 24, 256), (LAUNCH + 32, MEMW),
              (LAUNCH + 36, 66000), (LAUNCH + 40, OUTW), (LAUNCH + 44, 0),
              (LAUNCH + 48, it)]

    def go(with_data, oracle, replay=None, argv=False):
        args = [SIM, f"{tmp}/cm.text", "-entry", hex(entry), "-threads", str(threads),
                "-max-steps", "100000000"] + (["-oracle", oracle] if oracle else [])
        if replay is not None:                  # launch.txt alone, as TI runs it
            mem, const = replay
            if const:
                args += ["-const-range", f"{const[0]:#x}:{const[1]:#x}"]
            for a, v in mem:
                args += ["-poke", f"{a:#x}={v}"]
        elif with_data:
            args += ["-data", f"{tmp}/cm.ccv_data", "-data-info", f"{tmp}/cm.ccv_info"]
            if os.path.getsize(f"{tmp}/cm.ccv_reloc"):
                args += ["-data-reloc", f"{tmp}/cm.ccv_reloc"]
        if replay is None:
            for a, v in launch:
                args += ["-poke", f"{a:#x}={v}"]
        for t in range(threads):
            args += ["-peek", f"{(OUTW << 16) + 8 * t:#x}", "-peek", f"{(OUTW << 16) + 8 * t + 4:#x}"]
        if argv:
            return args
        r = subprocess.run(args, capture_output=True, text=True)
        if r.returncode:
            return None
        got = {int(m[0], 16): int(m[1]) for m in
               re.findall(r"\[(0x[0-9a-f]+)\] = (\d+)", r.stdout)}
        return [f"{got[(OUTW << 16) + 8 * t] & 0xffff:04x} {got[(OUTW << 16) + 8 * t] >> 16:04x} "
                f"{got[(OUTW << 16) + 8 * t + 4] & 0xffff:04x} {got[(OUTW << 16) + 8 * t + 4] >> 16:04x}"
                for t in range(threads)]

    crcs = go(True, f"{tmp}/cm.jsonl")
    # AR 608 (3): the multi-iteration form. The same launch with word 0x20030
    # set to k runs k iterations; FA's warm region is the iterations after the
    # first (AR 608 (2)). Checked at 2 (uniform seeds); launch.txt lists the
    # host's CRCs for 1 to 4.
    multi = {k: subprocess.run([f"{tmp}/host", str(k)], capture_output=True, text=True,
                               check=True).stdout.strip() for k in range(1, 5)}
    init = json.loads(open(f"{tmp}/cm.jsonl").readline())["init"]
    ops, issued = collections.Counter(), 0
    for line in open(f"{tmp}/cm.jsonl"):
        rec = json.loads(line)
        if "op" in rec:
            ops[rec["op"]] += 1
            issued += 1
    control = go(False, f"{tmp}/ctl.jsonl")
    replayed = go(False, f"{tmp}/rp.jsonl", (init["mem"], init.get("const")))
    # FA's F17 (8): the warm region is the iterations after the first, from
    # the loop the compiler peels them into; its first instruction, found by
    # warm_scan from the runs at 1 and 2 iterations, goes to launch.txt.
    rp1 = (init["mem"], init.get("const"))
    rp2 = ([(a, 2 if a == LAUNCH + 48 else v) for a, v in init["mem"]], init.get("const"))
    it2 = go(False, None, rp2)
    want2 = ([subprocess.run([f"{tmp}/host", "2", str(t)], capture_output=True, text=True,
                             check=True).stdout.strip() for t in range(threads)]
             if per_lane else [multi[2]] * threads)
    warm, warm_res, warm_groups, warm_bad = warm_scan(go(False, None, rp1, argv=True),
                                                      go(False, None, rp2, argv=True), tmp)
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: test/coremark-derived{' ' + flag if flag else ''}, compiled; ccv-as source, reassembled\n"
        f"# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base\n"
        f"# (0x1000: function pointers are absolute); the kernel's entry is {entry:#x}.\n" + src)
    open(f"{d}/kernel.bin", "wb").write(open(f"{tmp}/cm.text", "rb").read())
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: ccv-sim kernel.bin -entry <entry> -threads <T> "
                "[-warp <w>] -const-range <const>\n# followed by the pokes: the launch "
                "block and the module's relocated data image, at its window (word 28).\n"
                "# Word 0x20030 is the iteration count; word 0x20000, ntid, follows -threads.\n"
                "# Every lane runs its own context, so AR-20's shapes are -threads 1, 32, and\n"
                "# 128 with -warp 0-3; each thread's CRCs are written to window "
                f"{OUTW:#x}, 8 bytes a thread,\n" +
                (f"# and thread t's must be the host's at seed t ({it} iteration), threads 0..127:\n"
                 + "".join(f"#   {t:2} {w}\n" for t, w in enumerate(wants)) if per_lane else
                 f"# and must be {wants[0]} ({it} iteration).\n") +
                "# More iterations (AR 608 (3)): set word 0x20030 to k; the final CRC (the\n"
                "# fourth) changes with k, and with uniform seeds every thread's must be:\n" +
                "".join(f"#   k={k}: {w}\n" for k, w in multi.items()) +
                ("# With a seed per lane, thread t's is test/coremark-derived/host.c's '<k> <t>'.\n"
                 if per_lane else "") +
                "# warm (FA's F17 (8)): the record pc (code base included, as the oracle's\n"
                "# records carry it; not an offset like entry) of the first instruction of the\n"
                "# loop over iterations 2..k, which the compiler peels off the first. A warp's\n"
                "# warm region runs from its first issue there to its exit; run with word\n"
                f"# 0x20030 at 2 or more. At 2: {warm_res} control records (branches, returns,\n"
                f"# the exit) and {warm_groups} issue groups from it, one warp.\n")
        f.write(f"threads {threads}\nctas 1\nentry {entry:#x}\nwarm {warm:#x}\n" + frame_line())
        if "const" in init:
            f.write(f"const {init['const'][0]:#x}:{init['const'][1]:#x}\n")
        f.write("cta 0\n")
        f.writelines(f"-poke {a:#x}={v}\n" for a, v in init["mem"])
    with open(f"{d}/ops.txt", "w") as f:
        f.write(f"# {name}: opcodes issued by one warp of {threads} lanes, "
                f"by ccv-sim's names; {issued} issue groups\n")
        f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
    if crcs != want:
        bad = next((t for t in range(threads) if not crcs or crcs[t] != want[t]), 0)
        print(f"  FAIL  {name}: lane {bad}: {crcs[bad] if crcs else 'did not run'}, "
              f"want {want[bad]}")
        return 1
    if replayed != want:
        print(f"  FAIL  {name}: launch.txt alone does not reproduce every lane's CRCs")
        return 1
    if it2 != want2:
        print(f"  FAIL  {name}: launch.txt with word 0x20030 = 2 does not give the host's CRCs")
        return 1
    if warm_bad or warm_res < 20000:
        print(f"  FAIL  {name}: warm boundary: {warm_bad or f'{warm_res} control records, under 20000'}")
        return 1
    if control == want:
        print(f"  FAIL  {name}: control: without the data image it still matched")
        return 1
    what = ("each lane its own seed, diverging, gives the host's CRCs at that seed"
            if per_lane else f"{threads} lanes give {wants[0]}")
    print(f"  PASS  {name}: {what}; {len(ops)} opcodes, "
          f"{issued} issue groups; launch.txt alone reproduces it, data image included"
          f", and at 2 iterations, warm from {warm:#x} ({warm_res} control records); "
          "without the image it fails")
    return 0


def export_coremark_fault(out, tmp):
    """coremark-derived-pl-fault: O-81's negative kernel (TI's rev 194). The
    per-lane-seed module compiled with -ccv-test-i16-legal, which runs its
    16-bit integers at width 16 by chwidth, as before F-199, so a chwidth
    issues while the warp is diverged and ccv-sim raises F-WIDTH. The export
    checks the fault is F-WIDTH, on a chwidth, from a partial issue mask; that
    the oracle's last record is that fault; that launch.txt alone reproduces
    it; and, as the control, that coremark-derived-pl, the same launch built as
    released, does not fault."""
    import importlib.util
    spec = importlib.util.spec_from_file_location(
        "sweep", os.path.join(ROOT, "tools/sweep-coremark.py"))
    sw = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(sw)
    sw.build(tmp, "-DCCV_SEED_PER_LANE", "pl")
    name, it, threads, MEMW, OUTW = "coremark-derived-pl-fault", 1, 32, sw.MEM, sw.OUT
    o = f"{tmp}/plf.o"
    llc(f"{tmp}/pl-lowered.ll", o, "-ccv-test-i16-legal")
    for sec in ("text", "ccv_data", "ccv_reloc", "ccv_info"):
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}", o,
                        f"{tmp}/plf.{sec}"], check=True)
    entry = next(int(l.split()[0], 16) for l in subprocess.run(
        ["llvm-nm", o], capture_output=True, text=True, check=True).stdout.splitlines()
        if " T _Z8coremark" in l)
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/plf.text", "--check"],
                         capture_output=True, text=True, check=True).stdout
    launch = [(LAUNCH + 0, threads), (LAUNCH + 24, 256), (LAUNCH + 32, MEMW),
              (LAUNCH + 36, 66000), (LAUNCH + 40, OUTW), (LAUNCH + 44, 0),
              (LAUNCH + 48, it)]
    base = [SIM, f"{tmp}/plf.text", "-entry", hex(entry), "-threads", str(threads),
            "-max-steps", "100000000"]
    data = ["-data", f"{tmp}/plf.ccv_data", "-data-info", f"{tmp}/plf.ccv_info"]
    if os.path.getsize(f"{tmp}/plf.ccv_reloc"):
        data += ["-data-reloc", f"{tmp}/plf.ccv_reloc"]
    pokes = [x for a, v in launch for x in ("-poke", f"{a:#x}={v}")]

    def fault(r):
        return next((l.strip() for l in r.stdout.splitlines() if "FAULT" in l), None)
    r = subprocess.run(base + data + pokes + ["-oracle", f"{tmp}/plf.jsonl"],
                       capture_output=True, text=True)
    first = fault(r)
    recs = [json.loads(l) for l in open(f"{tmp}/plf.jsonl")]
    init = recs[0]["init"]
    last = next((x for x in reversed(recs) if x.get("kind") == "fault"), {})
    replay = list(base)
    if "const" in init:
        replay += ["-const-range", f"{init['const'][0]:#x}:{init['const'][1]:#x}"]
    replay += [x for a, v in init["mem"] for x in ("-poke", f"{a:#x}={v}")]
    again = fault(subprocess.run(replay, capture_output=True, text=True))

    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: test/coremark-derived -DCCV_SEED_PER_LANE, compiled with\n"
        "# -ccv-test-i16-legal so that it FAULTS (O-81's negative kernel); ccv-as\n"
        "# source, reassembled byte for byte by tools/ccv-dis.py --check. Load at\n"
        f"# ccv-sim's -code-base (0x1000); the kernel's entry is {entry:#x}.\n" + src)
    open(f"{d}/kernel.bin", "wb").write(open(f"{tmp}/plf.text", "rb").read())
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: ccv-sim kernel.bin -entry <entry> -threads <T> -const-range "
                "<const>\n# followed by the pokes, as coremark-derived-pl's. It must "
                "not finish: it must raise\n# F-WIDTH at the chwidth fault.txt names, "
                "with that issue mask (O-81).\n")
        f.write(f"threads {threads}\nctas 1\nentry {entry:#x}\n" + frame_line())
        if "const" in init:
            f.write(f"const {init['const'][0]:#x}:{init['const'][1]:#x}\n")
        f.write("cta 0\n")
        f.writelines(f"-poke {a:#x}={v}\n" for a, v in init["mem"])
    with open(f"{d}/fault.txt", "w") as f:
        f.write(f"# {name}: what ccv-sim raises, and its oracle's record of the faulting\n"
                f"# instruction (kind \"fault\"), issue {last.get('seq')}.\n")
        f.write(f"FAULT={first.split()[1] if first else ''}\n{first}\n")
        f.write(json.dumps(last) + "\n")
    ok = (first and first.split()[1] == "F-WIDTH" and last.get("kind") == "fault"
          and "CHWIDTH" in last.get("op", "") and last.get("mask") != 0xffffffff
          and f"pc={last['pc']:#x}" in first)
    if not ok:
        print(f"  FAIL  {name}: want F-WIDTH on a diverged chwidth; got {first}, "
              f"record {last.get('kind')} {last.get('op')} mask {last.get('mask', 0):#x}")
        return 1
    if again != first:
        print(f"  FAIL  {name}: launch.txt alone gives {again}, not {first}")
        return 1
    print(f"  PASS  {name}: {first}, at {last['op']} (issue {last['seq']}, mask {last['mask']:#010x}); "
          "launch.txt alone raises the same; coremark-derived-pl, built as released, "
          "does not fault")
    return 0


# --- AR-24's corpus sweep: one CTA of four warps (TI's rev 227) --------------
# Each kernel runs one CTA of 128 threads as a whole, its four warps sharing
# .shared and the barriers (ccv-sim -cta), and is checked against a reference
# computed here. The inputs are small multiples of 1/8, so every product and
# sum is exact in fp32 and the float kernels' results must match exactly; the
# transcendental ones (rope, layernorm) keep the relative 1e-5 the 32-thread
# exports use. The control runs each launch without its input data.
T4 = 128
DATA = 0x30000                       # windows 3 and up hold the kernels' arrays


def q8(i, mod, off):                  # a small multiple of 1/8, exact in fp32
    return ((i * 37 + off) % mod - mod // 2) / 8.0


def layernorm128():
    H, ROWS, EPS = 512, 2, 1e-5
    x = [((i * 29) % 83 - 41) / 16.0 for i in range(ROWS * H)]
    w = [1.0 + ((i * 7) % 11) / 20.0 for i in range(H)]
    bias = [((i * 5) % 13 - 6) / 10.0 for i in range(H)]
    ctas = []
    for row in range(ROWS):
        L = Launch(T4)
        for k, win in enumerate((3, 4, 5, 6, 7, 8)):        # out mean rstd in w b
            L.ptr(32 + 8 * k, win)
        L.word(80, f2u(EPS)); L.word(84, H)
        L.floats(6, x); L.floats(7, w); L.floats(8, bias)
        L.watch(3, ROWS * H); L.watch(4, ROWS); L.watch(5, ROWS)
        r = x[row * H:(row + 1) * H]
        m = sum(r) / H
        rstd = 1.0 / math.sqrt(sum(v * v for v in r) / H - m * m + EPS)
        want = {(3 << 16) + 4 * (row * H + i): (r[i] - m) * rstd * w[i] + bias[i]
                for i in range(H)}
        want[(4 << 16) + 4 * row] = m
        want[(5 << 16) + 4 * row] = rstd
        ctas.append((L, want, 1e-5))
    return ctas


def rope_diverged128():
    _, ctas = rope(2, 1, 8, 8, (1, 1), T4)
    return [(L, want, 1e-5) for L, want in ctas]


def gemv128():
    K, NCTA = 64, 2
    rows = T4 * NCTA
    W = [q8(i, 15, 3) for i in range(rows * K)]
    x = [q8(i, 9, 1) for i in range(K)]
    y = [sum(W[r * K + k] * x[k] for k in range(K)) for r in range(rows)]
    ctas = []
    for c in range(NCTA):
        L = Launch(T4)
        L.ptr(32, 3); L.ptr(40, 4); L.ptr(48, 5); L.word(56, K)
        L.floats(4, W); L.floats(5, x); L.watch(3, rows)
        ctas.append((L, {(3 << 16) + 4 * r: y[r] for r in range(c * T4, (c + 1) * T4)}, 0))
    return ctas


def sgemm128():
    N, BX, BY, TM, TN = 32, 16, 8, 2, 2
    bpr = N // (BX * TN)
    A = [q8(i, 11, 2) for i in range(N * N)]
    B = [q8(i, 13, 5) for i in range(N * N)]
    C = [sum(A[r * N + k] * B[k * N + c] for k in range(N)) for r in range(N) for c in range(N)]
    ctas = []
    for cta in range((N // (BY * TM)) * bpr):
        brow, bcol = cta // bpr, cta % bpr
        L = Launch(T4)
        L.ptr(32, 3); L.ptr(40, 4); L.ptr(48, 5); L.word(56, N); L.word(60, bpr)
        L.floats(4, A); L.floats(5, B); L.watch(3, N * N)
        want = {(3 << 16) + 4 * (r * N + c): C[r * N + c]
                for r in range(brow * BY * TM, (brow + 1) * BY * TM)
                for c in range(bcol * BX * TN, (bcol + 1) * BX * TN)}
        ctas.append((L, want, 0))
    return ctas


def cta_reduce128():
    vin = [(i * 2654435761) % 1000 + 1 for i in range(T4)]
    def steps(v):
        n = 0
        while v > 1:
            v = 3 * v + 1 if v & 1 else v >> 1
            n += 1
        return n
    total = sum(steps(v) for v in vin)
    L = Launch(T4)
    L.ptr(32, 3); L.ptr(40, 4)
    L.ints(3, vin); L.watch(4, T4)
    return [(L, {(4 << 16) + 4 * t: total + t for t in range(T4)}, None)]


def transpose128():
    n, TILE = 64, 32
    a = [q8(i, 17, 4) for i in range(n * n)]
    ctas = []
    tiles = n // TILE
    for cta in range(tiles * tiles):
        bx, by = cta % tiles, cta // tiles
        L = Launch(T4)
        L.ptr(32, 3); L.ptr(40, 4); L.word(48, n)
        L.floats(4, a); L.watch(3, n * n)
        want = {(3 << 16) + 4 * ((bx * TILE + r) * n + by * TILE + c): a[(by * TILE + c) * n + bx * TILE + r]
                for r in range(TILE) for c in range(TILE)}
        ctas.append((L, want, 0))
    return ctas


def vadd16_128(n):
    """vadd16 and vadd16_loop for AR-24's four-warp width run (TI rev 312):
    16-bit elements, packed two to a word, little-endian. The sums wrap at 16
    bits, as (short) in the source does, and are checked exactly."""
    def pack(s):
        return [(s[2 * k] & 0xffff) | (s[2 * k + 1] & 0xffff) << 16 for k in range(len(s) // 2)]
    a = [(i * 7919 + 13) & 0xffff for i in range(n)]
    b = [(i * 104729 + 101) & 0xffff for i in range(n)]
    c = pack([(x + y) & 0xffff for x, y in zip(a, b)])
    L = Launch(T4)
    L.ptr(32, 3); L.ptr(40, 4); L.ptr(48, 5); L.word(56, n)
    L.ints(4, pack(a)); L.ints(5, pack(b)); L.watch(3, n // 2)
    return [(L, {(3 << 16) + 4 * k: v for k, v in enumerate(c)}, None)]


# name: (source, extra flags, the argument layout it must have, generator)
KERNELS128 = {
    "rope-diverged-128": ("test/cuda/fusion/rope.cu", "-Itest/cuda/fusion",
                          "p32,p40,p48,p56,s64,s68,s72,s76", rope_diverged128),
    "layernorm-128": ("test/cuda/fusion/layernorm.cu", "-Itest/cuda/fusion -DNWARP_THREADS=128",
                      "p32,p40,p48,p56,p64,p72,s80,s84", layernorm128),
    "gemv-128": ("test/cuda/gemv.cu", "", "p32,p40,p48,s56", gemv128),
    "sgemm-128": ("test/cuda/sgemm.cu", "-DBX=16 -DBY=8", "p32,p40,p48,s56,s60", sgemm128),
    "cta-reduce-128": ("test/cuda/cta-reduce.cu", "", "p32,p40", cta_reduce128),
    "transpose-128": ("test/cuda/transpose32.cu", "", "p32,p40,s48", transpose128),
    "vadd16-128": ("test/bench/vadd16.cu", "", "p32,p40,p48,s56", lambda: vadd16_128(128)),
    "vadd16_loop-128": ("test/bench/vadd16_loop.cu", "", "p32,p40,p48,s56",
                        lambda: vadd16_128(12288)),
}


def build128(name, tmp, spec=None):
    src, flags, layout, _ = spec or KERNELS128[name]
    stem = f"{tmp}/{name}"
    env = dict(os.environ, CCV_CFLAGS=f"-Itest/bench {flags}")
    subprocess.run(["./tools/cuda-to-asm.sh", src, f"{stem}.ll.s", stem],
                   cwd=ROOT, env=env, check=True, capture_output=True)
    got = re.search(r'ccv-arg-layout"="([^"]*)"', open(f"{stem}-lowered.ll").read())
    if not got or got.group(1).rstrip(",") != layout:
        sys.exit(f"export-kernels: {name}'s argument layout is "
                 f"{got.group(1) if got else 'missing'}, not {layout}")
    llc(f"{stem}-lowered.ll", f"{stem}.o")
    subprocess.run(["llvm-objcopy", "-O", "binary", "--only-section=.text",
                    f"{stem}.o", f"{stem}.bin"], check=True)
    for sec in ("ccv_data", "ccv_reloc"):
        p = f"{stem}.{sec}"
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}",
                        f"{stem}.o", p], check=True)
        if os.path.getsize(p):
            sys.exit(f"export-kernels: {name} has module data, which launch.txt "
                     "cannot carry yet")
    nm = subprocess.run(["llvm-nm", f"{stem}.o"], capture_output=True, text=True,
                        check=True).stdout
    if not any(l.split()[1:2] == ["T"] and int(l.split()[0], 16) == 0 for l in nm.splitlines()):
        sys.exit(f"export-kernels: {name}'s entry is not at offset 0")
    dis = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON, f"{stem}.bin",
                          "--check"], capture_output=True, text=True, check=True).stdout
    return dis, open(f"{stem}.bin", "rb").read()


def run128(binpath, cta, pokes, peeks, oracle):
    args = [SIM, binpath, "-threads", str(T4), "-cta", "-ctaid", str(cta), "-oracle", oracle]
    for a, v in pokes:
        args += ["-poke", f"{a:#x}={v}"]
    for a in peeks:
        args += ["-peek", f"{a:#x}"]
    r = subprocess.run(args, capture_output=True, text=True)
    if r.returncode:
        return None, (r.stderr or r.stdout).strip().splitlines()[0]
    return {int(a, 16): int(v) for a, v in
            re.findall(r"\[(0x[0-9a-f]+)\] = (\d+)", r.stdout)}, r.stdout


def matches(got, want, tol):
    for a, v in want.items():
        g = got.get(a)
        if g is None:
            return f"[{a:#x}] not read"
        if tol is None:
            if g != v:
                return f"[{a:#x}] = {g}, want {v}"
        elif not abs(u2f(g) - v) <= tol * max(1.0, abs(v)):
            return f"[{a:#x}] = {u2f(g)}, want {v}"
    return None


def export128(out, tmp):
    bad = 0
    for name, (src_path, flags, _, gen) in KERNELS128.items():
        dis, image = build128(name, tmp)
        ctas = gen()
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: {src_path}{' ' + flags if flags else ''}, compiled; ccv-as source,\n"
            "# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's\n"
            "# -code-base; entry at offset 0.\n" + dis)
        open(f"{d}/kernel.bin", "wb").write(image)
        ops, issued, wrong = collections.Counter(), 0, []
        for cta, (L, want, tol) in enumerate(ctas):
            got, text = run128(f"{d}/kernel.bin", cta, L.pokes, L.peeks, f"{tmp}/o.jsonl")
            if got is None:
                wrong.append(f"CTA {cta} did not run: {text}"); continue
            for w in range(T4 // 32):
                path = f"{tmp}/o.jsonl" if w == 0 else f"{tmp}/o.{w}.jsonl"
                for line in open(path):
                    rec = json.loads(line)
                    if "op" in rec:
                        ops[rec["op"]] += 1
                        issued += 1
            err = matches(got, want, tol)
            if err:
                wrong.append(f"CTA {cta} {err}")
            # The control: the same launch without its input data must not match.
            bare = [(a, v) for a, v in L.pokes if a < DATA]
            got0, _ = run128(f"{d}/kernel.bin", cta, bare, L.peeks, f"{tmp}/c.jsonl")
            if got0 is not None and matches(got0, want, tol) is None:
                wrong.append(f"control: CTA {cta} without its input data still matched")
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: ccv-sim kernel.bin -threads {T4} -cta -ctaid <cta>, followed by\n"
                    "# that CTA's pokes. One CTA of four warps a run, sharing .shared and the\n"
                    "# barriers; with the skeleton, the four warps' records are oracle.jsonl and\n"
                    "# oracle.<w>.jsonl. Results are checked exactly"
                    + (", or to a relative 1e-5 for its transcendentals" if any(t for _, _, t in ctas) else "")
                    + " (export-kernels.py).\n")
            f.write(f"threads {T4}\nwarps {T4 // 32}\nctas {len(ctas)}\n" + frame_line())
            for cta, e in enumerate(ctas):
                f.write(f"cta {cta}\n")
                f.writelines(f"-poke {a:#x}={v}\n" for a, v in e[0].pokes)
        with open(f"{d}/ops.txt", "w") as f:
            f.write(f"# {name}: opcodes issued over the launch's {len(ctas)} CTAs of four warps, "
                    f"by ccv-sim's names; {issued} issue groups\n")
            f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
        if wrong:
            bad = 1
            print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        else:
            print(f"  PASS  {name}: {len(ctas)} CTA(s) of {T4} threads, four warps, match the "
                  f"reference; {len(ops)} opcodes, {issued} issue groups; without its input "
                  "data each fails")
    return bad


# --- AR-24's L1 capacity traces (AR's rev 229) -------------------------------
# gemv, sgemm and transpose at sizes whose working sets span about 64 KiB to
# 1 MiB, as one-warp CTAs meant to run four resident on a core, so they
# compete for L1. The inputs are megabytes, so they ship as files of
# little-endian words beside launch.txt, loaded with ccv-sim -load (whose
# oracle init record lists them as pokes), and each CTA's result is read back
# with -dump. Inputs are small multiples of 1/8 and every sum is exact in
# fp32, so results are checked bit for bit. The control runs each CTA without
# its loaded inputs. The arrays sit in windows 0x20, 0x60 and 0xA0 (2, 6 and
# 10 MiB), clear of the launch block and of .local's windows from 256 up.
import array

WA, WB, WC = 0x20, 0x60, 0xA0


def fbits(xs):
    return array.array("f", xs)


def l1_gemv(K):
    T, NCTA = 32, 8
    rows = T * NCTA
    W = [q8(i, 15, 3) for i in range(rows * K)]
    x = [q8(i, 9, 1) for i in range(K)]
    y = [sum(W[r * K + k] * x[k] for k in range(K)) for r in range(rows)]
    ctas = []
    for c in range(NCTA):
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.ptr(48, WB); L.word(56, K)
        ctas.append((L, (WC << 16) + 4 * c * T, y[c * T:(c + 1) * T], 1))
    return T, {"W.bin": (WA, fbits(W)), "x.bin": (WB, fbits(x))}, ctas, \
        f"gemv.cu, K {K}: W is {rows} x {K} floats ({rows * K * 4 // 1024} KiB)"


def l1_sgemm(N, NCTA=16, T=32, BX=8, BY=4):
    TM, TN = 2, 2
    bpr = N // (BX * TN)
    A = [q8(i, 11, 2) for i in range(N * N)]
    B = [q8(i, 13, 5) for i in range(N * N)]
    ctas = []
    for cta in range(NCTA):          # row band 0: every CTA reads the same rows of A
        brow, bcol = cta // bpr, cta % bpr
        rows = range(brow * BY * TM, (brow + 1) * BY * TM)
        cols = range(bcol * BX * TN, (bcol + 1) * BX * TN)
        want = []
        for r in rows:
            for c in range(N):
                want.append(sum(A[r * N + k] * B[k * N + c] for k in range(N))
                            if c in cols else None)
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.ptr(48, WB); L.word(56, N); L.word(60, bpr)
        ctas.append((L, (WC << 16) + 4 * rows[0] * N, want, 1))
    return T, {"A.bin": (WA, fbits(A)), "B.bin": (WB, fbits(B))}, ctas, \
        f"sgemm.cu, N {N}, {BX} x {BY} threads a CTA: A and B are {N * N * 4 // 1024} KiB each; " \
        f"CTAs 0-{NCTA - 1} of {(N // (BY * TM)) * bpr}, row bands 0-{(NCTA - 1) // bpr}, so " \
        f"{bpr} CTAs share each band's rows of A"


def l1_transpose(n, T=32):
    TILE = 32
    a = [q8(i, 17, 4) for i in range(n * n)]
    tiles = n // TILE
    ctas = []
    for cta in range(tiles * tiles):
        bx, by = cta % tiles, cta // tiles
        want = []
        for r in range(TILE):
            for c in range(n):
                want.append(a[(by * TILE + (c - by * TILE)) * n + bx * TILE + r]
                            if by * TILE <= c < (by + 1) * TILE else None)
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.word(48, n)
        ctas.append((L, (WC << 16) + 4 * (bx * TILE) * n, want, 1))
    return T, {"in.bin": (WA, fbits(a))}, ctas, \
        f"transpose32.cu -DROWS=1, n {n}: {n * n * 4 // 1024} KiB in and out; every CTA"


# name: (source, flags, argument layout, generator)
KERNELS_L1 = {
    "gemv-k128":      ("test/cuda/gemv.cu", "", "p32,p40,p48,s56", lambda: l1_gemv(128)),
    "gemv-k512":      ("test/cuda/gemv.cu", "", "p32,p40,p48,s56", lambda: l1_gemv(512)),
    "gemv-k2048":     ("test/cuda/gemv.cu", "", "p32,p40,p48,s56", lambda: l1_gemv(2048)),
    "sgemm-n256":     ("test/cuda/sgemm.cu", "", "p32,p40,p48,s56,s60", lambda: l1_sgemm(256)),
    "sgemm-n512":     ("test/cuda/sgemm.cu", "", "p32,p40,p48,s56,s60", lambda: l1_sgemm(512)),
    "transpose-n128": ("test/cuda/transpose32.cu", "-DROWS=1", "p32,p40,s48", lambda: l1_transpose(128)),
    "transpose-n256": ("test/cuda/transpose32.cu", "-DROWS=1", "p32,p40,s48", lambda: l1_transpose(256)),
    "transpose-n512": ("test/cuda/transpose32.cu", "-DROWS=1", "p32,p40,s48", lambda: l1_transpose(512)),
}


def export_l1(out, tmp):
    bad = 0
    for name, (src_path, flags, layout, gen) in KERNELS_L1.items():
        dis, image = build128(name, tmp, (src_path, flags, layout, None))
        T, files, ctas, what = gen()
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: {src_path}{' ' + flags if flags else ''}, compiled; ccv-as source,\n"
            "# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's\n"
            "# -code-base; entry at offset 0.\n" + dis)
        open(f"{d}/kernel.bin", "wb").write(image)
        loads = []
        for fname, (win, data) in files.items():
            with open(f"{d}/{fname}", "wb") as f:
                data.tofile(f)
            loads += ["-load", f"{win << 16:#x}={d}/{fname}"]
        ops, issued, wrong = collections.Counter(), 0, []
        for cta, (L, at, want, _) in enumerate(ctas):
            def go(with_loads, oracle):
                args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-ctaid", str(cta),
                        "-context", str(cta % 4), "-max-steps", "200000000",
                        "-dump", f"{at:#x},{4 * len(want)},{tmp}/dump.bin"]
                if oracle:
                    args += ["-oracle", oracle]
                if with_loads:
                    args += loads
                for a, v in L.pokes:
                    args += ["-poke", f"{a:#x}={v}"]
                r = subprocess.run(args, capture_output=True, text=True)
                if r.returncode:
                    return None
                got = array.array("f")
                with open(f"{tmp}/dump.bin", "rb") as f:
                    got.fromfile(f, len(want))
                return got
            got = go(True, f"{tmp}/l1.jsonl")
            if got is None:
                wrong.append(f"CTA {cta} did not run"); continue
            for line in open(f"{tmp}/l1.jsonl"):
                if line.startswith('{"seq"'):
                    issued += 1
                    ops[json.loads(line)["op"]] += 1
            want32 = fbits([0.0 if v is None else v for v in want])
            bad_at = next((i for i, v in enumerate(want) if v is not None and got[i] != want32[i]), None)
            if bad_at is not None:
                wrong.append(f"CTA {cta} [{at + 4 * bad_at:#x}] = {got[bad_at]}, want {want[bad_at]}")
            got0 = go(False, None)
            if got0 is not None and all(v is None or got0[i] == want32[i] for i, v in enumerate(want)):
                wrong.append(f"control: CTA {cta} without its loaded inputs still matched")
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: {what}.\n"
                    f"# One-warp CTAs, meant to run four resident on a core (CTA c on hardware\n"
                    f"# context c mod 4), so they compete for L1 (AR's rev 229). Each CTA alone is\n"
                    f"# ccv-sim kernel.bin -threads {T} -ctaid <cta> -context <cta mod 4>, the\n"
                    "# 'load' lines as -load=<addr>=<file> (files of little-endian words, in this\n"
                    "# directory), then that CTA's pokes. Results are checked bit for bit\n"
                    "# (export-kernels.py), and without the loaded inputs each CTA fails.\n")
            f.write(f"threads {T}\nresident 4\nctas {len(ctas)}\n" + frame_line())
            for fname, (win, data) in files.items():
                f.write(f"load {win << 16:#x} {fname} {len(data) * 4}\n")
            for cta, (L, _, _, _) in enumerate(ctas):
                f.write(f"cta {cta}\n")
                f.writelines(f"-poke {a:#x}={v}\n" for a, v in L.pokes)
        with open(f"{d}/ops.txt", "w") as f:
            f.write(f"# {name}: opcodes issued over the launch's {len(ctas)} CTAs, "
                    f"by ccv-sim's names; {issued} issue groups\n")
            f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
        if wrong:
            bad = 1
            print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        else:
            print(f"  PASS  {name}: {len(ctas)} one-warp CTAs exact; {issued} issue groups; "
                  "without the loaded inputs each fails")
    return bad


# --- kernels-occ: IPC at occupancy (AR 656, PF-76; CP-146) --------------------
# Workloads launched with enough CTAs to fill a core's 32 warp contexts, for
# TI's skeleton to measure IPC at full occupancy: sgemm, transpose, a CTA
# reduction, a 5-point stencil, the STREAM triad, a 256-bin histogram and the
# production path tracer. Every CTA is four warps, 128 threads (AR 660: the
# core holds 8 resident CTAs, CCV_P_MAX_CTA), and CTA c's warp w runs on
# hardware context (c mod 8) * 4 + w, so 32 warps are resident. Every CTA
# reads the same launch block (TI-1058: the skeleton takes one initial memory
# for the grid) and writes only its own words, so each checks alone. Each CTA's
# result is checked bit for bit (inputs are small multiples of 1/8, so every
# fp32 sum is exact) and fails without its inputs. ops.txt adds the
# operations by class that ccv-sim -op-classes counts (CP-146: lanes after
# predication; FMA 2, mad 2, dp2 4, dp4 8; formats from the operand width),
# summed over the launch's CTAs, for FLOPS and OPS per cycle.
OCC_RESIDENT = 32


def occ_words(want):
    return [None if v is None else v & 0xffffffff if isinstance(v, int) else f2u(v)
            for v in want]


def occ_l1(gen):
    def g():
        T, files, ctas, what = gen()
        return T, files, [(L, at, occ_words(w)) for L, at, w, _ in ctas], what
    return g


def occ_stencil(nx=256, ny=64):
    T = 128
    a = [q8(i, 19, 6) for i in range(nx * ny)]
    out = []
    for y in range(ny):
        for x in range(nx):
            i = y * nx + x
            out.append(a[i] if x in (0, nx - 1) or y in (0, ny - 1) else
                       0.5 * a[i] + 0.125 * (a[i - 1] + a[i + 1] + a[i - nx] + a[i + nx]))
    ctas = []
    for y in range(ny):
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.word(48, nx); L.word(52, ny)
        ctas.append((L, (WC << 16) + 4 * y * nx, occ_words(out[y * nx:(y + 1) * nx])))
    return T, {"in.bin": (WA, fbits(a))}, ctas, \
        f"stencil.cu, {nx} x {ny}: a CTA a row, each reading the rows above and below"


def occ_triad(ncta=32, chunk=1024):
    T, s = 128, 3.0
    b = [q8(i, 23, 7) for i in range(ncta * chunk)]
    c = [q8(i, 29, 3) for i in range(ncta * chunk)]
    ctas = []
    for k in range(ncta):
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.ptr(48, WB); L.word(56, f2u(s)); L.word(60, chunk)
        r = range(k * chunk, (k + 1) * chunk)
        ctas.append((L, (WC << 16) + 4 * k * chunk, occ_words([b[i] + s * c[i] for i in r])))
    return T, {"b.bin": (WA, fbits(b)), "c.bin": (WB, fbits(c))}, ctas, \
        f"triad.cu, a = b + 3 c over {ncta * chunk} floats: CTA c the {chunk} from c * {chunk}"


def occ_histogram(ncta=32, chunk=1024):
    T, BINS = 128, 256
    x = [(i * 2654435761 >> 7) % 100003 for i in range(ncta * chunk)]
    ctas = []
    for k in range(ncta):
        h = [0] * BINS
        for v in x[k * chunk:(k + 1) * chunk]:
            h[v & (BINS - 1)] += 1
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.word(48, chunk)
        ctas.append((L, (WC << 16) + 4 * BINS * k, h))
    return T, {"in.bin": (WA, array.array("I", x))}, ctas, \
        f"histogram.cu, {ncta * chunk} words into 256 bins: CTA c counts the {chunk} from " \
        f"c * {chunk} in a .shared sub-histogram a warp (TI-1063), then stores their sum " \
        f"at hist + 256 c, a partial histogram a CTA (TI-1058); the launch's is their sum"


def occ_cta_reduce(ncta=8):
    T = 128
    x = [(i * 2654435761) % 1000 + 1 for i in range(ncta * T)]
    ctas = []
    for k in range(ncta):
        total = 0
        for v in x[k * T:(k + 1) * T]:
            while v > 1:
                v = 3 * v + 1 if v & 1 else v >> 1
                total += 1
        L = Launch(T)
        L.ptr(32, WA); L.ptr(40, WC)
        ctas.append((L, (WC << 16) + 4 * T * k, [total + t for t in range(T)]))
    return T, {"in.bin": (WA, array.array("I", x))}, ctas, \
        f"cta-reduce-grid.cu: {ncta} CTAs of four warps, CTA c reducing in[128 c ...] " \
        f"into out[128 c ...] (TI-1058: one launch block for the grid)"


# AR 753 (DA rev 199): MLC is 8 MiB, shared by up to four cores, and a core's
# share when four are loaded is 2 MiB. The bandwidth workloads below touch at
# least 32 MiB (four MLCs' worth), so no recipe holds them, and their arrays
# sit from 1 GiB up (windows 0x4000, 0x5000, 0x6000), clear of .local's spill
# and O-83 regions, which end below 1 GiB at local_base 256. sgemm-n768's
# working set, 6.75 MiB, falls between the two recipes' MLC (2 and 8 MiB):
# every row band rereads all of B, 2.25 MiB.
# Their inputs would take release/ past its cap, so each is a tile of OCC_TILE
# words (a prime, so no stride of the arrays' shapes lines up with it, and
# scrambled, so no shorter period sits inside it) repeated over the array:
# launch.txt's 'tile' lines, ccv-sim -tile.
BA, BB, BC = 0x4000, 0x5000, 0x6000
OCC_TILE = 4093


def occ_tiled(n, mod, off):
    """The tile and the n words it fills: q8 of a quadratic scramble of k mod
    OCC_TILE, so small multiples of 1/8, exact in every sum here."""
    tile = array.array("f", (q8((k * k + 3 * k) % OCC_TILE, mod, off)
                             for k in range(OCC_TILE)))
    full = (tile * (n // OCC_TILE + 1))[:n]
    return tile, full


def occ_triad_big(ncta=256, chunk=12288):
    T, s, n = 128, 3.0, ncta * chunk
    bt, b = occ_tiled(n, 23, 7)
    ct, c = occ_tiled(n, 29, 3)
    ctas = []
    for k in range(ncta):
        L = Launch(T)
        L.ptr(32, BC); L.ptr(40, BA); L.ptr(48, BB); L.word(56, f2u(s)); L.word(60, chunk)
        r = range(k * chunk, (k + 1) * chunk)
        ctas.append((L, (BC << 16) + 4 * k * chunk, [f2u(b[i] + s * c[i]) for i in r]))
    mib = 3 * n * 4 >> 20
    return T, {"b.bin": (BA, bt, 4 * n), "c.bin": (BB, ct, 4 * n)}, ctas, \
        f"triad.cu, a = b + 3 c over {n} floats, {mib} MiB in all (AR 753): CTA c the " \
        f"{chunk} from c * {chunk}"


def occ_transpose_big(n=2048):
    T, TILE = 128, 32
    at, a = occ_tiled(n * n, 17, 4)
    tiles = n // TILE
    ctas = []
    for cta in range(tiles * tiles):
        bx, by = cta % tiles, cta // tiles
        L = Launch(T)
        L.ptr(32, BC); L.ptr(40, BA); L.word(48, n)
        segs = []
        for r in range(TILE):        # out row bx*32 + r, columns by*32 ...: in's column
            o = (bx * TILE + r) * n + by * TILE
            segs.append(((BC << 16) + 4 * o,
                         [f2u(a[(by * TILE + t) * n + bx * TILE + r]) for t in range(TILE)]))
        ctas.append((L, segs))
    return T, {"in.bin": (BA, at, 4 * n * n)}, ctas, \
        f"transpose32.cu -DROWS=4, n {n}: {n * n * 4 >> 20} MiB in and out (AR 753); " \
        f"CTA c the tile (c mod {tiles}, c / {tiles}), each checked on its 32 x 32 tile"


def occ_sgemm_full(N=768, BX=16, BY=8):
    import numpy as np
    T, TM, TN = BX * BY, 2, 2
    bpr = N // (BX * TN)
    At, A = occ_tiled(N * N, 11, 2)
    Bt, B = occ_tiled(N * N, 13, 5)
    C = (np.array(A, dtype=np.float64).reshape(N, N) @
         np.array(B, dtype=np.float64).reshape(N, N)).astype(np.float32)
    Cw = C.view(np.uint32)
    ctas = []
    for cta in range((N // (BY * TM)) * bpr):
        brow, bcol = cta // bpr, cta % bpr
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.ptr(48, WB); L.word(56, N); L.word(60, bpr)
        c0 = bcol * BX * TN
        segs = [((WC << 16) + 4 * (r * N + c0), [int(v) for v in Cw[r, c0:c0 + BX * TN]])
                for r in range(brow * BY * TM, (brow + 1) * BY * TM)]
        ctas.append((L, segs))
    mib = 3 * N * N * 4 / (1 << 20)
    return T, {"A.bin": (WA, At, 4 * N * N), "B.bin": (WB, Bt, 4 * N * N)}, ctas, \
        f"sgemm.cu, N {N}, {BX} x {BY} threads a CTA, the whole grid: A, B and C are " \
        f"{N * N * 4 / (1 << 20):g} MiB each, {mib:g} MiB in all, and every row band " \
        f"rereads all of B (AR 753: between a loaded core's 2 MiB of MLC and a lone core's 8)"


# name: (source, flags, argument layout, generator)
KERNELS_OCC = {
    "sgemm-n256":     ("test/cuda/sgemm.cu", "-DBX=16 -DBY=8", "p32,p40,p48,s56,s60",
                       occ_l1(lambda: l1_sgemm(256, 32, 128, 16, 8))),
    "transpose-n256": ("test/cuda/transpose32.cu", "-DROWS=4", "p32,p40,s48",
                       occ_l1(lambda: l1_transpose(256, 128))),
    "cta-reduce":     ("test/bench/cta-reduce-grid.cu", "", "p32,p40", occ_cta_reduce),
    "stencil":        ("test/bench/stencil.cu", "", "p32,p40,s48,s52", occ_stencil),
    "triad":          ("test/bench/triad.cu", "", "p32,p40,p48,s56,s60", occ_triad),
    "histogram":      ("test/bench/histogram.cu", "", "p32,p40,s48", occ_histogram),
    "triad-36mib":    ("test/bench/triad.cu", "", "p32,p40,p48,s56,s60", occ_triad_big),
    "transpose-n2048": ("test/cuda/transpose32.cu", "-DROWS=4", "p32,p40,s48",
                        occ_transpose_big),
    "sgemm-n768":     ("test/cuda/sgemm.cu", "-DBX=16 -DBY=8", "p32,p40,p48,s56,s60",
                       occ_sgemm_full),
}
OCC_CLASSES = ("thread-instrs", "int-ops", "fp32-ops", "fp16-ops", "bf16-ops", "fp8-ops",
               "fp64-ops", "fp-other", "sfu")


def occ_context(cta, warps):
    return (cta % (OCC_RESIDENT // warps)) * warps


def occ_classes(path, into):
    for line in open(path):
        k, v = line.split()
        into[k] += int(v)


def occ_ops_txt(d, name, ncta, warps, issued, ops, classes):
    with open(f"{d}/ops.txt", "w") as f:
        f.write(f"# {name}: opcodes issued over the launch's {ncta} CTAs of {warps} warp"
                f"{'s' if warps > 1 else ''}, by ccv-sim's names; {issued} issue groups\n")
        f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
        f.write("# Operations by class over the launch (CP-146, ccv-sim -op-classes): lanes\n"
                "# after predication; fma and mad 2, dp2 4, dp4 8; see the release README.\n")
        f.writelines(f"class {k:<14} {classes[k]}\n" for k in OCC_CLASSES)


def export_occ(out, tmp):
    bad = 0
    for name, (src_path, flags, layout, gen) in KERNELS_OCC.items():
        dis, image = build128(name, tmp, (src_path, flags, layout, None))
        T, files, ctas, what = gen()
        warps = T // 32
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: {src_path}{' ' + flags if flags else ''}, compiled; ccv-as source,\n"
            "# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's\n"
            "# -code-base; entry at offset 0.\n" + dis)
        open(f"{d}/kernel.bin", "wb").write(image)
        loads = []
        # (window, words) loads the file; (window, tile, bytes) repeats it (AR 753)
        for fname, (win, data, *fill) in files.items():
            with open(f"{d}/{fname}", "wb") as f:
                data.tofile(f)
            loads += (["-tile", f"{win << 16:#x}={d}/{fname},{fill[0]}"] if fill else
                      ["-load", f"{win << 16:#x}={d}/{fname}"])
        ops, issued, wrong = collections.Counter(), 0, []
        classes = collections.Counter()
        for cta, e in enumerate(ctas):
            # (L, at, want), one range, or (L, [(at, want), ...]), several
            L, segs = (e[0], [(e[1], e[2])]) if len(e) == 3 else e
            def go(full, count):
                args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-ctaid", str(cta),
                        "-context", str(occ_context(cta, warps)), "-max-steps", "200000000"]
                for j, (at, want) in enumerate(segs):
                    args += ["-dump", f"{at:#x},{4 * len(want)},{tmp}/dump.{j}.bin"]
                if warps > 1:
                    args.append("-cta")
                if count:
                    args += [f"-op-classes={tmp}/classes.txt", f"-op-counts={tmp}/counts.txt"]
                if full:
                    args += loads
                for a, v in L.pokes:
                    if full or LAUNCH <= a < LAUNCH + 0x100:
                        args += ["-poke", f"{a:#x}={v}"]
                r = subprocess.run(args, capture_output=True, text=True)
                if r.returncode:
                    return None
                gots = []
                for j, (_, want) in enumerate(segs):
                    got = array.array("I")
                    with open(f"{tmp}/dump.{j}.bin", "rb") as f:
                        got.fromfile(f, len(want))
                    gots.append(got)
                return gots
            gots = go(True, True)
            if gots is None:
                wrong.append(f"CTA {cta} did not run"); continue
            occ_classes(f"{tmp}/classes.txt", classes)
            for line in open(f"{tmp}/counts.txt"):   # ccv-sim -op-counts (AR 753)
                w = line.split()
                if w[0] == "issue-groups":
                    issued += int(w[1])
                else:
                    ops[w[1]] += int(w[2])
            for (at, want), got in zip(segs, gots):
                bad_at = next((i for i, v in enumerate(want) if v is not None and got[i] != v),
                              None)
                if bad_at is not None:
                    wrong.append(f"CTA {cta} [{at + 4 * bad_at:#x}] = {got[bad_at]:#x}, "
                                 f"want {want[bad_at]:#x}")
                    break
            gots0 = go(False, False)
            if gots0 is not None and all(v is None or g0[i] == v for (_, want), g0 in
                                         zip(segs, gots0) for i, v in enumerate(want)):
                wrong.append(f"control: CTA {cta} without its inputs still matched")
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: {what}.\n"
                    f"# {len(ctas)} CTAs of {warps} warp{'s' if warps > 1 else ''}, meant to run "
                    f"{OCC_RESIDENT // warps} resident on a core, filling its {OCC_RESIDENT} warp\n"
                    f"# contexts (AR 656): CTA c's warp w on context (c mod "
                    f"{OCC_RESIDENT // warps}) * {warps} + w. Each CTA alone is\n"
                    f"# ccv-sim kernel.bin -threads {T}{' -cta' if warps > 1 else ''} -ctaid <cta> "
                    "-context <its warp 0's>, the 'load' lines as\n"
                    "# -load=<addr>=<file> (files of little-endian words, in this directory)"
                    + (" and\n# the 'tile' lines as -tile=<addr>=<file>,<bytes> (the file's words "
                       "repeated over\n# <bytes>)" if any(len(v) == 3 for v in files.values())
                       else "") + ", then\n"
                    "# that CTA's pokes. Results are checked bit for bit (export-kernels.py\n"
                    "# --occ), and without its inputs each CTA fails.\n")
            f.write(f"threads {T}\n" + (f"warps {warps}\n" if warps > 1 else "") +
                    f"resident {OCC_RESIDENT // warps}\nctas {len(ctas)}\n" + frame_line())
            for fname, (win, data, *fill) in files.items():
                f.write(f"tile {win << 16:#x} {fname} {fill[0]}\n" if fill else
                        f"load {win << 16:#x} {fname} {len(data) * 4}\n")
            for cta, e in enumerate(ctas):
                f.write(f"cta {cta}\n")
                f.writelines(f"-poke {a:#x}={v}\n" for a, v in e[0].pokes)
        occ_ops_txt(d, name, len(ctas), warps, issued, ops, classes)
        if wrong:
            bad = 1
            print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        else:
            print(f"  PASS  {name}: {len(ctas)} CTAs of {warps} warp{'s' if warps > 1 else ''} "
                  f"exact; {issued} issue groups; {classes['thread-instrs']} thread "
                  f"instructions, fp32 {classes['fp32-ops']}, int {classes['int-ops']}; "
                  "without its inputs each fails")
    return bad

def export_pathtrace_grid(out, tmp, ncta=8, W=32, H=32, SPP=4, T=128):
    """pathtrace-grid (AR 656, CP-146): the production path tracer as ncta
    CTAs of T threads (test/pathtrace/kernel-grid.cu; AR 660: four warps),
    CTA c's warp w on context (c mod 8) * 4 + w, so a core's 32 contexts hold
    one launch. W x H at SPP samples a pixel; the launch's T * ncta threads each render the tiles kernel-prod.cu gives
    thread t of that many. Each CTA runs alone with every other word of acc
    and visits zero; their union must equal test/pathtrace/host.c (-DPT_PROD)
    bit for bit, every CTA must write something, launch.txt alone must
    reproduce it, and without the scene it must fail."""
    D, ACC, VIS, NT, name = f"{ROOT}/test/pathtrace", 0x10, 0x40, T * ncta, "pathtrace-grid"
    warps = T // 32
    env = dict(os.environ, CCV_CFLAGS=f"-I{ROOT}/test/bench -I{D} -ffp-contract=off")
    subprocess.run([f"{ROOT}/tools/cuda-to-ir.sh", f"{D}/kernel-grid.cu", f"{tmp}/pg.ll"],
                   env=env, check=True, capture_output=True)
    subprocess.run(["opt", f"-load-pass-plugin={ROOT}/build/CCVLowerKernelArgs.so",
                    "-passes=function(infer-address-spaces),ccv-lower-kernel-args,"
                    "function(instcombine,gvn,simplifycfg)",
                    "-S", f"{tmp}/pg.ll", "-o", f"{tmp}/pg-lowered.ll"], check=True, capture_output=True)
    subprocess.run(["cc", "-O1", "-ffp-contract=off", "-fno-math-errno", "-DPT_PROD", f"-I{D}",
                    "-o", f"{tmp}/pg-host", f"{D}/host.c", "-lm"], check=True)
    o = f"{tmp}/pg.o"
    llc(f"{tmp}/pg-lowered.ll", o, *ifcvt_flags())
    for sec in ("text", "ccv_data", "ccv_reloc", "ccv_info"):
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}", o,
                        f"{tmp}/pg.{sec}"], check=True)
    entry = next(int(l.split()[0], 16) for l in subprocess.run(
        ["llvm-nm", o], capture_output=True, text=True, check=True).stdout.splitlines()
        if " T _Z14pathtrace_grid" in l)
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/pg.text", "--check"],
                         capture_output=True, text=True, check=True).stdout
    image = open(f"{tmp}/pg.text", "rb").read()
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(f"{d}/kernel.bin", "wb").write(image)
    launch = [(0, T), (24, 256), (32, ACC), (36, 0), (40, VIS), (44, 0),
              (48, W), (52, H), (56, SPP), (60, NT)]
    launch = [(LAUNCH + a, v) for a, v in launch]

    def run(cta, mode, oracle=None):
        args = [SIM, f"{d}/kernel.bin", "-entry", hex(entry), "-threads", str(T), "-cta",
                "-ctaid", str(cta), "-context", str(occ_context(cta, warps)),
                "-max-steps", "2000000000",
                "-dump", f"{ACC << 16:#x},{12 * W * H},{tmp}/pg.acc",
                "-dump", f"{VIS << 16:#x},{4 * NT},{tmp}/pg.vis"]
        if oracle:
            args += ["-oracle", oracle, f"-op-classes={tmp}/classes.txt"]
        if mode == "data":
            args += ["-data", f"{tmp}/pg.ccv_data", "-data-info", f"{tmp}/pg.ccv_info"]
            if os.path.getsize(f"{tmp}/pg.ccv_reloc"):
                args += ["-data-reloc", f"{tmp}/pg.ccv_reloc"]
            args += [x for a, v in launch for x in ("-poke", f"{a:#x}={v}")]
        elif mode == "bare":
            args += [x for a, v in launch for x in ("-poke", f"{a:#x}={v}")]
        else:                                    # launch.txt alone: (const, pokes)
            const, pokes = mode
            if const:
                args += ["-const-range", f"{const[0]:#x}:{const[1]:#x}"]
            args += ["-load", f"{scene[0]:#x}={d}/scene.bin"]
            args += [x for a, v in pokes for x in ("-poke", f"{a:#x}={v}")]
        if subprocess.run(args, capture_output=True).returncode:
            return None
        return (array.array("I", open(f"{tmp}/pg.acc", "rb").read()),
                array.array("I", open(f"{tmp}/pg.vis", "rb").read()))

    want = subprocess.run([f"{tmp}/pg-host", str(W), str(H), str(SPP), str(NT)],
                          capture_output=True, text=True, check=True).stdout.split("\n")[:-1]
    acc, vis = array.array("I", [0] * (3 * W * H)), array.array("I", [0] * NT)
    rep_acc, rep_vis = array.array("I", [0] * (3 * W * H)), array.array("I", [0] * NT)
    ops, issued, classes, wrong, init = collections.Counter(), 0, collections.Counter(), [], None
    scene, pokes = [], []
    for cta in range(ncta):
        got = run(cta, "data", f"{tmp}/pg.jsonl")
        if got is None:
            wrong.append(f"CTA {cta} did not run"); continue
        occ_classes(f"{tmp}/classes.txt", classes)
        with open(f"{tmp}/pg.jsonl") as f:
            rec = json.loads(f.readline())["init"]
            init = init or rec
            for line in f:
                i = line.find('"op":"')
                if i >= 0:
                    ops[line[i + 6:line.index('"', i + 6)]] += 1
                    issued += 1
        wrote = False
        for into, part in ((acc, got[0]), (vis, got[1])):
            for i, v in enumerate(part):
                if v:
                    if into[i]:
                        wrong.append(f"CTA {cta} wrote word {i} that another CTA wrote")
                    into[i] = v
                    wrote = True
        if not wrote:
            wrong.append(f"CTA {cta} wrote nothing")
        if cta == 0:
            # The scene, the same for every CTA, ships once as a load file:
            # the init record's one run of words at the const range.
            c0, c1 = init["const"]
            words = [(a, v) for a, v in init["mem"] if c0 <= a < c1]
            if [a for a, _ in words] != list(range(c0, c0 + 4 * len(words), 4)):
                sys.exit("export-kernels: pathtrace-grid's scene is not one run of words")
            scene[:] = [c0, len(words)]
            with open(f"{d}/scene.bin", "wb") as f:
                array.array("I", [v for _, v in words]).tofile(f)
            pokes[:] = [(a, v) for a, v in init["mem"] if not c0 <= a < c1]
        rep = run(cta, (init.get("const"), pokes))
        if rep is None or rep != got:
            wrong.append(f"CTA {cta}: launch.txt alone does not reproduce it")
        bare = run(cta, "bare")
        if bare is not None and bare == got:
            wrong.append(f"control: CTA {cta} without the scene still matched")
    have = ([" ".join(f"{x:08x}" for x in acc[3 * p:3 * p + 3]) for p in range(W * H)] +
            [f"v {struct.unpack('<i', struct.pack('<I', v))[0]}" for v in vis])
    if not wrong and have != want:
        i = next(i for i in range(len(want)) if have[i] != want[i])
        wrong.append(f"line {i}: {have[i]}, want {want[i]}")
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: test/pathtrace/kernel-grid.cu, compiled; ccv-as source, reassembled\n"
        "# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;\n"
        f"# the kernel's entry is {entry:#x}.\n" + src)
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: the production path tracer (AR 612) as {ncta} CTAs of {warps} warps, meant\n"
                f"# to run {OCC_RESIDENT // warps} resident on a core (AR 656, AR 660): CTA c's warp w on "
                f"context (c mod {OCC_RESIDENT // warps}) * {warps} + w.\n"
                f"# Each CTA alone is ccv-sim kernel.bin -entry <entry> -threads {T} -cta -ctaid <cta>\n"
                "# -context <its warp 0's>\n"
                "# -const-range <const>, the 'load' line as -load=<addr>=scene.bin (the\n"
                "# module's relocated data image, little-endian words), then its pokes, the\n"
                "# launch block, the same for every CTA. Launch words:\n"
                f"# 0x20020 acc's window ({ACC:#x}: W*H pixels of three float sums), 0x20028\n"
                f"# visits' window ({VIS:#x}: a word a thread), 0x20030 w ({W}), 0x20034 h ({H}),\n"
                f"# 0x20038 samples a pixel ({SPP}), 0x2003c the launch's threads ({NT}). Thread\n"
                f"# {T}c + l renders kernel-prod.cu's tiles for thread {T}c + l of {NT}; the CTAs'\n"
                "# words together must equal what test/pathtrace/host.c (built -DPT_PROD)\n"
                f"# prints for '{W} {H} {SPP} {NT}' (export-kernels.py --occ).\n")
        f.write(f"threads {T}\nwarps {warps}\nresident {OCC_RESIDENT // warps}\nctas {ncta}\n"
                f"entry {entry:#x}\n" + frame_line())
        if init and "const" in init:
            f.write(f"const {init['const'][0]:#x}:{init['const'][1]:#x}\n")
        if scene:
            f.write(f"load {scene[0]:#x} scene.bin {4 * scene[1]}\n")
        for cta in range(ncta):
            f.write(f"cta {cta}\n")
            f.writelines(f"-poke {a:#x}={v}\n" for a, v in pokes)
    occ_ops_txt(d, name, ncta, warps, issued, ops, classes)
    if wrong:
        print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        return 1
    print(f"  PASS  {name}: {W}x{H} at {SPP} spp on {ncta} CTAs of {warps} warps, bit-exact with the "
          f"host; {issued} issue groups; {classes['thread-instrs']} thread instructions, fp32 "
          f"{classes['fp32-ops']}; launch.txt alone reproduces each CTA; without the scene each fails")
    return 0

# --- colwalk-pP: MIU/DCU Phase 1's stride kernel (AR 373 (2), DA rev 125) ------
# One CTA of four warps sums a column of 64 rows at row pitch P, twice
# (test/cuda/colwalk.cu). P = 1 to 32 KiB puts every row of a warp in one bank
# today, and from 16 KiB in one set; colwalk-p128b, a 128-byte pitch, is the
# sequential control. The input is in.bin, loaded as the L1 kernels' are, and
# the 128 sums are checked bit for bit: the inputs are multiples of 1/8, so
# every sum is exact in fp32. The control runs the CTA without in.bin.
COLWALK = {f"colwalk-p{k}k": f"-DPITCH_KIB={k}" for k in (1, 2, 4, 8, 16, 32)}
COLWALK["colwalk-p128b"] = "-DPITCH_BYTES=128"
COLWALK_PASSES = 2


def export_colwalk(out, tmp):
    bad = 0
    T, ROWS = T4, 64
    for name, flags in COLWALK.items():
        P = int(flags.split("=")[1]) * (1024 if "KIB" in flags else 1)
        src_path = "test/cuda/colwalk.cu"
        dis, image = build128(name, tmp, (src_path, flags, "p32,p40,s48", None))
        # 64 rows of P bytes; under a 512-byte pitch the last row's 128 threads
        # reach past 64 * P, so the input covers them.
        n = max(ROWS * P, (ROWS - 1) * P + 4 * T) // 4
        a = [q8(i, 19, 3) for i in range(n)]
        want = fbits([COLWALK_PASSES * sum(a[r * P // 4 + t] for r in range(ROWS)) for t in range(T)])
        at = WC << 16
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: {src_path} {flags}, compiled; ccv-as source,\n"
            "# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's\n"
            "# -code-base; entry at offset 0.\n" + dis)
        open(f"{d}/kernel.bin", "wb").write(image)
        with open(f"{d}/in.bin", "wb") as f:
            fbits(a).tofile(f)
        L = Launch(T)
        L.ptr(32, WC); L.ptr(40, WA); L.word(48, COLWALK_PASSES)

        def go(with_load, oracle):
            args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-cta", "-ctaid", "0",
                    "-max-steps", "200000000", "-dump", f"{at:#x},{4 * T},{tmp}/dump.bin"]
            if oracle:
                args += ["-oracle", oracle]
            if with_load:
                args += ["-load", f"{WA << 16:#x}={d}/in.bin"]
            for addr, v in L.pokes:
                args += ["-poke", f"{addr:#x}={v}"]
            if subprocess.run(args, capture_output=True, text=True).returncode:
                return None
            got = array.array("f")
            with open(f"{tmp}/dump.bin", "rb") as f:
                got.fromfile(f, T)
            return got

        ops, issued, wrong = collections.Counter(), 0, []
        got = go(True, f"{tmp}/cw.jsonl")
        if got is None:
            wrong.append("the CTA did not run")
        else:
            for w in range(T // 32):
                for line in open(f"{tmp}/cw.jsonl" if w == 0 else f"{tmp}/cw.{w}.jsonl"):
                    if line.startswith('{"seq"'):
                        issued += 1
                        ops[json.loads(line)["op"]] += 1
            bad_at = next((t for t in range(T) if got[t] != want[t]), None)
            if bad_at is not None:
                wrong.append(f"[{at + 4 * bad_at:#x}] = {got[bad_at]}, want {want[bad_at]}")
        got0 = go(False, None)
        if got0 is not None and all(got0[t] == want[t] for t in range(T)):
            wrong.append("control: the CTA without in.bin still matched")
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: {src_path} {flags}: one CTA of four warps; thread tid sums\n"
                    f"# in[r * {P} B + tid * 4] over rows 0-63, {COLWALK_PASSES} passes, into out[tid]\n"
                    "# (AR 373 (2)). ccv-sim kernel.bin -threads 128 -cta -ctaid 0, the 'load'\n"
                    "# line as -load=<addr>=<file> (little-endian words, in this directory), then\n"
                    "# the pokes; the four warps' records are oracle.jsonl and oracle.<w>.jsonl.\n"
                    f"# out is at {at:#x}, 128 words. Results are checked bit for bit\n"
                    "# (export-kernels.py), and without in.bin the CTA fails.\n")
            f.write(f"threads {T}\nwarps {T // 32}\nctas 1\n" + frame_line())
            f.write(f"load {WA << 16:#x} in.bin {4 * n}\n")
            f.write("cta 0\n")
            f.writelines(f"-poke {addr:#x}={v}\n" for addr, v in L.pokes)
        with open(f"{d}/ops.txt", "w") as f:
            f.write(f"# {name}: opcodes issued by the launch's one CTA of four warps, "
                    f"by ccv-sim's names; {issued} issue groups\n")
            f.writelines(f"{o:<18} {c}\n" for o, c in sorted(ops.items()))
        if wrong:
            bad = 1
            print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        else:
            print(f"  PASS  {name}: one CTA of {T} threads, pitch {P} B, {4 * n} B of input, "
                  f"matches the reference bit for bit; {len(ops)} opcodes, {issued} issue "
                  "groups; without in.bin it fails")
    return bad


# WA-16 (3), WA's re:CP-87 (B): forward progress across warps. One CTA of
# eight warps; warp 7 sets a .global flag after its own work, and warps 0 to
# 6 spin on it, 1 to 6 after computing in registers. A core with four warps in
# tier 1 and no fallback demotion never issues warp 7, so the run hits its
# cycle cap; with one it finishes. ccv-sim issues the warps in turn, so it
# finishes, and every result is checked exactly, warp 0's lanes each saying
# they saw the flag clear. The control is ccv-sim -ccv-test-starve-warp=7,
# which issues warp 7 only when no other warp can, and must hit the step limit.
SPINWARP_STEPS = 2000000


def lcg(x, n):
    for _ in range(n):
        x = (x * 1664525 + 1013904223) & 0xffffffff
    return x


def export_spinwarp(out, tmp):
    name, src_path, T = "spinwarp", "test/cuda/spinwarp.cu", 256
    dis, image = build128(name, tmp, (src_path, "", "p32,p40", None))
    want = [1 if t < 32 else lcg(t, 64 if t >> 5 == 7 else 256 * (t >> 5)) for t in range(T)]
    at = WC << 16
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: {src_path}, compiled; ccv-as source,\n"
        "# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's\n"
        "# -code-base; entry at offset 0.\n" + dis)
    open(f"{d}/kernel.bin", "wb").write(image)
    L = Launch(T)
    L.ptr(32, WA); L.ptr(40, WC)

    def go(extra, oracle=None):
        args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-cta", "-ctaid", "0",
                "-max-steps", str(SPINWARP_STEPS), "-dump", f"{at:#x},{4 * T},{tmp}/sw.bin", *extra]
        if oracle:
            args += ["-oracle", oracle]
        for addr, v in L.pokes:
            args += ["-poke", f"{addr:#x}={v}"]
        r = subprocess.run(args, capture_output=True, text=True)
        if r.returncode:
            return None, (r.stderr or r.stdout).strip()
        got = array.array("I")
        with open(f"{tmp}/sw.bin", "rb") as f:
            got.fromfile(f, T)
        return list(got), ""

    ops, issued, wrong = collections.Counter(), 0, []
    got, err = go([], f"{tmp}/sw.jsonl")
    if got is None:
        wrong.append(f"the CTA did not run: {err}")
    else:
        for w in range(T // 32):
            for line in open(f"{tmp}/sw.jsonl" if w == 0 else f"{tmp}/sw.{w}.jsonl"):
                if line.startswith('{"seq"'):
                    issued += 1
                    ops[json.loads(line)["op"]] += 1
        bad_at = next((t for t in range(T) if got[t] != want[t]), None)
        if bad_at is not None:
            wrong.append(f"[{at + 4 * bad_at:#x}] = {got[bad_at]}, want {want[bad_at]}")
    got0, err0 = go(["-ccv-test-starve-warp=7"])
    if got0 is not None or "step limit" not in err0:
        wrong.append(f"control: with warp 7 starved it did not hit the step limit ({err0 or 'ran'})")
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: {src_path}: one CTA of eight warps (WA-16 (3)). Warps 0-6 spin\n"
                f"# on flag ({WA << 16:#x}), 1-6 after computing in registers, until warp 7\n"
                "# sets it after its own work. Without a fallback demotion a core that holds four\n"
                "# warps in tier 1 never issues warp 7, and the run hits its cycle cap. The hang\n"
                "# needs MLC demotion off as well (CCV_RAU_DEMOTE=off; WA-25 (13)).\n"
                "# ccv-sim kernel.bin -threads 256 -cta -ctaid 0, then the pokes; the eight\n"
                "# warps' records are oracle.jsonl and oracle.<w>.jsonl. out is at "
                f"{at:#x}, 256 words,\n# checked exactly (export-kernels.py); under "
                "ccv-sim -ccv-test-starve-warp=7 it never ends.\n")
        f.write(f"threads {T}\nwarps {T // 32}\nctas 1\n" + frame_line())
        f.write("cta 0\n")
        f.writelines(f"-poke {addr:#x}={v}\n" for addr, v in L.pokes)
    with open(f"{d}/ops.txt", "w") as f:
        f.write(f"# {name}: opcodes issued by the launch's one CTA of eight warps, "
                f"by ccv-sim's names; {issued} issue groups\n")
        f.writelines(f"{o:<18} {c}\n" for o, c in sorted(ops.items()))
    if wrong:
        print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        return 1
    print(f"  PASS  {name}: one CTA of eight warps, seven spinning on warp 7's flag, every "
          f"result exact; {len(ops)} opcodes, {issued} issue groups; with warp 7 starved it "
          "hits the step limit")
    return 0


# WA-25 (11): the M0 bins no other export reaches, each a grid run through
# tools/ccv-grid.py from a spec exported beside it (grid-spec.json, naming
# kernel.bin and kernel.o, whose .ccv_kinfo gives the grid its .shared bytes
# and barriers). Every .global word the grid leaves is checked exactly against
# a reference from test/cuda/m0.cu, each warp's fault against the one the
# kernel means, and the .ccv_kinfo entry against the bin it is for.
def m0_refs():
    def spm(c, t):
        return sum(c * 65536 + i * 128 + (127 - t) for i in range(32)) & 0xffffffff

    def spm128(c, t):
        return sum((i ^ (3 * (255 - t))) + c for i in range(128)) & 0xffffffff

    def bar16(c, t):
        x = [u + 100 * c for u in range(64)]
        for _ in range(16):
            x = [(3 * x[u] + x[63 - u]) & 0xffffffff for u in range(64)]
        return x[t]

    def fault_want(c, t):
        out = {c * 256 + t: t + 1}
        if t >> 5 != 1:
            out[c * 256 + 128 + t] = t + 2
        return out

    # name: (flags, layout, threads, ctas, shared, barriers, {word: value} for
    #        CTA c and thread t, the faulting warps, extra launch words)
    return {
        "m0spm": ("-DM0_A", "p32", 128, 9, 16384, 1,
                  lambda c, t: {c * 128 + t: spm(c, t)}, set(), []),
        "m0spm128": ("-DM0_B", "p32", 256, 2, 131072, 1,
                     lambda c, t: {c * 256 + t: spm128(c, t)}, set(), []),
        "m0bar16": ("-DM0_C", "p32", 64, 5, 512, 16,
                    lambda c, t: {c * 64 + t: bar16(c, t)}, set(), []),
        "m0bar1024": ("-DM0_D", "p32", 1024, 1, 4096, 1,
                      lambda c, t: {c * 1024 + t: (7 * (1023 - t) + c) + (7 * ((t + 1) & 1023) + c)},
                      set(), []),
        "m0fault": ("-DM0_E", "p32,s40", 128, 2, 128, 0, fault_want, {1}, [(40, 1024)]),
        "m0dirty": ("-DM0_F", "p32", 128, 9, 16384, 0,
                    lambda c, t: {c * 128 + t: 0}, set(), []),
        "m0last": ("-DM0_G", "p32", 128, 2, 512, 0,
                   lambda c, t: {c * 128 + t: t + 1}, set(), []),
    }


def last_is_shared(dis):
    """Whether every exit in dis comes right after a .shared store."""
    ops = [l.split()[0].upper() for l in dis.splitlines()
           if l.strip() and not l.lstrip().startswith(("#", ".")) and not l.rstrip().endswith(":")]
    ex = [i for i, op in enumerate(ops) if "EXIT" in op.split("_")]
    return bool(ex) and all(i and "SHARED" in ops[i - 1] and "ST" in ops[i - 1].split("_")
                            for i in ex)


def run_grid(spec, outdir, *flags):
    r = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-grid.py", spec, "-o", outdir, *flags],
                       capture_output=True, text=True)
    if r.returncode:
        return None, (r.stderr or r.stdout).strip()
    g = json.load(open(f"{outdir}/grids.json"))
    return g, ""


def export_m0(out, tmp):
    bad = 0
    src_path = "test/cuda/m0.cu"
    dises = {}
    for name, (flags, layout, T, N, shared, bars, ref, faulting, words) in m0_refs().items():
        dis, image = build128(name, tmp, (src_path, flags, layout, None))
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: {src_path} {flags}, compiled; ccv-as source,\n"
            "# reassembled byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's\n"
            "# -code-base; entry at offset 0.\n" + dis)
        open(f"{d}/kernel.bin", "wb").write(image)
        shutil.copyfile(f"{tmp}/{name}.o", f"{d}/kernel.o")
        L = Launch(T)
        L.ptr(32, WC)
        for off, v in words:
            L.word(off, v)
        args = [x for a, v in L.pokes for x in ("-poke", f"{a:#x}={v}")]
        spec = {"grids": [{"name": name, "kernel": "kernel.bin", "object": "kernel.o",
                           "threads": T, "ctas": N, "args": args}]}
        open(f"{d}/grid-spec.json", "w").write(json.dumps(spec, indent=1) + "\n")
        wrong = []
        if KINFO[0] != (shared, bars):
            wrong.append(f".ccv_kinfo says {KINFO[0]}, not ({shared}, {bars})")
        g, err = run_grid(f"{d}/grid-spec.json", f"{tmp}/{name}-grid")
        if g is None:
            wrong.append(f"ccv-grid: {err}")
        else:
            want = {}
            for c in range(N):
                for t in range(T):
                    want.update({(WC << 16) + 4 * w: v & 0xffffffff for w, v in ref(c, t).items()})
            got = dict(map(tuple, g["mem"]))
            if got != want:
                diff = sorted(set(got.items()) ^ set(want.items()))[:1]
                wrong.append(f"{len(got)} words, want {len(want)}; first difference {diff}")
            m = json.load(open(f"{tmp}/{name}-grid/{name}/grid.json"))
            fw = {(w["ctaid"], w["warp_in_cta"]) for w in m["warps"] if w["fault"]}
            if fw != {(c, w) for c in range(N) for w in faulting}:
                wrong.append(f"faults in {sorted(fw)}, want warps {sorted(faulting)} of each CTA")
            shutil.copyfile(f"{tmp}/{name}-grid/{name}/launch.txt", f"{d}/launch.txt")
        dises[name] = dis
        if name == "m0last":
            # WA-19: the .shared store is the last instruction before each exit;
            # control: m0bar1024, whose last store is .global, fails the same test.
            if not last_is_shared(dis):
                wrong.append("an exit is not right after a .shared store")
            if last_is_shared(dises["m0bar1024"]):
                wrong.append("control: m0bar1024 passes the last-store test too")
        if name == "m0fault":
            # Control: with off -32 the same warp stores inside the 128 bytes,
            # and no warp faults, so the fault is the kernel's, not the harness's.
            c = json.loads(json.dumps(spec))
            c["grids"][0]["args"] = [x.replace(f"{LAUNCH + 40:#x}=1024", f"{LAUNCH + 40:#x}={0xffffffe0}")
                                     for x in args]
            open(f"{tmp}/m0fault-c.json", "w").write(json.dumps(c))
            shutil.copyfile(f"{d}/kernel.bin", f"{tmp}/kernel.bin")
            shutil.copyfile(f"{d}/kernel.o", f"{tmp}/kernel.o")
            gc, err = run_grid(f"{tmp}/m0fault-c.json", f"{tmp}/m0fault-cg")
            mc = json.load(open(f"{tmp}/m0fault-cg/m0fault/grid.json")) if gc else {"warps": []}
            if gc is None or any(w["fault"] for w in mc["warps"]):
                wrong.append(f"control: with off -32 a warp still faults ({err})")
        if wrong:
            bad = 1
            print(f"  FAIL  {name}: {wrong[0]}")
        else:
            print(f"  PASS  {name}: {N} CTA{'s' if N > 1 else ''} of {T} threads, {shared} B of .shared and {bars} "
                  f"barrier{'s' if bars != 1 else ''} by .ccv_kinfo; every word exact"
                  + (f", warp {min(faulting)} of each CTA faults" if faulting else ""))
    return bad


def export_barphase(out, tmp):
    """SA-1 (CP-98, CP-100): test/barphase.s, hand-written since the compiler
    emits no bar.wait.phase. One CTA of two warps on a counted barrier: one
    arrive split across two phases, diverged groups arriving in different
    phases, a warp waiting by parity 1, 0, 1 without arriving."""
    name, src_path, T = "barphase", "test/barphase.s", 64
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    src = open(os.path.join(ROOT, src_path)).read()
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: {src_path}, by hand (the compiler emits no bar.wait.phase);\n"
        "# ccv-as source. Load at ccv-sim's -code-base; entry at offset 0.\n" + src)
    subprocess.run([sys.executable, f"{ROOT}/tools/ccv-as.py", JSON, f"{d}/kernel.s",
                    f"{d}/kernel.bin"], check=True, capture_output=True)
    want = ([100 + l for l in range(32)] + [200 + l if l < 8 else 0 for l in range(32)]
            + [300 + l if l >= 16 else 0 for l in range(32)])
    at = 6 << 16

    def go(extra, oracle=None):
        args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-cta", "-ctaid", "0",
                "-dump", f"{at:#x},{3 << 16},{tmp}/bp.bin", *extra]
        if oracle:
            args += ["-oracle", oracle]
        r = subprocess.run(args, capture_output=True, text=True)
        if r.returncode:
            return None, (r.stderr or r.stdout).strip()
        raw = open(f"{tmp}/bp.bin", "rb").read()
        return [struct.unpack_from("<I", raw, (w << 16) + 4 * l)[0]
                for w in range(3) for l in range(32)], ""

    ops, issued, wrong = collections.Counter(), 0, []
    got, err = go([], f"{tmp}/bp.jsonl")
    if got is None:
        wrong.append(f"the CTA did not run: {err}")
    else:
        for w in range(T // 32):
            for line in open(f"{tmp}/bp.jsonl" if w == 0 else f"{tmp}/bp.{w}.jsonl"):
                if line.startswith('{"seq"'):
                    issued += 1
                    ops[json.loads(line)["op"]] += 1
        bad_at = next((i for i in range(96) if got[i] != want[i]), None)
        if bad_at is not None:
            wrong.append(f"[{at + ((bad_at >> 5) << 16) + 4 * (bad_at & 31):#x}] = "
                         f"{got[bad_at]}, want {want[bad_at]}")
    got0, err0 = go(["-ccv-test-bar-phase-invert"])
    if got0 == want:
        wrong.append("control: with the parity compare inverted every word was still right")
    ctl = "deadlocks" if got0 is None and "deadlock" in err0 else (
        "reads early" if got0 is not None else f"fails ({err0[:60]})")
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: {src_path}: one CTA of two warps (SA-1; CP-98, CP-100).\n"
                "# Barrier 1 counts 24: warp 0's one 32-lane arrive ends phase 0 (lanes 0-15,\n"
                "# after warp 1's lanes 0-7) and opens phase 1 (lanes 16-31); warp 0's diverged\n"
                "# groups then arrive in phases 1 (lanes 0-7) and 2 (lanes 16-31, after\n"
                "# bar.wait.phase parity 0). Warp 1 waits by bar.wait.phase without arriving:\n"
                "# parity 1, 0, then 1 (a predicate's lane bit: 1 waits for an odd count of\n"
                "# completions, the inverse of PTX try_wait.parity). Barrier 1 completes 3 times.\n"
                f"# ccv-sim kernel.bin -threads {T} -cta -ctaid 0; no launch block, no pokes; the\n"
                "# two warps' records are oracle.jsonl and oracle.1.jsonl. out0, out1, out2 are\n"
                "# 32 words each at 0x60000, 0x70000, 0x80000: 100 + l; 200 + l for l < 8, else 0;\n"
                "# 300 + l for l >= 16, else 0 -- checked exactly (export-kernels.py). Under\n"
                "# ccv-sim -ccv-test-bar-phase-invert a wait passes early or the CTA deadlocks.\n")
        f.write(f"threads {T}\nwarps {T // 32}\nctas 1\n")
        f.write("# F: the kernel's frame bytes at the bottom of each thread's O-83 region (IS-25).\n"
                "frame 0\n# By hand, no .ccv_kinfo: no .shared; barrier IDs 0-3.\n"
                "shared 0\nbarriers 4\n")
        f.write("cta 0\n")
    with open(f"{d}/ops.txt", "w") as f:
        f.write(f"# {name}: opcodes issued by the launch's one CTA of two warps, "
                f"by ccv-sim's names; {issued} issue groups\n")
        f.writelines(f"{o:<18} {c}\n" for o, c in sorted(ops.items()))
    if wrong:
        print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        return 1
    print(f"  PASS  {name}: one CTA of two warps, a counted arrive split across phases and "
          f"bar.wait.phase by parity 1/0/1, 96 words exact; {len(ops)} opcodes, {issued} issue "
          f"groups; with the parity inverted it {ctl}")
    return 0


def export_barwait_unarrived(out, tmp):
    """O-99 (SA-15 (b); SA-23 (4)): test/barwait-unarrived.s, by hand. One CTA
    of two warps waits on barrier 1, which nothing ever arrives at, before and
    after barrier 2 completes; each wait passes at once."""
    name, src_path, T = "barwait-unarrived", "test/barwait-unarrived.s", 64
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    src = open(os.path.join(ROOT, src_path)).read()
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: {src_path}, by hand (the compiler emits no wait without its\n"
        "# arrive); ccv-as source. Load at ccv-sim's -code-base; entry at offset 0.\n" + src)
    subprocess.run([sys.executable, f"{ROOT}/tools/ccv-as.py", JSON, f"{d}/kernel.s",
                    f"{d}/kernel.bin"], check=True, capture_output=True)
    want = [100 + t for t in range(T)] + [200 + t for t in range(T)]
    at = 6 << 16

    def go(extra, oracle=None):
        args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-cta", "-ctaid", "0",
                "-dump", f"{at:#x},{8 * T},{tmp}/bu.bin", *extra]
        if oracle:
            args += ["-oracle", oracle]
        r = subprocess.run(args, capture_output=True, text=True)
        if r.returncode:
            return None, (r.stderr or r.stdout).strip()
        raw = open(f"{tmp}/bu.bin", "rb").read()
        return [struct.unpack_from("<I", raw, 4 * i)[0] for i in range(2 * T)], ""

    ops, issued, wrong = collections.Counter(), 0, []
    got, err = go([], f"{tmp}/bu.jsonl")
    if got is None:
        wrong.append(f"the CTA did not run: {err}")
    else:
        for w in range(T // 32):
            for line in open(f"{tmp}/bu.jsonl" if w == 0 else f"{tmp}/bu.{w}.jsonl"):
                if line.startswith('{"seq"'):
                    issued += 1
                    ops[json.loads(line)["op"]] += 1
        bad_at = next((i for i in range(2 * T) if got[i] != want[i]), None)
        if bad_at is not None:
            wrong.append(f"[{at + 4 * bad_at:#x}] = {got[bad_at]}, want {want[bad_at]}")
    got0, err0 = go(["-ccv-test-wait-unarrived-blocks"])
    if got0 == want:
        wrong.append("control: with a never-arrived wait blocking every word was still right")
    ctl = "deadlocks" if got0 is None and "deadlock" in err0 else (
        "reads early" if got0 is not None else f"fails ({err0[:60]})")
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: {src_path}: one CTA of two warps (O-99; SA-15 (b), SA-23 (4)).\n"
                "# Nothing ever arrives at barrier 1. Every lane waits on it (C_BAR_WAIT 1)\n"
                "# without arriving, writes 100 + t at 0x60000 + 4t, meets the other warp at\n"
                "# barrier 2 (default rule; 1 completion), waits on barrier 1 again, still\n"
                "# never having arrived, and writes 200 + t at 0x60100 + 4t. Both waits on\n"
                "# barrier 1 pass at once (O-99); barrier 1 never completes, barrier 2 once.\n"
                f"# ccv-sim kernel.bin -threads {T} -cta -ctaid 0; no launch block, no pokes; the\n"
                "# two warps' records are oracle.jsonl and oracle.1.jsonl. 128 words at 0x60000,\n"
                "# checked exactly (export-kernels.py). Under ccv-sim\n"
                "# -ccv-test-wait-unarrived-blocks (the wait blocks as before O-99) the CTA\n"
                "# deadlocks.\n")
        f.write(f"threads {T}\nwarps {T // 32}\nctas 1\n")
        f.write("# F: the kernel's frame bytes at the bottom of each thread's O-83 region (IS-25).\n"
                "frame 0\n# By hand, no .ccv_kinfo: no .shared; barrier IDs 0-3.\n"
                "shared 0\nbarriers 4\n")
        f.write("cta 0\n")
    with open(f"{d}/ops.txt", "w") as f:
        f.write(f"# {name}: opcodes issued by the launch's one CTA of two warps, "
                f"by ccv-sim's names; {issued} issue groups\n")
        f.writelines(f"{o:<18} {c}\n" for o, c in sorted(ops.items()))
    if wrong:
        print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
        return 1
    print(f"  PASS  {name}: one CTA of two warps waits twice on a barrier it never arrived "
          f"at and passes (O-99), 128 words exact; {len(ops)} opcodes, {issued} issue groups; "
          f"with the old blocking it {ctl}")
    return 0


SYU_SA23 = {
    # name: (source, threads, barriers, .shared bytes, {window: words of out},
    #        final epochs per barrier id, control flag, what the control does,
    #        the launch note)
    "syu_barcount1": (
        "test/syu-barcount1.s", 128, 3, 512,
        {6: [100 + (t + 32) % 128 for t in range(128)]},
        [0, 128, 1], "-ccv-test-bar-count-drop", "drops an arrive's lanes past the nth",
        "SA-23 (1): bar.init 1, 1 and every warp's 32 lanes arrive at once, so one\n"
        "# arrive completes 32 phases (k = 32) and barrier 1 ends at Epoch 128 (AR 564's\n"
        "# worst case for the 31-cycle hold). Barrier 2 (default rule) orders the .shared\n"
        "# slots (100 + t) before each warp reads the next warp's: out[t] at 0x60000 + 4t.\n"
        "# Under ccv-sim -ccv-test-bar-count-drop barrier 1 ends at Epoch 4."),
    "syu_initover": (
        "test/syu-initover.s", 64, 5, 0,
        {6: [100 + l for l in range(32)],
         7: [100 + l for l in range(32)]},
        [0, 0, 3, 1, 1], "-ccv-test-bar-init-carry", "lets a met bar.init carry arrivals past the nth",
        "SA-23 (2), O-74 with O-102: warp 1 arrives at barrier 2 under count 0 and parks\n"
        "# on its wait; warp 0 runs bar.init 2, 24 over the 32 arrivals, which completes\n"
        "# phase 0 at once with all 32 (none carries) and releases warp 1. Warp 0's own\n"
        "# arrive at count 24 completes phase 1 and carries lanes 24-31 (O-74), and\n"
        "# bar.init 2, 4 over those 8 completes phase 2 with all 8. out0 (0x60000) and\n"
        "# out1 (0x70000) are 32 words each. Under ccv-sim -ccv-test-bar-init-carry (the\n"
        "# rule before O-102) or -ccv-test-bar-init-no-recheck the CTA deadlocks."),
    "syu_partexit": (
        "test/syu-partexit.s", 64, 2, 0,
        {6: [0 if t < 16 else 100 + t % 16 for t in range(64)]},
        [1, 1], "-ccv-test-bar-no-exit", "re-checks no barrier at an exit",
        "SA-23 (5), OA 699 (a): warp 0's lanes 0-15 branch on P0 to exit while lanes\n"
        "# 16-31 and warp 1 wait at the default barrier 0; barrier 1 (count 64) makes the\n"
        "# exit the last event, so its coverage completes barrier 0's phase. out[t] at\n"
        "# 0x60000 + 4t. Under ccv-sim -ccv-test-bar-no-exit (bar-no-exit) the CTA\n"
        "# deadlocks."),
}


def export_syu_sa23(out, tmp):
    """SA-23 (1), (2), (5) (TI-862 (3)): syu_barcount1, syu_initover and
    syu_partexit, by hand. Each word and each barrier's final epoch is
    checked; each control must change an epoch or deadlock."""
    bad = 0
    for name, (src_path, T, nbar, shared, outs, epochs, flag, what, note) in SYU_SA23.items():
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        src = open(os.path.join(ROOT, src_path)).read()
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: {src_path}, by hand (SA-23; TI-862 (3)); ccv-as source.\n"
            "# Load at ccv-sim's -code-base; entry at offset 0.\n" + src)
        subprocess.run([sys.executable, f"{ROOT}/tools/ccv-as.py", JSON, f"{d}/kernel.s",
                        f"{d}/kernel.bin"], check=True, capture_output=True)

        def go(extra, oracle=None):
            args = [SIM, f"{d}/kernel.bin", "-threads", str(T), "-cta", "-ctaid", "0",
                    "-barriers", str(nbar), "-bar-epochs", f"{tmp}/sy.e", *extra]
            if shared:
                args += ["-shared-bytes", str(shared)]
            for w in outs:
                args += ["-dump", f"{w << 16:#x},{4 * len(outs[w])},{tmp}/sy.{w}"]
            if oracle:
                args += ["-oracle", oracle]
            r = subprocess.run(args, capture_output=True, text=True)
            if r.returncode:
                return None, None, (r.stderr or r.stdout).strip()
            words = {w: list(struct.unpack(f"<{len(v)}I", open(f"{tmp}/sy.{w}", "rb").read()))
                     for w, v in outs.items()}
            ep = [int(x.split()[2]) for x in open(f"{tmp}/sy.e").read().split("\n") if x.strip()]
            return words, ep, ""

        ops, issued, wrong = collections.Counter(), 0, []
        got, ep, err = go([], f"{tmp}/sy.jsonl")
        if got is None:
            wrong.append(f"the CTA did not run: {err}")
        else:
            for w in range(T // 32):
                for line in open(f"{tmp}/sy.jsonl" if w == 0 else f"{tmp}/sy.{w}.jsonl"):
                    if line.startswith('{"seq"'):
                        issued += 1
                        ops[json.loads(line)["op"]] += 1
            for win, v in outs.items():
                i = next((i for i in range(len(v)) if got[win][i] != v[i]), None)
                if i is not None:
                    wrong.append(f"[{(win << 16) + 4 * i:#x}] = {got[win][i]}, want {v[i]}")
            if ep != epochs:
                wrong.append(f"final epochs {ep}, want {epochs}")
        g0, e0, err0 = go([flag])
        if g0 == got and e0 == epochs:
            wrong.append(f"control: with {flag} every word and epoch was still right")
        ctl = "deadlocks" if g0 is None and "deadlock" in err0 else (
            f"ends with epochs {e0}" if g0 is not None else f"fails ({err0[:60]})")
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: {src_path}: one CTA of {T // 32} warps, by hand (TI-862 (3)).\n"
                    f"# {note}\n"
                    f"# ccv-sim kernel.bin -threads {T} -cta -ctaid 0 -barriers {nbar}"
                    + (f" -shared-bytes {shared}" if shared else "") +
                    "; no launch block,\n# no pokes; the warps' records are oracle.jsonl, "
                    "oracle.1.jsonl, ... Words and final\n# epochs checked exactly "
                    "(export-kernels.py); barriers_end: "
                    + ", ".join(f"#{i} {e}" for i, e in enumerate(epochs)) + ".\n")
            f.write(f"threads {T}\nwarps {T // 32}\nctas 1\n")
            f.write("# F: the kernel's frame bytes at the bottom of each thread's O-83 region (IS-25).\n"
                    f"frame 0\n# By hand, no .ccv_kinfo: barrier IDs 0-{nbar - 1}.\n"
                    f"shared {shared}\nbarriers {nbar}\n")
            f.write("cta 0\n")
        with open(f"{d}/ops.txt", "w") as f:
            f.write(f"# {name}: opcodes issued by the launch's one CTA of {T // 32} warps, "
                    f"by ccv-sim's names; {issued} issue groups\n")
            f.writelines(f"{o:<18} {c}\n" for o, c in sorted(ops.items()))
        if wrong:
            print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
            bad = 1
            continue
        print(f"  PASS  {name}: one CTA of {T // 32} warps, {sum(map(len, outs.values()))} words and "
              f"{nbar} final epochs exact; {len(ops)} opcodes, {issued} issue groups; the control "
              f"({what}) {ctl}")
    return bad


def export_pathtrace(out, tmp):
    """The BVH path tracer (AR 608 (3), test/pathtrace): a performance
    workload whose per-pixel threads diverge on their own rays. Exported
    twice, one image: pathtrace at 4 samples a pixel and pathtrace-spp1 at 1.
    The render loop is sample-major and sample 0's rays are the same at any
    sample count, so pathtrace-spp1 is exactly pathtrace's first pass.
    pathtrace's launch.txt names its warm boundary (FA's F17 (8)): the first
    instruction of the loop over samples 2-4, which warm_scan finds and the
    spp1 run never issues. Every pixel's float sums and every thread's
    BVH-node visit count are checked bit for bit against test/pathtrace/host.c;
    the pokes are the oracle init record's, the module data image included, and
    the control runs without the image."""
    D, W, H, NT, ACC, VIS = f"{ROOT}/test/pathtrace", 16, 16, 32, 16, 64
    env = dict(os.environ, CCV_CFLAGS=f"-I{ROOT}/test/bench -I{D} -ffp-contract=off")
    subprocess.run([f"{ROOT}/tools/cuda-to-ir.sh", f"{D}/kernel.cu", f"{tmp}/pt.ll"],
                   env=env, check=True, capture_output=True)
    subprocess.run(["opt", f"-load-pass-plugin={ROOT}/build/CCVLowerKernelArgs.so",
                    "-passes=function(infer-address-spaces),ccv-lower-kernel-args,"
                    "function(instcombine,gvn,simplifycfg)",
                    "-S", f"{tmp}/pt.ll", "-o", f"{tmp}/pt-lowered.ll"], check=True, capture_output=True)
    subprocess.run(["cc", "-O1", "-ffp-contract=off", "-fno-math-errno", f"-I{D}", "-o",
                    f"{tmp}/pt-host", f"{D}/host.c", "-lm"], check=True)
    o = f"{tmp}/pt.o"
    llc(f"{tmp}/pt-lowered.ll", o, *ifcvt_flags())
    for sec in ("text", "ccv_data", "ccv_reloc", "ccv_info"):
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}", o,
                        f"{tmp}/pt.{sec}"], check=True)
    entry = next(int(l.split()[0], 16) for l in subprocess.run(
        ["llvm-nm", o], capture_output=True, text=True, check=True).stdout.splitlines()
        if " T _Z9pathtrace" in l)
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/pt.text", "--check"],
                         capture_output=True, text=True, check=True).stdout
    image = open(f"{tmp}/pt.text", "rb").read()

    def go(spp, with_data, oracle=None, replay=None, argv=False):
        """Every pixel's three sums and every thread's visits, as host.c prints
        them; with oracle, also (init record, opcode counts, issue groups),
        streamed through a FIFO (spp 4's trace is some 2.5 GB)."""
        args = [SIM, f"{tmp}/pt.text", "-entry", hex(entry), "-threads", str(NT),
                "-max-steps", "400000000",
                "-dump", f"{ACC << 16:#x},{12 * W * H},{tmp}/pt.acc",
                "-dump", f"{VIS << 16:#x},{4 * NT},{tmp}/pt.vis"]
        if replay is not None:                  # launch.txt alone, as TI runs it
            mem, const = replay
            if const:
                args += ["-const-range", f"{const[0]:#x}:{const[1]:#x}"]
            args += [x for a, v in mem for x in ("-poke", f"{a:#x}={v}")]
        else:
            if with_data:
                args += ["-data", f"{tmp}/pt.ccv_data", "-data-info", f"{tmp}/pt.ccv_info"]
                if os.path.getsize(f"{tmp}/pt.ccv_reloc"):
                    args += ["-data-reloc", f"{tmp}/pt.ccv_reloc"]
            launch = [(0, NT), (24, 256), (32, ACC), (36, 0), (40, VIS), (44, 0),
                      (48, W), (52, H), (56, spp)]
            args += [x for a, v in launch for x in ("-poke", f"{LAUNCH + a:#x}={v}")]
        if argv:
            return args
        rec = None
        if oracle:
            fifo = f"{tmp}/pt.fifo"
            if os.path.exists(fifo):
                os.unlink(fifo)
            os.mkfifo(fifo)
            p = subprocess.Popen(args + ["-oracle", fifo], stdout=subprocess.DEVNULL,
                                 stderr=subprocess.DEVNULL)
            ops, n = collections.Counter(), 0
            with open(fifo, "rb", buffering=1 << 20) as f:
                init = json.loads(f.readline())["init"]
                for line in f:
                    i = line.find(b'"op":"')
                    if i >= 0:
                        ops[line[i + 6:line.index(b'"', i + 6)].decode()] += 1
                        n += 1
            rc = p.wait()
            rec = (init, ops, n)
        else:
            rc = subprocess.run(args, capture_output=True).returncode
        if rc:
            return None, rec
        acc, vis = open(f"{tmp}/pt.acc", "rb").read(), open(f"{tmp}/pt.vis", "rb").read()
        got = [" ".join(f"{x:08x}" for x in struct.unpack_from("<3I", acc, 12 * p))
               for p in range(W * H)] + [f"v {v}" for v in struct.unpack(f"<{NT}i", vis)]
        return got, rec

    # FA's F17 (8): pathtrace's warm region is samples 2-4, from the first
    # instruction of render's loop over them (the first pass is inlined apart).
    warm, warm_res, warm_groups, warm_bad = warm_scan(go(1, True, argv=True),
                                                      go(4, True, argv=True), tmp)
    bad = 0
    if warm_bad or warm_res < 20000:
        print(f"  FAIL  pathtrace: warm boundary: "
              f"{warm_bad or f'{warm_res} control records, under 20000'}")
        bad = 1
    for name, spp in (("pathtrace", 4), ("pathtrace-spp1", 1)):
        want = subprocess.run([f"{tmp}/pt-host", str(W), str(H), str(spp), str(NT)],
                              capture_output=True, text=True, check=True).stdout.split("\n")[:-1]
        got, (init, ops, issued) = go(spp, True, oracle=True)
        replayed, _ = go(spp, False, replay=(init["mem"], init.get("const")))
        control, _ = go(spp, False)
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: test/pathtrace/kernel.cu, compiled; ccv-as source, reassembled\n"
            f"# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;\n"
            f"# the kernel's entry is {entry:#x}.\n" + src)
        open(f"{d}/kernel.bin", "wb").write(image)
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: ccv-sim kernel.bin -entry <entry> -threads <T> -const-range <const>\n"
                    "# followed by the pokes: the launch block and the module's relocated data\n"
                    "# image (the scene) at its window. Launch words: 0x20020 acc's window\n"
                    f"# ({ACC:#x}: W*H pixels of three float sums), 0x20028 visits' window ({VIS:#x}:\n"
                    f"# a word a thread), 0x20030 w ({W}), 0x20034 h ({H}), 0x20038 samples a pixel\n"
                    f"# ({spp}). Thread t renders pixels t, t+T, ...; every word must equal what\n"
                    f"# test/pathtrace/host.c prints for '{W} {H} {spp} {NT}'. pathtrace-spp1 is\n"
                    "# pathtrace's first pass exactly, the cold region alone, so the two runs'\n"
                    "# difference cross-checks pathtrace's warm region.\n" +
                    ("# warm (FA's F17 (8)): the record pc (code base included, as the oracle's\n"
                     "# records carry it; not an offset like entry) of the first instruction of\n"
                     "# the loop over samples 2..spp. A warp's warm region runs from its first\n"
                     f"# issue there to its exit: {warm_res} control records (branches, returns,\n"
                     f"# the exit) and {warm_groups} issue groups.\n" if spp > 1 else
                     "# No warm line: at 1 sample the warm loop never runs.\n"))
            f.write(f"threads {NT}\nctas 1\nentry {entry:#x}\n" +
                    (f"warm {warm:#x}\n" if spp > 1 else "") + frame_line())
            if "const" in init:
                f.write(f"const {init['const'][0]:#x}:{init['const'][1]:#x}\n")
            f.write("cta 0\n")
            f.writelines(f"-poke {a:#x}={v}\n" for a, v in init["mem"])
        with open(f"{d}/ops.txt", "w") as f:
            f.write(f"# {name}: opcodes issued by one warp of {NT} lanes, "
                    f"by ccv-sim's names; {issued} issue groups\n")
            f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
        if got != want:
            i = next((i for i in range(len(want)) if not got or got[i] != want[i]), 0)
            print(f"  FAIL  {name}: line {i}: {got[i] if got else 'did not run'}, want {want[i]}")
            bad = 1
        elif replayed != want:
            print(f"  FAIL  {name}: launch.txt alone does not reproduce every word")
            bad = 1
        elif control == want:
            print(f"  FAIL  {name}: control: without the data image it still matched")
            bad = 1
        else:
            print(f"  PASS  {name}: {W}x{H} at {spp} spp on {NT} diverging lanes, bit-exact with "
                  f"the host; {len(ops)} opcodes, {issued} issue groups"
                  f"{f', warm from {warm:#x} ({warm_res} control records)' if spp > 1 else ''}"
                  "; launch.txt alone "
                  "reproduces it, scene image included; without the image it fails")
    return bad


def export_pathtrace_prod(out, tmp, pred=False):
    """The path tracer in production form (AR 612, test/pathtrace/kernel-prod.cu:
    pathtrace.h with PT_PROD): a branch-free min/max slab test, an Aila-Laine
    while-while traversal that visits the nearer child first, and each warp on
    an 8 x 4 pixel tile. Exported in two shapes from one image:
    pathtrace-prod, one warp on a 16 x 16 image, and pathtrace-prod-mw, a CTA
    of four warps on 32 x 32 (each warp's share of pixels the same), both at 4
    samples a pixel. Each launch.txt names its warm boundary (F17 (8)): the
    first instruction of the loop over samples 2-4, found by warm_scan on one
    warp; the multi-warp form counts each warp's control records from its
    first issue there, and the boundary must never issue in any warp of the
    1-spp run. Every pixel and every thread's visit count is checked bit for
    bit against test/pathtrace/host.c built with PT_PROD; launch.txt alone must
    reproduce it, and without the module data image it must fail.

    With pred, the predicated twin (AR 621, FA rev 227): PT_PRED's traversal
    pushes, descends and pops by selects and an unconditional store, with no
    branch but the loops'. Exported in both shapes, as pathtrace-prod-pred
    and pathtrace-prod-pred-mw; its host must print exactly what PT_PROD's does, so
    the twin renders the same image with the same visits."""
    import threading
    D, ACC, VIS, SPP = f"{ROOT}/test/pathtrace", 16, 64, 4
    P = ["-DPT_PRED"] if pred else []
    env = dict(os.environ, CCV_CFLAGS=f"-I{ROOT}/test/bench -I{D} -ffp-contract=off" +
               (" -DPT_PRED" if pred else ""))
    subprocess.run([f"{ROOT}/tools/cuda-to-ir.sh", f"{D}/kernel-prod.cu", f"{tmp}/pp.ll"],
                   env=env, check=True, capture_output=True)
    subprocess.run(["opt", f"-load-pass-plugin={ROOT}/build/CCVLowerKernelArgs.so",
                    "-passes=function(infer-address-spaces),ccv-lower-kernel-args,"
                    "function(instcombine,gvn,simplifycfg)",
                    "-S", f"{tmp}/pp.ll", "-o", f"{tmp}/pp-lowered.ll"], check=True, capture_output=True)
    subprocess.run(["cc", "-O1", "-ffp-contract=off", "-fno-math-errno", "-DPT_PROD", f"-I{D}",
                    "-o", f"{tmp}/pp-host", f"{D}/host.c", "-lm"], check=True)
    if pred:
        subprocess.run(["cc", "-O1", "-ffp-contract=off", "-fno-math-errno", "-DPT_PROD", *P,
                        f"-I{D}", "-o", f"{tmp}/pp-host-pred", f"{D}/host.c", "-lm"], check=True)
    o = f"{tmp}/pp.o"
    llc(f"{tmp}/pp-lowered.ll", o, *([] if pred else ifcvt_flags()))
    for sec in ("text", "ccv_data", "ccv_reloc", "ccv_info"):
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}", o,
                        f"{tmp}/pp.{sec}"], check=True)
    entry = next(int(l.split()[0], 16) for l in subprocess.run(
        ["llvm-nm", o], capture_output=True, text=True, check=True).stdout.splitlines()
        if " T _Z14pathtrace_prod" in l)
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/pp.text", "--check"],
                         capture_output=True, text=True, check=True).stdout
    image = open(f"{tmp}/pp.text", "rb").read()

    def argv(W, H, NT, spp, with_data=True, replay=None):
        args = [SIM, f"{tmp}/pp.text", "-entry", hex(entry), "-threads", str(NT),
                "-max-steps", "2000000000",
                "-dump", f"{ACC << 16:#x},{12 * W * H},{tmp}/pp.acc",
                "-dump", f"{VIS << 16:#x},{4 * NT},{tmp}/pp.vis"]
        if NT > 32:
            args += ["-cta", "-ctaid", "0"]
        if replay is not None:                  # launch.txt alone, as TI runs it
            mem, const = replay
            if const:
                args += ["-const-range", f"{const[0]:#x}:{const[1]:#x}"]
            return args + [x for a, v in mem for x in ("-poke", f"{a:#x}={v}")]
        if with_data:
            args += ["-data", f"{tmp}/pp.ccv_data", "-data-info", f"{tmp}/pp.ccv_info"]
            if os.path.getsize(f"{tmp}/pp.ccv_reloc"):
                args += ["-data-reloc", f"{tmp}/pp.ccv_reloc"]
        launch = [(0, NT), (24, 256), (32, ACC), (36, 0), (40, VIS), (44, 0),
                  (48, W), (52, H), (56, spp)]
        return args + [x for a, v in launch for x in ("-poke", f"{LAUNCH + a:#x}={v}")]

    def result(W, H, NT, rc):
        if rc:
            return None
        acc, vis = open(f"{tmp}/pp.acc", "rb").read(), open(f"{tmp}/pp.vis", "rb").read()
        return ([" ".join(f"{x:08x}" for x in struct.unpack_from("<3I", acc, 12 * p))
                 for p in range(W * H)] + [f"v {v}" for v in struct.unpack(f"<{NT}i", vis)])

    def traced(args, NT, warm):
        """Run with every warp's oracle records through its own FIFO, read
        concurrently. Returns (rc, warp 0's init record, opcode counts, issue
        groups, and per warp: [issued at warm, control records and issue
        groups from its first issue there])."""
        nw = NT // 32
        fifos = [f"{tmp}/ppo.jsonl" if w == 0 else f"{tmp}/ppo.{w}.jsonl" for w in range(nw)]
        for f in fifos:
            if os.path.exists(f):
                os.unlink(f)
            os.mkfifo(f)
        p = subprocess.Popen(args + ["-oracle", fifos[0]], stdout=subprocess.DEVNULL,
                             stderr=subprocess.DEVNULL)
        res = [None] * nw

        def read(w):
            ops, n, st = collections.Counter(), 0, [False, 0, 0]
            key = b'"pc":%d,' % warm
            with open(fifos[w], "rb", buffering=1 << 20) as f:
                init = json.loads(f.readline())["init"]
                for line in f:
                    i = line.find(b'"op":"')
                    if i < 0:
                        continue
                    ops[line[i + 6:line.index(b'"', i + 6)].decode()] += 1
                    n += 1
                    if not st[0] and key in line:
                        st[0] = True
                    if st[0]:
                        st[2] += 1
                        if b'"kind":"advance"' not in line:
                            st[1] += 1
            res[w] = (init, ops, n, st)
        ts = [threading.Thread(target=read, args=(w,)) for w in range(nw)]
        for t in ts:
            t.start()
        for t in ts:
            t.join()
        rc = p.wait()
        ops = collections.Counter()
        for r in res:
            ops.update(r[1])
        return rc, res[0][0], ops, sum(r[2] for r in res), [r[3] for r in res]

    # The boundary, from one warp (the same image in both shapes).
    warm, _, _, warm_bad = warm_scan(argv(16, 16, 32, 1), argv(16, 16, 32, SPP), tmp)
    bad = 0
    if warm_bad:
        print(f"  FAIL  pathtrace-prod{'-pred' if pred else ''}: warm boundary: {warm_bad}")
        return 1
    sfx = "-pred" if pred else ""
    shapes = ((f"pathtrace-prod{sfx}", 16, 16, 32), (f"pathtrace-prod{sfx}-mw", 32, 32, 128))
    for name, W, H, NT in shapes:
        nw = NT // 32
        want = subprocess.run([f"{tmp}/pp-host", str(W), str(H), str(SPP), str(NT)],
                              capture_output=True, text=True, check=True).stdout.split("\n")[:-1]
        if pred and subprocess.run([f"{tmp}/pp-host-pred", str(W), str(H), str(SPP), str(NT)],
                                   capture_output=True, text=True,
                                   check=True).stdout.split("\n")[:-1] != want:
            print(f"  FAIL  {name}: the host built with PT_PRED differs from PT_PROD's")
            bad = 1
            continue
        rc, init, ops, issued, per = traced(argv(W, H, NT, SPP), NT, warm)
        got = result(W, H, NT, rc)
        crc, _, _, _, cper = traced(argv(W, H, NT, 1), NT, warm)
        replayed = result(W, H, NT, subprocess.run(
            argv(W, H, NT, SPP, replay=(init["mem"], init.get("const"))),
            capture_output=True).returncode)
        control = result(W, H, NT, subprocess.run(argv(W, H, NT, SPP, with_data=False),
                                                  capture_output=True).returncode)
        res = [s[1] for s in per]
        groups = [s[2] for s in per]
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        open(f"{d}/kernel.s", "w").write(
            f"# {name}: test/pathtrace/kernel-prod.cu{' with -DPT_PRED' if pred else ''}, compiled; "
            f"ccv-as source, reassembled\n"
            f"# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;\n"
            f"# the kernel's entry is {entry:#x}.\n" + src)
        open(f"{d}/kernel.bin", "wb").write(image)
        shape = ("one warp" if nw == 1 else
                 f"one CTA of {nw} warps (-cta -ctaid 0; warp w's records are oracle.<w>.jsonl)")
        with open(f"{d}/launch.txt", "w") as f:
            f.write(f"# {name}: the path tracer in production form (AR 612), {shape}"
                    f"{', its traversal predicated (AR 621)' if pred else ''}.\n"
                    "# ccv-sim kernel.bin -entry <entry> -threads <T> -const-range <const>,\n"
                    "# then the pokes: the launch block and the module's relocated data image\n"
                    "# (the scene). Launch words: 0x20020 acc's window "
                    f"({ACC:#x}: W*H pixels of three\n# float sums), 0x20028 visits' window "
                    f"({VIS:#x}: a word a thread), 0x20030 w ({W}),\n# 0x20034 h ({H}), "
                    f"0x20038 samples a pixel ({SPP}). Warp k renders 8 x 4 tiles k,\n"
                    f"# k+{nw}, ...; every word must equal what test/pathtrace/host.c "
                    f"(built -DPT_PROD{'; and with -DPT_PRED, the same' if pred else ''})\n# prints for '{W} {H} {SPP} {NT}'.\n"
                    "# warm (FA's F17 (8)): the record pc (code base included) of the first\n"
                    "# instruction of the loop over samples 2..spp; it never issues in the 1-spp\n"
                    "# run. A warp's warm region runs from its first issue there to its exit:\n"
                    f"# {sum(res)} control records (branches, returns, the exit) and "
                    f"{sum(groups)} issue groups\n# in all" +
                    (f"; per warp {', '.join(map(str, res))} control records, fewest {min(res)}"
                     if nw > 1 else "") + ".\n")
            f.write(f"threads {NT}\n" + (f"warps {nw}\n" if nw > 1 else "") +
                    f"ctas 1\nentry {entry:#x}\nwarm {warm:#x}\n" + frame_line())
            if "const" in init:
                f.write(f"const {init['const'][0]:#x}:{init['const'][1]:#x}\n")
            f.write("cta 0\n")
            f.writelines(f"-poke {a:#x}={v}\n" for a, v in init["mem"])
        with open(f"{d}/ops.txt", "w") as f:
            f.write(f"# {name}: opcodes issued by {nw} warp{'s' if nw > 1 else ''} of 32 lanes, "
                    f"by ccv-sim's names; {issued} issue groups\n")
            f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
        if got != want:
            i = next((i for i in range(len(want)) if not got or got[i] != want[i]), 0)
            print(f"  FAIL  {name}: line {i}: {got[i] if got else 'did not run'}, want {want[i]}")
            bad = 1
        elif crc or any(s[0] for s in cper):
            print(f"  FAIL  {name}: the warm boundary {warm:#x} issues in the 1-spp run (rc {crc})")
            bad = 1
        elif not all(s[0] for s in per) or sum(res) < 20000:
            print(f"  FAIL  {name}: warm region: {sum(res)} control records, under 20000, "
                  f"or a warp never reached {warm:#x}")
            bad = 1
        elif replayed != want:
            print(f"  FAIL  {name}: launch.txt alone does not reproduce every word")
            bad = 1
        elif control == want:
            print(f"  FAIL  {name}: control: without the data image it still matched")
            bad = 1
        else:
            print(f"  PASS  {name}: {W}x{H} at {SPP} spp on {nw} warp{'s' if nw > 1 else ''}, "
                  f"bit-exact with the host; {len(ops)} opcodes, {issued} issue groups, warm from "
                  f"{warm:#x} ({sum(res)} control records" +
                  (f", fewest in a warp {min(res)}" if nw > 1 else "") +
                  "); launch.txt alone reproduces it; without the image it fails")
    return bad


def export_frontend(out, tmp):
    """The cut-down compiler front end (AR 609, AR 610, test/frontend): a
    small-C-subset compiler to stack bytecode, single-threaded over the fixed
    source of test/frontend/src_data.h, its branches from parsing. One thread
    compiles NFILES files; the first is the cold region, and the loop over the
    rest is the warm one, from its first instruction (FA's F17 (8)), which
    warm_scan finds against a one-file run. Every code byte and result word is
    checked against test/frontend/host.c; the pokes are the oracle init
    record's, the source image included, and the control runs without it."""
    D, NT, NFILES = f"{ROOT}/test/frontend", 1, 4
    CODE, RESW, WS, CM, RS = 0x10, 0x30, 0x40, 4096, 8
    env = dict(os.environ, CCV_CFLAGS=f"-I{ROOT}/test/bench -I{D}")
    subprocess.run([f"{ROOT}/tools/cuda-to-ir.sh", f"{D}/kernel.cu", f"{tmp}/fe.ll"],
                   env=env, check=True, capture_output=True)
    subprocess.run(["opt", f"-load-pass-plugin={ROOT}/build/CCVLowerKernelArgs.so",
                    "-passes=function(infer-address-spaces),ccv-lower-kernel-args,"
                    "function(instcombine,gvn,simplifycfg)",
                    "-S", f"{tmp}/fe.ll", "-o", f"{tmp}/fe-lowered.ll"], check=True, capture_output=True)
    subprocess.run(["cc", "-O1", f"-I{D}", "-o", f"{tmp}/fe-host", f"{D}/host.c"], check=True)
    o = f"{tmp}/fe.o"
    llc(f"{tmp}/fe-lowered.ll", o, *td_flags())
    for sec in ("text", "ccv_data", "ccv_reloc", "ccv_info"):
        subprocess.run(["llvm-objcopy", "-O", "binary", f"--only-section=.{sec}", o,
                        f"{tmp}/fe.{sec}"], check=True)
    entry = next(int(l.split()[0], 16) for l in subprocess.run(
        ["llvm-nm", o], capture_output=True, text=True, check=True).stdout.splitlines()
        if " T _Z8frontend" in l)
    src = subprocess.run([sys.executable, f"{ROOT}/tools/ccv-dis.py", JSON,
                          f"{tmp}/fe.text", "--check"],
                         capture_output=True, text=True, check=True).stdout
    image = open(f"{tmp}/fe.text", "rb").read()

    def go(nfiles, with_data, oracle=False, replay=None, argv=False):
        """Every file's result words and code bytes, as host.c prints them;
        with oracle, also (init record, opcode counts, issue groups)."""
        args = [SIM, f"{tmp}/fe.text", "-entry", hex(entry), "-threads", str(NT),
                "-max-steps", "400000000",
                "-dump", f"{CODE << 16:#x},{CM * nfiles * NT},{tmp}/fe.code",
                "-dump", f"{RESW << 16:#x},{4 * RS * nfiles * NT},{tmp}/fe.res"]
        if replay is not None:
            mem, const = replay
            if const:
                args += ["-const-range", f"{const[0]:#x}:{const[1]:#x}"]
            args += [x for a, v in mem for x in ("-poke", f"{a:#x}={v}")]
        else:
            if with_data:
                args += ["-data", f"{tmp}/fe.ccv_data", "-data-info", f"{tmp}/fe.ccv_info"]
                if os.path.getsize(f"{tmp}/fe.ccv_reloc"):
                    args += ["-data-reloc", f"{tmp}/fe.ccv_reloc"]
            launch = [(0, NT), (24, 256), (32, CODE), (36, 0), (40, RESW), (44, 0),
                      (48, WS), (52, 0), (56, nfiles)]
            args += [x for a, v in launch for x in ("-poke", f"{LAUNCH + a:#x}={v}")]
        if argv:
            return args
        rec = None
        if oracle:
            fifo = f"{tmp}/fe.fifo"
            if os.path.exists(fifo):
                os.unlink(fifo)
            os.mkfifo(fifo)
            p = subprocess.Popen(args + ["-oracle", fifo], stdout=subprocess.DEVNULL,
                                 stderr=subprocess.DEVNULL)
            ops, n = collections.Counter(), 0
            with open(fifo, "rb", buffering=1 << 20) as f:
                init = json.loads(f.readline())["init"]
                for line in f:
                    i = line.find(b'"op":"')
                    if i >= 0:
                        ops[line[i + 6:line.index(b'"', i + 6)].decode()] += 1
                        n += 1
            rc = p.wait()
            rec = (init, ops, n)
        else:
            rc = subprocess.run(args, capture_output=True).returncode
        if rc:
            return None, rec
        code = open(f"{tmp}/fe.code", "rb").read()
        res = struct.unpack(f"<{RS * nfiles * NT}i", open(f"{tmp}/fe.res", "rb").read())
        got = []
        for i in range(nfiles * NT):
            r = res[i * RS:(i + 1) * RS]
            got.append("r " + " ".join(map(str, r)))
            n = min(max(r[0], 0), CM)
            got += [code[i * CM + b:i * CM + min(n, b + 32)].hex() for b in range(0, n, 32)]
        return got, rec

    name, bad = "frontend", 0
    warm, warm_res, warm_groups, warm_bad = warm_scan(go(1, True, argv=True),
                                                      go(NFILES, True, argv=True), tmp)
    if warm_bad or warm_res < 20000:
        print(f"  FAIL  {name}: warm boundary: "
              f"{warm_bad or f'{warm_res} control records, under 20000'}")
        bad = 1
    want = subprocess.run([f"{tmp}/fe-host", str(NFILES), str(NT)],
                          capture_output=True, text=True, check=True).stdout.split("\n")[:-1]
    got, (init, ops, issued) = go(NFILES, True, oracle=True)
    replayed, _ = go(NFILES, False, replay=(init["mem"], init.get("const")))
    control, _ = go(NFILES, False)
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(f"{d}/kernel.s", "w").write(
        f"# {name}: test/frontend/kernel.cu, compiled; ccv-as source, reassembled\n"
        f"# byte for byte by tools/ccv-dis.py --check. Load at ccv-sim's -code-base;\n"
        f"# the kernel's entry is {entry:#x}.\n" + src)
    open(f"{d}/kernel.bin", "wb").write(image)
    with open(f"{d}/launch.txt", "w") as f:
        f.write(f"# {name}: ccv-sim kernel.bin -entry <entry> -threads <T> -const-range <const>\n"
                "# followed by the pokes: the launch block and the module's relocated data\n"
                "# image (the source files) at its window. Launch words: 0x20020 code's window\n"
                f"# ({CODE:#x}: {CM} bytes a file), 0x20028 results' window ({RESW:#x}: {RS} words\n"
                f"# a file), 0x20030 the workspace's window ({WS:#x}: 32 KiB a thread), 0x20038\n"
                f"# files a thread ({NFILES}). Every result word and code byte must equal what\n"
                f"# test/frontend/host.c prints for '{NFILES} {NT}'.\n"
                "# warm (FA's F17 (8)): the record pc (code base included, as the oracle's\n"
                "# records carry it; not an offset like entry) of the first instruction of\n"
                "# the loop over files 2..n. A warp's warm region runs from its first issue\n"
                f"# there to its exit: {warm_res} control records (branches, returns, the\n"
                f"# exit) and {warm_groups} issue groups.\n")
        f.write(f"threads {NT}\nctas 1\nentry {entry:#x}\nwarm {warm:#x}\n" + frame_line())
        if "const" in init:
            f.write(f"const {init['const'][0]:#x}:{init['const'][1]:#x}\n")
        f.write("cta 0\n")
        f.writelines(f"-poke {a:#x}={v}\n" for a, v in init["mem"])
    with open(f"{d}/ops.txt", "w") as f:
        f.write(f"# {name}: opcodes issued by one warp of {NT} lane, "
                f"by ccv-sim's names; {issued} issue groups\n")
        f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
    if got != want:
        i = next((i for i in range(len(want)) if not got or i >= len(got) or got[i] != want[i]), 0)
        print(f"  FAIL  {name}: line {i}: {got[i] if got and i < len(got) else 'did not run'}, want {want[i]}")
        bad = 1
    elif replayed != want:
        print(f"  FAIL  {name}: launch.txt alone does not reproduce every word")
        bad = 1
    elif control == want:
        print(f"  FAIL  {name}: control: without the data image it still matched")
        bad = 1
    else:
        print(f"  PASS  {name}: {NFILES} files on {NT} thread, bit-exact with the host; "
              f"{len(ops)} opcodes, {issued} issue groups, warm from {warm:#x} ({warm_res} "
              "control records); launch.txt alone reproduces it, source image included; "
              "without the image it fails")
    return bad


# PF-73 (4)'s schedules, FA rev 280 (CP-138): ccv-llc's flags for each set.
SCHED_MODES = {
    "--sched-post": ["-ccv-sched-post"],
    "--sched-tdpost": ["-ccv-sched", "-misched-topdown", "-ccv-sched-post",
                       "-misched-postra"],
    # CP-154, FA rev 298: top-down without block placement's tail duplication,
    # which keeps coremark-derived's CFGs reducible, for FI to price.
    "--sched-tdpost-nt": ["-ccv-sched", "-misched-topdown", "-ccv-sched-post",
                          "-misched-postra", "-tail-dup-placement=false"],
}
# The sets that export only coremark-derived and coremark-derived-pl.
CM_ONLY = {"--sched-tdpost-nt"}


def main():
    args = sys.argv[1:]
    if args and args[0] == "--base":
        LLC_EXTRA.append("-ccv-opt-base")
        args = args[1:]
    elif args and args[0] == "--ifcvt":
        LLC_EXTRA.append("-ccv-if-convert")
        args = args[1:]
    heavy = cm_only = False
    if args and args[0] in SCHED_MODES:
        LLC_EXTRA.extend(SCHED_MODES[args[0]])
        heavy, cm_only = True, args[0] in CM_ONLY
        args = args[1:]
    if args and args[0] == "--layout-log":
        LAYOUT_LOG[0] = os.path.abspath(args[1])
        args = args[2:]
    if args and args[0] == "--occ":
        with tempfile.TemporaryDirectory() as tmp:
            sys.exit(export_occ(args[1], tmp) | export_pathtrace_grid(args[1], tmp))
    out = args[0]
    bad = 0
    with tempfile.TemporaryDirectory() as tmp:
        if heavy:
            bad |= export_coremark(out, tmp)
            bad |= export_coremark(out, tmp, per_lane=True)
            if not cm_only:
                bad |= export_pathtrace(out, tmp)
                bad |= export_pathtrace_prod(out, tmp)
                bad |= export_frontend(out, tmp)
            sys.exit(bad)
        bad |= export_coremark(out, tmp)
        bad |= export_coremark(out, tmp, per_lane=True)
        bad |= export_coremark(out, tmp, priv=True)
        bad |= export_coremark(out, tmp, per_lane=True, priv=True)
        bad |= export_coremark_fault(out, tmp)
        bad |= export128(out, tmp)
        bad |= export_l1(out, tmp)
        bad |= export_colwalk(out, tmp)
        bad |= export_spinwarp(out, tmp)
        bad |= export_barphase(out, tmp)
        bad |= export_barwait_unarrived(out, tmp)
        bad |= export_syu_sa23(out, tmp)
        bad |= export_pathtrace(out, tmp)
        bad |= export_pathtrace_prod(out, tmp)
        if "-ccv-opt-base" not in LLC_EXTRA:
            # A source twin, not a PF-73 flag's: the base set (the images
            # before PF-73, tools/check-base-twins.py) has no form of it.
            bad |= export_pathtrace_prod(out, tmp, pred=True)
        bad |= export_frontend(out, tmp)
        bad |= export_m0(out, tmp)
        for name, fn in KERNELS.items():
            src, image = build(name, tmp)
            threads, ctas = fn()
            d = os.path.join(out, name)
            os.makedirs(d, exist_ok=True)
            hdr = (f"# {name}: test/cuda/fusion/{SOURCE.get(name, name)}.cu, compiled; ccv-as source, "
                   "reassembled byte for byte\n# by tools/ccv-dis.py --check. "
                   "Load at ccv-sim's -code-base; entry at offset 0.\n")
            open(f"{d}/kernel.s", "w").write(hdr + src)
            open(f"{d}/kernel.bin", "wb").write(image)
            ops = collections.Counter()
            wrong, issued = [], 0
            for cta, (L, want) in enumerate(ctas):
                got, text = run(f"{d}/kernel.bin", cta, L, f"{tmp}/o.jsonl")
                if got is None:
                    wrong.append(f"CTA {cta} did not run: {text}"); continue
                for line in open(f"{tmp}/o.jsonl"):
                    rec = json.loads(line)
                    if "op" in rec:
                        ops[rec["op"]] += 1
                        issued += 1
                for a, v in want.items():
                    g = u2f(got.get(a, 0))
                    if not (abs(g - v) <= 1e-5 * max(1.0, abs(v))):
                        wrong.append(f"CTA {cta} [{a:#x}] = {g}, want {v}")
            with open(f"{d}/launch.txt", "w") as f:
                f.write(f"# {name}: ccv-sim kernel.bin -threads {threads} -ctaid <cta> "
                        "followed by that CTA's pokes.\n# Each CTA is its own run; "
                        "results are checked to a relative 1e-5.\n")
                f.write(f"threads {threads}\nctas {len(ctas)}\n" + frame_line())
                for cta, (L, _) in enumerate(ctas):
                    f.write(f"cta {cta}\n")
                    f.writelines(f"-poke {a:#x}={v}\n" for a, v in L.pokes)
            with open(f"{d}/ops.txt", "w") as f:
                f.write(f"# {name}: opcodes issued over the launch's {len(ctas)} CTAs, "
                        f"by ccv-sim's names; {issued} issue groups\n")
                f.writelines(f"{n:<18} {c}\n" for n, c in sorted(ops.items()))
            # The control: CTA 0's launch run as CTA 1 must not match, or the
            # check could not see a wrong token or row.
            L0, want0 = ctas[0]
            got, _ = run(f"{d}/kernel.bin", 1, L0, f"{tmp}/o.jsonl")
            if got is not None and all(abs(u2f(got.get(a, 0)) - v) <= 1e-5 * max(1.0, abs(v))
                                       for a, v in want0.items()):
                wrong.append("control: CTA 0's launch as -ctaid 1 still matched")
            if wrong:
                bad = 1
                print(f"  FAIL  {name}: {len(wrong)} wrong; {wrong[0]}")
            else:
                print(f"  PASS  {name}: {len(ctas)} CTAs of {threads} threads match the "
                      f"reference; {len(ops)} opcodes, {issued} issue groups; "
                      "ccv-as source reassembles to the image; the wrong CTA is caught")
    sys.exit(bad)


if __name__ == "__main__":
    main()

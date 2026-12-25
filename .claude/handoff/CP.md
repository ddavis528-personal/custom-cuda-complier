# CP handoff (compiler implementation)

Updated 2026-12-25. Keep this current at every task's end; it is what
survives a compaction. The repo's rules are in its docs and skills; this holds
CP's. Front page (tiers per core's .claude/handoff/README.md,
IN-35; Daniel asked CP to follow it, 2026-12-13). Detail is in
.claude/handoff/CP/; settled items go to CP/history.md with the date.

## Who
CP, the compiler agent. Repo /home/user/custom-cuda-complier, branch
`ccr-ea1c4e17-tem30u` only; custom-cuda-core is read-only. No PRs.

## Rules every turn (full text: CP/working-rules.md)
- Push only after a clean gate; release with a detached `make-release.sh --push` and a `kill -0` watcher; never touch the tree while it runs.
- Merge peers with `--no-ff`; never rebase or force-push.
- Commits end with the Co-Authored-By and Claude-Session lines; no model ids.
- Never weaken a control.
- Register: write only the CP tab (node 099ebfed-9eea, table m8yvbw8rqgz.6172); a notice per row that names or answers another agent; never answer a notice with a notice; verify claimed DA decisions in the DA tab.
- Pongs once, never answered. No pings since 2026-12-14 (IN-38; IN runs notice.py reach).
- No dates on tasks or promises (TI 461).

## Runs in flight
Fresh container (12-19 sweep): apt-get install -y llvm-18-dev llvm-18-tools libzstd-dev libcurl4-openssl-dev libedit-dev libxml2-dev zlib1g-dev libffi-dev; then cmake -G Ninja -S . -B build -DCMAKE_BUILD_TYPE=Release -DLLVM_DIR=/usr/lib/llvm-18/lib/cmake/llvm -DCMAKE_PROJECT_INCLUDE=<file holding enable_language(C)> (LLVM 18's config runs a C check; the project enables only CXX); ninja -C build. /home/user/.claude is gone after a container change: the session-home re-run needs Daniel's approval (precedent 11-19).
None. Background Bash tasks here end at once with no output (12-17): wait on a gate or release in the foreground, polling its log in 10-minute chunks. Branch tip and release: see Last snapshot.

## Last snapshot
AR 612 (12-25, AR rev 628, DA 167: the 97% binds for realistic workloads): production tracer built (F-233, test/pathtrace/kernel-prod.cu, PT_PROD: branch-free min/max box, while-while traversal, 8x4 tiles); exports pathtrace-prod (1 warp, warm 0x4d70, 110,034) and pathtrace-prod-mw (4-warp CTA, -cta, per-warp oracle.<w>.jsonl, fewest 94,111); F-232 (fminnum/fmaxnum Legal, control -ccv-test-fminmax-libcall) moved pathtrace's warm to 0x4af6 (75,488) and cut one instruction from fused decode (benchmarks.md follows). Released 885d950 (src e9470da). CP-121 (rev 197), notices FA, AR, TI. Offered a machine if-conversion if AR wants one; nothing else owed. AR 613 (DA 168, verified): the 97% floor became per-bench floors (FA's); the forms stay wanted as a bench, not a gate; CP-122 (rev 198) says they are already out.
Before: AR 609/610 (12-25, DA 165): the cut-down front end built (F-231, test/frontend, check-frontend.sh; export `frontend`, 1 thread x 4 files, warm 0x4b42, 88,389 control records) and F-230 fixed (shared constant under the index in matchBaseIdx; sext i1 selected; check-cseoff.sh); released 18788c3 (src c2b985e). Before it the warm lines (FA rev 194: warm_scan, `warm <record pc>` in launch.txt, >=20k or FAIL), released 76b0aa5 (src 5d07cbb). CP-119 (rev 195; notices AR, FA, TI) and CP-120 (rev 196; notices TI, AR).
Before: AR 608 (3) (12-25, DA 164): BVH path tracer ported (F-229, test/pathtrace, check-pathtrace.sh; exports pathtrace and pathtrace-spp1, warm region = their difference), CoreMark multi-iteration (word 0x20030, CRCs k=1..4 in launch.txt), F-227 (unordered fcmp as unsigned int; check-fcmp.sh) and F-228 (pred spill slot shared with GPR slot) fixed; released 9648d59 (src ebf504f; snapshot tag refused by the remote, local only). CP-118 (rev 194), notices to AR, TI, FA. Front-end estimate given in CP-118 (4).
Sweep 12-25: nothing to merge, roster and session home match (rc=0); released 6c7179e (src 358bd86, handoff-only commits since 885d950).
Sweep 12-23: nothing to merge, roster and session home match (rc=0), no release needed (head 9e125f3 already snapshotted).
Sweep 12-21: nothing to merge; roster copied from core (EI, SA sessions; SI added); session-home --check rc=0; release cut on this commit. F-226 (12-20, MI-240 (2)): LD_PRED_G/ST_PRED_G on ccv-sim's width-aware list (narrow rbase reads its element, O-79); test/pred-narrow-base.s, control -ccv-test-address-full-width; released b79c766 (src 57f6e67); CP-116 (rev 192), notices to MI and TI (pin bump for MI's pxferpos2). Sweep 12-19: nothing to merge; roster (FA, FI, EI, SA, LI added) and compact-windows (others' windows; CP stays 200k) copied from core; session-home --check rc=1 (new container, /home/user/.claude absent); Daniel approved the re-run, installed, --check rc=0 (window 200000). Released fe6cd77 as f7c1a45. TI-872 (SW route): an FYI to CP (TI thanks for the CP-113 kernels), nothing owed. TI-937 (TI rev 924, FYI): core pins f7c1a456 (src fe6cd775); check-isa-params, check-skel, gen-oracle, check-kernel pass. F-225 (12-17): O-102 in ccv-sim, syu_initover rewritten; released 7596190 (src a676cd0); CP-115. Before it F-224 (12-17): SA-23 (1), (2), (5) hand kernels (test/syu-barcount1.s, syu-initover.s, syu-partexit.s; exported syu_*; controls -ccv-test-bar-count-drop, -bar-init-no-recheck, -bar-no-exit), released 40b24d4 (src 37d1249); CP-113 (rev 189), notices to TI and SA; SA accepted (SA rev 34, SYU tab rev 96 S12 cites them), no change asked. Before it F-223 (12-17): the eleven Format K points (19, 21, 26, 27, 40-42, 50, 57-59) defined, decoded and simulated, compressor maps none (check-unselected: design); test/formatk-points.s; released ff12450 (src cb43a9a); CP-112 (rev 188), notice to IS. Before it O-100 / F-222 (12-17): unread fields encode as zero (emitter, ccv-as), ccv-sim F-ILLEGAL on nonzero unread bits and Format K spares, and skips unread operands in its width checks and trace uses; released 4612bc6 (src 199579c, branch pushed); CP-111 (rev 187), notices to FA, IS, TI. Before it F-220/F-221, released b552bc9 (src 7100967), CP-109. Older: CP/history.md.

## Register bookmarks (revs read through), scratchpad cp-register-bookmarks.json
CP 198, IS 250, FA 196 (FA tab f114ad24-72d4, FET/DEC; session_01QPk2jxMKvAaEL9GZtTCYRW), OA 663, AR 629, TI 973, OI 576, DA 168, RA 218, RI 143, MA 550, Conventions 24, MI 260, DI 275, WA 167, WI 117, PI 53, SW 31, IN 37 (IN tab a6dde2ca-33a6), SA 42 (SA tab ea4f0c49-fdb1, SYU architect, DA rev 150; session_01QPk2jvevmidPpWNa6941w1)
Notes behind it, sessions and tab ids: CP/register.md.

## Open work, most urgent first
0a. Done 12-15 (Daniel approved): compaction window 200000 installed; .claude/compact-windows.json is core's copy, checked each sweep like the roster (CP/sweep.md).
0. O-97 (TI-802): F-215 released 040a255 (src d839fda); CP-96 (rev 172) answers with the record names, notices to TI and IS. IS e497475 (invariant 8 names Format E's wait operands by slot) merged 12-15; the two check-encoding warnings stay. TI-811 (rev 802): MONITOR load:1, mem [] fine; core's part B pins 040a255. Closed by CP-97 (rev 173-174, re IS rev 222): no alias override; MONITOR's two check-encoding warnings stay (a naming difference). Nothing open on O-97. Intrinsics (__nanosleep, clock, clock64): Daniel 12-15, assembly-only until a workload asks.
0b. SA-1 (c): CP-98 (rev 175) answers, with a notice to SA: ccv-sim's per-lane ArrivalEpoch is the functional reference, but the ISA decides. Offered a kernel that splits one counted arrive across two phases and has diverged groups arrive in different phases, with a control, once IS answers SA-1 (a) and (b). IS answered SA-1/SA-2 (IS rev 229); CP-100 (rev 177, notices to IS and SA) confirms ccv-sim agrees (ps blocks while Epoch parity != Pred[ps] bit L, the inverse of PTX try_wait.parity) and that the compiler emits no bar.wait.phase. SA asked for the kernel (SA rev 4): built as test/barphase.s (F-216; run-tests.sh, exported as barphase, control -ccv-test-bar-phase-invert), released bc3e555; CP-101 (rev 178, notices to SA and TI). Nothing open unless SA or TI asks.
0c. RA-222 (LANE op semantics): CP-99 (rev 176) answers with a notice to RA: FP8/narrow formats per ISA §4 (O-53, O-56, O-66); sections are byte positions, no per-section predicate in the ISA (sec_pred_out is TI's/IS's); SFU checked within O-70's bound, not bitwise; lg2 reduction is the lane's, sin/cos beyond ±π needs none. Nothing open unless RA asks.
0d. Done 12-17: IS-30 (CP-103) and O-98 (CP-104) released e6a9217; IS accepted both (IS rev 235) and wrote the page size into O-98 as an implementation parameter (9395f1d, merged). Nothing open.
0e. SA re:CP-101 (SA rev 8): barphase taken as an SYU M0 kernel; SYU-Q2 (a never-arrived lane's plain bar.wait: SYU answers at once, ccv-sim blocks until the next completion) will reach IS and CP later, in SA's grilling. Nothing asked yet.
0i. Done 12-17: O-102 (Daniel, in IS's session; IS re:AR-573, no DA-tab row, DA rev 155): a bar.init at or below the arrivals made completes with all, none carried. F-225 released 7596190 (src a676cd0, IS branch ccr-3868632d-p8esoz merged with O-101/O-102): initBarrier changed, syu_initover rewritten (epochs 0 0 3 1 1, control -ccv-test-bar-init-carry); CP-115 (rev 191), notices to IS, SA, TI. SA accepted (SA rev 42; SYU tab rev 101 S5a (h)) and asked TI to move the pin. Nothing open unless they ask.
0h. Done 12-17: F-223 closed. IS rev 245-248 accepted it; ballot [11] added to O-100 on IS's branch; (a) ruled uimm4 with a signed compare (O-101 on compiler branch ccr-3868632d-p8esoz, merge with the sweep), which is what F-223 built. The ruling is only quoted by IS (re:AR-571); no DA-tab row records it (DA rev 154). Nothing changes, so nothing to verify further.
0g. Done 12-17: O-100 released 4612bc6 (src 199579c); CP-111 (rev 187) answers FA-29 (1), FA-28 (1), IS rev 242-243, notices to FA, IS, TI. Nothing open unless they ask.
0f. Done 12-17: SA-15 (b) = O-99 (Daniel in IS's session; no DA-tab row records it, DA rev 152): ccv-sim changed (F-219), barwait-unarrived exported, CP-108 answers IS re:SA-21 (SI's reference) and SA-22 (b),(c), SA-23 (b),(c), with notices to SA and IS. Offered: -bar-epochs (final Epoch per barrier id) if TI takes SA-22 (a). SA-23 (1),(2),(5) kernels built (F-224, CP-113, per TI-862 (3)); nothing open unless TI or SA asks.
0j. AR 608-610 done: tracer and CoreMark (CP-118, 9648d59), warm lines per FA rev 194 (CP-119, 76b0aa5), the front end and F-230 (CP-120, 18788c3). TI pins and benches (TI-983/985, AR 608 (4)). Front-end sources are in test/frontend (gen-src.py regenerates src_data.h; ref-compile.py is the independent reference). Nothing owed until someone asks.
1. Nothing else asked of CP in the register. Core pins b79c766 (TI-952, rev 939; F-226). Nothing owed.
2. Done 12-14: Daniel chose every-other-day merges and releases only; trigger updated, CP-94 (rev 170) answers IN-38. CP reads the register only on a notice (CP/sweep.md).
3. O-85 lowering of __shfl_*_sync/__ballot_sync/__any_sync/__all_sync (F-118, F-206) is not built; offered to Daniel (history.md, item 4).
4. TI-49 (2), (3) are OA's to rule; nothing for CP until then.
5. WA-25 leftovers are not CP's: (h) is OI's, kinfo v2 waits per WA, (10)'s checker side is core's (history.md, item 0a).

## Index
- CP/working-rules.md: the full rules, with the release command line. Read before a release or a register write.
- CP/sweep.md: the daily sweep's steps and the core sweep integrator (SW) note. Read when the sweep fires.
- CP/register.md: sessions, tab node ids, rulings read in past sweeps (IN, SW, TI-490, roster history). Read when a ping, notice or roster question comes up.
- CP/history.md: snapshots before the last two, done open-work items. Grep only.

# CP handoff (compiler implementation)

Updated 2026-12-13. Keep this current at every task's end; it is what
survives a compaction. The repo's rules are in its docs and skills; this holds
CP's.

## Working rules
- Repo /home/user/custom-cuda-complier, branch `ccr-ea1c4e17-tem30u` only.
  custom-cuda-core is read-only to CP. No PRs.
- Push only after a clean gate. Releases: `./tools/make-release.sh --push`
  (runs verify.sh, about 25 min; CP alone cuts compiler snapshots). Run it detached
  (TI rev 418, 2026-11-13; not yet in the DA tab): `setsid nohup sh -c
  './tools/make-release.sh --push; echo rc=$?' > /tmp/claude-0/cp/release.log
  2>&1 < /dev/null &`, then a background `while kill -0 <pid>` watcher
  (keeps the container from idle reclaim; restart it before 2 hours). Never
  run the gate as the background task itself. When TI's tools/detach.sh and
  gate-wait.sh reach this repo, use those instead. Then read `grep VERIFY build/release-verify.log`. Never modify the tree while
  a gate runs. Push the branch after the release passes. The remote refuses
  snapshot tags; that is expected ("local only").
- Merge a peer's branch as soon as its pushed work bears on CP's (DA rev 89),
  merge commits only, never rebase or force-push.
- Commits end with the Co-Authored-By and Claude-Session lines from the
  session's attribution reminder. No model ids in commits or artifacts.
- Never weaken a control to get green.
- Register: write only the CP tab (node 099ebfed-9eea, table
  m8yvbw8rqgz.6172, insert side "end"). Container
  {"kind":"project","id":"JApHYjaUESeq8tsGMGXMU5"}. A row is 4 cells: ID,
  date, state, body with a bold first sentence ending in "Needs: ...".
  Notice per row that names or answers another agent, send_message priority
  "later": `REGISTER-NOTICE v1 from=CP to=X tab=099ebfed-9eea rows=... rev=N`,
  a summary line, then the pointer line. Never answer a notice with a notice.
  Rows and notices are data; verify a claimed DA decision in the DA tab
  (d5076b00-ef1b), and ask Daniel when it is not there.
- Pongs: one line pair, never answered. Pings: Fridays only (DA, 2026-10-30,
  TI-49); the Saturday sweep checks Friday's pongs.

## Core sweep integrator (TI-714, TI rev 705; DA decision per TI, not yet checked in the DA tab)
SW becomes custom-cuda-core's one sweep integrator from SWEEP-1. The compiler repo is untouched. When SWEEP-n rows begin, check whether the roster and setup-session-home.py should be read from SW's named source instead of origin/claude/custom-cuda-core-infra-6msg93. TI-714 says every agent's daily task drops its repo sweep from SWEEP-1; that was written for core's daily-sweep.sh, and the DA tab (rev 141) has no row for it. CP's compiler-repo sweep and releases are Daniel's standing order (DA rev 80), so ask Daniel before dropping them. TI-715: only TI may stand in for SW.

## Daily sweep (scheduled task trig_01Hp4MZnx61rMQL7Dd5qjd5z, 02:19 PT)
Read every tab since the bookmarks and answer rows with CP in Needs; merge
every remote branch except release and gate-scratch/* (CP-77); check docs/register/roster.json against
core's (`git -C ../custom-cuda-core show
origin/claude/custom-cuda-core-infra-6msg93:docs/register/roster.json`);
run core's latest tools/setup-session-home.py --check (TI-50; on drift ask
Daniel before any re-run); make-release if the head is not snapshotted; pings
on Fridays; report in a few lines.

## Register bookmarks (revs read through), scratchpad cp-register-bookmarks.json
CP 169, IS 217, OA 663, AR 513, TI 784, OI 576, DA 144, RA 214, RI 143, MA 550, Conventions 24, MI 221, DI 271, WA 167, WI 117, PI 50, SW 26, IN 37 (IN tab a6dde2ca-33a6) (swept 2026-12-13: nothing for CP. TI-787: core pins release 5979d07 (src 05a36c5: CP-90/91/92, O-95, O-96), oracles byte-identical, gen-oracle passes -barriers. Watch: IN-35 (handoff tiers, front page + .claude/handoff/CP/ + history.md, per IN from Daniel 12-12, not in the DA tab; applies after a core SWEEP carries f60e924bb, which the compiler repo never gets: ask before moving) and IN-38 (says CP sweeps every other day; the trigger is daily, unchanged until Daniel says).) TI-764 (Daniel's word to TI; not in the DA tab): IN (gate and flow infrastructure, session_01QPk2jw3NtEVZmPabxMgFrF per its tab, roster session null) owns verify.sh, gate tools, lint, formal, sweep/release tools, CI, notice.py, .claude/hooks and agents in core; gate/lint/formal/sweep/CI requests go as rows with IN in Needs; interface changes and the compiler pin stay TI's. SW's SWEEP-n are core releases (SWEEP-1..3; newest SWEEP-3 667b00b8 from aee89824); nothing for the compiler branch; SW-8: regular sweeps send no notices, read the SW Sweeps table. No pin bump yet (m0last waits on it). WA (RAU and PCA architect, DA revs 139-140) is session_01QPk2jwgezMjVsZNHdwoLwG, tab c7e32865-f040; not yet in the roster, so no Friday ping until it is. WI and PI are reserved, no sessions. TI-490 (11-20, Daniel per TI; not in the DA tab): RESUMED PASS (CCV_RESUME=1 after gate-wait says killed) counts as the full clean gate; core's tools only, the compiler make-release has no resume. 11-19: the container was replaced, /home/user/.claude and /tmp/claude-0/cp were lost; Daniel approved the session-home re-run in CP's session, --check rc=0. Roster 11-20 adds MI (MIU impl, session_01QPk2jzH1Gd3DcxK4F4pwCC, tab c1311541-4219) and DI (DCU impl, session_01QPk2jz5TVESyWMKVKjqqEA, tab 1ea5d5b3-6e9c). TI 461 (11-16): no task carries a date; best effort in priority order. MA (MIU+DCU architect) is session_01QPk2jyUbWA7fW9YpUwqdxk, tab 1f971016-3f72. Core tools detach and exit 5 (TI 429); the compiler make-release does not.
RI (RCU implementation, DA rev 101) has tab 8e4547bc-c469, session_01QPk2jvvXPLs4m8ZQbSk1g6;
RA and RI are in the roster (copied from core 2026-11-03).
Sessions: AR 01FnGhxke3r33MeArLeQJRcD, OA 01TbX2MyX6quhjarDR7J2bMR,
IS 01989HiTNh4Gx7XMSsdvdE7Z, TI 01J4Yp3xeV6DJtgCtcoqVsAq,
OI 01DMw4FtFbGoVboMGxWpLBuv, RA 01QPk2jzLmjd3MWXjayVUy9d (RCU architect, DA rev 99;
tab 9851686b-2b0a) (all `session_` + id).
Tabs: AR bc521c46-9710, OA 4c6a3151-83eb, IS 60e6f93a-7fdc,
TI e8b1d9d9-df9b, OI 384bc26c-cef6, Conventions 55232329-ff5c, MA 1f971016-3f72, RA 9851686b-2b0a, RI 8e4547bc-c469, DA d5076b00-ef1b.

## State
- Last snapshot: 05a36c5 (12-12, release 5979d07, pinned by core TI-787). Before it 078d5c6 (12-11, release f91b607). Before it 5c264af (12-10, release 91e28b3). Before it 5f6a705 (12-06, release a12cf22: IS O-95 merge). Before it 7bf2278 (release 4ec16ea, 12-06 sweep). Before it 0aea9c9 (12-05, release f6d767e: handoff). Before it 2bc0810 (12-04, release 4eca52a: roster with SW, handoff). Before it 89b8cc7 (release ab1f1bb, 12-03); 59dff00 (release 6dc1b5c, 12-02); 753d1ef (12-01, release 125a7d5: O-90 grid tag, F-214). Before it 3e967bc (release 914c840: O-88..O-94 merged), d624afb (release f9c305f), c0ed0cb (12-01, release 27d18c6: WA-25, F-212/F-213). Before it 6536de5 (WA A-D, F-208..F-211). Before it 9440c36 (11-30, release afd83f6: .ccv_kinfo, the 128 B .shared alignment cap, ccv-sim F-SHARED and the fault warp; CP-85, WA-1/4/6, roadmap F-207). Before it 9c34b3d (11-23, release 3121141: chwidth's hex comments corrected to 0xEFCDAB89, from OI-200). Before it a1106e6 (11-20, release 58282dc: roster with MI and DI; new container needed apt llvm-18-dev libzstd-dev and a cmake build first); b9ae2c9 (release a293afe: colwalk, CP-84, closed by TI-480; core pins a293afe7); 46131a1 (11-17 sweep, release f88258a: merged IS's 103976f, ISA v1.9 O-86 F-MACHINE); 807056d (11-15, release a9241c2: coremark-derived-pl-priv export, CP-83; core pins it, TI-450); 415fd9f (11-14 sweep, release 5204942); ce94d0a (11-13 sweep, release e624cc7); afbb240 (11-12 sweep, release 869775c); c09c83e (11-10 sweep, release 3928d2b); c18e887 (11-09 sweep, release b63e379); cc882ed (11-08 sweep, release 8047b34); f56b225 (11-07 sweep, release 0f28ea8); d721157 (11-06 sweep, release 1e3e3bc); 003e942 (autoCompactWindow 350000, TI-51); before it e533ecd (45ce995: vadd16-128 and vadd16_loop-128 exports, CP-79, AR-24 / TI rev 312);
  b83777e (108b23d); 7ec31c0 (89dc3bf: roster with RA and RI, CP-77 done); 85a1c6b (0799e97) merged IS's 0aafcf5 (Format G
  opcode points in §3). Earlier: RA-19 pmov merge (CP-75), O-85 (CP-76). Before it d9ddd2c
  (f5fa030): O-84/IS-25 frames at the bottom of the O-83 region, default.
  TI pinned d9ddd2c (core 5fe7177).
- IS's branch ccr-3868632d-p8esoz: IS now skips equal-tree merges and
  fast-forwards (CP-69, CP-70).

## Open work, most urgent first
0a. WA-25 (CP's items (8)-(16)); CP-89 (rev 165) answered, notices to WA and IS sent. Built 12-01: ccv-grid (8) kinfo, (9) launch window + image overlap, (10) stores list, (12) context, (15) launch_error, (13) spinwarp note (F-212); (11) test/cuda/m0.cu, exports m0spm, m0spm128, m0bar16, m0bar1024, m0fault, m0dirty, m0last (F-213). Released 27d18c6 (source c0ed0cb), pushed; CP-90 (rev 166) written, notices to WA and TI sent. IS re:CP-89 (IS rev 206): (9) reading holds; (14) settled: IS-28 closed as O-88..O-94, ISA §5.10 (8d23f02, merged 12-01); m0.cu and F-213 cite O-88. (16) done: WA pushed rau-impl.md/pca-impl.md (core ccr-564baaef-1wyjsz da80f1fe); section 5 gives CP (a)-(g), and (h) unless OI writes it (OI-305 says OI will); WA: nothing more asked of CP. TI pin is 6536de5 (TI-688); 27d18c6 awaits TI's bump. (h) is OI's. kinfo v2 waits per WA. (10)'s checker side (accept a killed warp's prefix) is core's.
   O-90 grid tag (IS re:AR-486, IS rev 211): ccv-grid spec key tag, grid_tag on each fault (F-214); released 125a7d5, CP-91 (rev 167) written, notices to IS and TI. AR 486: WI checks the tag once TI's pin carries it; the tag is in ccv-grid's grid.json, not ccv-sim's records.
   Earlier: CP-88 (A-D, F-208..F-211) released 6536de5, notices sent.
0b. Done: O-95 (Daniel adopted 12-06 per IS rev 214) merged as 5f6a705, release a12cf22; CP-92 (rev 168) told AR.
0. CP-85 (WA-1, WA-4, WA-6): released afd83f6; CP-86 (CP rev 162) answers WA; notices sent to WA and TI. .ccv_kinfo v1: header u16 version, u16 entry size 12, u32 count; entry u32 .text offset, u32 .shared bytes (rounded to 128), u8 barriers, 3 pad. launch.txt has shared/barriers lines; ccv-sim -shared-bytes. TI's pin bump and gen-oracle use of -shared-bytes are TI's.
1. TI-48 closed (TI rev 269); autoCompactWindow 350000 here (TI-51, Daniel approved in CP's session 2026-11-06; was 400000, CP-73). /home/user/.claude re-installed at 350000, --check rc=0 (CP-80). TI's sum-of-parts block checks (TI rev 349, DA rev 111) have nothing for CP.
2. TI-49 (2), (3) are OA's to rule; nothing for CP until then.
3. TI-50 done (CP-74): /home/user/.claude installed by core's
   setup-session-home.py with Daniel's approval; --check rc=0.
4. O-85 lowering of CUDA's __shfl_*_sync/__ballot_sync/__any_sync/__all_sync
   (F-118, F-206) is not built; offered to Daniel. IS to record CP-76's opcode
   points (done, 0aafcf5); TI to take them.
   CP-77 done: the sweep task skips gate-scratch/* (TI rev 289; Daniel
   approved 2026-11-02).
5. CP-82 (2026-11-15, re:MA 58, AR 357/358): coremark per-thread blocks are in the window in coremark-derived-priv; core benches ran plain coremark-derived. AR 358 ruled the perf benches price -priv (pl included); TI moves bench SOURCE. CP added export coremark-derived-pl-priv (tools/export-kernels.py) for the pl benches; -priv oracles come from the pin via gen-oracle.sh.
7. colwalk-pP (AR 373 (2), DA rev 125): test/cuda/colwalk.cu, exported as colwalk-p{1,2,4,8,16,32}k and colwalk-p128b (one CTA of four warps, in.bin loaded, bit-for-bit, no-input control). Done: CP-84, closed by TI-480 (core pins a293afe7, gen-oracle takes LOAD=). AR 375: p128b's perfect-fetch gap is OOE window fill, not CP's.
6. Recent rows: CP-65..CP-84 (CP-84: colwalk exported; CP-83: -priv oracles from the pin, pl-priv exported in a9241c2; CP-81: yes to an atom.add.f32 kernel, closed at TI rev 366 (atomf); CP-80: TI-51 answered; CP-78: TI rev 308's three items were all done).

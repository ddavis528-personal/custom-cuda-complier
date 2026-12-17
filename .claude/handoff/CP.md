# CP handoff (compiler implementation)

Updated 2026-12-17. Keep this current at every task's end; it is what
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
None. Branch tip and release: see Last snapshot.

## Last snapshot
Sweep 12-17: nothing to merge; roster and session home match; released this head (IS 9395f1d, O-98 page-size clarification, and handoff). Before it 98b375b (12-17, release e6a9217: F-217 IS-30, F-218 O-98); 92bca21 (12-17, release bc3e555: F-216 barphase). Older: CP/history.md.

## Register bookmarks (revs read through), scratchpad cp-register-bookmarks.json
CP 181, IS 236, FA 44 (FA tab f114ad24-72d4, FET/DEC; session_01QPk2jxMKvAaEL9GZtTCYRW), OA 663, AR 513, TI 802, OI 576, DA 144, RA 218, RI 143, MA 550, Conventions 24, MI 221, DI 275, WA 167, WI 117, PI 53, SW 31, IN 37 (IN tab a6dde2ca-33a6), SA 17 (SA tab ea4f0c49-fdb1, SYU architect, DA rev 150; session_01QPk2jvevmidPpWNa6941w1)
Notes behind it, sessions and tab ids: CP/register.md.

## Open work, most urgent first
0a. Done 12-15 (Daniel approved): compaction window 200000 installed; .claude/compact-windows.json is core's copy, checked each sweep like the roster (CP/sweep.md).
0. O-97 (TI-802): F-215 released 040a255 (src d839fda); CP-96 (rev 172) answers with the record names, notices to TI and IS. IS e497475 (invariant 8 names Format E's wait operands by slot) merged 12-15; the two check-encoding warnings stay. TI-811 (rev 802): MONITOR load:1, mem [] fine; core's part B pins 040a255. Closed by CP-97 (rev 173-174, re IS rev 222): no alias override; MONITOR's two check-encoding warnings stay (a naming difference). Nothing open on O-97. Intrinsics (__nanosleep, clock, clock64): Daniel 12-15, assembly-only until a workload asks.
0b. SA-1 (c): CP-98 (rev 175) answers, with a notice to SA: ccv-sim's per-lane ArrivalEpoch is the functional reference, but the ISA decides. Offered a kernel that splits one counted arrive across two phases and has diverged groups arrive in different phases, with a control, once IS answers SA-1 (a) and (b). IS answered SA-1/SA-2 (IS rev 229); CP-100 (rev 177, notices to IS and SA) confirms ccv-sim agrees (ps blocks while Epoch parity != Pred[ps] bit L, the inverse of PTX try_wait.parity) and that the compiler emits no bar.wait.phase. SA asked for the kernel (SA rev 4): built as test/barphase.s (F-216; run-tests.sh, exported as barphase, control -ccv-test-bar-phase-invert), released bc3e555; CP-101 (rev 178, notices to SA and TI). Nothing open unless SA or TI asks.
0c. RA-222 (LANE op semantics): CP-99 (rev 176) answers with a notice to RA: FP8/narrow formats per ISA §4 (O-53, O-56, O-66); sections are byte positions, no per-section predicate in the ISA (sec_pred_out is TI's/IS's); SFU checked within O-70's bound, not bitwise; lg2 reduction is the lane's, sin/cos beyond ±π needs none. Nothing open unless RA asks.
0d. Done 12-17: IS-30 (CP-103) and O-98 (CP-104) released e6a9217; IS accepted both (IS rev 235) and wrote the page size into O-98 as an implementation parameter (9395f1d, merged). Nothing open.
0e. SA re:CP-101 (SA rev 8): barphase taken as an SYU M0 kernel; SYU-Q2 (a never-arrived lane's plain bar.wait: SYU answers at once, ccv-sim blocks until the next completion) will reach IS and CP later, in SA's grilling. Nothing asked yet.
0f. SA-15 (SA rev 11, barrier semantics for SYU): CP-105 (rev 181) answers, with notices to SA and IS. (a) one report completes several phases in one instruction; (c) count 0 encodes 1024 (O-74); (d) a second arrival counts once. IS agreed on (a), (c), (d) (IS rev 236) and SA applied them (SA rev 17, SYU tab 68). (b) is with Daniel (IS recommends at once; SYU passes at once and bins it meanwhile). Formerly open with IS: the ISA has no rule for a plain bar.wait from a lane that never arrived. ccv-sim blocks it until the ID's first completion (Epoch and ArrivalEpoch both start at 0). CP recommended "passes at once". If Daniel rules that way, change ccv-sim (C_BAR_WAIT in Interp.cpp, e.g. a per-lane has-arrived bit, without disturbing bar.wait.phase's Epoch parity) and add a test with a control.
1. Nothing else asked of CP in the register. Core pins 5979d07 (TI-787).
2. Done 12-14: Daniel chose every-other-day merges and releases only; trigger updated, CP-94 (rev 170) answers IN-38. CP reads the register only on a notice (CP/sweep.md).
3. O-85 lowering of __shfl_*_sync/__ballot_sync/__any_sync/__all_sync (F-118, F-206) is not built; offered to Daniel (history.md, item 4).
4. TI-49 (2), (3) are OA's to rule; nothing for CP until then.
5. WA-25 leftovers are not CP's: (h) is OI's, kinfo v2 waits per WA, (10)'s checker side is core's (history.md, item 0a).

## Index
- CP/working-rules.md: the full rules, with the release command line. Read before a release or a register write.
- CP/sweep.md: the daily sweep's steps and the core sweep integrator (SW) note. Read when the sweep fires.
- CP/register.md: sessions, tab node ids, rulings read in past sweeps (IN, SW, TI-490, roster history). Read when a ping, notice or roster question comes up.
- CP/history.md: snapshots before the last two, done open-work items. Grep only.

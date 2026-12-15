# CP handoff (compiler implementation)

Updated 2026-12-14. Keep this current at every task's end; it is what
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
- Pongs once, never answered; pings Fridays only, pongs checked Saturday.
- No dates on tasks or promises (TI 461).

## Runs in flight
None. Branch tip and release: see Last snapshot.

## Last snapshot
f0868b5 (12-13, release 1b9e0f2). Before it 05a36c5 (12-12, release 5979d07,
pinned by core TI-787). Older: CP/history.md.

## Register bookmarks (revs read through), scratchpad cp-register-bookmarks.json
CP 169, IS 217, OA 663, AR 513, TI 784, OI 576, DA 144, RA 214, RI 143, MA 550, Conventions 24, MI 221, DI 275, WA 167, WI 117, PI 53, SW 31, IN 37 (IN tab a6dde2ca-33a6)
Notes behind it, sessions and tab ids: CP/register.md.

## Open work, most urgent first
1. Nothing asked of CP in the register. Core pins 5979d07 (TI-787).
2. IN-38 (Daniel 12-12 per IN; not in the DA tab): every agent but SW and IN deletes its daily register task once a SWEEP says the route runs (SWEEP-8, 9958d298, says so), "CP keeps its own every-other-day sweep until Daniel says otherwise". CP's one trigger does both the register read and the compiler sweep/release; asked Daniel 12-14 whether to change it. Until he answers it stays daily. SW's route now rings CP rows at once.
3. O-85 lowering of __shfl_*_sync/__ballot_sync/__any_sync/__all_sync (F-118, F-206) is not built; offered to Daniel (history.md, item 4).
4. TI-49 (2), (3) are OA's to rule; nothing for CP until then.
5. WA-25 leftovers are not CP's: (h) is OI's, kinfo v2 waits per WA, (10)'s checker side is core's (history.md, item 0a).

## Index
- CP/working-rules.md: the full rules, with the release command line. Read before a release or a register write.
- CP/sweep.md: the daily sweep's steps and the core sweep integrator (SW) note. Read when the sweep fires.
- CP/register.md: sessions, tab node ids, rulings read in past sweeps (IN, SW, TI-490, roster history). Read when a ping, notice or roster question comes up.
- CP/history.md: snapshots before the last two, done open-work items. Grep only.

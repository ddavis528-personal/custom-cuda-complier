# CP's daily sweep and the core sweep integrator

Moved word for word from CP.md (2026-12-13, IN-35 tiers).

## Compiler sweep, every other day (Daniel, 2026-12-14, CP-94 answers IN-38)
The task trig_01Hp4MZnx61rMQL7Dd5qjd5z, renamed "CP compiler sweep (every other day)", cron `CRON_TZ=America/Los_Angeles 19 2 */2 * *` (odd days of the month): merges, roster check, session-home check, release, handoff. Since 12-15 (Daniel approved CP's 200000 window) .claude/compact-windows.json is a copy of core's, from the same fetched branch; compare and commit it with the roster, so --check sees a changed window. No register read and no pings: CP reads the register only on a notice (a peer's, or SW's route, from=SW tab=*), only the rows it names; a stray ping gets one pong. The section below is the old daily task, kept for its history.

## Daily sweep, until 2026-12-14 (scheduled task trig_01Hp4MZnx61rMQL7Dd5qjd5z, 02:19 PT)
Read every tab since the bookmarks and answer rows with CP in Needs; merge
every remote branch except release and gate-scratch/* (CP-77); check docs/register/roster.json against
core's (`git -C ../custom-cuda-core show
origin/claude/custom-cuda-core-infra-6msg93:docs/register/roster.json`);
run core's latest tools/setup-session-home.py --check (TI-50; on drift ask
Daniel before any re-run); make-release if the head is not snapshotted; pings
on Fridays; report in a few lines.

## Core sweep integrator (TI-714, TI rev 705; DA decision per TI, not yet checked in the DA tab)
SW becomes custom-cuda-core's one sweep integrator from SWEEP-1. The compiler repo is untouched. When SWEEP-n rows begin, check whether the roster and setup-session-home.py should be read from SW's named source instead of origin/claude/custom-cuda-core-infra-6msg93. TI-714 says every agent's daily task drops its repo sweep from SWEEP-1; that was written for core's daily-sweep.sh, and the DA tab (rev 141) has no row for it. CP's compiler-repo sweep and releases are Daniel's standing order (DA rev 80), so ask Daniel before dropping them. TI-715: only TI may stand in for SW.

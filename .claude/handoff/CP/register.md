# Register notes: sessions, tabs, standing rulings read in sweeps

Moved word for word from CP.md (2026-12-13, IN-35 tiers). The bookmark line itself stays on the front page.

## Notes from the bookmarks line
(swept 2026-12-13: nothing for CP. TI-787: core pins release 5979d07 (src 05a36c5: CP-90/91/92, O-95, O-96), oracles byte-identical, gen-oracle passes -barriers. Watch: IN-35 (handoff tiers, front page + .claude/handoff/CP/ + history.md, per IN from Daniel 12-12, not in the DA tab; applies after a core SWEEP carries f60e924bb, which the compiler repo never gets: ask before moving) and IN-38 (says CP sweeps every other day; the trigger is daily, unchanged until Daniel says).) TI-764 (Daniel's word to TI; not in the DA tab): IN (gate and flow infrastructure, session_01QPk2jw3NtEVZmPabxMgFrF per its tab, roster session null) owns verify.sh, gate tools, lint, formal, sweep/release tools, CI, notice.py, .claude/hooks and agents in core; gate/lint/formal/sweep/CI requests go as rows with IN in Needs; interface changes and the compiler pin stay TI's. SW's SWEEP-n are core releases (SWEEP-1..3; newest SWEEP-3 667b00b8 from aee89824); nothing for the compiler branch; SW-8: regular sweeps send no notices, read the SW Sweeps table. No pin bump yet (m0last waits on it). WA (RAU and PCA architect, DA revs 139-140) is session_01QPk2jwgezMjVsZNHdwoLwG, tab c7e32865-f040; not yet in the roster, so no Friday ping until it is. WI and PI are reserved, no sessions. TI-490 (11-20, Daniel per TI; not in the DA tab): RESUMED PASS (CCV_RESUME=1 after gate-wait says killed) counts as the full clean gate; core's tools only, the compiler make-release has no resume. 11-19: the container was replaced, /home/user/.claude and /tmp/claude-0/cp were lost; Daniel approved the session-home re-run in CP's session, --check rc=0. Roster 11-20 adds MI (MIU impl, session_01QPk2jzH1Gd3DcxK4F4pwCC, tab c1311541-4219) and DI (DCU impl, session_01QPk2jz5TVESyWMKVKjqqEA, tab 1ea5d5b3-6e9c). TI 461 (11-16): no task carries a date; best effort in priority order. MA (MIU+DCU architect) is session_01QPk2jyUbWA7fW9YpUwqdxk, tab 1f971016-3f72. Core tools detach and exit 5 (TI 429); the compiler make-release does not.

## Sessions and tabs
RI (RCU implementation, DA rev 101) has tab 8e4547bc-c469, session_01QPk2jvvXPLs4m8ZQbSk1g6;
RA and RI are in the roster (copied from core 2026-11-03).
Sessions: AR 01FnGhxke3r33MeArLeQJRcD, OA 01TbX2MyX6quhjarDR7J2bMR,
IS 01989HiTNh4Gx7XMSsdvdE7Z, TI 01J4Yp3xeV6DJtgCtcoqVsAq,
OI 01DMw4FtFbGoVboMGxWpLBuv, RA 01QPk2jzLmjd3MWXjayVUy9d (RCU architect, DA rev 99;
tab 9851686b-2b0a) (all `session_` + id).
Tabs: AR bc521c46-9710, OA 4c6a3151-83eb, IS 60e6f93a-7fdc,
TI e8b1d9d9-df9b, OI 384bc26c-cef6, Conventions 55232329-ff5c, MA 1f971016-3f72, RA 9851686b-2b0a, RI 8e4547bc-c469, DA d5076b00-ef1b.
- FA (FET/DEC architect): tab f114ad24-72d4, session_01QPk2jxMKvAaEL9GZtTCYRW.

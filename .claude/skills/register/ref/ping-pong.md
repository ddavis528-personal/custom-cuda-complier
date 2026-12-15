# Ping and pong (from CP's register skill)

Moved word for word from SKILL.md (2026-12-13, IN-35 tiers).

## Ping and pong: is every agent still reachable, and the right one?

Daniel, 2026-10-24 (DA tab rev 81, TI-44): after a migration, agents went on messaging
replaced sessions for days, and a lost notice says nothing. So CP pings every other
agent in the Friday sweep, after the merge and the snapshot, and the Saturday sweep
checks the pongs: weekly since Daniel, 2026-10-30 (TI-49), not daily. A ping received
is still answered the same day. The directory is `docs/register/roster.json` in custom-cuda-core, read from
the merged branch (`git show origin/claude/custom-cuda-core-infra-6msg93:docs/register/roster.json`).
Every prefix with a non-null session is pinged; DA is a person and has none. The core
repository's register skill section 6 and `tools/notice.py` define the line formats. If
they differ from the ones below, theirs win. CP's repository has no notice.py, so CP
writes the lines by hand:

- **Ping**, sent with `send_message` (`priority: "later"`) to the roster's session for P:
  `REGISTER-PING v1 from=CP to=<P> date=<YYYY-MM-DD> session=<CP's session> -- reply if you are <P>`.
  Record each in the scratchpad file `cp-pings.json` as {prefix, session, date}.
- **Pong**, CP's answer to a ping, sent once to the ping's from-session:
  `REGISTER-PONG v1 from=CP to=<sender> date=<the ping's> session=<CP's> addressed=yes|no me=ok|stale sender=ok|stale`.
  addressed is whether the ping named CP. me is whether the roster still names this
  session for CP. sender is whether it names the ping's from-session for the sender.
- **Check**, at the next sweep: each pong to a recorded ping must come from the roster's
  session for that prefix and read addressed=yes me=ok sender=ok. A missing pong, or any
  no or stale, goes in the sweep's report to Daniel, naming the prefix and session.

A pong is never answered, and a ping is answered only with a pong, so the loop guard
holds. A ping or pong is not a REGISTER-NOTICE: it carries no row and needs no tab read.

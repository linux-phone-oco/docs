# Where the flow loses time: from "a piece works" to "it is in the image on the phone"

The measurement behind research `flow-gaps-from-a-working-piece-to-the-phone` (2026-11-28), asked by the
author the same day (turn `turn-2026-11-28-research-the-flow` in marshall-oco/conversation). Every number
here is counted from data: the scheduled-task run history of the four launchers (walleye builder, walleye
keeper, walleye research, lab-tools builder) and of the lanes waker, `gh pr list` of google-walleye-lab,
lab-tools and docs, and the GitHub Actions attempts of one stalled run. Times are UTC.
`launcher-runs.tsv` (start, last activity, kind: W walleye builder, K walleye keeper, L lab-tools builder,
R walleye research) and `prs.tsv` (number, opened, merged, state, title) are the raw rows.

## The window: 2026-11-27 19:24 to 2026-11-28 19:44 (1460 min, one agent at a time)

- 62 launcher sessions: 23 lab-tools builder, 19 walleye builder, 16 walleye keeper, 4 walleye research.
- Some launcher was working for 945 min; nothing of the lanes was working for **515 min (35%)**, in 52 gaps.
  22 gaps of 5 min or more hold 454 of those minutes; 30 gaps under 5 min hold 61.
- 250 pull requests in the three repositories; 241 merged, median 4 min open-to-merge, p90 6 min, max 127.
  79 of 250 (32%) are release or dependency-bump PRs (lab-tools 38 of 58, google-walleye-lab 32 of 133);
  5 bumps were closed unmerged, superseded by a newer bump.
- The lanes waker ran 24 times, each 6-25 s, at :23 past each hour.

## The gaps of 10 minutes or more, by cause

| gap (end of one run -> start of next) | min | what started next | cause |
|---|---|---|---|
| 12:22 -> 14:24 (11-28) | 122 | lab-tools builder, then keeper | **stuck check, land's re-run did not fire** (below), seen only through the waker (13:23 nudge) |
| 17:34 -> 18:24 | 50 | lab-tools builder | **hand-off waits on the waker**: the walleye coordinator read the builder's report back at 17:34, asked it to end its turn "so I can archive you and start the notify guard", and nothing told the coordinator when that turn ended; the waker at 18:23 restarted the lane |
| 21:45 -> 22:28 (11-27) | 42 | walleye research | resumed 5 min after the 22:23 waker: **hand-off waits on the waker** |
| 22:50 -> 23:28 | 38 | walleye builder | resumed 5 min after the 23:23 waker: **hand-off waits on the waker** |
| 11:16 -> 11:48 | 33 | walleye builder | coordinator turn-around after a research report (reading it, writing the build item, starting the builder); its parts not measured |
| 07:26 -> 07:53 | 28 | walleye keeper | coordinator turn-around between lanes (lab-tools done, walleye keeper next); parts not measured |
| 03:51 -> 04:10 | 19 | walleye keeper | coordinator turn-around builder -> keeper |
| 06:27 -> 06:41 | 15 | walleye keeper | coordinator turn-around |
| 21:07 -> 21:19, 23:51 -> 00:03, 08:49 -> 09:01 | 12, 11, 12 | builder | coordinator turn-around |

Sum: waits on the hourly waker (three hand-offs plus the stuck check it surfaced) **252 min, 55% of the
gaps of 5 min or more**; coordinator turn-arounds between sessions ~200 min over 18 gaps (median ~10 min);
sub-5-minute launcher start-ups 61 min.

Not known yet (not measured, not missing): how a launcher's own minutes split into start-up reading,
work, checks and waiting on `land` (its transcript would say; patrol's start-weight measure is off since
the patrol was disabled 2026-11-19); how long the author's own answers held a lane (no lane waited on the
author in the window, as far as the gaps show).

## The stuck check: google-walleye-lab#1416, 12:22 -> 14:29

Workflow `check` attempt 1 started 12:22:54 and was `completed / success` at 12:26:43, all 17 jobs
`success` - yet one job ("every kernel fragment keeps the protection domain mapper built in") kept the
status `in_progress`, so the PR's check rollup stayed pending. Attempt 2 ran at 14:24 and the PR merged
14:29. `land` has handled a stuck check since 2026-11-24 (lab-machine #117, #119): past 3x the usual time it
finds an IN_PROGRESS check whose job log has ended, **cancels the run, waits for it to complete, then
re-runs it**. Here the run was already completed, and GitHub refuses to cancel a completed run, so
`cancel_and_rerun` stops with "the cancel of run N was refused - not merged" (lab-machine bin/land, lines
53-61) and the lane stops until a person or the waker looks. Most likely cause; land's own output for #1416
was not read. The fix is in land: when the run is already completed, re-run it (or its failed/stuck jobs)
without the cancel.

## Release chains and tool bugs (the day's other losses, named by the Top Coordinator)

- Release chains per device.toml field: each lab-tools release opens a release PR and a bump PR in each lab;
  32% of all PRs were of this kind. Fixed at the root for osfact (it reads its own tables, no device.toml
  field per release); the bump PRs still take a session's turn to land.
- The ntfy token bug and the test flood to the author's phone (lpoco-attended 0.46.16, lab-tools #525/#526).
- Many small builder/keeper hand-offs per part: merged already into one builder + one phone run per batch.
- Empty starts: 4 launcher sessions ended in under 2 min (nothing ready, or the item already taken); one
  lab-tools builder (11:12) built an item that docs #1004 dropped while it worked (16 min).

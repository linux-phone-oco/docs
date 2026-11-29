# Regular lore tracking: the design (2026-11-29)

This is daily, read-only tracking of lore.kernel.org for what touches our work. It needs no mail account. It writes each relevant thread as a record about the subject it touches, so every agent sees it where it already looks at a task's start, and a rule keeps a kernel item from starting until someone has looked. It answers the author's two turns of 2026-11-29 (in lore-research-relevant-work and lore-tracking-design).

## What is watched

1. **Our searches.** There is one line per subject in `upstream/lore-watch.toml`, a docs file kept by the upstreams lane:
   - `about`: the subject or backlog item it touches, e.g. `walleye-ufs-match-android-z`;
   - `query`: a lore search string, e.g. `s:msm8998 s:interconnect`, `dfn:drivers/watchdog/pm8916_wdt.c`, `tas2557`;
   - `lane`: the lane that owns the subject.

   `dfn:PATH` (a diff touching that file) is how "anything touching our topics' files" is watched: each topic's changed files become `dfn:` lines when the topic is made. The first set comes from lore-relevant-work.md.
2. **Our sent series.** Each upstream item that is sent carries its cover letter's message-id (`--forwarded <msgid>`). Its thread `https://lore.kernel.org/all/MSGID/t.atom` is read every day until the item is landed, rejected or withdrawn.
3. **Others' series we carry or tried.** Each item that carries an RFC or another person's series (walleye-fuel-gauge-rfc, TAS2557, the clock and interconnect series once tried) has the thread's message-id in `--bug`, and its thread is followed the same way.

The reads are `https://lore.kernel.org/all/?q=QUERY+d:LAST..&x=A`, the Atom feed. There is no lei and no local index, so nothing needs Python (lei is Perl, but it needs a local public-inbox store that we would have to keep). `d:LAST..` limits each search to what is new since the last run.

## What it writes

There are three kinds, all through ikb and landed with `land`:
- **A new thread on a watched subject.** A record `--about <subject>`: the thread title, author, date, message-id link, and one line on why it matched. It goes into the base that owns the subject (docs, google-walleye-lab, surya-lab). It shows in `tad q about --subject S` and `tad q next --about S` at every task start.
- **A reply on our own or a carried series.** `ikb upstream-state` on the item: `--reviewed-by` for acks and reviews, `--state changes-requested` or `accepted` or `landed`, and the note quoting the reply in one line.
- **A series worth trying.** A backlog item in the owning lane's base: `try-lore-<short>`, `--about <subject>`, note `b4 shazam <msgid>` or `git am` of its mbox. It is proposed, not run: the lane decides.

A message-id already recorded is never written again; the record's id is made from it.

## The record kind

Today the nearest record is `ikb research` (one row per thread is heavy) or a backlog note. It needs a small new table, **upstream-thread**: msgid (key), list, title, author, date, about, kind (new, reply, applied), link, looked (adopt, try, not-relevant, or none) and why. That is a schema change, so it goes to orchestration (tables.toml and records/). Until it exists, the tracking writes `ikb research --about S --brief "lore: TITLE" --sources <msgid link>`.

## The ready rule (the gate)

A kernel or bring-up item whose subject has an upstream-thread newer than the item's last recorded look is not ready (`tad q ready` shows "an upstream thread waits for a look"). It becomes ready when the lane records a look on that thread, with the why:
- adopt (change ours);
- try (a try item is made);
- not relevant.

This is the repeated-stop gate's shape: the agent does not have to remember, because the picking query refuses until the look is there.

## Who owns what

| Piece | Owner |
|---|---|
| `upstream/lore-watch.toml`, the follow list of sent and carried series, the daily run and its report | upstreams lane (this lane) |
| the upstream-thread table and record; the ready query's new clause in `queries/` | orchestration (docs schema and queries) |
| the ready rule in the role briefs and `ideal-agent` practice; bring-up-a-part's "others' work" step naming these records as its first read | ideal-agent |
| looks on their subjects' threads; the try items | each lane (walleye, surya) |
| the reader as a tool: `lpoco upstream watch` in lab-tools (Rust: reads lore-watch.toml and the items, fetches the Atom feeds, prints new entries as JSON for ikb), so no agent parses Atom in shell | lab-tools builder |

Until the lab-tools reader exists, the scheduled run is an agent that fetches the feeds with its own web tools and records through ikb. No shell parsing goes into our tooling.

## How often, and the report

The run is daily, at 06:00 lab time, while the lanes are quiet. For a sent series under review, the same run is enough: lists answer in days, not hours.

The report goes to the Top Coordinator, one message per run:
- the number of new threads per lane, each with its subject and title;
- replies on our items, with any state change;
- the tries proposed;
- anything that needs the author: a reply asking him something, or a series of ours that changes are requested on.

A quiet day is one line ("lore: nothing new"). The report never says something was tested or adopted. Only the lanes' looks say that.

## The author's question

When the author sends a series it appears on lore under its message-id, usually within minutes. Recording that message-id on the item (`ikb upstream-state --state sent --forwarded MSGID`) is the one manual step, and it can be read off the sent cover letter. From then on the daily run follows every reply.

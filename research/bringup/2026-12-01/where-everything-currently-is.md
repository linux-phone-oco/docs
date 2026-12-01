# Where everything currently is: linux-phone-oco on one page, 2026-12-01

Written for the author, 2026-12-01 (his turn: session log `2026-12-01-author-asks-where-everything-currently-is`).
It shows every system of the project, how they connect, the flows as they now run at their best, what each system
is for, what it makes and who uses that next, and what comes out at the end. Each piece is marked by what the data
says (docs, google-walleye-lab and lab-tools main, read 2026-12-01 with `tad q`), not from memory:

- **works** - built and used: a run, a release or a landing proves it;
- **built, not joined** - built and tested, but not yet used on walleye;
- **designed** - decided or on the backlog, not built yet.

The bring-up flow drawn here is the new one: decision `2026-12-01-bringup-on-the-composed-base` (research
`bringup-on-the-composed-base-how-it-stands`, this folder's README.md).

---

## 1. The systems and how they connect

```mermaid
flowchart TB
    AUTHOR(["The author<br/>ideas, go per stage, witness at the glass"])

    subgraph AGENTS["ideal-agent: the roles (Claude Code sessions)"]
      TOP["Top Coordinator<br/>talks with the author, orders the work"]
      WCO["walleye coordinator<br/>the lane's queue"]
      ORCH["orchestration<br/>lab-tools' and docs' conveyor"]
      KEEP["walleye keeper<br/>the only one who changes the phone"]
      BUILD["builders<br/>one backlog row each"]
      RES["research leads<br/>a question to a decision"]
      WAKER["lanes waker<br/>every 30 min, a backup"]
    end

    subgraph RECORDS["The records: tad bases, written with ikb"]
      DOCS["docs<br/>the commons: decisions, research,<br/>lab-tools backlog, tests, components"]
      WLAB["google-walleye-lab base<br/>the phone's queue, runs, parts claimed"]
    end

    subgraph CODE["What is built"]
      LT["lab-tools<br/>lpoco (bringup, lab, health, attended), osfact, parts/"]
      LINUX["linux fork<br/>topic branches, int/ tags"]
      WREPO["google-walleye-lab repo<br/>device.toml, kernel/topics.toml,<br/>parts/, procedures/, tests/health"]
    end

    PHONE[["The Pixel 2 (walleye)<br/>Android on one slot, our images from RAM"]]
    UP(["Upstream<br/>lore lists, maintainers"])

    AUTHOR <--> TOP
    TOP --> WCO & ORCH
    WCO --> KEEP & BUILD & RES
    ORCH --> BUILD
    WAKER -. nudges .-> WCO & ORCH
    RES --> DOCS & WLAB
    BUILD --> LT & WREPO & LINUX
    LT -- "releases, pinned" --> WREPO
    LINUX -- "lists to tags" --> WREPO
    KEEP -- "one command" --> PHONE
    WREPO --> KEEP
    KEEP --> WLAB
    WLAB -- "parts pulled" --> DOCS
    LINUX -. "b4, the author's send" .-> UP
    UP -. "lore watch" .-> DOCS
```

## 2. Each system: what it is for, what it makes, who uses it next

| System | For | Makes | Used next by | Today |
|---|---|---|---|---|
| **docs** (tad base, `ikb`) | the project's memory, shared by every lab | decisions with what was rejected, research with sources, lab-tools' backlog, tests and what a pass proves, components, the site (`docs/`) | every role reads it first (`tad q about`, `tad q ready`); the author reads the site | works |
| **google-walleye-lab** base | the phone's own memory and queue | backlog with needs phone/build/research, ranks, witness and go; runs as research rows; "How the phone stands"; parts claimed (`ikb part`) | the walleye coordinator picks, the keeper runs; docs pulls the parts into support status | works |
| **ideal-agent** (plugin) | how every session works: role cards, practices, skills, the guard | the start of each session, `branch`, `land`, the checks on reads and pushes | every role | works |
| **Top Coordinator** | the one session the author talks to | orders, briefs, author pings | coordinators, research leads | works |
| **walleye coordinator** | the Pixel 2's lane | the order of the lane's queue; keeper, builder and research starts | keeper, builders | works |
| **orchestration** | lab-tools' and docs' conveyor | lab-tools builder starts, releases read back, the slot passed to walleye | the walleye lane (`2026-12-01-lanes-hand-the-slot-to-each-other-directly`) | works |
| **keeper + lease** | the only changer of the phone, one change at a time | runs, their logs and verdicts, the phone back in Android | the lane's base; the proven list | works |
| **lanes waker** | a safety net for a lost hand-off | a nudge to an idle coordinator | coordinators | works (every 30 min) |
| **patrol** | measures each role's health | signs | the Top | designed again: disabled since 2026-11-19 (flow-gap-measured-daily's note) |
| **land** | the one way a change reaches main | a squash-merged PR after every check; release PRs too | every repository | works |
| **linux fork + rhizoid** | the kernel work as topics, one series each | `topic/*` branches; `int/walleye/LIST/v7.3/N` tags by `lpoco bringup kernel assemble` | image builds; upstream | works: board, display, NFC, touch, modem, UFS-match, fuel gauge as topics |
| **proven list + `kernel propose`** | one kernel of every proven part, refused on any failing check | `[lists.proven]`, tag `int/walleye/proven/v7.3/N` | osfact's image; the composed base | built, not joined: the gate landed (lab-tools #547, kernel-proven-list-gate); walleye has no `[lists.proven]` yet (walleye-proven-list, rank 9) |
| **osfact** | describe the device once, build any distribution's image | boot.img, the root (Alpine today), install.toml; install from RAM by one command with a confirmed way back | the keeper's run | works (run 4, switch_root with ssh on 2026-11-30) |
| **osfact parts** | one proven piece of hardware = one declared unit | parts trees (walleye core, modem, nfc, lab/usb-access; lab-tools qcom/modem-userland) composed into the root | osfact pack | built, not joined: checked against the bases and run after install are designed (osfact-part-checks-against-bases; osfact-image-says-its-composition) |
| **lpoco-attended** | a phone run as one rehearsed command | procedures (Rust, rust-script), dry runs, bounds, asks to the author by ntfy | the keeper | works; asks on the phone's own screen designed (walleye-touch-guided-test, attended-ask-on-the-device-screen) |
| **lpoco-health** | the phone measures itself after every boot | `pass/fail/skip TEST COMPONENT` reports | the watch, gather, support status | works on surya; on walleye built, not joined (login none; not in the root: walleye-composed-base-health-in-root) |
| **lpoco-lab watch** | silent when all is well, says a change | one line on a regression, one when well again; the reports gathered into test_results | the lab; docs' support status | works on surya; notification by ntfy designed (health-watch-notifies-a-change) |
| **battery gate + pre-boot gates** | never try on a low battery | refusal before a boot | the keeper | works |
| **b4, patatt, the send clone** | the author's signed series to lore | sent series, Tested-by replies | upstream | built: set up with the author 2026-11-30; nothing sent yet (upstreaming counts: 29 carried, 0 in review) |
| **lore watch** | read replies and others' work daily | records about each subject | research, the upstreams lane | designed (lore-watch-reader); today an agent reads lore by hand |

## 3. The flows, at their best

### 3a. From an idea to the phone: the conveyor

```mermaid
flowchart LR
    I(["an idea, or the author's word"]) --> L["session log<br/>his words verbatim"]
    L --> R{"hard?"}
    R -- yes --> RL["research lead<br/>inside first, then outside"] --> D["decision<br/>with what was rejected"]
    R -- no --> B
    D --> B["backlog rows<br/>each with its proof:<br/>needs build | phone | research"]
    D --> FT["a failing test"]
    B -- "needs build" --> BU["builder<br/>own worktree, test first"]
    BU --> LAND["land<br/>every check, squash"]
    LAND --> REL["lab-tools release<br/>assets + sha256"]
    REL --> PIN["pin bump in the lab<br/>lands by itself"]
    B -- "needs phone" --> K["keeper<br/>lease, battery gate"]
    PIN --> K
    K --> RUN["one command:<br/>rehearsed, bounded,<br/>way back confirmed"]
    RUN --> REC["research row per run,<br/>how the phone stands,<br/>item done or not"]
    REC --> I
```

The slot: one agent at a time (`2026-11-24-one-agent-at-a-time`); walleye's turn and lab-tools' turn pass the slot
to each other directly; the next step starts on the report, not on the waker (`2026-11-28-a-hand-off-starts-on-the-report`).

### 3b. Bring-up on the composed base (new, 2026-12-01)

```mermaid
flowchart TB
    T["a part's kernel work<br/>topic/walleye-PART on topic/walleye-board"] --> FL{"can it break<br/>the boot?"}
    FL -- yes --> FIRST["first light only:<br/>its own topic image, from RAM,<br/>host checks and dmesg"]
    FL -- no --> C
    FIRST --> C["compose: [lists.proven] N + the topic<br/>osfact root: proven parts + this part<br/>(one unproven part at a time)"]
    C --> IMG["osfact pack: boot.img + root<br/>the root names its composition"]
    IMG --> RUN["keeper: osfact install from RAM<br/>root by switch_root, ssh"]
    RUN --> H["lpoco-health in the root:<br/>every proven part's check +<br/>the new part's + composed-base"]
    H -- "a person needed" --> ASK["the ask on the phone's tty1,<br/>one step at a time, pass/fail shown"]
    ASK --> H
    H --> W{"lpoco-lab watch:<br/>all well?"}
    W -- yes --> P["kernel propose --health:<br/>tag proven N+1;<br/>the part's proving run recorded"]
    W -- "a proven part fails" --> N["one message to the lab;<br/>the list stays at N"]
    P --> BASE[["the rolling base, N+1"]]
    BASE --> C
```

What this needs before it runs on walleye: `[lists.proven]` from the touch composed image (walleye-proven-list),
the root as a login connection (walleye-composed-base-root-login), lpoco-health in the root
(walleye-composed-base-health-in-root, health-openrc-after-boot), the root naming its composition
(osfact-image-says-its-composition), the watch's message (health-watch-notifies-a-change), the guided ask
(walleye-touch-guided-test). The failing test is `tests/health/base/composed-base.sh` in google-walleye-lab.

Where each part stands (walleye's parts table and topics, 2026-12-01):

| Part | Claimed | Kernel work | On the base |
|---|---|---|---|
| board, charger | kernel partial | topic/walleye-board (charger node inside) | first in every list |
| display | partial (glass witnessed) | panel series + mdss-reset + identity topics | goes in with touch, proven/1 |
| touch | works on z21 (2026-11-19) | topic/walleye-touch (RMI4_F12 to add) | the first composed run (rank 8) |
| NFC | unknown in the table; nfc0 opens (run 2, 2026-12-01) | topic/walleye-nfc | next by propose |
| modem | unknown | topic/walleye-modem | first light (rank 9), then walleye-modem-on-composed-base |
| fuel gauge | proven 2026-11-19 (fg1) | topic/walleye-fuel-gauge-rfc (carried) | with its check (walleye-charger-fg-checks-on-the-base) |
| UFS | storage partial (read, rw write run 5 clean) | topic/ufs-match-android, board half still in the lab's overlay | walleye-ufs-topic-on-the-board, then the author's stage go |

### 3c. The kernel: from a series to the proven list

```mermaid
flowchart LR
    S1["our patch<br/>OURS(item)"] --> TOPIC["topic/ITEM<br/>on v7.3"]
    S2["others' series<br/>b4 shazam MSGID"] --> TOPIC
    TOPIC --> LIST["kernel/topics.toml<br/>a named list"]
    LIST --> ASM["lpoco bringup kernel assemble<br/>(rhizoid): int/walleye/LIST/v7.3/N"]
    ASM --> BLD["kernel + dtbs<br/>dtbs_check, W=1"]
    BLD --> PROP["kernel propose --health<br/>conflict, build or a failing check: refused"]
    PROP --> PROVEN["[lists.proven] N+1<br/>LOCALVERSION -proven-N"]
    PROVEN --> SEND["send only what a proven tag held"]
```

### 3d. Getting an image onto the phone, and back

```mermaid
flowchart LR
    A["Android, slot b<br/>(the known good)"] -- "adb reboot bootloader" --> FB["fastboot"]
    FB -- "fastboot boot (RAM)<br/>nothing written" --> OUR["our kernel + ramdisk"]
    OUR -- "root pushed, sha256 checked,<br/>switch_root" --> ROOT["Alpine root, OpenRC,<br/>sshd on usb0"]
    ROOT -- "checks over ssh" --> V["verdict"]
    V -- "way back: sysrq reboot" --> A
    ROOT -. "stage go (designed):<br/>rw write to system_other,<br/>set_active, retry falls back" .-> SLOT["our root on the spare slot"]
    SLOT -. "a failed boot" .-> A
```

The rw write into the other slot is proven as a step (walleye-rw-write-run, run 5: one bounded file written,
fsck clean from Android); writing a whole root there and booting it is the author's stage go
(walleye-ufs-on-the-base-stage-go). Marking a slot successful writes GPT attribute bits: his yes, asked apart.

### 3e. Upstream

```mermaid
flowchart LR
    PROVEN["a series in a proven tag"] --> ITEM["upstream-item row<br/>tad q upstreaming"]
    ITEM --> PREP["upstream/DEST/ITEM/<br/>series, cover letter"]
    PREP -- "the author's word, his signed key" --> B4["b4 send from ~/kernel-send"]
    B4 --> LORE["lore / the list"]
    OTHERS["others' series we run"] --> TB["Tested-by drafts<br/>(walleye-upstream-tested-by-drafts)"]
    TB -- "the author's word" --> LORE
    LORE -. "lore watch (designed)" .-> ITEM
```

Today: 42 upstream items, 29 carried, 0 in review, 9 landed (ideal-agent 4, idealkb 4, sxmo-devel 1), 4 closed (`tad q upstreaming-counts`).
Nothing goes upstream without the author's word.

### 3f. The records

```mermaid
flowchart LR
    ANY["any session"] -- "ikb RECORD" --> BASE["its place's tad base<br/>(docs, or the lab)"]
    BASE -- land --> MAIN["main"]
    MAIN --> Q["tad q: about, ready, find, row"]
    MAIN --> SITE["docs site: decisions, backlog, support"]
    PHONEREP["phone reports"] -- "gather (surya today)" --> TR["test_results, test_runs"]
    TR --> SUP["support status derived<br/>broken / works / judged"]
    LABPARTS["lab parts (ikb part)"] -- "pulled" --> SUP
```

## 4. What comes out at the end

```mermaid
flowchart LR
    subgraph OUT["The products"]
      PH[["a working phone:<br/>the rolling base (proven kernel +<br/>osfact root), Android on the other slot"]]
      RELS[["releases: lpoco family, osfact,<br/>lpoco-health (Alpine package)"]]
      PAT[["upstream patches and Tested-by,<br/>under the author's name"]]
      KNOW[["the records: what works on which phone,<br/>with the run that proved it"]]
    end
    BASE2["composed base"] --> PH
    LT2["lab-tools"] --> RELS
    LIN2["proven topics"] --> PAT
    DOCS2["docs + lab bases"] --> KNOW
    RELS --> PH
    PAT -. "mainline takes them,<br/>the fork carries less" .-> LIN2
    KNOW --> NEXT["the next phone starts from<br/>device-template, the parts, the steps"]
```

- **A working phone**: today the Pixel 2 boots our composed images from RAM and comes back to Android each time;
  the rolling base exists once the touch composed run passes; on the phone's own storage after the UFS stage go.
- **Releases**: the lpoco family, osfact and lpoco-health ship as GitHub releases with checksums; labs follow them
  by pin bumps that land by themselves.
- **Upstream**: series and Tested-by prepared, sent only on the author's word.
- **Records**: every decision, run and part with its evidence, read by the next session and the next phone.

## 5. Not joined yet, in one list

1. `[lists.proven]` on walleye - walleye-proven-list (after the touch composed run).
2. The suite and the watch on walleye - walleye-composed-base-root-login, walleye-composed-base-health-in-root.
3. The root naming its composition - osfact-image-says-its-composition.
4. The watch's message on a change - health-watch-notifies-a-change.
5. Asks on the phone's screen - walleye-touch-guided-test, then attended-ask-on-the-device-screen.
6. UFS on the base - walleye-ufs-topic-on-the-board, walleye-ufs-on-the-base-stage-go.
7. The lore watch - lore-watch-reader. The patrol - off since 2026-11-19.

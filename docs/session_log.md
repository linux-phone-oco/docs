<!-- Generated from data/ by tad. Do not edit by hand. -->

# Session Log

<a id="docs-repo-created"></a>
### The docs repo: schema, style, and an honest first seed of what is actually known

Project
: linux-phone-oco/docs

Entry date
: 2026-11-04

Done
: Created linux-phone-oco/docs from text-as-data-template. Schema: devices, components, support_status (the matrix), device_sources, plus the template's backlog/session_log/sources. Adopted software-engineering-canon's RFC-like Jekyll theme verbatim (monospace, uniform heading size, definition-list field/value rendering, 72-character width) rather than inventing a new one, since it already does exactly what was asked for and is proven. Seeded one device (xiaomi-surya) and 19 components with status, citing only what was actually confirmed by search earlier in the session; everything not confirmed is marked unknown rather than guessed.

Considered
: Reusing ideal-project-playbook's concepts/relations schema for this too.

Rejected
: Concepts/relations model general, reusable PRINCIPLES with their relationships; a hardware support matrix is a different shape (a fact about one device and one component, not a principle), and forcing it into that model would be more awkward than a purpose-built pair of tables.

---


<a id="first-fastboot-probe"></a>
### The phone, for real: bootloader unlocked, product confirmed, two jobs run end to end

Project
: linux-phone-oco/docs

Entry date
: 2026-11-05

Done
: Ran the first two real jobs through lab-agent against the physical device: a read-only USB probe (0001, phone not connected at the time) and fastboot getvar all (0002, phone connected). Confirmed for real: product=surya (matches the docs repo's device id), unlocked=yes, kernel=uefi, secure=yes, serial fcbd04b4, and the full stock Android partition layout. Cross-checked against upstream: this device migrated from per-device pmaports packages to the generic qcom-sm7150 port (U-Boot + systemd-boot + EFI, March 2025), which changes the install/partition steps from the older device-specific instructions - U-Boot goes to boot, the pmOS boot image to cache, the rootfs to userdata.

Considered
: Attempting a fastboot boot or flash as part of this same session.

Rejected
: The user mentioned the device already has something called 'nuria' installed or flashed, which does not match any term found in the sm7150-mainline/postmarketOS sources searched; flashing or booting anything before that is understood risks overwriting or being inconsistent with whatever is actually there.

About
: surya-boots

---


<a id="nura-rename"></a>
### The distro is Nura now: postmarketOS renamed in September

Project
: linux-phone-oco/docs

Entry date
: 2026-11-05

Done
: Verified via search (the project's own governance document pmcr 0003, endoflife.date, and independent coverage in several languages): postmarketOS officially renamed to Nura on 2026-09-27, a post-cutoff event. Updated this repo's own prose (devices.notes, two support_status.notes) to say Nura, formerly postmarketOS, on first mention. Left untouched: source titles (they quote real external documents, written before the rename, under their real titles), and tool/package names (pmaports, pmbootstrap, the postmarketos.org and gitlab.postmarketos.org domains) - the rename announcement itself says those stay as-is while the transition completes, so rewriting them would be guessing at URLs and package names that may not have moved yet.

Considered
: Rewriting every mention of postmarketOS throughout, including source titles and URLs.

Rejected
: A source's title is a citation of a real document; it is not this repository's to edit, renamed project or not. Guessing at new URLs for domains the announcement itself says are still valid would trade a working link for an unverified one.

---


<a id="boot-confirmed-no-shell-yet"></a>
### Nura boots and is reachable on the network; no shell access without credentials

Project
: linux-phone-oco/docs

Entry date
: 2026-11-05

Done
: Rebooted the phone out of fastboot (job 0003): it is Nura, not Android, so adb does not apply at all - the real access method is SSH over a USB network interface fixed at 172.16.42.1. Confirmed (job 0004): the interface comes up and 172.16.42.1 answers ping in about 3ms, so the boot itself genuinely succeeds. Port 22 (SSH) refuses connections. Checked (job 0005) whether that meant an encrypted root filesystem waiting at a telnet unlock prompt, the standard pmOS/Nura pattern - port 23 is also refused outright, not just silent, which rules out the simple disk-unlock explanation and means neither service is enabled on this particular install.

Considered
: Trying common default usernames or passwords to get a shell.

Rejected
: Guessing credentials against a real device is not something to do unilaterally, security concerns aside from whether it would even work; the honest and correct move is to ask whoever configured this install.

About
: surya-boots

---


<a id="fresh-install-plan"></a>
### A fresh-install plan, prepared but not run: two things only the owner can answer

Project
: linux-phone-oco/docs

Entry date
: 2026-11-05

Done
: With no shell access to the existing install, the alternative is a clean reinstall. Found the pieces: U-Boot release 2025-12-02 (github.com/sm7150-mainline/u-boot), a Nura/pmOS edge build at images.postmarketos.org/bpo/edge/qcom-sm7150/, and the documented partition steps (U-Boot to boot, the decompressed boot image to cache, the rootfs to userdata). Two things block actually running it, both things only the device's owner can answer, not things to guess: (1) which panel variant this specific unit has, Huaxing or Tianma - the official wiki's own method needs adb logcat while booted into stock Android, which this phone no longer has, and picking wrong means a blank screen until reflashed with the other one; (2) whether to proceed with a destructive reinstall at all, given the existing install cannot be examined first.

Considered
: Guessing the panel variant (roughly even odds) to save a round trip.

Rejected
: Wrong is not catastrophic here (reflash fixes it) but is still avoidable, and pmbootstrap asks the installer to choose this explicitly, so the owner may simply already know which one was chosen.

About
: surya-boots

---


<a id="2026-11-09-boot-hang-and-adsp"></a>
### Boot hang found; ADSP crash loop found; lab-agent hardened

Project
: linux-phone-oco/docs

Entry date
: 2026-11-09

Done
: Audited the WCD937x patch on the lab machine (no IRQ collisions, no MMIO overlaps); proved on hardware that aoncc caused the boot hang; got SSH over USB on first boot (a preset beats Nura disable-sshd preset); found the ADSP crash loop and traced it to the sensor registry in hexagonrpcd. lab-agent: agent API, durable results, local-first monitor, GitHub budget fixes, ntfy notifications; surya-lab repo with DT audit and flash tools.

Considered
: Interrupt collisions and missing LPASS votes as the hang cause (refuted or unsupported by the audits).

Rejected
: A Python API for agents (the CLI with stable JSON is the API); a second monitor command (one command chooses local or remote).

About
: surya-boots

---


<a id="2026-11-10-stereo-and-the-picture"></a>
### Stereo speakers, shells, the grand picture, the device lab

Project
: linux-phone-oco/docs

Entry date
: 2026-11-10

Done
: Speaker stereo on surya (tas2562 slot-length fix + stereo UCM), verified by ear through PipeWire on Sxmo, Phosh and Plasma. Plasma: a saved mixer state and a tas2562 volume bug silenced the amps; found and recorded. The grand picture: tad-engine draws matrices, a 46-feature catalog against Android, iOS and Linux, the device grid, an automatic test suite whose runs are filed here, weekly feeds (the postmarketOS wiki claims, kernel work on surya), the research sorted into the orgs. The device lab: flash with the fixes built in, provisioning (packages, Wi-Fi), one phone library, an Sxmo device profile.

Considered
: Separate boards per project (labels on tasks chosen: one source of truth); a PR from the feed workflow (the org forbids it: verified data is committed instead); loosening the org policy for one feed.

Rejected
: Guessing statuses for the Linux distributions (left unknown until tests and feeds fill them); PC-side depmod when baking in a module (it made Plasma boot-loop); trusting an image by its folder name (a reference image carried an old test device tree - fingerprints now).

About
: audio-speaker

---


<a id="2026-11-10-conveyor-and-health"></a>
### The conveyor in Rust, health that watches itself, the microphone narrowed

Project
: linux-phone-oco/docs

Entry date
: 2026-11-10

Done
: devlab in lab-tools, for any phone from its manifest: reaching the phone, the safe test-kernel try (boot counting, a timeout that falls back to stock, proven live), provision, test, health and watch (a regression against everything that ever passed raises one board task; silent when well). Sound silently lost to Sxmo's loopback card as the default output: fixed by the speaker's UCM priority, and now a check. The tas2562 volume fixed (0 dB had muted the amps). sxmo-deviceprofiles repo. Board: states at a glance, waits that show themselves, mouse selection, real editing in the reply box.

Considered
: Retrying the WCD test kernel with more variations; GitHub auto-merge for releases (a workflow token's merge starts no workflows); the initramfs debug shell for unattended tries.

Rejected
: The clocks as the WCD cause (pinned on: same failure); the reset pin's mux as the cause (fixed: same failure); boot-time dyndbg for module code (it reaches only built-in code); dmesg for crash counts (a ring overwritten within minutes - the journal is complete).

---


<a id="2026-11-10-its-own-russian"></a>
### The project's own data in Russian

Project
: linux-phone-oco/docs

Entry date
: 2026-11-10

Done
: A translations table (ocoeco SPEC section 9) with this project's own feature names and categories, device parts and milestones in Russian, every row marked by machine until a person reviews it; exported through the mark, so the observatory's Russian pages read them.

Considered
: Translated columns inside the source tables.

Rejected
: That: translations never change the source; and nobody else translates this project's data.

---


<a id="2026-11-10-first-devlab-flash"></a>
### The first real devlab flash, and what a clean flash exposed

Project
: linux-phone-oco/docs

Entry date
: 2026-11-10

Done
: surya flashed from the pristine stock image by devlab flash (device tree a43d069d0a49adcd, the manifest's fixes baked in) and brought back by devlab provision: 102 GB, Firefox, the Sxmo profile, Wi-Fi, 20 of 20 checks. Two first-boot faults became the tool's job (a clock at the image's build date; a filesystem left at 2 GB on a 104 GB partition) with a new check. Then the health watch caught the audio DSP crashing on every resume - rare before the flash - which makes the old suspend crash reproducible and shows the manifest lacks a change the old system had.

Considered
: Treating the crashes as damage from the flash.

Rejected
: That: the phone's own log showed the idle suspend as the trigger; nothing was changed until the log was read.

About
: dl-safe

---


<a id="2026-11-10-its-essence"></a>
### Linux Phones tells its essence

Project
: linux-phone-oco/docs

Entry date
: 2026-11-10

Done
: Its idea written for anyone - the phone you own and do not control, a conveyor and an honest picture - and its workings: what delivers and proves each step of the paths of Linux Phones and of surya, with why we care. Three first steps of Linux Phones are left with nothing under them: nothing yet measures calls, connectivity or the daily basics on the best current Linux phone.

Considered
: Filling every step with something.

Rejected
: That: a step nothing serves should stand empty and be seen.

---


<a id="2026-11-10-idea-in-russian"></a>
### Its idea in Russian

Project
: linux-phone-oco/docs

Entry date
: 2026-11-10

Done
: The idea of Linux Phones translated into Russian in this project's own translations, by machine, for a person to correct.

---


<a id="2026-11-11-parts-measured"></a>
### Four of surya's parts no longer unknown

Project
: linux-phone-oco/docs

Entry date
: 2026-11-11

Done
: The phone's own checks were widened and its parts follow their evidence: Wi-Fi works (joined, gateway answers); Bluetooth partly (powered, hears devices; pairing untried); sensors and the fingerprint reader broken (nothing exposed - the sensor service is masked because it crashed the audio processor). Calls and messages stay unknown for a plain reason now written down: there is no SIM card in the phone. The cameras' fault is narrowed: the pipeline is there, no image sensor is bound.

Considered
: Calling Bluetooth working because it is powered.

Rejected
: That: a part works when its function was shown, not when its device appears.

About
: surya-every-part

---


<a id="2026-11-11-tad-in-rust"></a>
### tad in Rust replaces the vendored Python engine

Project
: linux-phone-oco/docs

Entry date
: 2026-11-11

Done
: This repository moved to tad in Rust: tables.toml is the authority, tad comes from its pinned release, the vendored .tad, schema.sql, load.sql and checks/ are gone. The feeds keep their SQL, now run by DuckDB's standalone binary (pinned by fingerprint) with tad checking what they write; proven to give the same rows as before, byte for byte.

---


<a id="2026-11-17-runs-gathered"></a>
### Test runs gathered, not typed

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: 9 runs of surya filed by devlab gather now (lab-tools): the 5 runs of 2026-11-10 that were never filed, and the first 4 reports the phone wrote itself with the health suite now on it.

About
: surya-tested

---


<a id="2026-11-17-the-conveyor-for-any-phone"></a>
### The conveyor for any phone

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: The phone checks its own health after every boot and every change ends with that report; gathering into this picture is one command; agents reach the phone over MCP; and a new phone's lab is now a new device.toml (linux-phone-oco/device-template).

About
: dt-any-phone

---


<a id="2026-11-17-the-face"></a>
### linux-phone's own face

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: linux-phone-oco.github.io/docs is now the Linux Phones face, drawn in this place's CI from its open database (tad) and the family as the lens gathers it; devlab files every boot's health report here by itself and the face is drawn again - proven with the run of 2026-11-16 23:45, from the phone to the page with nobody asking.

---


<a id="2026-11-17-the-organisation-set-up"></a>
### The organisation of the agents, set up

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Four sessions at work (conveyor, bring-up, orchestration, deep-sleep research), each with a brief in prompts/; shared skills for every agent on the lab (creation-guidelines/lab-agent oco-agent/skills); a patrol every six hours checking the ways and the face; two needs of the author put on the backlog - an Android reference and a second phone.

---


<a id="2026-11-17-the-conveyor-hands-over"></a>
### The conveyor session hands over

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Built the conveyor for any phone (the phone's own health suite, gathering through tad, support derived from results, the face drawn in CI, devlab mcp, the phone held, the device template), organised the agents (briefs in prompts/, shared skills, the patrol, land in worktrees), measured how efficiently it all runs, and handed everything to the orchestration session.

---


<a id="2026-11-10-first-real-flash"></a>
### devlab flash's first real flash

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-10

Done
: The pristine stock Sxmo image flashed to surya with devlab flash: fixes baked in, device tree a43d069d0a49adcd, the phone booted and passed all 20 checks. Two things done by hand after it became the tool's job: a fresh phone's clock is at its image's build date (certificates looked invalid) and its first boot grew the partition but left the filesystem at 2 GB - devlab provision now sets the clock and grows the system first.

Considered
: Leaving both as notes for whoever flashes next.

Rejected
: That: what must be known to use a tool belongs in the tool.

About
: dl-safe

---


<a id="2026-11-10-its-essence"></a>
### It tells its essence

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-10

Done
: Its idea written for anyone, and its workings: what delivers and proves each step of its path, and why we care. Steps that nothing serves yet are left empty, to be seen.

Considered
: Filling every step with something.

Rejected
: That: a step nothing serves is a wish, and should show.

---


<a id="2026-11-10-the-ear-in-health"></a>
### The ear in health

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-10

Done
: devlab health --hear listens as part of health: heard checks join the one baseline and regress like any other. The rule made honest rather than a second baseline: a run that did not listen is out of scope for what only listening tells. The watcher never makes a sound by itself.

Considered
: Listening after every start; a separate baseline for heard checks.

Rejected
: The first: a tone in the night. The second: two truths about one phone.

About
: dl-manual

---


<a id="2026-11-10-the-ear-on-notice"></a>
### The ear, on notice

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-10

Done
: The author corrected the withdrawal: the microphone is reliable when placed by the phone - it only was not, unannounced. The procedure is written down: notify, wait for his word, then listen. A proper rig - fixed microphone, webcam, servos - is on the backlog.

Considered
: Treating the microphone as unusable until a rig exists.

Rejected
: That: an instrument placed with care on notice is an instrument.

About
: dl-manual

---


<a id="2026-11-10-the-labs-ear"></a>
### The lab's ear

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-10

Done
: devlab hear joins what existed - the tone tool, the lab's microphone, the phone's player: the room recorded in silence, a tone played on each channel at a known volume and recorded, measured against the noise around it and the silent room. Both of surya's speakers heard on the first run. For any phone: its lab names a microphone, its manifest names the tones.

Considered
: Trusting that a loaded driver and an unmuted control mean sound.

Rejected
: That: a machine should hear it. And claiming which speaker is which - one microphone cannot tell.

About
: dl-manual

---


<a id="2026-11-11-efi-only"></a>
### Only an EFI program is offered to the bootloader

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-11

Done
: A test kernel given as Image.gz was chosen by the bootloader, counted down, and could not start - the try was lost before the kernel logged a line, and looked like 'the bootloader ignores the entry'. devlab kernel install now refuses anything that is not an EFI executable and names the right file.

Considered
: Sort keys; a stored default entry; a second boot partition - each checked on the phone and ruled out.

Rejected
: Acting on any of them before the bootloader's own record (the entry's try counter) was read.

About
: dl-safe

---


<a id="2026-11-11-efi-only-and-records"></a>
### Two refusals, and what they cost to learn

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-11

Done
: The kernel guard and the listening word, each from a mistake made today; two more steps recorded: a room of digital silence, and a try that reports its own outcome.

About
: dl-safe

---


<a id="2026-11-11-the-word-first"></a>
### The word first

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-11

Done
: A listening test now needs the explicit word that the microphone is placed, and refuses with the procedure otherwise - so the lesson of the worn microphone rests on the tool, not on memory.

Considered
: Leaving the microphone un-named as the safeguard.

Rejected
: That: a renamed file is a trick only its author remembers.

About
: dl-manual

---


<a id="2026-11-17-every-change-ends-with-health"></a>
### Every change ends with the phone's health

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: devlab phone reboot, kernel try and provision end with the health report of the boot they came to; proven by a reboot of surya: healthy, report brought, 3 minutes.

About
: dl-safe

---


<a id="2026-11-17-filed-by-itself"></a>
### Filed through tad, landed by itself

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: devlab gather now --land: one new report brought from surya, filed through tad sql into the picture, landed in surya-lab and docs in 75 s with every check passing; devlab watch now does this after every boot and says the phone's own verdict on the board.

About
: dl-reaches

---


<a id="2026-11-17-gathering-is-one-command"></a>
### Gathering is one command

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: devlab gather now brings the phone's reports to the lab and files every unfiled run into the picture's tables; 9 runs filed, a week of gathering by hand caught up.

About
: dl-reaches

---


<a id="2026-11-17-support-follows-the-phone"></a>
### Support status follows the phone

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: After filing, devlab runs every statement the picture keeps in derive/ through tad: support status is read off the latest results (broken on a failure, works on a proven pass, otherwise as judged). Proven with run 20261117-005911: filed, derived, landed - every measured part now names it.

About
: surya-tested

---


<a id="2026-11-17-the-phone-over-mcp"></a>
### The phone over MCP

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: devlab mcp: nine tools that let any agent run commands on the phone, move files, read and measure its health, try a kernel once and reboot - proven against surya.

About
: dl-reaches

---


<a id="2026-11-16-joined"></a>
### Joined the Open Commons Observatory

Project
: linux-phone-oco/device-template

Entry date
: 2026-11-16

Done
: The mark, the gatherer's caller and a place for this project's own records, written by ocoeco init.

---


<a id="2026-11-17-made"></a>
### The template, made

Project
: linux-phone-oco/device-template

Entry date
: 2026-11-17

Done
: Made from what was proven on surya the same day: the phone checks its own health after every boot, every change ends with that report, gathering is one command, and devlab mcp is the door for agents - all read from device.toml.

About
: dt-any-phone

---


<a id="2026-11-17-research-microphones"></a>
### Feature research: the microphones of surya and its family

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Read the vendor bolero sources, pulpoff/linux-surya, sm7150-mainline PR 60 and the siblings (subagent sweep); found surya's mics analog and the DMIC lead closed - bring-up proved both mics meanwhile; recorded three research rows, eight sources, the decision 2026-11-17-microphones-analog-wcd-path, five steps on the backlog; quoted the reserved word by in the source and problem records (both failed for everyone); added the test named record (tests rows had been edited by hand).

Considered
: A mic-top-records check: dropped, bring-up's mic-top-hears-speaker proves more. Running checks on the phone myself: experiments are bring-up's.

Rejected
: A parallel upstream series; the DMIC/VA clock model for surya.

About
: audio-mic

---


<a id="2026-11-17-research-echo-call"></a>
### Research: calls proven by an echo call, and how the health suites are organised

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Read the phone (read only): the modem is online on LTE, Vodafone.de, data attached; q6voiced and callaudiod installed; no voice PCM in the kernel. Found one attested German echo line (blueSIP 99701) and its tone line (99702); read pulpoff/linux-surya's call path; designed the echo-call check and the data budget; surveyed the suites (shell checks with awk Goertzels, the tone crate never on the phone, no Rust toolchain on the phone, cargo script still nightly). Decided 2026-11-17-calls-proven-by-echo-call and 2026-11-17-health-checks-shell-and-rust; backlog calls-q6voice-kernel to calls-echo-check, health-data-check, health-analysis-in-rust, health-coverage-query; wrote surya-lab's failing check call-audio-path.

Considered
: A digital loop through in-call record ports; a two-phone stand; a programmable number; rust-script on the phone; every check in Rust.

Rejected
: Python checks; sipgate's SIP-only echo; a call on every boot.

About
: modem-calls

---


<a id="2026-11-17-research-expert-agents"></a>
### Research: standing expert agents or written expertise

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Read Anthropic's guidance (context engineering, long-running harness, agent teams, multi-agent research), Cognition, LangChain, Gas Town, ACE, MAST, Chroma, blackboard papers, Letta; recorded 11 sources, research expert-agents-written-not-standing, decision 2026-11-17-experts-written-not-standing, backlog expert-primer and briefs-end-and-route.

Considered
: Standing experts with routed questions; agent teams; subagent memory; per-domain Markdown notes; memory services; forking an expert session to consult it.

Rejected
: See the decision's rejected.

About
: expert-primer

---


<a id="2026-11-17-conveyor-health"></a>
### Analysis in Rust on the phone, and mobile data under a budget

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: lab-tools #57, #60, #62 and releases 0.1.2, 0.1.3, 0.1.4; surya-lab #115 and #116; devlab installed from main (the previous one kept at ~/.local/bin/devlab.before-data-budget). devlab-health 0.1.4 put on surya, and suite run 20261117-093527 was healthy, with the tone checks and mobile-data passing. The static aarch64 runner went from 528,656 to 594,192 bytes. Signs seen: land exited 1 with nothing said when GitHub refused a merge for a conflict (main had moved); release PRs' ci runs fail to start, as before; one run's earpiece recording held exact zeros (-240 dBFS) right after suite put, and two runs of the check alone passed at -22.3 dBFS.

Considered
: A telephony-layer mobile-data check gated by once_a_day, as the layer's README first said; a hand-written WAV reader in the runner.

Rejected
: See decision 2026-11-17-health-analysis-subcommands.

About
: dl-reaches

---


<a id="2026-11-17-research-idealkb"></a>
### Research: an ideal knowledge base, and docs on it

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Read the world's practice (17 sources, kb-organisation-world), the commons' (kb-organisation-commons) and measured three typical questions on docs (kb-navigation-measured). Proposed 2026-11-17-ideal-knowledge-base, with backlog kb-about-link, kb-entry, agent-folder and idealkb-from-template. No structure changed.

Considered
: A new repository beside the template; the playbook or ideal-agent as its home; moving the database into a named subfolder; llms.txt, embeddings, a questions table.

Rejected
: All but the template grown into idealkb, the root kept as the base and only the agent folder moved - see the decision's rejected.

About
: kb-about-link

---


<a id="2026-11-17-about-link"></a>
### Every record names what it is about; one query for a subject's whole knowledge

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: First step of 2026-11-17-ideal-knowledge-base. Declared about on research, backlog, session_log and concepts, and a references rule on all five record tables; the rule found decisions' about in four spellings (11 rows) and they became plain ids. Backfilled 185 rows; records take --about; queries/about.sql answers a subject in one call (prefix words: modem, audio) and lists subjects without one; AGENTS.md says to ask it instead of reading pages. ocoeco's language (reasoning.toml) now lets a decision be about a component, feature or device, as well as a milestone, concept or backlog item. Measured again: the microphone 22 KB against 206 KB of pages, the modem 17 KB; expert-primer is done by it.

Considered
: A list-valued about (several subjects per record); full ids (linux-phone-oco/docs/milestones:x) as ocoeco writes them; mapping features to components.

Rejected
: A list: tad's references check one value, and one subject per record kept every row decidable. Full ids: tad cannot check them, and the face's badges match plain ids - the four decisions about surya-sound showed none. A feature-to-component map: a hardware record names the component (audio-mic), an ability the feature; the about query reads both by id.

About
: kb-about-link

---


<a id="2026-11-17-agent-folder"></a>
### The agent specifics in their own folder

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: prompts/bring-up.md, feature-research.md and orchestration.md moved into ideal-agent-linux-phone-oco/ (git mv, history kept), beside the phone keeper's brief; a README there lists the briefs with their ideal-agent skill and holds practice 42's domain part (one database, --about, signing and landing, the phone only by its keeper). Pointers fixed: the briefs' own, the keeper brief's, AGENTS.md, ~/.claude/scheduled-tasks/linux-phone-patrol. Rows that name prompts/ stay as they were said.

Considered
: Leaving prompts/ as a link to the folder.

Rejected
: A link: two names for one place, the overlap this folder ends.

About
: agent-folder

---


<a id="2026-11-17-idealkb-on-tad"></a>
### idealkb corrected: a layer on tad, not the template renamed

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Recorded the author's correction (relayed by the conveyor session): tad stays a database; idealkb is a new repository that pins tad and adds the knowledge-base layer; a bare database starts with tad itself (tad init); text-as-data-template hands its pieces to both, its reasons carried over, and is retired with a pointer. Decision 2026-11-17-ideal-knowledge-base and idealkb-from-template rewritten to match. Record only: building waits for the author's word.

Rejected
: The first form, the template renamed into idealkb: a database's scaffold folded into a knowledge base.

About
: idealkb-from-template

---


<a id="2026-11-17-pixel-2-survey"></a>
### The Pixel 2 and 2 XL on the radar, from sources

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Surveyed walleye and taimen from published sources; added devices rows with their SoC (joining the SoC families view), 21 unknown parts each with the reports in the notes, taimen's wiki claims through the wiki feed (now one page per phone), sources and research; records device, device-source, support-unknown added.

Considered
: Writing the claims by hand: the feed would delete them on its next Monday run.

About
: google-taimen

---


<a id="2026-11-17-idealkb-built"></a>
### ideal-knowledge-base built; docs its first follower

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: tad init (tad-engine #85, tad 0.7.0). grenudi/ideal-knowledge-base #1 and release 0.1.0: five generic queries tried first against docs' data, standing tables, the entry, bin/follow.sh and bin/update-pins.sh now. text-as-data-template retired (#15, archived). docs pins idealkb 0.1.0 with its own extensions named own, and AGENTS.md went from 7.9 KB to 2.1 KB.

Considered
: A declaration tad includes from another file; generic queries that know project.

Rejected
: Each fits one base and not the next (decision 2026-11-17-follow-by-pin in ideal-knowledge-base).

About
: idealkb-from-template

---


<a id="2026-11-17-summary-and-research-layers"></a>
### Summaries and research material, applied once

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Pinned idealkb 0.3.0; docs' own about, research record and tables.toml took summaries, material and supersedes. audio-mic summarised: its answer 15.9 KB to 4.8 KB. Open Handset Commons moved to research/open-handset-commons/2026-11-10/ with its row open-handset-commons-model. Three subjects left due (summaries-due).

About
: kb-summaries

---


<a id="2026-11-17-orchestration-3-start"></a>
### Orchestration renewed: keeper start measured, try read by initramfs, phone-next

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Took over from orchestration-how-it-stands. Measured the 12:33 scheduled keeper (45833ff5): first turn 75,649 tokens, 39 KB read in 11 results before its first act, 26 min to it; sent to ideal-agent, who notes it is not comparable to surya-keeper-2 (scheduled route, before the connector change). Most of the read was the queue asked five times (~13 KB) plus a 5 KB tad sql: added queries/phone-next.sql (one row, 0.6 KB vs 14.9 KB) and named it in phone-keeper.md's first paragraph. Landed lab-tools PR 71 (try-kernel-read-as-stock).

Considered
: A --next flag on phone-queue; rebooting to stock at the end of every try.

Rejected
: --next flag: a named query of its own says what it is and stays one word. Reboot at the end of try: the try's health is read on it and bring-up keeps working on it; saying plainly that it stays is enough.

About
: agent-folder

---


<a id="2026-11-17-lpoco-health"></a>
### lpoco-health: the one health suite

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Looked around (research 2026-11-17-lpoco-health-landscape), renamed devlab-health to lpoco-health, added run-time conditions (no-sim, no-modem, no-network), switches with reasons on the phone (lpoco-health off|on|list), argenv command line, devlab suite off|on|list and MCP tools, migration of reports/ledger/marks, conveyor names (lab-tools #75). Nothing done on the phone: its put is on the phone queue.

Considered
: rust-script tests and a bundle crate; per-test binaries; package-first provisioning

Rejected
: see decision 2026-11-17-lpoco-health

About
: lpoco-health

---


<a id="2026-11-17-docs-follows-ikb-0-1-1"></a>
### docs follows ikb 0.1.1

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: docs pins idealkb 0.6.1 and takes ikb 0.1.1: IKB.md is generated (ikb page --write) and kept fresh by make verify; machine records are named in idealkb.toml. It's the first follower of ikb.

About
: ikb-recording

---


<a id="2026-11-17-walleye-lane-started"></a>
### The walleye lane started

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Lab repository linux-phone-oco/google-walleye-lab made from device-template (manifest and mark landed, pull 1) and added as a place in docs; coordinator brief written; decisions walleye-fastboot-first and walleye-lab-repo; devlab fastboot mode asked of orchestration.

Considered
: next: walleye keeper and research sessions

About
: google-walleye

---


<a id="2026-11-17-walleye-vendor-research"></a>
### Walleye research: vendor GPL kernel, how others booted it, Android reference

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Read walleye's (HTC 'muskie') device tree in LineageOS' wahoo kernel and kcxt's mainline tree; hardware table kept as material; read pmOS, kcxt, LKML, LineageOS, Ubuntu Touch and Halium sources for how Pixel 2 phones were booted without a display; collected public Android reference numbers; 3 research rows, 16 sources, 2 backlog items.

Considered
: A full clone of the kernel (about 1 GB) - single files read through the raw host instead.

Rejected
: Copying panel init sequences, battery profiles or firmware names into records: facts for a table only, the GPL file is named where a later port needs it.

About
: google-walleye

---


<a id="2026-11-17-walleye-mainline-research"></a>
### Pixel 2 mainline fastboot boot: the shortest honest path, from sources

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Read kcxt/linux-wahoo (wahoo/5.17), porthole-dev/pmaports taimen-bringup (7.2.2 + 263 patches, walleye patch 0029), mainline v7.3 MSM8998 boards and drivers, Google's GPL wahoo device-tree sources, the Nura taimen page; recorded 4 research rows, 5 sources, one decision (first kernel) and 8 bring-up items with their proofs. The phone was not touched.

Considered
: Adopting porthole's kernel whole; starting from kcxt's 5.17; a display-first start; flashing the stub dtbo first.

Rejected
: All four: see decision 2026-11-17-walleye-first-kernel. Side finding: this base's make verify rewrites IKB.md with the installed ikb (one-line wording), so the file differs from main after any ikb call - not committed here.

About
: google-walleye

---


<a id="2026-11-17-briefs-restored"></a>
### The briefs' role start restored after a stale branch reverted it

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: docs 226 (walleye research), merged a minute after 230, carried the briefs as they were before 230 and reverted all eight: oco-work and OCOECO_BY came back to every start, so keepers started after it read the old start. Restored the eight briefs exactly as 230 left them (nothing else touched them since). surya-coordinator.md now says how a keeper's start reads: the three Role/Name/Also-practices lines, the brief by its path (a keeper had searched ~/Projects for phone-keeper.md, 2.4 KB), no export, no oco-work.

Considered
: Reverting 226 whole; asking the walleye research session to fix its own merge.

Rejected
: Reverting 226 whole: its research files are good and wanted. Asking its session: it may have ended, and the briefs are orchestration's.

About
: agent-folder

---


<a id="2026-11-17-1900-how-the-phone-stands"></a>
### How the phone stands

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: surya-keeper: sensors-registry-writes first try. Built hexagonrpcd of hexagonrpc PR #27 (40e5041) for aarch64 by hand, ran it once over a state copy of the registry: the DSP's write of /../sns_reg_version is outside the mapped tree and answered ENOSYS, the ADSP dropped. Phone rebooted twice (audio only came back on the second), healthy 35 pass 0 fail, kept kernel 7.1.0-sm7150-calls+, sensorspd and rootpd masked, nothing kept, state copy and binary removed.

Considered
: next: sensors-registry-writes stays open - second try needs a patch to PR #27's build: serve /../sns_reg_version as a writable file in the state root and map sns_reg_config (research 2026-11-17-pr27-registry-try); the host build tree is not kept - clone hexagonrpc and fetch pull/27/head. Expect two reboots after a crash. sleep-fastrpc-helpers still waits on it.

---


<a id="2026-11-17-ideal-agent-upstream"></a>
### ideal-agent is an upstream; briefs are a starting point

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: README of the agent folder says every brief and the author's words are a starting point (look-around-first, practice 22) and coordinators research a missing method on their own; grenudi/ideal-agent added as an upstream, how: a pull request through its owner session. With orchestration's yes.

Considered
: Free text for how items are sent (the record has a how field).

Rejected
: Editing ideal-agent from docs (its owner decides).

About
: agent-folder

---


<a id="2026-11-17-research-bringup-tools"></a>
### Research: where bring-up tools live and what they are called

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Read our records (rust-toolset, device-template, health-checks-shell-and-rust, lpoco-health landscape), walleye's eight scripts and devlab; a researcher read the outside (mkbootimg, avbtool, magiskboot, abootimg-oxide, cpio, dtoolkit, pmbootstrap, lk2nd, Droidian). Recorded research bringup-tools-landscape, eight sources, decision 2026-11-17-bringup-in-lab-tools, and five backlog items (bringup-image-v0 first, with its failing test named).

Considered
: New repository; devlab subcommands; a shared shell library; porting mkbootimg/avbtool first; magiskboot as a dependency.

Rejected
: linux-phone-oco-bootstrap-helpers / lp-oco-bh, bootstrap, bootkit, bootimg, imgtool, mkboot (reasons in the decision). Nothing was built and no device touched.

About
: bringup

---


<a id="2026-11-17-research-bringup-follow"></a>
### Research: how device repositories follow and extend bringup, and what rhizoid lacks

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Read idealkb's chain-follow decision and research and rhizoid's design log and backlog. Recorded research bringup-home-follow-and-rhizoid (five sources), re-recorded decision 2026-11-17-bringup-in-lab-tools with the follow, extend, send-back and rhizoid parts, added backlog bringup-pin-and-hooks and bringup-release, updated device-template-names-bringup. Filed three items on rhizoid's own backlog (git-rhizoid.github.io PR 28).

Considered
: Tools as a slice; each device a cutting; subtree or submodule; a plugin loader in the tool; waiting for rhizoid.

Rejected
: All of those, reasons in the decision. Nothing built.

About
: bringup

---


<a id="2026-11-17-walleye-rows-moved"></a>
### Walleye's rows moved to google-walleye-lab

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: google-walleye-lab #14 gave the lab its base; under the lease orchestration-move 41 backlog, 20 research, 7 decisions, 10 log and their research/ folders moved there (decision 2026-11-17-moving-a-lane), and docs lost them; the walleye coordinator brief and the walleye-keeper, walleye-research and walleye-builder launchers now read the lab's tad q phone-next / lane-next and record with ikb. surya-lab #134 gave surya its base; device-template got lane-next.

Considered
: Carrying docs #316's two unlanded rows (s0n try): left to the walleye coordinator, as they contradict what main holds.

About
: move-device-rows

---


<a id="2026-11-17-feed-device-bases"></a>
### docs pulls each device base's parts

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: devices.base field and records/device-base.sql (walleye named; surya's name waits for its rows to move: its parts.json is empty now, so naming it would turn its status unknown on the next feed); records/feed-device-parts.sql and device-parts-unknown.sql, run per device by bin/run-feeds.sh; derive-support-status leaves devices with a base alone; feeds.yml daily. make feeds pulled walleye's 21 parts, all unknown (its base says so); an unreachable base tested on a made-up base: all unknown, 'not known yet'.

Considered
: A single feed record over all bases: DuckDB aborts the statement on one 404, so the runner loops per device and falls back.

About
: feed-device-bases

---


<a id="2026-11-17-surya-rows-moved"></a>
### Surya's rows moved to surya-lab

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: In surya's standby window, under the lease orchestration-move: its 143 runs (5456 results), 20 parts (from support_status), 48 backlog, 34 research, 23 decisions and 52 log entries moved to surya-lab's own base and left docs; besides the lab's project, the docs-project research, decisions and log about surya's own parts and measurements moved too (the floor, the sensor registry, the microphone path, standby drain), method and family research stayed. The surya coordinator and keeper briefs, the surya-keeper and surya-research launchers and the waker read surya-lab (phone-next, lane-next, phone-stands) and record with ikb; phone-stands left docs; devlab gather files into the lab's base (lab-tools #82). docs' support_status for surya stays as last derived until feed-device-bases pulls the parts. The docs rows were deleted through tad sql with TAD_SQL_WRITE_OK=1, the one-time migration the guard allows (decision 2026-11-17-moving-a-lane).

Considered
: Waiting for the tad release before the move: the standby window (phone unplugged, no keeper) was the one quiet hour, so the rows were replayed with tad built from tad-engine main (references by key) and landed after the pin moved.

About
: move-device-rows

---


<a id="2026-11-17-surya-base-named"></a>
### surya's base named: docs pulls its parts

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: devices.xiaomi-surya.base = linux-phone-oco/surya-lab (record device-base), now that surya's rows and parts have moved (surya-lab #136); the feeds pull its parts as they do walleye's.

About
: feed-device-bases

---


<a id="2026-11-17-lpoco-dispatcher"></a>
### lpoco dispatcher built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: New workspace member lpoco (argenv, no tokio): failing tests first, then dispatch by path (beside itself, then PATH), version check against --version, list, --version, completions, man; lpoco-health gained --version; release-plz version_group for the family.

Considered
: Reading args after NAME through argenv: no, they belong to the program, so only built-ins and flags are declared.

Rejected
: A shared family tag (breaks the conveyor prefix).

About
: lpoco-dispatcher

---


<a id="2026-11-17-bringup-image-v0"></a>
### bringup image v0 built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Failing proof test committed first (fixtures: kernel, ramdisk, appended dtb, walleye [boot]); measured abootimg-oxide against mkbootimg; built lpoco-bringup image info|unpack|pack|check; landed as lab-tools PR 85; main read back.

Considered
: Wrapping mkbootimg for pack (not needed); adding [boot] to devlab's reader (devlab ignores unknown tables, so the table lives in the bringup library until devlab needs it).

About
: bringup-image-v0

---


<a id="2026-11-17-rename-lab-tone"></a>
### devlab becomes lpoco-lab, tone lpoco-tone

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Renamed the two packages, kept devlab and tone as second binaries of the same source, joined both to the family version and release-plz group, README note, test devlab/tests/one_program.rs. CI first failed on a clean build (the list test saw only some binaries); the test now builds the workspace's binaries first. Read back from main: devlab/Cargo.toml names lpoco-lab.

Considered
: Tiny alias bin files with include! to avoid cargo's duplicate-target warning.

Rejected
: Alias bins: more files for a warning that cargo only prints at the manifest; two [[bin]] on one path is the plain form. Rewriting devlab's clap parser to argenv here: out of this item's scope, a separate change.

About
: lpoco-rename-lab-tone

---


<a id="2026-11-17-lpoco-mcp-one-door"></a>
### lpoco mcp: one MCP door for the family

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Wrote the proof test first (failed: no mcp built-in), then lpoco mcp, lab_ aliases, bringup_image_info/check tools; landed as lab-tools#87 and read back from main.

Considered
: A merging proxy over each program's own mcp; one router with prefixed names.

Rejected
: The proxy, see decision 2026-11-17-mcp-one-door-by-prefix. health has no phone-side MCP of its own: its tools stay the lab's health_* ones.

About
: lpoco-mcp-one-door

---


<a id="2026-11-17-bringup-pin-and-hooks-built"></a>
### bringup pin and hooks built

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Failing tests first, then pin module, parts hook, documented library and examples/step.rs run by rust-script; CI first failed for lack of rust-script, fixed by installing it in ci.yml; landed as PR 88 and read back from main.

Rejected
: Skipping the script test without rust-script.

About
: bringup-pin-and-hooks

---


<a id="2026-11-17-bringup-release"></a>
### bringup install from tag

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Wrote install_from_tag test first (failed: released 0.1.7 tags had no pin, and the tags sat on different commits). Landed release PR 84 by hand (land --release did nothing), which made 0.2.0 tags on one commit and broke bringup_refuses_wrong_pin (pin 0.2 now right). Test and fix landed in lab-tools #90 with README install section; CI green, read back from main.

Considered
: Release assets vs cargo install --git.

Rejected
: Release assets: not needed while hosts have cargo. Note: land --release exits silently without merging; merged PR 84 with gh pr merge.

About
: bringup-release

---


<a id="2026-11-17-orchestration-lpoco-roof"></a>
### Orchestration: the lpoco roof, six pieces landed

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: One builder at a time in lab-tools, each read back from main: lpoco-dispatcher (#83), bringup-image-v0 (#85), lpoco-rename-lab-tone (#86), lpoco-mcp-one-door (#87), bringup-pin-and-hooks (#88), bringup-release (#90; release v0.2.0 #84, every family tag on one commit; install by cargo install --git --tag). From piece 3 on, the builders came from the coordinator's stored launcher lab-tools-builder, ordered by rank. Along the way: docs retired its lane queries (#368, decision 2026-11-17-docs-serves-no-lane); ranks set; leftovers queued (lpoco-lab-argenv, lpoco-names-sweep, docs-phone-items-to-lanes); the launcher's first run read a stale shared clone, and the coordinator's prompt now makes fresh worktrees; a reboot stopped piece 5, which was resumed in its own session; sign land-release-silent recorded.

Considered
: Starting each builder as its own session (refused on turns started by another session; the launcher answers that).

About
: bringup

---


<a id="2026-11-17-research-lab-host"></a>
### Research: preparing the lab host from declarations (lpoco host)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Read the roof decision and its follow-ups, lab-tools (devlab provision, device reader, health/build.sh, bringup pin), lab-machine (setup, watcher unit, bin/land), lab-agent and ideal-agent's retirement decision (root-exec part 6), walleye's device.toml [host] (lab PR 54) and today's session logs (root-exec uses); measured the lab host read-only (systemd 262, groups, seat0 session, rules, modules, packages, units, ~/.local/bin). A read-only researcher read pmbootstrap, android-udev-rules, systemd's uaccess source and NEWS, nixpkgs, Ansible, LAVA and labgrid. Recorded 9 sources, research lab-host-prepare-landscape (material research/lab-host/2026-11-17/), decision 2026-11-17-lpoco-host, backlog lpoco-host (rank 1, needs build, google-walleye; the author's acceptance and the coordinator's host-tools test added) and lpoco-host-rest, research lpoco-host-how-it-stands. Nothing changed on the lab host.

Considered
: A lpoco lab host subcommand; lab-machine's scripts fed by device.toml; LAVA's static rule and root helper; a package or confext; systemd built-ins alone; a lab group first; pins in device.toml vs the lab's own lab.toml.

Rejected
: See decision 2026-11-17-lpoco-host: names labprep, hostprep, setup, provision, bootstrap, prepare, machine, env; forms above; pins in device.toml (one ~/.local/bin, tools no device owns); a hand-written udev rule meanwhile (the author waits for the tool).

About
: lpoco-host

---


<a id="2026-11-17-lpoco-host-built"></a>
### lpoco-host built and landed (lab-tools #91)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: New crate host/ (lpoco-host, argenv): plan (default, changes nothing), prepare now (the printed root commands only), check. Proof tests host/tests/plan.rs: plan_grants_gadget_serial_and_changes_nothing failed first, then passed with plan_lists_host_tools_at_pins_and_installs_nothing, prepare-now, injection-refused, wide-rule and old-devlab tests. Review by programmer: fixed unvalidated codename/serial/module words (refused unless letters digits . _ -), tty open now O_NONBLOCK|O_NOCTTY, full X.Y.Z lab pin, unknown tools must be 'unknown', stage dir 0700 and removed, tests read the host's files under LPOCO_FS_ROOT, one manifest per codename (clones and worktrees of a device repo found by the glob). 51-android.rules named and kept; old devlab 0.1.0 first on PATH shown off the pin; oco-work listed as not known yet. Read plan on this lab (read-only): walleye rule + modules file new, health and host not installed, devlab 0.1.0 off the pin. Acceptance not run: prepare now belongs to whoever holds the lab with the walleye keeper.

Considered
: A udev trigger by --attr-match=serial matches only the USB device itself, not its block/tty children: a second trigger by subsystem is printed after it; to be proven by the acceptance run. lpoco-health and lpoco-host are not installed here yet (release tag needed).

Rejected
: Running prepare now here (host is shared; orchestration's boundary). Removing 51-android.rules (the author: keep it for now). Duplicate devices per worktree (first host-declaring manifest wins, conflicts named).

About
: lpoco-host

---


<a id="2026-11-17-lpoco-family-answers-help"></a>
### lpoco family answers --help

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-17

Done
: Wrote tests/help.rs per crate (failing: '--help is not a declared flag'), declared HELP (-h/--help) once with argenv in four cli.rs, usage printed from the records; landed #93 and release v0.2.2, read back from main and tag.

Considered
: A shared help crate for the family.

Rejected
: A shared crate: one 25-line fn per crate is smaller than a new release unit, and health ships to phones. Hand-written usage text: it would drift from the declaration.

About
: lpoco-host-help

---


<a id="2026-11-17-briefs-in-head-form-for-the-stored-starts"></a>
### Briefs in head form for the stored starts

Project
: linux-phone-oco/docs

Entry date
: 2026-11-17

Done
: Added patrol.md (linux-phone-patrol's round) and builder.md (lab-tools-builder, walleye-builder, keyed by Name); folded walleye-keeper into phone-keeper.md (one brief for both lanes, keyed by Name); added the lane research launchers' section to feature-research.md; README indexed them, checked against ideal-agent 0.3.27. overlay-check: all briefs under 15% (max 11%, the new ones 0-5%).

Considered
: What each of the seven stored prompts holds, line by line, so the coordinator can cut them to head plus Brief: (decision 2026-11-17-a-stored-start-is-a-head-and-a-brief).

Rejected
: One brief per launcher (two share a brief where only the place differs, keyed by Name); restating the patrol card's report shape and transcript checks in patrol.md (the card holds them).

About
: agent-folder

---


<a id="2026-11-18-lpoco-host-script-tools"></a>
### lpoco host: script tools by rev stamp

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Landed lab-tools #95: stamp per script tool judged by rev, devices list, advice text; programmer review fixed three points (stamp only counts with the script present, rev refuses whitespace, README).

Considered
: Judging a script by content hash of the file against the clone at rev

Rejected
: Content hash: needs the clone present just to plan; teaching land and agent-env --version: owned by other repos. Dropping the version field: breaks existing lab.toml.

About
: lpoco-host-script-tools

---


<a id="2026-11-18-lpoco-lab-on-argenv"></a>
### lpoco-lab on argenv

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Failing test first (devlab/tests/help.rs), cli.rs declaration + TREE, parse() in main.rs, programmer review answered (per-action flags, exit 2, help wins, README), landed lab-tools #98.

Rejected
: see decision

About
: lpoco-lab-argenv

---


<a id="2026-11-18-names-sweep-readme"></a>
### Names sweep: lab-tools README

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lab-tools README commands now say lpoco lab / lpoco tone (24 commands); lpoco/tests/readme_names.rs fails on an old name starting a command; landed as lab-tools #99, read back from main; programmer review applied (cargo fmt).

Considered
: Next slices by orchestration's order: docs briefs and AGENTS.md, device-template; surya-lab and google-walleye-lab via their lane coordinators.

Rejected
: Changing real paths (~/.config/devlab, hook path, mcp add line): aliases and state dirs stay until the alias grep finds no caller.

About
: lpoco-names-sweep

---


<a id="2026-11-18-names-sweep-slices-2-3"></a>
### Names sweep: marks, docs briefs, device-template

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lab-tools #100 (oco.toml name/title, lpoco-health service Description; test lpoco/tests/marks_names.rs, seen failing first); docs #400 (six briefs in ideal-agent-linux-phone-oco/ say lpoco lab; overlay-check passes, builder.md and devlab-watch@ left); device-template #12 (docs, comments, command lines). Each programmer-reviewed before land. surya-lab and google-walleye-lab: line lists sent to their lane coordinators, landing only what each agrees to.

Considered
: The state dirs and /usr/lib/devlab path are real paths: kept. linux-phone-keeper-waker is the coordinator's: named, not touched. Docs history rows in data/ stay.

Rejected
: A test in device-template for the sweep: it has no Rust crate, and lab-tools' tests already keep the generated names; a grep-only check there would be one that only prints.

About
: lpoco-names-sweep

---


<a id="2026-11-18-names-sweep-lanes"></a>
### Names sweep: surya-lab and google-walleye-lab

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: surya-lab #166 (8 files: AGENTS, README, comments in device.toml/idealkb/tables/phone-queue.sql/test-run.sql, research/microphone.md) and google-walleye-lab #100 (10 files) landed after each lane coordinator said yes to the exact list; phone-queue and phone-next rows identical before and after, tad check green, programmer-reviewed, read back from main.

Considered
: Remaining old names: history rows, research/**, keeper-run scripts (surya way-back.sh, sensors-install.sh, switch.sh, call-echo.sh, health shell tests; walleye tests/host, build/*.sh, init scripts), lab host files, devlab-watch@, linux-phone-keeper-waker, the tools' own help text (lpoco lab mcp --help says devlab's door).

Rejected
: Sweeping scripts the keepers run and the history: the coordinators said no, and they call the aliases which stay until a grep finds no caller.

About
: lpoco-names-sweep

---


<a id="2026-11-18-lpoco-tone-on-argenv"></a>
### lpoco-tone on argenv

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Proof test first (red), cli.rs and main.rs on argenv, clap removed; programmer review found silent defaulting of out-of-range rate/channels, fixed with tests; landed lab-tools #101, release v0.3.1 landed (#97), read back from main.

Rejected
: Fixing zero-value panics only by recording them: refused at the edge instead (cheap).

About
: lpoco-tone-argenv

---


<a id="2026-11-18-lpoco-lab-env-through-argenv"></a>
### lpoco-lab env through argenv

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built lpoco-lab-env-through-argenv: DEVLAB_ROOT, LAB_AGENT, PHONE_PASS, DEVLAB_MICROPHONE, HOME read once through cli::env(); two proof tests (source scan, empty DEVLAB_ROOT exits 2); programmer review applied; landed as lab-tools #103.

Considered
: Passing &EnvIn through every function (pure core) - kept a set-once global as the readers are many.

Rejected
: Declaring defaults on the String inputs - not checked that argenv supports it; left in env_in. Per-command refusal of empty DEVLAB_ROOT - refused at parse for one rule.

---


<a id="2026-11-18-names-sweep-messages"></a>
### Names sweep: lab-tools messages

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: About 20 messages and the gather --land help said devlab; now lpoco-lab. New test names_in_messages.rs failed first, then passed; programmer review found nothing parsing the strings. Landed as lab-tools #104 (cargo fmt fixed after a failed check), read back from main.

Considered
: Next slice: guard.rs and hold.rs messages, then source comments.

Rejected
: Renaming env vars, the state dir and the 'by' default: they are interfaces and recorded values, they stay until the aliases go.

About
: lpoco-names-sweep

---


<a id="2026-11-18-suspend-irq-quiet-check"></a>
### Suite check suspend-irq-quiet

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built suspend-irq-quiet-check: 92-suspend-irq.sh, manifest fields suspend_irq_max and suspend_guard, test row. Proof test failed first, then 8 pass. Programmer review found: alarm not read back, no alarm clear on signals, fail-open when suspend counter or interrupts unreadable, garbled guard message, racy and hang-prone tests; all fixed. Landed as lab-tools #106, released v0.3.3, read back from main.

Considered
: A measured duration check (woke early skips).

Rejected
: A guessed default threshold: unset says not measured. Reading the watchdog directly: the guard is a manifest command, as the device owns how it is armed.

About
: suspend-irq-quiet-check

---


<a id="2026-11-18-lab-tools-builder-host-origin-main"></a>
### lpoco host reads origin/main

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Failing test first, then device_text in lpoco-host; programmer review fixes (bounded non-prompting fetch, reasons on every fallback, differing-file note, read: line in every verb, exact git subcommand filter in tests); landed #108, released v0.3.4.

Considered
: Fetching only in plan.

About
: lpoco-host-reads-origin-main

---


<a id="2026-11-18-bringup-image-swap"></a>
### bringup image swap built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: image swap in lpoco-bringup: parts replaced in a control image, AVB hash footer rebuilt through avbtool (NONE; partition, salt, props, rollback index, hash algorithm, flags carried), what differs said. Proof test seen failing, then passing; programmer review fixed four defects (dropped footer facts, footerless size, wrong footer size, dead code). Landed lab-tools#110, read back from main; release PR 109 landed.

Considered
: a pure-Rust footer writer (no crate exists)

Rejected
: Rebuilding a signed vbmeta or multi-descriptor footer on a guess: refused with a message instead. avbtool verify_image as the test's check: it crashes looking for boot.img, so info_image is used.

About
: bringup-image-swap

---


<a id="2026-11-18-release-one-version"></a>
### release check: kinds and changelog

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built commit-kind workflow and release_family tests, landed in lab-tools #112, review by programmer applied; v0.3.5 release #111 landed and carries #110.

Considered
: release-plz.toml already named the workspace packages, so only the lack of a kind check remained.

Rejected
: tag-vs-changelog test (tag precedes changelog)

About
: release-plz-one-version

---


<a id="2026-11-18-changelog-completes-version"></a>
### release check accepts a completing changelog

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Landed lab-tools #116: check-changelog.sh with tests (failing first), merge-base, per-package [package] version, quoted/spaced names; programmer review's four bugs fixed.

Rejected
: Global version-bump test (old check): a bump elsewhere excused any changelog.

About
: release-plz-one-version

---


<a id="2026-11-18-release-plz-no-loop"></a>
### release-plz stops releasing its own release commits

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Test first (red: no release_commits), then release_commits in release-plz.toml; programmer review found no blocker; landed as lab-tools #119, read back from main.

Considered
: One release PR writing every changelog (no follow-up)

Rejected
: One release PR for all changelogs: needs release-plz to change its own PR shape, not in its config. Listing chore among released kinds: that is the loop. A chore! breaking change no longer releases (accepted; the commit-kind lists must stay in step).

About
: release-plz-one-version

---


<a id="2026-11-18-patrol-0508"></a>
### Patrol round 2026-11-18 05:08 UTC

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Read-only round: nothing changed, no sign filed. Landings (6h): docs 20+, lab-tools, device-template, surya-lab, walleye-lab all by PR, device rows in their own bases. devlab-watch@surya-lab active; its log shows the phone not reachable (parked, expected: author power cycle, backlog surya-unreachable-after-suspend); pages build green x3; lpoco host check tool FAILs known (lpoco-host-script-tools). Walleye phone off USB, parked on author (walleye-phone-needs-hands), expected. Launcher runs of walleye-keeper and lab-tools-builder all succeeded and reported. Start weight: patrol 26339, phone-keeper 30319 highest, no budget named here so none called over. Read-weight of transcripts, other launchers' runs: not known yet.

Considered
: filing the truncated-journal lines in the watch log: they stopped at 00:58, not repeating

Rejected
: a sign on the host tool FAILs: already on a backlog item

About
: patrol-measures-the-start

---


<a id="2026-11-18-release-plz-one-pr-changelog-include"></a>
### release-plz one PR: changelog_include

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Reproduced the missing changelogs with release-plz 0.4.3 on a fixture; test red before, green after; programmer review applied (faithful fixture, target tmpdir, isolated git config, pin). Landed as lab-tools#121, read back from main.

Rejected
: see decision

About
: release-plz-one-pr

---


<a id="2026-11-18-bisect-series-built"></a>
### bringup image bisect built

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Proof test first, seen failing; image bisect SERIES with lz4 kernel and footerless entries; programmer review found a panic on a footer running past the image, a mangled doc line and untested miss paths: fixed and tested; landed lab-tools#123, read back from main.

Considered
: lz4_flex crate

Rejected
: deleting failed images from DIR: kept, the report line says FAIL

About
: bringup-bisect-series

---


<a id="orchestration-renewed-2026-11-18-suspend-cycle"></a>
### Orchestration renewed: phone rows in docs routed, the suspend cycle to the builder

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Took up orchestration-2026-11-18-morning. Lab read: lpoco host check all ok at 0.4.0, land at d7a71bf (lab-machine #45/#46: land opens a new PR when the branch's earlier one is merged - the merged-branch sign is answered). docs-phone-items-to-lanes closed: all its rows done but health-suspend-cycle, which becomes a lab-tools build item (rank 1) carrying surya's hand-run way-back cycle into lpoco health; its phone proof goes to surya's queue.

Considered
: Asking the surya keeper to keep running way-back.sh by hand

Rejected
: Leaving the cycle as surya's script: it has run fifteen times and more by hand, and any phone's sleep needs it

About
: agent-folder

---


<a id="2026-11-18-health-suspend-cycle-built"></a>
### health suspend cycle built

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built lpoco-health suspend plan|cycle in Rust (argenv-declared): refuses without a declared way back (suspend_guard) or when it is not armed or --seconds under 5; quiets the declared wake sources (suspend_quiet) and puts them back, reads qcom_stats, suspend count, cpu idle states, wakeup sources before and after, keeps the boot's report; soc-sleeps reads that boot's cycle. Failing fixture tests first, a programmer review, its findings fixed, landed as lab-tools PR 125, released v0.4.1.

Considered
: A shell verb beside 92-suspend-irq.sh (rejected: counting and quoting belong in tested Rust); soc-sleeps reading the cycle through json_field.

Rejected
: Arming the watchdog from the verb: the device's own way back stays the device's (suspend_guard only checks it); a cycle inside the scheduled run: a keeper asks for it.

About
: health-suspend-cycle

---


<a id="2026-11-18-lpoco-host-reads-lab-toml-from-origin-main"></a>
### lpoco host reads lab.toml from origin/main

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Failing test first (clone behind origin/main, pin 0.4.0 vs 0.4.1), then declared_text (renamed from device_text) used for lab.toml; read_lab replaced by parse_lab; programmer review: dropped dead read_lab, fixed help text. Landed #127, released v0.5.0 #128, read back from main.

Considered
: A second function for lab.toml beside device_text

Rejected
: A second function for lab.toml: two copies of the fetch/show/differs logic would drift; one rule for every declaration.

About
: host-lab-toml-from-main

---


<a id="2026-11-18-host-gadget-group-built-and-landed"></a>
### host-gadget-group built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: gadget_group in lab.toml: rule lines carry GROUP and MODE 0660 beside uaccess; check reports group and membership. Tests first (failing), review by programmer subagent found empty USER passing as member and primary gid not counted; both fixed with tests. PR 129 read back from main.

Considered
: user from USER env, membership by /etc/group list plus passwd primary gid

Rejected
: a new own group (needs the author's re-login; stays in lpoco-host-rest); reading the running session's groups (check reads the files)

About
: host-gadget-group

---


<a id="orchestration-renewed-2026-11-18-host-060"></a>
### Orchestration renewed: the lab host at 0.6.0, walleye's gadget group, docs' open PRs settled

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: lab-tools v0.5.0 (#127: lpoco host reads lab.toml from origin/main) and v0.6.0 (#129: gadget_group). lab-machine #48 pinned 0.6.0 with gadget_group users; prepare now ran 09:16 on the author's word with 4 root commands (walleye's rule GROUP users MODE 0660, reload, triggers), devlab-watch@surya-lab restarted; lpoco host check all ok at 0.6.0. docs PRs: #331 and #197 closed (their records live in surya-lab), dependabot #65 #66 #67 landed, release 0.14.0 (#366) landed with land --release. about-across-bases and derive-parts-in-base proposed to one research-lead session (one question: a device base reading a commons table it does not own).

Considered
: Doing the two design items in the orchestration session

Rejected
: An orchestrator does not hold a research lead's piece; and a session could only be proposed from a turn another session started

About
: agent-folder

---


<a id="2026-11-18-lpoco-host-check-names-undeclared-gadget-serials"></a>
### lpoco-host check names undeclared gadget serials

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Tests first (seen failing), then gadgets_seen/undeclared_gadgets and the check line; programmer review fixed root-hub and stale-line false positives; landed as lab-tools PR 131, released 0.6.1 (PR 132), read back from main.

Rejected
: see decision 2026-11-18-host-check-reads-kernel-log-for-gadgets

About
: host-undeclared-gadget-serial

---


<a id="orchestration-renewed-2026-11-18-lpoco-host-done"></a>
### lpoco host accepted: the tty half passed on walleye

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Recorded lpoco-host done from walleye lab PR 182 (tty, 29 banner lines as the lab user) beside PR 70 (block). Before it: lab-tools v0.6.1 (#131: host check names an undeclared gadget serial), lab-machine #49, host prepared at 0.6.1 with 0 root commands at 10:25 CET.

About
: lpoco-host

---


<a id="2026-11-18-lab-tools-builder-host-watchers"></a>
### lpoco host: watcher units

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built part (2) of lpoco-host-rest: devlab-watch@ user units planned, enabled and restarted by prepare; landed as lab-tools #133, read back from main.

Considered
: is-active check for linked but stopped units; writing the unit before tool steps

Rejected
: see decision 2026-11-18-host-watchers-by-lab-folder

About
: lpoco-host-rest

---


<a id="2026-11-18-lab-tools-builder-host-watch-declared"></a>
### lpoco host: watch declared by the device

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built host-watch-declared: [host] watch = true; failing tests first; programmer review fixed three small points; landed as lab-tools #135, released v0.7.0 (#134), both read back from main. Rollout: every lab device.toml lacks watch = true, so surya-lab must add it (its lane) before the prepare that adopts v0.7.0, else its watcher is only named, and no longer restarted on a binary change.

Considered
: stop unasked watchers

Rejected
: stopping unasked watchers silently

About
: host-watch-declared

---


<a id="2026-11-18-patrol-1108"></a>
### Patrol round 2026-11-18 11:08 UTC

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Read-only round. Landings (6h) in docs, lab-tools, device-template, surya-lab, walleye-lab all by PR, device rows in their own bases. devlab-watch@surya-lab active, restarted 10:25 by the new watcher units, no repeating error; phone not reachable (parked, surya-lab how-the-phone-stands: autosleep, repo part landed). Pages build green x3. lpoco host check: no FAIL, walleye lines not measured (phone off USB, expected). Launcher runs of walleye-keeper, walleye-builder, lab-tools-builder, surya-keeper all succeeded since 05:08; whether each reported to its coordinator: not known yet. Signs filed: docs problems names-bringup-blocked-by-done, host-rest-blocked-by-done (stale blocked_by on done items); walleye-lab backlog walleye-stale-waits-on-done. Start weight and read-weight: not measured this round.

Considered
: waits of surya-lab naming floor-read-holders (no such item, an outside note)

Rejected
: a sign on the phone silence: expected, parked

About
: patrol-measures-the-start

---


<a id="2026-11-18-lpoco-host-foreign-rules-named"></a>
### lpoco host: foreign rules named

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built part (5): lpoco host plan/check name foreign udev rules by quoted gadget serial or MODE 0666 on live lines; landed as lab-tools #136, read back from main (223e2c3). Programmer review applied: line-based matching, comments skipped, kept and own files tested, unreadable files named.

Considered
: Scanning /usr/lib/udev/rules.d too: the vendors' own, not the admin's to judge.

Rejected
: Bare substring match over whole files: flags comments and prefixes of longer serials, misses MODE=666.

About
: lpoco-host-rest

---


<a id="2026-11-18-lpoco-host-commands-checked"></a>
### lpoco host: commands checked

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built part (4) of lpoco-host-rest: [host] commands in device.toml, named by plan, judged by check, never installed. Test first (seen failing), programmer review fixed: a pure commands_of (once per command, every wanting device), plan/check count from one function, stronger tests. Landed lab-tools #138, read back from main.

Considered
: Installing a missing command through root pacman: left to the author's grant (lab-agent-6).

Rejected
: Treating ~/.local/bin as PATH for commands (the host's PATH is what a program sees); a flag-dependent return value (the count is returned always).

About
: lpoco-host-rest

---


<a id="2026-11-18-patrol-measures-the-keeper-hand-off-gap"></a>
### patrol measures the keeper hand-off gap

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: patrol's brief gains a sign: a lane's ready top item with a free lease and no keeper or builder run for over one lanes-waker period, seen on surya 2026-11-18 when a finished keeper and its coordinator each waited on the other

Considered
: keeping it in patrol's memory

Rejected
: a new health-keeper role (patrol and the lanes waker already cover it); a guard in the keeper (a sign to refine the hand-off instead)

About
: patrol-measures-the-start

---


<a id="2026-11-18-host-cross-targets"></a>
### lpoco host: cross targets

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: [host] targets in device.toml: plan names, check fails a missing standard library, nothing installed (lab-tools #140). Review by the programmer found five defects before landing, all fixed with tests: early return skipped the devlab-cross fallback, target '.' always found, an empty libdir counted, rustup could auto-install from the cwd, and test gaps.

Considered
: found = rustc target-libdir with a libstd file, or the lab's devlab-cross toolchain (what health/build.sh falls back to)

Rejected
: running rustup target add from prepare (installs outside the declared plan, and the lab's separate rustup home needs nix-shell); found by directory existence alone (a leftover empty directory passes)

About
: lpoco-host-rest

---


<a id="2026-11-18-class-question-places"></a>
### Where else, in linux-phone

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: The agent folder's README names linux-phone's 'where else' for ideal-agent's class question after a fix (ideal-agent decision 2026-11-18-after-a-fix-the-class-question, #66): the other devices and their bases, lab-tools, device-template, the host's units, upstream. One line for every brief; the method stays in ideal-agent.

Considered
: A line in each brief (repeats; the README is read by every role here).

Rejected
: Restating the triggers and the three questions (overlay-check).

About
: agent-folder

---


<a id="2026-11-18-research-phone-side-pieces"></a>
### Research: phone-side pieces under one roof, their drift, and typed device declarations

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Inventoried the phone-side pieces of surya-lab and google-walleye-lab; looked at sxmo, postmarketOS, Mobian and the kernel's wake locks; answered the author's question on typed declarations; recorded two decisions, three research rows, 14 sources, 11 backlog items unranked and three upstream questions. No phone touched; no lab-tools code changed.

Considered
: Landing the failing test as ignored: lab-tools has no such convention and the test cannot compile before its function, so its text is in the research material and the backlog proof.

Rejected
: See the two decisions' rejected.

About
: phone-side-pieces

---


<a id="2026-11-18-lpoco-host-gadget-net-name-part-6-ncm"></a>
### lpoco host: gadget net_name (part 6, NCM)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built [[host.gadget]] net_name: udev names the gadget's USB network interface by serial; test seen failing first; programmer review fixed '.' and README; landed as lab-tools #142, read back from main 80c21b5.

Considered
: An NM keyfile with a static host address (needs 0600 install, NM only); NM_UNMANAGED (would break surya's host address 172.16.42.2); a systemd-networkd file.

Rejected
: NM keyfile and unmanaged: the address is the lab's own business and NCM was undefined in the row; a name by serial is the smallest thing every network manager can match.

About
: lpoco-host-rest

---


<a id="2026-11-18-lpoco-host-link-config"></a>
### lpoco host: link config for the gadget's USB network

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Part (6b): net_address in [[host.gadget]], link file for NetworkManager or systemd-networkd chosen by what runs, plan/prepare with the verb; test first, reviewed by the programmer subagent, landed as lab-tools #144 and read back from main.

Considered
: Detecting the manager from /run markers; a per-file mode (0600 for NM keyfiles); a net_name declared twice refused.

Rejected
: A manager choice in device.toml (the host knows what runs, the device should not); a nmcli connection add call (imperative, not a file the plan can diff); carrying mode/reload on FileChange now (kept the prefix inference, small; noted as a tidy-up).

About
: lpoco-host-rest

---


<a id="2026-11-18-lpoco-host-start-a-stopped-watcher"></a>
### lpoco host: start a stopped watcher

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lab-tools #146: prepare starts an enabled but stopped devlab-watch@ unit; proof test seen failing first; programmer review applied (fix commit title, only exit 3 = stopped).

Considered
: is-active probe in the shell, plan core stays pure with an active closure

Rejected
: treating every non-zero is-active exit as stopped: a bus failure would plan a start that fails

About
: lpoco-host-rest

---


<a id="2026-11-18-lpoco-awake-built-and-landed"></a>
### lpoco-awake built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Failing test first (health/tests/awake.rs), then lpoco-health awake in Rust with argenv (--once declared), awake_gates in device.toml [health] -> AWAKE_GATES in health.env, unit and generic check in the package, README. Reviewed by the programmer subagent; fixed: EINVAL on unlocking a never-held lock is 'already released', an unknown gate never drops the safe default (refused only where allow-autosleep makes gates decide), a missing health.env is no gates but an unreadable one is an error, unit ExecStopPost with - and RestartSec=1, usb-awake check in 85-parts accepts either lock name. Landed as PR 148, read back from main.

Considered
: Reading bluetooth state from sysfs instead of hciconfig: no sysfs file says UP RUNNING, so hciconfig stays (as the script did), faked through PATH in the test. Enabling the unit from suite put: left to surya-awake-from-package.

Rejected
: Keeping the lock name devlab-usb and the allow file /etc/devlab-allow-autosleep: the roof names things lpoco-*; moving phones drop the old by hand (said in README). Refusing on an unknown gate always: it would drop the phone's keep-awake and bring back the USB hang.

About
: lpoco-awake

---


<a id="2026-11-18-patrol-measures-the-lab-agent-job-route"></a>
### patrol measures the lab-agent job route

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: patrol's brief gains the job route: lab-agent active and its 401/poll-error count per round, after a token kept from before a rotation failed every poll for 15 hours unseen (restarted 13:30)

Rejected
: keeping it in patrol's memory: a launcher run does not keep it

About
: patrol-measures-the-start

---


<a id="2026-11-18-upstream-forks-research"></a>
### Upstream forks: decided, three fixes written in our forks, proofs queued

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Research lead upstream-forks-research (started by orchestration-renewed): looked around (grenudi and the org's repositories, git-rhizoid's code and design log, pmOS packaging, both lists' rules) with two read-only researchers (sxmo/pmOS, kernel watchdog), decided (2026-11-18-upstream-forks), and wrote the three fixes in the existing forks: sxmo series of 3 on topic branches with a 6-example shellspec (fails on master, passes on the series), and an RFC kernel series of 4 for the PMIC watchdog (built, checkpatch, binding validated) with its phone test script. Recorded 13 sources, 4 upstreams (linux-watchdog, fork-sxmo-utils, fork-linux, git-rhizoid), 3 research rows, 4 test rows, the upstream items (two updated to patches, qcom-wdt-armed-in-suspend superseded, three new), backlog in docs (upstream-forks, upstreams-lane, sxmo-utils-lab-apk) and the phone and build rows in the device bases (surya-lab, google-walleye-lab). Nothing pushed, nothing mailed, no phone touched.
The class (a fallback proven on one path trusted on another, surya try 4): its root here was a watchdog that cannot count where it was trusted (the APSS counter freezes in the deepest sleep) - the PMIC watchdog removes that class for the way back, once proven.

Considered
: Forks under the user grenudi; a lane per upstream project; rhizoid as the tool now; suspending through logind for the service stops; qcom-wdt kept armed upstream

Rejected
: Each with its reason in decision 2026-11-18-upstream-forks

About
: upstream-forks

---


<a id="2026-11-18-briefs-name-intents"></a>
### The briefs and items name intents, not retired routes

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: By ideal-agent decision 2026-11-18-instructions-name-intents (#72): route-check over the agent folder and open items flagged five lines and two items; orchestration.md no longer frames the work 'as lab-agent runs'; coordinator.md points to scripts/ideal-agent practices; patrol.md names the job route as retired where it checks it is gone; kernel-fork-repo and org-board name the route by intent. route-check and overlay-check pass.

Considered
: Removing the patrol's job-route check (it watches the retirement; kept, said as retired).

Rejected
: Leaving the lines to drift (walleye lost two tries to a route named in an item).

About
: agent-folder

---


<a id="2026-11-18-upstreams-lane-start"></a>
### The upstreams lane starts: lab tag, apk asked, proofs queued

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Tagged grenudi/sxmo-utils lab as lab-20261118.1 (6432ef9) and asked orchestration to build sxmo-utils-lab-apk from it; confirmed grenudi/linux topic/pmic-wdt-wake-in-suspend at e123d3bff; asked surya-coordinator to queue surya-kernel-pmic-wdt, surya-pmic-wdt-proof and (after the apk) surya-sxmo-suspend-series, and walleye-coordinator walleye-kernel-pmic-wdt and walleye-pmic-wdt-proof; deleted deviceprofile/xiaomi-surya on the fork after checking its two profile files equal upstream 1fd7822.

Considered
: Fast-forwarding the fork's master (303c755) to upstream 1fd7822.

Rejected
: Pushing master from this lane: the guard refuses pushes to master, and a mirror refresh is not in this lane's brief; left to orchestration.

About
: upstreams-lane

---


<a id="2026-11-18-sxmo-utils-lab-apk-declaration"></a>
### sxmo-utils lab apk declaration

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built the lab apk declaration from Alpine's community/sxmo-utils (1.18.1-r5) in lab-tools packaging/sxmo-utils, source grenudi tag lab-20261118.1, pkgver 1.18.1_p20261118, every subpackage kept; the proof check (shell, in CI) was seen failing first, then reviewed by the programmer subagent, which found it could not fail on builddir or river - fixed - and landed as PR 157, read back from main.

Considered
: Putting the APKBUILD in the fork repository; a Rust checker (a shell check of one declaration needs no program).

Rejected
: Marking the item done: the apk is not built, signed or published, and its phone proof is not run. Copied from Alpine and left: typos in the river post-install (srmo.desktop) - for the upstreams lane.

About
: sxmo-utils-lab-apk

---


<a id="2026-11-18-sxmo-apk-deliver-blocked"></a>
### sxmo-utils lab apk delivery: blocked on the conveyor

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Read the conveyor's alpine.yml against packaging/sxmo-utils and lab-tools' packages.yml; found two gaps (sibling source files not copied; one Pages site per repository, replaced by each run). Recorded them on the row; changed nothing in the conveyor or lab-tools.

Considered
: A second declaration plus a second job in lab-tools alone (fixes neither gap); a workflow of our own that builds and signs (copies the conveyor, against its idea: called, not copied).

Rejected
: Landing the declaration and job now: the first run would replace the lpoco-health repository on the live page and fail on the missing sources.

About
: sxmo-utils-lab-apk-deliver

---


<a id="2026-11-18-lab-tools-builder-host-install-atomic"></a>
### lpoco host: atomic install

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Test first (old script run by bash while prepare replaces it; failed on the in-place copy), then replace_file: temp beside, fsync, rename, fsync dir; used for Copy, Stamp and the unit. Programmer review found a flaky test (text file busy on exec, shell-dependent, no deadline): fixed by running it via /bin/bash with a deadline and a release guard.

Considered
: Cargo install: left to cargo's own rename.

Rejected
: Writing in place with a lock: a reader of a shell script holds no lock. Test via exec of the fresh file: races with parallel tests (text file busy).

About
: host-install-atomic

---


<a id="2026-11-18-lpoco-host-check-names-stale-phone-side-pieces"></a>
### lpoco host check names stale phone-side pieces

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Wrote host/tests/phone_pieces.rs first (failing), built blob_id, stale_pieces, Stale and check's print_stale_pieces in lpoco-host; landed as lab-tools PR 165, read back from main.

Considered
: Making a stale piece fail the check: it only names it, as the item asks. Naming a missing piece as its own finding.

Rejected
: My first report format (test piece / blob word): invented; review found health's 94-lab-pieces.sh writes piece-file:PATH and piece-package-NAME rows, so the parser follows those. Silent skips of unreadable lines: now an error and 'not measured'.

About
: phone-pieces-drift-named

---


<a id="2026-11-18-lab-names-stale-phone-pieces"></a>
### lab names stale phone pieces

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lpoco-lab test/health print which phone-side piece the run's report holds off origin/main; logic moved to lpoco_host::stale_lines and shared with lpoco host check (#170).

Considered
: Printing from run_checks; judging only the report's JSON rows since phone stdout can carry noise; naming the oldest commit holding the blob.

Rejected
: Reading device.toml from the manifest dir (a --device file of another name would be misjudged): the given file path is used. Printing before the pass/fail table: now printed after.

About
: phone-pieces-drift-named

---


<a id="2026-11-18-template-research"></a>
### Research: device-template, its children and drift

Project
: linux-phone-oco/device-template

Entry date
: 2026-11-18

Done
: Asked by the author through orchestration. Read the template's, labs' and idealkb's history and PRs (no phone, no lab changed); measured drift by blob id and manifest keys; a researcher read cruft, copier, GitHub templates, actions-template-sync, Yeoman, Nix, projen, Renovate at source. Recorded research device-template-drift-measured and device-template-follow-world, decision 2026-11-18-device-template-follows-by-release, six backlog items unranked, the hand-over device-template-how-it-stands, the subject's summary, and the failing test template-drift.sh (exit 1 today) in research/device-template/2026-11-18/.

Considered
: Landing the test in device-template or a lab: neither has a failing-test convention and the labs are not this session's, so it lives in the research material and each item's proof names it. Checking device.toml's shape in the test: left to the schema decision (optional tables would give false failures).

Rejected
: Re-recording device-template-follow (orchestration's, in progress): its rank would drop; the decision is tracked by it instead.

About
: device-template

---


<a id="2026-11-18-research-bringup-steps"></a>
### Research: bring-up steps as data

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: bringup-steps-research.r1 (research lead, from orchestration). Mined google-walleye-lab (161 backlog items, 120 session logs, the bring-up order plan), surya-lab and docs' surya records, lab-tools' lpoco-bringup and lpoco-health tests (a researcher subagent), and docs' tables (components, features, feature_support, support_status, milestones, tests, the parts feed). Looked around at 22 outside sources (a researcher subagent). Drafted the tables, records, query, seed and failing test and ran them in a scratch clone of docs. Recorded 18 sources, the research, the decision, 11 backlog items unranked, the hand-over row; landed data and the material only.

Considered
: Landing the schema myself; steps as components; status typed in docs; edges as a list field; an issue tracker; per-driver probe steps; a 30-day expiry

Rejected
: Landing tables.toml, records and queries here: AGENTS.md sends them to the owner, orchestration. The rest: see the decision's rejected.

About
: bringup-steps

---


<a id="2026-11-18-host-records-the-root-files-it-installs"></a>
### host records the root files it installs

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built host-plan-unreadable-not-new (lab-tools #173): Seen {Absent, Text, Unreadable} in FileChange, install record, plan wording. Programmer review: two findings fixed (only PermissionDenied counts as unreadable; no diff printed for an unreadable file).

Considered
: Recording at check time (kept as host-record-from-check); a record keyed per file vs one file (one file, lines HASH DST).

Rejected
: Treating every read error as unreadable: a non-UTF-8 readable file would be called up to date unread.

About
: host-plan-unreadable-not-new

---


<a id="2026-11-18-host-record-from-check"></a>
### host: record from the share check

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Built host-record-from-check (lab-tools #175): a passing share check records the hash of the unreadable polkit rule, unit and helper, so the next plan asks no sudo for them.

Considered
: Recording for any unreadable file with a record; gating on ok>0 only.

Rejected
: Recording over a recorded hash of other content: the probe shows some rule works, not that it is this one (reviewer finding, fixed). Recording when one of several devices failed.

About
: host-record-from-check

---


<a id="2026-11-18-rhizoid-graph-research"></a>
### Research: the repository graph, how changes travel both ways, and git-rhizoid's scope

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Measured every edge (12; 3 by a job, 6 by hand, 5 behind); two read-only researchers surveyed subtree, submodules, josh, copybara, Android repo, Nix inputs, copier/cruft, multi-repo bots, gbp-pq/quilt/DEP-3, stgit, topgit, Yocto, Gentoo, Arch, the kernel's trees, ACK; wrote graph-drift.sh (failing, 36 FAIL); decided 2026-11-18-device-layer-from-docs superseding the template follow decision (supersedes, scope and tracked-by set with ikb set: docs' decision record lacks them - itself an instance of the own drift); reshaped the template and lab items; filed idealkb's side and rhizoid's scope as upstream items.

Considered
: Keeping the template as the layer's source; josh monorepo; copybara; porting follow.sh to rhizoid now.

Rejected
: See the decision's rejected.

About
: base-graph

---


<a id="2026-11-18-lab-tools-builder-restore-share"></a>
### Restore the per-device share

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: Cherry-picked e764ffd onto main by hand, kept #175 fs_root, fixed the plan.rs systemctl stub to follow state; landed #177, release 0.17.1.

Considered
: Reverting #165 (no: its stale-piece check stays).

Rejected
: Putting back the [0.14.2] changelog sections: the changelog check refuses a changelog changed with no version bump (they are release-plz's).

About
: restore-share-per-device

---


<a id="2026-11-18-author-yes-device-layer-and-rhizoid"></a>
### The author's yes: the device layer from docs, git-rhizoid unparked

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: The author's word, verbatim (through the Top Coordinator, 2026-11-18): 'yes, if its the best we came up with, grounded in our extensive research and consideration, which it seems it did, so yes'. It answers two questions from research base-graph: (1) decision 2026-11-18-device-layer-from-docs - the device layer moves into docs, served from device-layer/, and the template becomes an ordinary follower that keeps its made-once seed files; (2) git-rhizoid is unparked with the research's scope and order - status (passes graph-drift.sh), follow (passes idealkb's test-follow.sh exactly, keeping its three rules), send-back, forks; each replaces shell only once it passes. Following: device-layer-in-docs (idealkb v0.17.0 slice-from-prefix is out), the template builder on template-classifies-its-files then template-follows-docs, ikb items 2-4 (2 released as idealkb v0.18.0), a builder owning git-rhizoid.

About
: base-graph

---


<a id="2026-11-18-device-layer-builder"></a>
### The device layer served from docs; the template follows it

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: docs: device-layer/ (10 statements, the device part of tables.toml), generic, consumers, bin/check-device-layer.sh in make verify (#514), released as v0.17.0. device-template: devicebase.toml pins docs 0.17.0, device tables between device:begin/end, made-once list, own generic removed (#26). graph-drift.sh now reads the base's marked part (layer-follow) and compares it with docs' at the pin (layer-equal); template-drift.sh reads template, idealkb and docs. FAIL lines of graph-drift 36 -> 30; the remaining layer ones are the two labs' (no source/version in devicebase.toml, device tables not between markers: follow.sh lays nothing and ends 'the pin did not move' until they do).

Considered
: Moving the skeleton (Makefile, install-tad.sh, workflows) into device-layer/ now; one change for the template's two items instead of two.

Rejected
: The skeleton into device-layer/ this round: tad's pin job edits bin/install-tad.sh in each consumer, so a second copy in docs would be stale at the next release and revert the labs' tad pin. Making template-drift.sh follow the template's list: the list is gone, the sources' generic lists decide.

About
: device-layer-in-docs

---


<a id="2026-11-18-manifest-one-schema-built-and-landed"></a>
### manifest-one-schema built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: New lpoco-manifest crate: device.toml's tables and fields declared once, unknown ones refused by devlab, host and bringup alike, JSON Schema projected and committed; lab-tools #179. host test fixture gained the user field the schema requires.

Considered
: Optional device/connection in the shared type with each program checking what it needs; a bin with argenv to print the schema

Rejected
: Per-program structs kept beside a shared one: that is today's drift. Making connection.user optional for host: a real manifest always has it.

About
: manifest-one-schema

---


<a id="2026-11-18-phone-stages-research"></a>
### Bring-up steps, a second look: the phone beyond Linux runs

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Mapped what research bringup-steps-landscape covered and left out, and where the world's own knowledge is thin. Four read-only researchers did the reading: our labs' phone steps, the Linux mobile projects, Android's CDD, CTS, VTS and HALs, and Qualcomm's mainline stacks. Recorded 33 sources, 2 research rows, decision 2026-11-18-bringup-steps-phone-stages-and-goal-steps, 12 stages, 80 steps, 186 edges, 6 owner backlog items (unranked) and the summary. The test daily-phone.sh caught one step that no goal needed (suspend-wakes-quiet), now fixed with an edge. In a scratch copy it passed with every step claimed and failed with one step open.

Considered
: Nested stages, a layer column, UBports' weights, CDD- or HAL-shaped stages, a prior-art table.

Rejected
: Each one adds a second tree or a copy that drifts; a goal step groups through the edges that already exist (see the decision).

About
: bringup-steps

---


<a id="2026-11-18-author-yes-bringup-steps"></a>
### The author's yes on the bring-up steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: The author's word, verbatim (through the Top Coordinator, 2026-11-18), after the second research (docs #526): 'yes, now it sounds about right'. It closes questions (a)-(c) at their defaults: (a) a step is one done-when with one proof, and stages are data (8 grew to 20 rows with no schema change); (b) milestones are sets of steps named by a goal step (linux-runs, daily-usable-phone, complete-phone); (c) claims never lapse by age - reliability has its own steps (days-without-reboot, kernel-upgrade-keeps-steps, cycles-repeat-clean) and proven_on records what a claim was proven on. Following: steps-contract ships in docs' device layer (the template release it waited on was replaced by decision 2026-11-18-device-layer-from-docs), then feed-device-steps, then the lanes' claim items over 106 steps.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-the-steps-contract-in-docs-device"></a>
### docs-builder: the steps contract in docs' device layer

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Added the steps table to the device layer's marked tables part, the record step (tad r step: status of the six, a done claim carries proof and run, a not-needed claim its reason; empty strings count as absent; a refusal leaves the standing claim), the generic entry, check-device-layer.sh for five tables and bin/test-steps-contract.sh in make verify. Followed in a scratch device-template with a tagged copy of docs: tad check passes, a claim writes one row. The programmer subagent reviewed it; its findings (empty strings, refusal reasons pinned, standing claim kept, steps = 1 named in the README) are in.

Considered
: A table named step_status in the base (the item's words) against steps (the decision's): steps, so data/steps.json and the feed's name agree and step_status stays docs' pulled table. A device column in the base's table: a base is one device, as parts has none. A check in the record that the step exists: the base has no bringup_steps; the feed drops and names a claim of an unknown step.

Rejected
: A 30-day expiry of a claim (decided against); the steps = 1 line laid by the follow (the pin file is the base's own).

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-feed-device-steps"></a>
### docs-builder: feed-device-steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: records/feed-device-steps.sql pulls each base's data/steps.json (steps = 1 in devicebase.toml) into step_status for every step docs knows; device-steps-unknown is the fallback; run-feeds.sh runs both feeds per device. bin/test-feed-device-steps.sh runs in make verify against a fake base. The programmer subagent reviewed it; its findings (a step claimed twice, the feeds' success output kept, stdin guarded, comments) are in. Tried the two research tests against a scratch copy: with the real bases both fail (every step unknown); with walleye's 26 claims in a fake base the walleye test fails only at 'not known yet' for the 80 phone-stage steps.

Considered
: Reading a missing steps.json as empty: no, a base that declares steps = 1 and has no file is not known yet, as a base that cannot be read; the first claim creates the file. A step_status row for a device with no base: not made, bringup-chain reads a missing row as unknown.

Rejected
: Carrying the dropped claims into step_status notes: they have no step row to sit on.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-bringup-chain-goal"></a>
### docs-builder: bringup-chain --goal

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: queries/bringup-chain.sql now takes --goal STEP, from the draft in research/bringup-steps/2026-11-18-phone-stages/queries; bin/test-bringup-chain-goal.sh (make verify) pins it against the hard-edge closure of bringup_step_edges for each goal.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-bringup-shape-check"></a>
### docs-builder: bringup shape check

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: bin/check-bringup-steps.sh, the shape half of daily-phone.sh, runs in make verify: stages with no step, a missing goal step, a phone step no goal needs. Tried in a scratch copy with an empty stage and a loose step: both named.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-tad-q-prior-art"></a>
### docs-builder: tad q prior-art

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: queries/prior-art.sql reads prior art by subject from research and sources (no new table, as decided); bin/test-prior-art.sh pins the row count to the sources the subject's researches cite.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-the-landscape-record"></a>
### docs-builder: the landscape record

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: records/landscape.sql and its test; the landscape gets ubports-devices, halium and android-cts, which had gone to sources.

Considered
: Naming the flag --project as the column is: ikb uses --project for the place, so --effort.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-components-for-the-phone-steps"></a>
### docs-builder: components for the phone steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: The component record, four components (gnss, gpu, battery, buttons) and five steps naming them, with a test (make verify) for the record and for those steps.

Considered
: A front-camera component: camera-front exists already, and no step is its first light.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-milestones-name-steps"></a>
### docs-builder: milestones name steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: queries/milestone-steps.sql and records/milestone.sql, tested in a scratch copy through a fake base and the feed (bin/test-milestone-steps.sh, in make verify; mutation-checked: counting only done fails the not-needed case, counting partial fails the partial case).

Considered
: Writing the result into milestones.readiness: the rung 1 to 9 is a person's judgement of the whole milestone, a step term is one of its criteria, so the query reports the terms and leaves the rung. A milestone of the labs in docs' data: the lanes' places, not landed here.

About
: bringup-steps

---


<a id="2026-11-18-bringup-steps-off-side"></a>
### Bring-up steps: the off side of a phone

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Added the off side after the author's word that surya cannot stay off (only eOS recovery's power-off held). Seven new steps, in power unless noted: pon-reason-read, reset-types-right (PS_HOLD and the reset type vs the reboot path), charger-mode-entered, reset-state-survives, key-reset-recovers, rtc-alarm-powers-on, and alarm-wakes-from-sleep in sleep. power-off-stays-off was re-recorded with its new needs, and 22 edges were added. daily-usable-phone now also needs alarm-wakes-from-sleep and key-reset-recovers, and reaches charger-mode-entered through off-mode-charging; complete-phone needs rtc-alarm-powers-on and reset-state-survives. World gaps: a maintained charger mode, and an alarm that survives power-off. daily-phone.sh: the shape passes (daily-usable-phone needs 82 steps; tad q bringup-chain --goal daily-usable-phone agrees); every device still fails. Script: research/bringup-steps/2026-11-18-phone-stages/off-side.sh.

Considered
: The author's guess, a separate small OS or processor that shows charging while off. On Android it is the always-on PMIC, which charges, keeps the RTC and records why it powered on, plus the same kernel booted with androidboot.mode=charger, where init runs only the charger (Sailfish's act-dead mode). Linux has the pieces (the PON block, rtc-pm8xxx, PSCI SYSTEM_OFF). What is missing is the user space and the boot chain acting on the power-on reason.

Rejected
: An amendment to decision 2026-11-18-bringup-steps-phone-stages-and-goal-steps: these are more steps of the same kind, with no change of rule. New sources and research rows: the guides cite existing sources (downstream-qpnp-power-on-sm6150, ramoops-doc, sailfish-hadk-checklist, pmaports-charging-sdl-1064), and this change touches only bringup_* rows and this log while docs-builder works in docs.

About
: bringup-steps

---


<a id="2026-11-18-docs-builder-milestones-name-goal-steps"></a>
### docs-builder: milestones name goal steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: milestone-steps derives a goal step's status from its hard needs on the device, the way daily-phone.sh reads it; the milestone surya-daily-phone names step:daily-usable-phone@xiaomi-surya. Test extended: a fake base claims every leaf done with the UART open (ready), one open (partial, not ready), one done (partial), none (unknown).

Considered
: Storing a goal's status in step_status: a feed would then write what it computes and a base never claims; derived on read it cannot drift.

About
: bringup-steps

---


<a id="2026-11-18-oneoffs-research"></a>
### Research: one-off scripts and workaround rules

Project
: linux-phone-oco/docs

Entry date
: 2026-11-18

Done
: Measured 97 tracked one-offs, 65 try recipes, 735 scratch scripts and their fates; read the world's scripts/ and contrib/ practice; weighed a scripts folder, a scripts repo with rhizcuts, a table, nothing; decided 2026-11-18-workarounds-read-as-one; wrote the failing check research/workarounds/2026-11-18/workarounds-read.sh (7 FAIL); backlog workarounds and three steps; upstream item to ideal-agent. Signed oneoffs-research.

Considered
: One tracked place for scripts with purpose, state, item; rust-script for one-offs; one scripts repo followed by each base as a rhizcut (the author's addition); workaround rules beside scripts (the coordinator's addition).

Rejected
: A folder, a repo or a table: nothing shared to hold, records already name the scripts, and a folder alone rots; rust-script by default: the one-offs are plumbing; see the decision.

About
: workarounds

---


<a id="2026-11-18-bringup-generic-init-slice-one"></a>
### Generic bring-up init, slice one

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lpoco-bringup initramfs init made from a new [boot.gadget] table; landed as lab-tools #183 and released 0.18.1; walleye selftest passes with the generated init in a scratch copy

Considered
: A template with @WORD@ marks filled from the manifest; the address rewritten in the template before the device's words so a serial that looks like an address is kept

Rejected
: Rewriting the finished text (first version: it changed a serial like 172.16.42.9 under --net, found in review); copying walleye's init as is (it names walleye and carries three RNDIS/ACM variants)

About
: bringup-generic-init

---


<a id="2026-11-18-gadget-words-refused-at-manifest-read"></a>
### Gadget words refused at manifest read

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: bringup-generic-init second slice: shell-word check moved from lpoco-bringup into lpoco-manifest, so device.toml refuses a bad [boot.gadget] word on read (lab-tools #185). Programmer review: tests widened to every field and character; make keeps its re-check with a unit test.

Considered
: ShellWord newtype in the manifest (stronger, but a serde type plus schema change; left open)

Rejected
: dropping the re-check in make: a BootGadget can be built without parse

---


<a id="2026-11-18-bringup-init-files-shipped-with-it"></a>
### bringup init: files shipped with it

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lpoco-bringup initramfs files (lab-tools #186): the init's udhcpd.conf, udhcpc.script and selftest.sh made by the tool, test first, reviewed by programmer, landed and read back from main.

Considered
: One verb for the three files beside the init, versus folding them into init's output.

Rejected
: Escaping dots in the selftest grep: it would break the address rewrite, which matches the text 172.16.42.; a trailing slash fixes the prefix match instead.

About
: bringup-generic-init

---


<a id="2026-11-19-bring-up-init-the-log-window"></a>
### Bring-up init: the log window

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: [boot.gadget] window: a read-only mass-storage LUN the init keeps written with the kernel log (lab-tools #188), after a programmer review that found a stale-tail, a silent-failure and a weak-test defect, all fixed.

Considered
: Taking user-config-drift-named instead (the author's ask); the picking query's first lab-tools row was bringup-generic-init.

Rejected
: A window on the second (RNDIS) configuration: not needed for the lab host.

About
: bringup-generic-init

---


<a id="2026-11-19-patrol-0010"></a>
### Patrol round 2026-11-19 00:10 UTC

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Read-only round. Landings (6h) in docs, lab-tools, device-template, surya-lab, walleye-lab all by PR, device rows in their own bases. devlab-watch@surya-lab active, a report filed at 23:07 (UNHEALTHY 2 of 85, known); 87 'Journal file ... truncated' lines in 6h from the host journal, owner lab-machine (report only). lab-agent active, 0 poll error/401 lines. Pages build: 2 success, 1 failure (#559 at 22:51), the next two green - not a sign. lpoco host check: no FAIL; surya phone pieces STALE against the last suite run, walleye not measured (phone off USB). /home 94% full, 61G free: report only. Workarounds: every due line is a backlog item the reader counts as not known (decision 2026-11-18-workarounds-read-as-one, known) or a doc placeholder. Stale waits: in-progress items all carry landings in the last day. Clones: 10 of 14 shared clones off main, read by lpoco host check (known). surya-keeper has a run since 23:03 still running; other launcher runs, per-run reports to the coordinator and read-weight on 82 transcripts: not known yet. start-weight: patrol 31608, phone-keeper 33398 the heaviest. No sign filed this round.

Considered
: a sign on the pages failure: one failure, the next run green

Rejected
: a sign on the due workarounds: already recorded by the workarounds research row

About
: patrol-measures-the-start

---


<a id="2026-11-19-shellword-newtype-for-the-gadget-words"></a>
### ShellWord newtype for the gadget words

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #190 (d06cef4): the [boot.gadget] words are a ShellWord; the re-check in make and BootGadget::check are gone; schema unchanged. Reviewed by the programmer subagent; its notes: default words now tested, Serialize kept for schemars' defaults.

Considered
: Keeping the field-naming message: left to toml's snippet.

Rejected
: A newtype with schemars's own definition (lost the defaults in the schema); a per-field check kept beside the type (two gates).

About
: bringup-generic-init

---


<a id="2026-11-18-ffs-acm-joins-lab-tools"></a>
### ffs-acm joins lab-tools

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lpoco-ffs-acm landed (lab-tools #192, fc2a76a): walleye's FunctionFS ACM helper as a family crate, blob test seen failing first, three review fixes (SIGPIPE inherited by the shell, stop reaping, zero write).

Considered
: wiring the init to it now: needs the single-interface gadget switch and a phone to prove it

Rejected
: wiring the init without a proof on QEMU or a phone; keeping the helper only in walleye's repo (every phone would copy it)

About
: bringup-generic-init

---


<a id="2026-11-18-bringup-init-ffs-console-switch"></a>
### bringup init: ffs console switch

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-18

Done
: lab-tools #195: [boot.gadget] console = ffs starts the FunctionFS ACM helper from the init (tests first, programmer review: UDC wait kept, mount failure not followed by the helper, console name a placeholder).

Considered
: wait loop inside the ffs helper (it reads udc once; fixed in the init instead)

Rejected
: text replace of acm.usb0 after splicing: fragile, made a placeholder

About
: bringup-generic-init

---


<a id="2026-11-19-reference-capture-and-diff"></a>
### reference capture and diff

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built lpoco-bringup reference capture/diff (lab-tools #197): test first against walleye's UFS by-hand comparison as fixture, capture proven through a fake transport and the real script against a fake device-tree folder. Programmer review found the script exiting 1 on a normal run, an unmeasured side passing, and repeated node names colliding - all three fixed before landing; stale files after a recapture too.

Considered
: Keying lines by full path with phandle targets resolved (better, bigger: left open); a tar pull of /proc/device-tree (no tar reader in the crate; od hex over one transport call chosen).

Rejected
: Comparing text files by position (counters and ordering churn); a manifest part table for the filter words (a --match word is enough for a first slice).

About
: reference-capture-diff

---


<a id="2026-11-19-dt-check-verb-in-lpoco-bringup"></a>
### dt-check verb in lpoco-bringup

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built lpoco-bringup dt-check binding|dtbs (lab-tools #199): digest-pinned container, source read-only, output in scratch, make arguments passed as arguments not a shell string. Reviewer's defects fixed: container failure vs checker failure told apart, make options refused in --dtbs/--arch, : in a mount path refused, id checked, flag/verb mismatch refused.

Considered
: A lab-tools script instead of a verb; a bare dt-check with no verb.

Rejected
: Splicing make arguments into the sh -c string (injection); a default image tag (a later edge dtschema would change results unseen).

---


<a id="2026-11-19-research-nura-relation"></a>
### Research: how we relate to Nura

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: nura-relation-research (research-lead, for orchestration): measured what each lab place takes from Nura on origin/main, read the rename (blog 2026-09-27, PMCR 0003/0006), the AI policy (2026-02-16), the CoC and wiki rules, licences, and how Mobian, PureOS, Ubuntu and Nura name their parents; recorded research nura-relation-how-it-stands with its material, 18 sources, decision 2026-11-19-nura-relation, landscape nura (and two rows corrected), upstream nura-pmaports (alpine-aports narrowed), five open items, the summary. Nothing filed, no one contacted, no phone.

Considered
: A credits page; a relations table; mirroring Nura's images; preparing reports for the author to file.

Rejected
: All four, as the decision says: the existing landscape and upstreams records hold it, one kept image covers the risk, and anything an agent drafts for Nura falls under its ban.

About
: nura-relation

---


<a id="2026-11-19-user-config-drift-named-built-and-released"></a>
### user-config-drift-named built and released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built [[user_config]] drift naming across manifest, devlab pieces_env, health 94-lab-pieces.sh, host stale_pieces; landed #201, released v0.22.0 (#202); programmer review applied (missing default/copy named, duplicates refused, from kept in the base).

Considered
: An enum Against{Expect,From} for the manifest instead of two Options (reviewer): kept the runtime check, schema is the same shape either way; one row type for both kinds with '-' marking no default.

Rejected
: Treating a missing user file as drift against expect: an untouched config is simply absent, the package default applies. Passing silently when the base copy is not at origin/main: a typo would hide drift forever.

About
: user-config-drift-named

---


<a id="2026-11-19-research-base-distro"></a>
### Research: which distribution our phones build on

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Research lead base-distro-research for orchestration. Four read-only researchers in parallel (Arch family; Mobian/Fedora/openSUSE; Mobile NixOS/Ubuntu Touch/Droidian; Nura/Alpine); the lead re-measured Mobian's suites and images, ALARM/AUR/Debian/Alpine packages for the Qualcomm daemons and sxmo, and read our own rows (nura-relation-how-it-stands, giving-back-by-distro, 2026-11-18-upstream-forks, walleye-mainline-prior-art) and lab-tools' conveyor packaging. Recorded 26 sources, research base-distro-candidates and base-distro-how-it-stands, decision 2026-11-19-base-distro (a recommendation for the author's word), items base-distro, walleye-rootfs-on-our-layer, mobian-sm7150-offphone, base-distro-triggers, device-facts-as-data, unranked. Mid-task the author's turn, relayed by orchestration, verbatim: "no ubuntu touch its premise is stupid and in vane from the day one, they made 0 upstream contributions beside halium, and they are the one ones who use halium this day" - Ubuntu Touch dropped, Droidian named in one line as the same route. Orchestration also relayed the upstreams coordinator's giving-back view (giving-back-by-distro), built on rather than redone.

Considered
: A Mobian move for surya now; Arch Linux ARM with our own pacman repository (the conveyor has pacman); Mobile NixOS as a flake overlay; a pmaports fork for walleye; Mobian for walleye only.

Rejected
: Each in decision 2026-11-19-base-distro's rejected: a thicker layer than today (ALARM, Fedora, openSUSE, NixOS), an unpublished idle 6.18 port (Mobian now), the Halium route on the author's word, two bases for one lab.

About
: base-distro

---


<a id="2026-11-19-author-shell-stays"></a>
### The author: existing shell stays as it is

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: The author's word, verbatim (through the Top Coordinator, 2026-11-19): 'i dont think its necessary, too much work.. if we dont rely on it much i say we leave them as is for now'. It reverses the shell-to-Rust migration of ideal-agent 0.3.56 for existing scripts: shell-past-glue-into-rust is closed in docs and lab-tools, and the surya and walleye lanes close theirs (walleye's AGENTS.md line from lab PR 336 comes out). Practice 21 stays for new work: a new script with logic starts in Rust.

About
: bringup-steps

---


<a id="2026-11-19-research-test-layer"></a>
### Research: a hardware-test layer with no phone shell

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Research lead test-layer-research (for orchestration, on the author's words): measured sxmo's cost across surya-lab, docs and lab-tools (episodes, ~70 PRs classified, phone-down hours, lane-hours); looked around with one read-only researcher (Nura ui=console/none, tinydm, logind, hardware CI, Phosh/Plasma idle) and at walleye's bare init; recommended the split (decision 2026-11-19-hardware-test-layer), recorded 12 sources, 3 research rows, the test test-layer-quiet and 10 unranked items. No phone touched, no lab repository changed.

Considered
: A fresh ui=console image; an in-place UI swap; two root filesystems; keeping sxmo tamed; initramfs-only tests; Phosh or Plasma as the lab shell.

Rejected
: All but the boot entry at multi-user.target, for the reasons in the decision; changing surya-lab's own queue (its keeper and coordinator take the surya items on the author's word).

About
: test-layer

---


<a id="2026-11-19-base-distro-any-arm-base"></a>
### Base distro amended: any general aarch64 base, a device layer not an OS

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: On the author's question, relayed by orchestration, verbatim: "we have looked at mobile distributions but why do we even have to make such difference ? i mean cant we just use any upstream linux distro that supports arm , what holds us ? do we need to keep phone os, at least its base distribution form with some special care ? i mean, for de/shell we can craft/use whatever we like that doesnt really what makes a burdain of maintaining our own linux distribution os(btw what are the burdains, would be nice to list them exactly) ?" Read Nura's sm7150 device, soc-qcom, firmware and UCM packages on pmaports main and the phone userspace across Debian, Arch, AUR, Fedora, Alpine on Repology; listed each item as device layer or OS burden; counted the layer per base; read test-layer's rows. Recorded research base-distro-device-layer, decision 2026-11-19-base-distro-any-arm-base (amends 2026-11-19-base-distro), 5 sources; how-it-stands and the walleye item updated.

Rejected
: Superseding the first decision whole: its surya recommendation and items stand; only the framing and walleye's base change, so an amendment.

About
: base-distro

---


<a id="2026-11-19-author-yes-test-layer-and-distro-later"></a>
### The author: yes to the hardware-test layer; the base distro postponed, leaning Debian

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: The author's words, verbatim (through the Top Coordinator, 2026-11-19). On decision 2026-11-19-hardware-test-layer (no-shell test layer, surya's console boot entry, retiring the sxmo fork): 'yes, if archiving will still leave the repo as openly awailable searchable and publicly visible' - a GitHub archive keeps a repository public, read-only and searchable, so the condition holds: items unheld and ranked, surya mirrors its own, grenudi/sxmo-utils archived. On the base distro (decisions 2026-11-19-base-distro and -any-arm-base): 'for distro i think debian, but i would like to postpone it a bit and consider how we could work and contribute distro agnostic or something' - the decision stays open, leaning Debian; surya stays on Nura for now; a research on a distro-agnostic device layer (described once, packaged for any base, contributed to several distributions) is started.

About
: bringup-steps

---


<a id="2026-11-19-research-agnostic-layer"></a>
### Research: a distro-agnostic device layer

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Briefed by orchestration (linux-phone-oco) on the author's words, verbatim: "for distro i think debian, but i would like to postpone it a bit and consider how we could work and contribute distro agnostic or something". Read the base-distro decisions and research, the manifest decision and lpoco-manifest's types, surya's device.toml (its device layer lives today in [[flash.overlay]]), the bring-up chain, the conveyor and giving-back-by-distro. Two read-only researchers read Asahi across five distributions, Pocketblue, Mobian/Debian, pmaports, mkosi, kernel-install and nfpm/fpm/OBS at source; kernel-install's devicetree file checked in the local man page (systemd 262). Recorded 23 sources, research device-layer-agnostic-prior-art and agnostic-layer-how-it-stands with material research/base-distro/2026-11-19-agnostic-layer/ (README, layer sketch, the failing test, run: fails on 2 checks), decision 2026-11-19-device-layer-declared-once for the author's word, the subject item agnostic-layer and 14 items, and a note on device-facts-as-data.

Considered
: Asahi's Makefile and hand recipes; native recipes generated per base (mkosi, OBS); image-only overlays; each distribution's own tree; fpm and melange beside nfpm; choosing Debian now

Rejected
: Each in the decision's rejected, with why; Debian now because the author asked to postpone and building the deb beside the apk keeps the choice cheap

About
: agnostic-layer

---


<a id="2026-11-19-dt-check-verdict-from-output"></a>
### dt-check verdict from output

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Verdict from .dtb:/.yaml: output lines, defconfig on a fresh --out, stale dtb removed, tools in a Dockerfile instead of apk add at run time; 13 dt_check tests pass; landed #205, released v0.22.1.

Considered
: Listing exit codes 1/2 as failures (old way) - make exits 0 on violations.

Rejected
: Keeping apk add at run time: results drift with the package index. Parsing dtschema JSON: output lines suffice for now.

About
: dt-check-verdict-from-output

---


<a id="2026-11-19-author-yes-device-layer-declared-once"></a>
### The author's yes: each phone's device layer declared once, packed per format

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: The author's word, verbatim (through the Top Coordinator, 2026-11-19), on decision 2026-11-19-device-layer-declared-once (docs #595): 'ok, sounds good', said after hearing how it stays organized: (1) CI per change builds each phone's packages in every enabled format and installs them into a clean container of that distribution, the health suite running after installing from each repository - item layer-install-test-per-distro; (2) the site and the steps view show per phone which distributions it is packaged for and which layer pieces are already upstream - item site-packaged-and-upstream. Ranked in lab-tools: layer-table-in-manifest 6, lpoco-layer-pack 7, layer-apk-via-nfpm 8, layer-test-in-lab-tools 9 (and the install test), conveyor-deb-lane 10, bootimg-trigger-per-base 11, firmware-extract-declared 12, layer-export-makefile 13; rpm and arch wait for a device to ask. The base distro stays postponed, leaning Debian.

About
: agnostic-layer

---


<a id="2026-11-19-lab-tools-builder-test-layer-quiet"></a>
### test-layer-quiet health check

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built the check and the booted fact, reviewed by the programmer subagent, landed #207, read back from main. Skipped dt-check-image-published (rank 1): it needs a registry to push to and a login, and publishing a public image is the author's to name.

Considered
: Reading the layer from the command line (the second boot entry's systemd.unit=multi-user.target) so a left-over tinydm session link cannot make a test boot look like a shell boot.

Rejected
: A SHELL_PROCS override in health.env: the manifest has no such field, so it was unreachable (yagni); layer as a bare string: swapped-argument risk, an enum instead.

About
: health-test-layer-quiet

---


<a id="2026-11-19-steps-shell-stage-split"></a>
### Bring-up steps: the hardware proven in a test layer, the shell a later stage

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Carried out decision 2026-11-19-hardware-test-layer in the bring-up catalogue. New step test-layer-boots (lab, proof test-layer-quiet = lab-tools' health-test-layer-quiet), needed by s2idle-cycle-returns. The shell stage moved after every hardware stage (upkeep before it) and took the steps whose proof leans on a running shell: shell-autosleep-tamed (from lab), real-suspend-under-shell, alarm-wakes-from-sleep, auto-rotate-follows, brightness-follows-light, proximity-blanks-in-call, days-without-reboot; ids kept. call-wakes-from-sleep and standby-current now need s2idle-cycle-returns (standby-current also suspend-way-back) instead of real-suspend-under-shell; photo-taken and fingerprint-unlocks lost their edge on the shell, photo-taken re-said as a capture tool; daily-usable-phone needs real-suspend-under-shell itself. Test sensors-after-suspend re-said without Sxmo. bin/check-bringup-steps.sh (make verify) and daily-phone.sh's shape half now fail while a hardware step needs a shell-stage step, the shell stage is not last before the goals, or test-layer-boots is missing: they failed on the old data (upkeep after shell, six steps on shell-runs-with-hardware) and pass.

Considered
: standby-current's edge on real-suspend-under-shell as soft (the backlog's wording): dropped instead, as a soft edge still binds a hardware step to the shell stage; the shell's figure follows in its guide. Moving photo-taken to the shell stage: video-recorded needs it and is hardware.

Rejected
: A new stage for the test layer: the lab stage is where the lab's own needs sit, and one step is enough.

About
: steps-shell-stage-split

---


<a id="2026-11-19-dt-check-real-run"></a>
### dt-check run for real on the lab with its baked image

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built bringup/dt-check/Dockerfile from main 4926adf locally on the lab (docker build, no push); image id sha256:632e25f8b283316564bbe54d2a9d80be74276870361ec4f506d334a39e7bd1d2, run as lpoco-dt-check@sha256:632e25f8b283316564bbe54d2a9d80be74276870361ec4f506d334a39e7bd1d2 (docker takes the id as the digest of a local image; lpoco-bringup's --image check passes). On a scratch worktree of linux-topics 8b2283d with pm8998_wdt and pm6150_wdt set okay: dt-check dtbs on msm8998-oneplus-cheeseburger.dtb + sm7125-xiaomi-joyeuse.dtb: clean, exit 0; with bogus-prop added to the enabled pm8998 watchdog: 3 violations named (qcom,pm8916-wdt schema among them), exit 1; dt-check binding watchdog/qcom,pm8916-wdt.yaml: clean, exit 0. Scratch tree and outputs removed.

Considered
: Pinning in lpoco-bringup config: no config holds the image, the verb takes --image each run, so the pin is this record. The unlanded branch feat/dt-check-verdict-from-output (wt-lab-tools-builder-1795051976) duplicates #205 already on main; left for its owner to drop.

Rejected
: Pushing to a registry: a public publish, waits on the author naming one.

About
: dt-check-image-published

---


<a id="2026-11-19-suspend-stop"></a>
### suspend cycle stops the services the manifest names

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built [health] suspend_stop and the stop/start around lpoco-health suspend cycle (lab-tools #209). Programmer review changed it: stop before arming the alarm, only active units, stopped.json for a cut-off cycle, -- before the unit, failed start fails the run. My first fake systemctl lacked its closing bracket so two tests passed vacuously; fixed.

Considered
: Starting every named unit unconditionally; writing the stop inside the quiet step.

Rejected
: Starting units that were not active (would start masked or deliberately stopped ones); arming the alarm first (a slow stop eats the sleep).

About
: suspend-cycle-stops-services

---


<a id="2026-11-19-apk-origin-check"></a>
### Lab apk origin and licence checked in CI

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: apk-pages-origin-licence, check half: check-apk-origin.sh, its test of six bad APKBUILDs (seen failing), Origin lines, CI wiring; landed #211, read back from main 11d8d2b. Reviewer's findings fixed: branch tarball and comment-only tag URL no longer pass, relative args work, Origin lines no longer restate the licence.

Considered
: Extending check-sxmo-utils-apk.sh; one script over all packaging/*/APKBUILD chosen

Rejected
: Editing the conveyor's site template from here: another owner's place

About
: apk-pages-origin-licence

---


<a id="2026-11-19-layer-table-in-manifest"></a>
### layer table in manifest

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Typed [layer] in lpoco-manifest, schema projected, landed as lab-tools #212.

Considered
: Reviewer's points: fixed name, path, token, boot-table and test-coverage gaps.

Rejected
: A fixture file for [layer]: inline text serves the tests; a lab fixture comes with surya-layer-declared.

About
: layer-table-in-manifest

---


<a id="2026-11-19-surya-sxmo-from-alpine-community"></a>
### surya's sxmo now comes from Alpine community; our lab apk is no longer installed

Project
: linux-phone-oco/surya-lab

Entry date
: 2026-11-19

Done
: surya-lab PR 356: surya has no @lab sxmo package installed and the @lab repository lines are gone. All 8 sxmo-utils pieces are 1.18.1-r4 from Alpine community, because Nura's own mirror has no sxmo-utils package, so 'Nura's own' sxmo is Alpine's. Sxmo still starts (superd, sway, sxmobar), and the suite is healthy (82 pass, 0 fail). A correction to the base-distro and nura-relation records: sxmo reaches surya from Alpine community, not from Nura's repositories. lab-tools sxmo-apk-retired can now stop publishing the AGPL apk.

About
: surya-sxmo-from-nura

---


<a id="2026-11-19-lpoco-layer-pack-first-slice"></a>
### lpoco layer pack, first slice

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: New crate lpoco-layer (lab-tools #217): pack from [layer] into nfpm configs and packages for four formats; test first, reviewer's defects on deb bounds and paths fixed.

Considered
: devicetree in -boot only for non-apk: the research test lists the deb files through the apk's names, and the formats should hold the same declared files, so it moved to -config

Rejected
: writing apk/deb archives in Rust instead of nfpm: nfpm is the chosen packer (decision 2026-11-19-device-layer-declared-once)

About
: lpoco-layer-pack

---


<a id="2026-11-19-lpoco-layer-pack-refuse-and-clean"></a>
### lpoco layer pack: refuse and clean

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: check() and stale() in lpoco-layer (lab-tools #219), proof tests seen failing first; reviewed by programmer: fixed missing [layer.kernel], apk no longer refused for modules; surya main's [layer] writes its config.

Considered
: Putting the module rule in manifest Layer::validate (parse-dont-validate); matching stale packages of any version.

Rejected
: Both left for later: they widen the slice and touch the manifest crate other tools read.

About
: lpoco-layer-pack

---


<a id="2026-11-19-layer-pack-run-test-with-a-stand-in-nfpm"></a>
### layer pack run test with a stand-in nfpm

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #221: pack_run.rs, three tests of lpoco layer pack against a fake nfpm script; clippy ptr_arg and PR title kind fixed after CI refused the first push. Programmer review skipped (test-only change).

About
: lpoco-layer-pack

---


<a id="2026-11-19-lab-tools-builder-layer-preset"></a>
### lpoco layer pack: the preset scriptlet

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Slice 4 of lpoco-layer-pack landed (lab-tools #223): -boot postinstall runs systemctl preset on first install, depends on -config, unit names checked. Tests first, seen failing.

Considered
: Putting the scriptlet in -config: the preset file is in -boot, so -boot follows -config and keeps file and scriptlet together.

Rejected
: Guarding on /run/systemd/system (skips chroots and image builds); swallowing a failed preset with || true (silent); running on every upgrade (re-enables what the user disabled).

About
: lpoco-layer-pack

---


<a id="2026-11-19-layer-pack-dependency-token-map"></a>
### layer pack: dependency token map

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Slice 5 of lpoco-layer-pack landed (lab-tools #225): [layer.names.FORMAT] maps a needs token to a format's package name, bound kept, validated at parse; schema regenerated; reviewed by the programmer subagent (schema, name-with-operator, spaced-token cases fixed).

Considered
: A built-in token table inside lpoco-layer; a map per token with a column per format.

Rejected
: Built-in table: package names per base are the phone's declaration, not the tool's guess, and a wrong built-in name would break every phone. Per-token columns: the per-format form reads like the format's own repository names and validates the same.

About
: lpoco-layer-pack

---


<a id="2026-11-19-layer-pack-postinstall-asserted-end-to-end"></a>
### layer pack: postinstall asserted end to end

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #227: pack_run test that the written postinstall is the one nfpm receives (item lpoco-layer-pack slice 6).

Rejected
: Claiming the mutation check proved the yaml key: it did not, so noted as a caveat.

---


<a id="2026-11-19-lpoco-layer-pack-the-kernel-package-linux-name"></a>
### lpoco layer pack: the kernel package linux-NAME

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #229: --kernel-build packs a finished kernel build as linux-NAME (arm64) laid out for kernel-install; tests first, programmer review fixed the tree mode, a clash and stale naming. Also built mkinitfs for apk on a branch, unlanded.

Considered
: building the kernel inside pack (hours, a cross toolchain: left to a build step); an Arch enum; symlink checks in modules/

Rejected
: landing the mkinitfs slice: its module file format is wrong (paths, not names) and orchestration said leave it

About
: lpoco-layer-pack

---


<a id="2026-11-19-lab-tools-builder-mkinitfs-apk"></a>
### lpoco layer pack: mkinitfs for apk

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Redid the parked mkinitfs branch on main: module lines as globs (mkinitfs globs each line under /lib/modules/KERNEL), idempotent scriptlet, mkinitfs dependency; reviewed by the programmer subagent, its findings fixed; landed as lab-tools #231, read back from main.

Considered
: Listing module paths exactly: needs the kernel build, which the config package is made without. One glob line per depth and spelling instead.

Rejected
: Bare module names (match nothing in mkinitfs); a regex per name in the scriptlet without escaping the dot (matched other names).

About
: lpoco-layer-pack

---


<a id="2026-11-19-lpoco-layer-pack-modules-symlinks-refused"></a>
### lpoco layer pack: modules symlinks refused

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Slice 9 landed (lab-tools #233): a kernel build's modules/ symlinks that leave the tree are refused; tests first, programmer review fixed a climb-through-a-link hole.

Considered
: Resolving targets with canonicalize (needs the target to exist, the build machine's paths are not there).

Rejected
: Following links lexically only: a link through another link climbed out unseen; any .. after a name is refused instead.

About
: lpoco-layer-pack

---


<a id="2026-11-19-lpoco-layer-pack-nura-deviceinfo-slice-10"></a>
### lpoco layer pack: Nura deviceinfo (slice 10)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: apk NAME-config gets /etc/deviceinfo from [boot]+[device]; codename/cmdline refused when a shell would run them; landed lab-tools #235, read back from main.

Considered
: writing it in -boot (rejected: it is device config, kept with -config's files); keeping cmdline although pmaports calls it obsolete (kept until boot-deploy is confirmed)

About
: lpoco-layer-pack

---


<a id="2026-11-19-layer-pack-slice-11-kernel-cmdline-d"></a>
### layer pack slice 11: kernel-cmdline.d

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: apk NAME-config also writes /usr/lib/kernel-cmdline.d/50-NAME.conf from [boot] cmdline (lab-tools #237), test seen failing first, programmer review applied

Considered
: a separate add_cmdline_d function (review: call-order hazard, silent skip)

Rejected
: dropping deviceinfo_kernel_cmdline: boot-deploy 0.24 not confirmed to ignore it

About
: agnostic-layer

---


<a id="2026-11-19-hold-test-gets-its-own-lock-folder"></a>
### Hold test gets its own lock folder

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Took the flaky-test items instead of lpoco-layer-pack (11 slices today, rest open is research). Hold flake: cause shared real state folder, fixed in lab-tools #239 (main e8e65b1), reviewed by programmer, no defects. Bisect flake not reproduced in 12 runs.

Considered
: A per-test HOME: cli env is a OnceLock, global to the test binary

Rejected
: Setting HOME for the test: the OnceLock is read once for all tests

About
: test-hold-parallel-flake

---


<a id="2026-11-19-hold-flake-proof-run-found-the-bisect-flake"></a>
### hold-flake proof run found the bisect flake

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Ran cargo test --workspace 13 times at default parallelism on main 05dfd4b: the hold test passed every time; run 13 failed in bringup_bisect_runs_declared_series (empty lz4 -dc output). Recorded both items with the log's finding.

Considered
: Fixing the bisect test blind; rejected: its failure shows no lz4 status, so the first step is to make it say

About
: test-hold-parallel-flake

---


<a id="2026-11-19-patrol-1108"></a>
### Patrol round 2026-11-19 11:08 UTC

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Read-only round. Landings (6h): docs #616-#632, lab-tools #214-#240 with releases, surya-lab #365-#383, walleye-lab #399-#409, all by PR; device rows in their own bases; device-template none. devlab-watch@surya-lab active, a report of 7 runs landed 07:29 (surya-lab #367), no repeating error. lab-agent active, 0 poll error/401 lines. Pages build: 3 of 3 success. lpoco host check: no FAIL; walleye pieces/fastboot/share not measured (phone not on this host's USB), surya phone pieces ok. Launcher runs (surya-keeper, walleye-keeper, walleye-builder, lab-tools-builder): recent runs succeeded or running; surya-research and walleye-research read by last-run time only. Workarounds: surya's kept-kernel-with-pmic-wdt and surya-adsp-audio-boot-race are open backlog in surya-lab (read against docs' base they show as not known: the base argument, not a stale marker); lab-tools awake.rs one withdrawn marker with its way out; no due line. Stale waits: surya waits cleared in #380; walleye pmic-wdt items superseded and say when to drop. start-weight: patrol 31855, phone-keeper 33729 the heaviest. read-weight, per-run reports to coordinators: not known yet. No sign filed; nothing reported.

Considered
: a sign on the workarounds reader giving not-in-backlog against docs' base for a lab's markers

Rejected
: a sign on the walleye superseded pmic-wdt items: their own waits already name the drop

About
: patrol-measures-the-start

---


<a id="2026-11-19-parallel-test-flakes-closed"></a>
### Parallel test flakes closed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Found the bisect flake: lz4 -dc on frame plus trailing dtb exits 34 and may write nothing under load; the test now cuts the dtb off first (lab-tools #241). 20 workspace runs in a row pass, which also closes the hold test's proof.

Considered
: Retrying lz4, or ignoring its exit status and checking only that output starts right

Rejected
: Retrying or ignoring the status: it hides a race instead of removing the trailing garbage that causes it

About
: test-bisect-parallel-flake

---


<a id="2026-11-19-lpoco-attended-runner-landed"></a>
### lpoco attended runner landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built lpoco_bringup::attended and its example; released as lpoco-v0.28.3; review fixed log truncation, missing begin notes, a bare Enter. The device-agnostic step library of the newer decision is not started.

Considered
: A new crate; a closure per step; just/bats; xshell/dialoguer

Rejected
: See decision 2026-11-19-attended-in-bringup-library

About
: lpoco-attended

---


<a id="2026-11-19-lpoco-attended-as-its-own-crate"></a>
### lpoco-attended as its own crate

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Moved the runner into crate lpoco-attended with free functions and one Step type as orchestration asked; released lpoco-attended-v0.29.0; reviewed and fixed four defects.

Considered
: Step<'a>; keeping the bringup module

Rejected
: See decision 2026-11-19-attended-crate-free-functions

About
: lpoco-attended

---


<a id="2026-11-19-attended-first-library-steps"></a>
### attended: first library steps landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #250 (main 45d4803): lpoco-attended steps dmesg_clean (keyed dmesg-clean), check_probe (driver bound under /sys/bus/*/drivers, name validated), wait_for_phone, with examples/library.rs and 3 stand-in-phone tests in attended/tests/attended.rs (each seen failing under a mutation). Not yet: boot_once, wait_for_usb, back_to_known_good, read_dmesg (attended-step-library, values from a new device.toml [attended] table), attended-scaffold, kernel-try-cmdline.

Considered
: probe by dmesg text

Rejected
: dmesg-text probe check: review showed false passes (a line that only names the driver, deferred probe pending, failure lines naming the device); replaced by sysfs evidence

About
: lpoco-attended

---


<a id="2026-11-19-builder-attended-read-dmesg-usb"></a>
### attended library: read_dmesg and wait_for_usb

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Landed read_dmesg and wait_for_usb in lpoco-attended (lab-tools #251) after a review by the programmer subagent; fixed what it found (env var declared in the contract, empty text, error asserts, retry and id tests).

Considered
: Reading the USB bus from the phone side (devlab lsusb); chose the host's sysfs, which tells a booted gadget from a dead phone without the phone answering.

Rejected
: A [attended] table in device.toml now: orchestration asked to take values from the existing manifest tables first, so boot_once and back_to_known_good come next and read those.

About
: attended-step-library

---


<a id="2026-11-19-attended-library-boot-once-and-back-to-known"></a>
### attended library: boot_once and back_to_known_good

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Landed lab-tools #253: boot_once through devlab kernel try, back_to_known_good as a checked reboot, tested on a stand-in that cannot reboot the host; review fixes applied.

Considered
: Reading the kernel name from device.toml now: left to attended-device-values, which orchestration ordered next.

Rejected
: back_to_known_good via kernel unkeep: that only applies to a kept kernel; a one-boot try needs just a reboot into the default.

About
: attended-step-library

---


<a id="2026-11-19-attended-wait-for-usb-keyed"></a>
### attended: wait_for_usb keyed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: wait_for_usb keyed to gadget-enumerates, landed lab-tools #255, read back from main

Considered
: keying every step; only wait_for_usb matches a docs step

Rejected
: keying boot_once/dmesg steps to kernel-reaches-init/first-dmesg-mapped: they move or read, they do not prove it

About
: attended-step-library

---


<a id="2026-11-19-attended-procedure-loads-the-named-device-toml"></a>
### attended: procedure loads the named device.toml

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #260: procedure() loads and checks the named device.toml, hands devlab --device PATH; review by the programmer subagent fixed 3 points; conflict with #259 (--until/--part) resolved by keeping both.

Considered
: Sharing devlab's Device::parse for the check (derive-dont-verify): left, it needs [connection], which a procedure's dry run need not have; named in the docs instead.

Rejected
: Keys in this slice: no table holds the USB vendor:product, so adding one is its own change with a schema regeneration.

About
: attended-device-values

---


<a id="2026-11-19-lab-tools-builder-attended-log-output-and-the"></a>
### lab-tools-builder: attended log output and the device's usb_id

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #262: the attended log files what the phone said to a passing step. #264: [[host.gadget]] usb_id in device.toml and steps::wait_for_gadget reading it; a missing key ends the run (exit 2, dry run too) naming it. Both reviewed by the programmer subagent; findings on attribution, tail-not-head cut, schema regeneration and README fixed.

Considered
: A UsbId newtype in lpoco-manifest to hold the vendor:product check once (left open); resolving every key before the first step (needs an up-front declaration).

Rejected
: Keying boot_once, check_probe, read_dmesg to bring-up ids: none of docs' steps says what they prove (reference-kernel-boots and kernel-reaches-init are other things), so they stay unkeyed rather than carry a wrong id.

About
: lpoco-attended

---


<a id="2026-11-19-attended-physical-acts-and-kernels-declared"></a>
### attended: physical acts and kernels declared

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Landed lab-tools #265 (physical acts over a Bench, person by default) and #267 ([kernels] in device.toml read by boot_once and back_to_known_good); both reviewed by the programmer subagent, findings fixed.

Considered
: [boot.kernels] was the first idea; [boot] has required header fields a systemd-boot phone does not have, so a top-level [kernels]. back_to_known_good with a missing kept: stock is a valid default, so it requires the table, not kept.

Rejected
: Failing the dry run on a missing kept key (stock is a real answer); a Bench trait with a rig backend (the decision says person only now).

About
: attended-physical-steps

---


<a id="2026-11-19-attended-scaffold-lpoco-attended-new-run-check"></a>
### attended-scaffold: lpoco attended new|run|check

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built and landed the lpoco-attended binary (lab-tools #268): scaffold, run and dry-run a device repo's procedures/NAME.rs; test first (scaffold.rs), review by the programmer subagent, its findings fixed.

Considered
: Taking lpoco-attended (rank 1, already many slices) instead: its open points are small; the scaffold was the clearly specified next item. A LPOCO_ATTENDED_LIB env so the scaffold's dependency can be a checkout while working on lab-tools.

Rejected
: Hand-parsing the passed-on options (declared once with argenv instead); a separate crate for the binary (the attended crate already has the lib and the version group); trusting the codename into the template (refused unless one safe word).

About
: attended-scaffold

---


<a id="2026-11-19-lab-tools-builder-manifest-keys-for-attended"></a>
### lab-tools-builder: manifest keys for attended procedures, v0.32.0

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: manifest-attended-keys built, reviewed, landed (#270) and released (v0.32.0).

Considered
: a per-call time limit for attended calls (branch builder-attended-call-limit in lab-tools, local only)

Rejected
: Landing the call limit: review found the 600 s default can cut devlab's own boot wait (it waits up to 600 s) and process_group(0) stops Ctrl-C reaching the call; needs a per-step deadline and a signal forward first. Not requested, so parked.

About
: manifest-attended-keys

---


<a id="2026-11-19-lab-tools-builder-kernel-try-cmdline-lpoco"></a>
### lab-tools-builder: kernel try --cmdline, lpoco-attended shipped, call limit

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Landed lab-tools #272 (kernel try --cmdline, + message, remove takes -cl/-dt entries), #274 (lpoco-attended in the host family, stray word refused), #275 (lpoco-attended --call-limit SECONDS, opt-in, the call stays in the run's process group, kill of the attached tree, limit also bounds the wait for output; lpoco attended run forwards it). The parked builder-attended-call-limit branch's two review defects (600 s default could cut devlab's boot wait; own process group stopped Ctrl-C) are fixed in #275 with its three review findings (respawning child, daemon on the pipes, flag not forwarded). The lpoco-attended item stays in-progress: library steps keyed to bring-up ids, device values, unattended runner remain.

Considered
: A combined --dtb and --cmdline entry (NAME-dt-cl): refused for now, try one then the other. A process group for the limit: kept out, it cuts Ctrl-C.

Rejected
: A default call limit: devlab's own boot wait is ten minutes and more. Exit 2 for an unknown flag: argenv owns that refusal (exit 1) across the family.

About
: bringup-steps

---


<a id="2026-11-19-host-behind-the-manifest"></a>
### The host's lpoco was behind the manifest the lanes use

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: surya's attended keeper failed with the author at the phones: installed lpoco 0.24.0 refused device.toml [kernels] (surya-lab #444). Pinned the lpoco family at 0.32.1 in lab.toml (lab-machine) and prepared the host (no root commands, both keeper leases free). Queued attended-ready-on-host (rank 4).

Considered
: Telling lanes to wait for the next routine prepare; installing by hand outside lab.toml.

Rejected
: A hand install: the host drifts from lab.toml again. Waiting: the author's go window closes at 19:23.

About
: bringup-steps

---


<a id="2026-11-19-patrol-1707"></a>
### Patrol round 2026-11-19 17:07 UTC

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Read-only round. Landings (6h): docs #641-#666, lab-tools #247-#275 with releases to v0.32.1, surya-lab #417-#447, walleye-lab #501-#530, all by PR, device rows in their own bases; device-template none. devlab-watch@surya-lab active (restarted 18:05 local, a report of 14 runs landed 16:11); lab-agent active, 0 poll error/401 lines; pages build 3 of 3 success; lpoco host check: no FAIL, walleye pieces/blocks/share not measured (phone not attached). Sessions: all lane sessions moved within the last 10 min, none running and still. Workarounds: surya's two read as open backlog items, lab-tools awake.rs sxmo-autosuspend-backoff is withdrawn and already on docs item awake-not-a-workaround, no line due. Start weights: patrol 32965, phone-keeper 34439, orchestration 31177, others 25-30k. One sign filed: surya-lab backlog waits-on-landed-kernel-try-cmdline (two items wait on lab-tools kernel try --cmdline, landed in v0.32.1). Not known yet: lpoco attended lift (the installed lpoco-attended has only new|run|check; docs item attended-lift is open), per-launcher-run events and read-weight were not read this round.

Considered
: Reading each launcher's runs by list_task_runs; sessions' last activity answered the moving question instead.

About
: patrol-measures-the-start

---


<a id="2026-11-19-lab-tools-builder-check-host"></a>
### lab-tools-builder: attended check --host

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lpoco attended check --host landed (lab-tools #276): the ready check runs the installed devlab on the device.toml, naming binary, version and refusal.

Considered
: Probing lpoco as well as devlab; a --call-limit for the host call.

Rejected
: A devlab command that needs the phone: keeper status is read-only and reads the manifest. Left lpoco unprobed: devlab and lpoco ship as one family version.

About
: attended-ready-on-host

---


<a id="2026-11-19-release-assets-for-the-lpoco-family-host-side"></a>
### Release assets for the lpoco family, host side

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #278: prepare installs from release assets with sha256 check, cargo fallback on 404 only; assets.yml workflow. Reviewed by the programmer subagent; fixed 6 of its findings.

Considered
: A native HTTP client (rejected below), attestation for authenticity (left open).

Rejected
: A Rust http crate in the host: curl is stubbed in tests and already on every lab host. Falling back to cargo on a hash mismatch: it would hide a tampered asset.

About
: release-host-binaries

---


<a id="2026-11-19-host-follow-first-slice-landed"></a>
### host follow: first slice landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #280: lpoco-host follow (timer units from [follow], lease-free window, baseline check, install from assets, new host's check and plan, step back, pin landed as lab-host-follow, watchers restarted). 13 tests; review by the programmer subagent fixed six findings.

Considered
: Judging a release's root need by comparing the new host's plan with the old host's plan; refusing to follow while the host's own check fails; a landing failure rolling the programs back.

Rejected
: Treating any root command in the new plan as the release's need: a pending udev change of the declarations would block every release. Leaving new programs under an old pin when landing fails: every keeper's check would fail on it.

About
: host-follows-releases

---


<a id="2026-11-19-attended-lift-built-and-landed"></a>
### attended-lift built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lpoco attended lift in lab-tools #282, with a programmer review whose two defects were fixed.

Considered
: Matching by name only (the decision rejects it); counting a name at 3 repos before bodies (chosen: name pass first, so two agreeing plus one differing still flags).

Rejected
: Reading device-template's repo list now: its format is not in this base; --repos is explicit until it is.

About
: attended-lift

---


<a id="2026-11-19-attended-prompt-file-built-and-landed"></a>
### attended-prompt-file built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: The person backend's prompt and answer files, lab-tools #284, after a programmer review whose defects were fixed.

Considered
: An id every answer must carry (rejected as the only way: a plain echo ok > answer must work, so 'for: ID' is optional); draining typed-ahead lines always (only on a tty, so piped scripts keep working).

Rejected
: Ending the wait at the end of stdin when a limit is given: a keeper has no terminal, so that would make the file useless.

About
: attended-prompt-file

---


<a id="2026-11-19-attended-run-from-landed"></a>
### attended run --from landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #285: --from STEP and the resume hint after --until.

Considered
: Rejecting repeated step names under --from (rejected: legitimate procedures repeat check names); the hint says no --from resumes when the name repeats instead.

Rejected
: Checking --from names before the run: step names exist only as the procedure's code reaches them, so an unknown name is found at the end, after only skips.

About
: attended-run-from-step

---


<a id="2026-11-19-attended-skip-when-already-in-state"></a>
### attended skip when already in state

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #286: boot_once and back_to_known_good skip when the kernel already runs.

Considered
: Substring match of the name in uname -r (rejected after review: a wrong hit leaves the test kernel unbooted); exact version-then-name match.

Rejected
: Skipping a stock default: the phone cannot be told stock by name.

About
: attended-skip-when-in-state

---


<a id="2026-11-19-lab-tools-builder-lpoco-attended-closed"></a>
### lab-tools builder: lpoco-attended closed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Re-ran the attended crate's proof on main 10ab8d3, all pass; marked lpoco-attended done; no code change.

Considered
: Another slice of lpoco-attended: every remaining gap is another item or needs a phone.

About
: lpoco-attended

---


<a id="2026-11-19-host-clones-fresh-built-and-parked-next-item"></a>
### host-clones-fresh built and parked; next item blocked

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built lpoco-host clones [now] (lab-tools branch builder-host-clones-fresh, pushed, NOT landed, no PR): lab.toml [clones] folders (under ~) + every; user timer lpoco-host-clones.timer/.service planned and written by prepare; each clone (the folder itself or its direct subfolders with a .git dir, so worktrees are skipped) that is on main, has no tracked changes and is an ancestor of origin/main is ff-only merged; dirty, off-main, detached, diverged or fetch-failed ones are left and named; exit 0. Proof host/tests/clones.rs (6, seen failing first), cargo test/clippy/fmt clean. Programmer review not run: orchestration said HOLD (author wants a look-around and a decision first), review stopped. Orchestration asked for it inside the follow timer; I built an own timer unit via the shared timer_units helper, so folding it into follow is a small change. Next item device-toml-checked-against-host not started: it edits device-template and copies into surya-lab and google-walleye-lab (places other sessions own) and needs an lpoco-manifest binary, which the release assets do not carry yet.

Considered
: Folding clones into the follow run (needs [follow] declared and a lease-free window; the clones job must not wait on leases)

Rejected
: Landing before the hold was lifted

About
: host-clones-fresh

---


<a id="2026-11-19-release-host-binaries-closed-on-read-back"></a>
### release-host-binaries closed on read-back

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Read the releases back: all seven host binaries with sha256 attached at v0.34.1; assets.yml green on its first real runs. Marked the item done.

Considered
: Taking the next ready item instead: this one was in-progress with its proof now observable, so closing it first.

About
: release-host-binaries

---


<a id="2026-11-19-research-stale-clones"></a>
### Research: agents acting on stale shared clones

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Read the incidents off the data, the reflogs and the session transcripts; mapped every place a role reads repository state; a researcher read the world (CI, worktrees, GitOps, git-sync, fail-closed checks). Found the root: the role start's from-main brief reaches the agent as a preview in 203 of 333 starts, so 200 of 333 read the stale disk copy. Recorded research stale-clones-where-roles-read (11 sources, material research/agent-folder/2026-11-19/), decision 2026-11-19-roles-read-origin-main-not-shared-clones, docs items briefs-start-in-a-worktree, shared-clones-back-on-main, patrol-counts-shared-clone-reads, ideal-agent upstream items role-start-brief-whole, guard-refuses-stale-clone-reads, stale-worktrees-pruned; host-clones-fresh's note; stale-clones-how-it-stands; the agent-folder summary. Class: a copy read as if it were its source. Where else: the plugin cache (0.3.59 installed, 0.3.62 on main), about 90 leftover worktrees. Root: read the source, enforced at the guard.

Considered
: The follow timer as the fix; tad refusing when behind; briefs only; removing the shared clones.

Rejected
: Each, as the decision says: the timer misses detached and branched clones (both lane clones today); tad is another owner's and narrower; prose already said it.

About
: agent-folder

---


<a id="2026-11-19-manifest-check-built-and-released-device"></a>
### manifest check built and released; device-template step waits on a token and the pin

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lpoco-lab manifest check landed (#287) and released as 0.34.2; device-template CI step built and tested on a stand-in release, branch pushed, not landed

Considered
: skipping the missing secret with a warning

Rejected
: a check that passes when its token is missing is no check; and landing it red

About
: device-toml-checked-against-host

---


<a id="2026-11-19-host-clones-fresh-reviewed-fixed-landed-and"></a>
### host-clones-fresh reviewed, fixed, landed and released as 0.35.0

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Review of the branch as built found a stale-origin reading, swallowed git errors, optional locks and no timeout; fixed with tests, landed #289, released 0.35.0

Considered
: folding the job into follow (orchestration: its own timer)

Rejected
: landing as built: the stale origin/main would have read as up to date indefinitely in a clone without a fetch refspec

About
: host-clones-fresh

---


<a id="2026-11-19-device-toml-checked-against-the-newest-lpoco-lab"></a>
### device.toml checked against the newest lpoco-lab, landed in device-template

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Reworked the template step as orchestration asked (newest release, no secret), landed device-template #36, green on main

Rejected
: reading lab.toml's pin: private repo, needs an author-made token; the host follows releases and lpoco-attended check --host covers the lag

About
: device-toml-checked-against-host

---


<a id="2026-11-19-ready-is-the-go"></a>
### A keeper skipped an open go: ready is the go

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: The first UFS keeper (walleye, 19:57 UTC) worked in a fresh worktree made 15 s after the go window (#577) merged; tad q ready listed walleye-try-ufs-match as ready - which for a witness item means the go is open - but the keeper looked for a go_until field the query does not print, did not find it, and skipped; the author's go waited. Not a stale read. phone-keeper.md now says ready is the go. The query printing go_until is ideal-knowledge-base's (it ships ready.sql).

Considered
: A stale clone, as first guessed: the transcript shows a fresh worktree after the merge.

Rejected
: A new check in the keeper: the query already decides; the gap was reading it.

About
: agent-folder

---


<a id="2026-11-19-kernel-try-reports-the-host-s-usb-timeline"></a>
### kernel try reports the host's USB timeline

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built usb_timeline in lpoco-lab (lab-tools #291, v0.35.1), proof test seen failing first, programmer review fixed three bugs.

Considered
: Reading only since the try began; a bus-state probe in sysfs as tie-breaker.

Rejected
: Since-the-try window alone: a phone that froze without leaving the bus has its connect line before it and would read absent.

About
: kernel-try-usb-timeline

---


<a id="2026-11-19-host-lock-and-clones-commons"></a>
### lab-tools-builder: host lock, clones commons only

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Landed lab-tools #293 (one flock for follow now and prepare now) and #295 (clones touches only AGENTS.md places).

Considered
: Lock through a pid file with stale takeover; the programmer review found a takeover race and a lock surviving a reboot.

Rejected
: pid file with takeover: not atomic, pid reuse after reboot; flock is freed by the kernel on any death.

About
: host-follows-releases

---


<a id="2026-11-19-lab-tools-builder-follow-and-clones-services"></a>
### lab-tools-builder: follow and clones services carry --lab

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Landed lab-tools #296 (main 6f95357): both user services read the lab they were prepared from, a non-default lab.toml made absolute and quoted for systemd; proof tests seen failing first; programmer review fixes applied.

Considered
: Always writing --lab (units of existing hosts would all be rewritten once); making a relative path an error.

Rejected
: Always carrying --lab: churns every existing unit for no change in behaviour. Refusing a relative path: making it absolute at load is what a person typing --lab lab.toml means.

About
: host-follows-releases

---


<a id="2026-11-19-lab-tools-builder-follow-journal"></a>
### lab-tools-builder: follow journal

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: lab-tools #298: a follow killed mid-install is stepped back by the next run from an on-disk journal; review findings fixed.

Considered
: Restoring from the journal by the new binary's program list; a TARGET file and listing the journal instead.

Rejected
: Restoring always (it undoes a follow whose pin landed before the kill): the journal names its target and is dropped when the pin is there. In-memory only (the old way): a kill loses it.

About
: host-follows-releases

---


<a id="2026-11-19-step-claims-named-in-briefs"></a>
### Step claims named in the briefs; two upstream-readiness steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Added generic bring-up steps display-any-order (display comes up at boot by deferred probe, modules autoloaded, no ordering list) and storage-full-speed (the SoC's top UFS gear and lanes, or eMMC HS400), with hard edges after panel-lit and storage-readonly. Step status was not kept current (walleye last claimed 11-18, though display, PMIC and UFS proofs ran today): the lane bases have ikb step and docs feeds their steps table, but no brief said to claim a step when a proof ran. phone-keeper.md and builder.md now say so.

Considered
: Proofs on existing steps instead of new steps; a query of proofs run but not claimed.

Rejected
: New steps' text in a lane's base: they hold for any phone, so they are docs' catalogue.

About
: bringup-steps

---


<a id="2026-11-19-the-bring-up-graph-page-drawn-from-the-rows"></a>
### The bring-up graph page, drawn from the rows, scaled to 1500 steps

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: docs/graph/bringup.json (stages, steps, edges, devices, claims) written by render-pages.sh and checked whole against the rows by test-bringup-pages.sh; docs/graph.html + graph/graph.js: Cytoscape.js + dagre LR, a tab per device from the devices table plus generic (hash-linked), goal picker, click to read and fold, legend; then the scaling the author asked for: folded by stage group, show more, search revealing the chain to the goal, open-only filter, layout of the visible part only, a refusal past 500 nodes; bin/graph-fixture.sh 1500 and the measured times. PRs 706, 707 and this one; deployed page looked at on desktop and phone width.

Considered
: Compound parent nodes for the stage groups: cytoscape-dagre does not lay out compounds, so groups are summary nodes. ELK in a worker for a full 1500-step view: not built, dagre needs 17-26 s there.

Rejected
: A full-expansion view at 1500 with dagre: 26 s. Reading the guide as HTML: all text goes through textContent.

About
: bringup-graph-page

---


<a id="2026-11-19-the-bring-up-graph-page-short-labels-the-whole"></a>
### The bring-up graph page: short labels, the whole title on hover

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: graph.js: node labels cut at a word to 28 characters (stage names to 20) with an ellipsis; the whole title, with the status on the tab's device, in a tooltip on hover and in the panel as before.

Considered
: A minimum zoom and a fit to the first rank so labels are never under 11 px: built, then dropped at the author's word (the mouse wheel zooms).

Rejected
: Bigger fonts: they widen every node.

About
: bringup-graph-page

---


<a id="2026-11-19-lab-tools-builder-attended-step-groups"></a>
### lab-tools-builder: attended step groups

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built attended-step-groups (lab-tools #300): named groups, way backs, nested dry run, --from, library groups phone_ready and leave_known_good. Review by programmer found panic and exit-2 paths skipping way backs; fixed.

Considered
: Way back on success too (pytest fixtures): not done, the run's end is explicit. Library gate step in phone_ready: not done, the gate is the device's own.

Rejected
: Taking lpoco-layer-pack, the query's first row only because it was left in-progress; orchestration confirmed attended-step-groups.

About
: attended-step-groups

---


<a id="2026-11-19-lab-tools-builder-attended-way-back-settled"></a>
### lab-tools-builder: a finished group's way back settled

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: Built attended-way-back-settled (lab-tools #302): Group::settling(), leave_known_good settling, nested and failing cases tested; review fixed depth-vs-identity.

Considered
: Testing the real leave_known_good with a stand-in phone: cannot, the phone never goes down; wiring is pinned by the dry-run line.

Rejected
: Taking lpoco-layer-pack or others: the first lab-tools row was this item.

About
: attended-way-back-settled

---


<a id="2026-11-19-bringup-graph-in-the-face"></a>
### The bring-up graph moved into the face, as a tab of the steps page

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: The author chose to change the engine: ocoeco-engine may ship JavaScript and data for views that need it (engine #65: a view of kind embed and a CSS-only strip of tabs; #66: an in-window full screen where the browser has none). Here: face/lens.toml gives the steps view a Graph tab (script face/graph/graph.js and data face/graph/bringup.json, pinned libraries named in the lens; bin/face-data hands them to the engine), graph.js builds its own controls inside the container with the site's classes and gets a full screen button and a hide/show details button, docs/graph.html redirects, the tests read the new places; the decision 2026-11-19-bringup-graph-cytoscape-dagre names the tab, not the standalone page.

Considered
: How Hugo, Astro and mdBook embed an interactive island (research interactive-islands-in-static-generators): a readable container with data-* attributes, a plain script tag, a hidden island waits until shown.

Rejected
: A script-only tab strip; a second hard-coded page in the engine; reopening the details panel on every click (the author: opening it is manual).

About
: bringup-steps

---


<a id="2026-11-20-patrol-round-0009"></a>
### patrol round 2026-11-20 00:09

Project
: linux-phone-oco/docs

Entry date
: 2026-11-19

Done
: Measured read-only: landings in 5 repos (all through PRs); devlab-watch@surya-lab active, no repeating error; retired lab-agent still active, 0 poll error/401 lines in 6h; pages.yml last 3 runs success; lpoco host check no FAIL (walleye lines not measured; oco-work pin not known yet). Phones: surya lane paused with no go window, walleye on Android - silence expected. Launcher runs ended with summaries, lab-tools builder running and moving. Filed 1 sign: surya-lab waits-on-landed-usb-timeline (surya-host-usb-timeline waits on a lab-tools item landed in v0.35.1; surya-lab #465). Report only: awake.rs WORKAROUND sxmo-autosuspend-backoff has no upstream item, covered by open docs item awake-not-a-workaround; 8 of 17 shared clones off main or behind (docs 21, walleye 17, lab-tools 6). Not measured yet: start-weight and read-weight, lift (needs device repos' procedures/steps).

Considered
: A sign per behind clone; left to the report.

Rejected
: Filing the awake.rs workaround again: awake-not-a-workaround is open.

---


<a id="2026-11-19-phone-reached-by-its-declared-transport-slice-1"></a>
### Phone reached by its declared transport, slice 1

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: manifest transport/login, Phone over telnet and adb, suite not applicable without a login; landed lab-tools #304

Considered
: a telnet client binary (banner noise on stdout) vs raw TCP with run markers

Rejected
: using the telnet binary: prints Trying/Connected lines and no exit status; faking a login on no-login phones (decision says never)

About
: phone-declared-transport

---


<a id="2026-11-19-eof-on-stdin-is-no-answer"></a>
### EOF on stdin is no answer

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-19

Done
: attended prompts wait on the answer file 300 s by default with no terminal; lab-tools #306, release 0.38.1

Rejected
: waiting forever with no terminal: a keeper nobody answers would hang

About
: attended-eof-is-no-answer

---


<a id="2026-11-20-phone-reached-by-its-declared-transport-slice-2"></a>
### Phone reached by its declared transport, slice 2

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-20

Done
: boot_once by fastboot boot from memory ([kernels] boot = fastboot), gadget wait by usb_id, way back always reboots under it; landed lab-tools #308

Considered
: boot kind in [boot] (it describes the image) vs [kernels] (how kernels boot); refusing kept under fastboot

Rejected
: refusing kept under fastboot: walleye's real manifest has it; matching the gadget by serial now: no fake of it in the tests yet, left open

About
: phone-declared-transport

---


<a id="2026-11-20-phone-reached-by-its-declared-transport-slice-3"></a>
### Phone reached by its declared transport, slice 3

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-20

Done
: boot_once checks the declared image sha256 and matches the gadget by serial; landed lab-tools #310, released v0.39.1

Considered
: serial match in wait_for_usb too (it would break every device with no serial file); hashing in one read vs chunks

Rejected
: changing wait_for_usb/wait_for_gadget: other callers rely on vendor:product alone; lowercasing the serial: a declared serial is compared as written (devlab's rule too)

About
: phone-declared-transport

---


<a id="2026-11-20-orchestration-pause"></a>
### Orchestration at a stable pause

Project
: linux-phone-oco/docs

Entry date
: 2026-11-20

Done
: The author: "lets wrap it up gently for now. let everything open in work complete gently to a stable pause point". Landed today on the orchestration side: lpoco-attended from runner to scaffold, device values, physical steps, step groups and their way-back settling, the EOF fix (lpoco up to v0.39.1); the host conveyor (release binaries, lpoco host follow and clones timers, live; land with land-regen); briefs start in fresh worktrees, claim steps, ready-is-the-go, large outputs on disk; the bring-up graph as the Table | Graph tab (ocoeco-engine #65/#66); decisions on chip knowledge, procedures (small steps, one shape, named groups, values from the named device, reflect-and-lift, physical acts), phone transport, stale clones. At the pause: no builder or subagent of orchestration runs; nothing parked; every orchestration worktree removed; docs #465 and #596 closed as already on main; docs release 0.19.0 landed. Left open for the resume: docs #557 (dependabot actions/cache 4 to 6, a CI change). Host: lpoco 0.39.x by the follow timer when both phones are free; follow and clones timers keep running (they act only on a free lease, and clones only fast-forwards clean commons clones).

Considered
: Stopping the host timers for the pause: they change nothing while a keeper holds a phone and keep the host and the shared clones current, so a resume starts fresh.

Rejected
: Leaving the two stale record PRs open: they would read as unfinished work at the resume.

About
: agent-folder

---


<a id="2026-11-21-transport-slices-4-5"></a>
### Declared transport: no-login suite, fastboot from Android

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-20

Done
: Slice 4 (lab-tools #312): suite-based commands say not applicable on login = none. Slice 5 (#314, v0.39.2): boot_once puts a phone not in fastboot there with reboot bootloader over the declared transport. Both reviewed by the programmer; tests seen failing first. Flash/provision examined: flash has no login; provision is postmarketOS-specific.

Considered
: A unified guard in Phone vs a helper in suite (helper: the phone is still reachable, only the suite is absent); failing early on the reboot's transport error (no: the connection dropping is the normal result).

Rejected
: Rebooting on any devlab fastboot state error (review: a guess reboots a phone); returning Ok from MCP action tools when the suite did not run (reads as a pass).

About
: phone-declared-transport

---


<a id="2026-11-21-connection-login-key"></a>
### login = key for an ssh phone

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-20

Done
: [connection] login = key with an absolute identity path: phone, test, health and suite go over ssh -i PATH -o IdentitiesOnly=yes -o BatchMode=yes, no password; missing, non-file or group/world-readable identity refused naming the path; manifest refuses key without identity, identity without key, key on telnet/adb; root over a key is the login itself for user root, else sudo -n. Landed lab-tools #316, released v0.40.0 (#315); read back from main. Tests use a throwaway file in a temp dir, no real key made or touched.

Considered
: an enum Login::Key { identity } (makes key-without-identity unrepresentable; changes the schema, a follow-up); expanding ~ in identity

Rejected
: reading the key through sshpass -f or ssh-agent: -i with IdentitiesOnly names the one key and BatchMode never asks; ~ expansion: the path is declared absolute so a refusal names what was written

About
: connection-login-key

---


<a id="2026-11-21-boot-once-pre-boot-gates"></a>
### boot_once pre_boot gates

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-20

Done
: [kernels] pre_boot = ["CMD ARG", ...] for a fastboot boot: boot_once runs each gate first, in order, as argv (split on spaces, no shell) in the device folder, before the checksum and before any reboot to the bootloader; the first non-zero exit stops the boot naming the gate and its output; the dry run lists the gates and runs none; no pre_boot changes nothing; pre_boot without boot = fastboot or a blank gate is refused. Landed lab-tools #317, released v0.41.0 (#318), read back from main. Also made the transport test helper tolerate a closed stdin pipe (a flaky CI failure).

Considered
: gates as arrays of argv (no quoting problem; the item's proof says strings); a Gate type parsed once at the edge (follow-up); a timeout per gate (follow-up)

Rejected
: running the gates through sh -c: the item asks argv and a shell string invites splicing; gates after the checksum or the reboot to bootloader: a refused gate must leave the phone untouched

About
: boot-once-pre-boot-gates

---


<a id="2026-11-21-follow-judges-fail-lines-only"></a>
### follow judges FAIL lines only

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-21

Done
: lab-tools #319 and release v0.41.1: lpoco-host follow judges the host check by FAIL lines; not measured is not known yet, never failing (practice 12); the wait message names the FAIL lines. Tests seen failing first; review anchored the FAIL match.

Considered
: judging by exit status alone, as before; dropping the exit and judging only lines

Rejected
: exit status alone: an older installed host exits 1 on not measured and held 0.39.1-0.41.0; lines alone: an error exit (2) with no FAIL line would pass

---


<a id="2026-11-21-lab-tools-builder-follow-window-keeper-release"></a>
### lab-tools-builder: follow window, keeper release by name

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-21

Done
: Landed the [follow] window (#321) and keeper release by name from any folder (#323); released v0.42.0, release assets read back from the releases list.

Considered
: Release by name through lab.toml's devices, or the lease's own record: scanning the state folders needs neither.

Rejected
: A typed Window in the lab.toml schema now (parse once at the edge): a later cleanup, the slice stayed small; checking the window again after the baseline check: a run that began inside finishes.

About
: host-follows-releases

---


<a id="2026-11-21-lab-tools-builder-keeper-release-hardened-follow"></a>
### lab-tools builder: keeper release hardened, follow drift parked

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-21

Done
: Landed keeper release hardening (lab-tools #324, v0.42.1) with a programmer review; built the follow installed-vs-newest end and parked it on a pushed branch when orchestration redirected the run.

Considered
: A flock on the lease for the take/release race: a design change beyond this item; a tombstone rename covers the common interleaving.

Rejected
: Landing the follow change too: orchestration said hold the rest.

About
: keeper-release-hardening

---


<a id="2026-11-21-lab-tools-builder-follow-installed"></a>
### lab-tools builder: follow judges the installed lpoco

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-21

Done
: Un-parked and landed the follow installed-vs-newest end (lab-tools #326, v0.42.2) after a programmer review; added the kill-mid-reinstall, window/keeper-wait and unreadable-version tests.

Considered
: Reading every family program for drift: derive from tools_for found, but ok() would downgrade a newer program; left as a noted limit.

Rejected
: A silent up-to-date for an unreadable version: it repeats the lie the change fixes.

About
: host-follows-releases

---


<a id="2026-11-22-orchestration-pause-for-structure-review"></a>
### Orchestration paused for the structure review

Project
: linux-phone-oco/docs

Entry date
: 2026-11-22

Done
: At the Top Coordinator's word for the author's planned structure review (a steward reorganises repos, the kernel branch layout and the briefs). Since the walleye-only resume: lab-tools v0.39.2-v0.42.2 for walleye's stage 1 (no-login not applicable, fastboot entry over the transport, login = key, pre_boot gates, follow judges FAIL lines, keeper release from anywhere and its hardening after review, follow reinstalls on drift); host lpoco 0.42.0 installed by the follow timer itself (lab-machine #88). At the pause: no builder or subagent of orchestration runs; nothing parked; no worktree left; docs release 0.20.0 (#736) landed; device-template #31 closed as superseded. Open for the resume: docs #557 (dependabot actions/cache 4 to 6).

Considered
: Stopping the host follow and clones timers: they act only when both keeper leases are free and only fast-forward clean commons clones, so they keep the host and clones current through the review.

Rejected
: Landing the dependabot CI bump at the pause: a CI change belongs to a working session that watches it.

About
: agent-folder

---


<a id="2026-11-23-structure-review-decided"></a>
### Structure review: what is, how others do it, the rules decided

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Steward (new role, one-off review asked by the author on 2026-11-22, all lanes paused): six roles' reflections gathered (walleye, surya, orchestration, upstreams, ideal-agent, ikb), every repository and the kernel trees read from origin/main, an outside look-around (linux-next, b4, qcom-next, Linaro automerge, phone ports, KernelCI, ARCHITECTURE.md, FHS, kramdown-rfc). Recorded: concept self-explaining-structure, research structure-review-what-is and structure-review-look-around (material research/self-explaining-structure/2026-11-23/), 11 sources, 8 decisions 2026-11-23-structure-*, and MAP.md - the project on one screen. Nothing moved yet: moves wait for the Top Coordinator's 'all lanes paused'.

Considered
: Sending the design to every role for objections before applying (done in parallel with recording; decisions are amended if one holds).

Rejected
: Moving files before the pause line (a lane could be writing them).

About
: structure-review

---


<a id="2026-11-23-structure-decisions-amended"></a>
### Structure decisions amended by the roles' objections

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Five of the eight decisions (lab-machine-homes, kernel-topics-and-integration, rendered-pages-not-committed, go-is-its-own-record, checks-refuse-wrong-homes) re-recorded the same day, before any was carried out, with the objections of orchestration, ideal-agent, upstreams, walleye and surya; MAP.md, upstream/README.md and the material's design.md follow. Replaced by id because ikb's decision record has no --amends yet.

Considered
: New decisions superseding the morning's (AGENTS.md's rule): ikb decision has no --supersedes or --amends option here.

Rejected
: Leaving the first wording (it would bind a keeper per item and a b4 dependency the roles showed wrong).

About
: structure-review

---


<a id="2026-11-23-structure-applied-branches-and-root"></a>
### Branches cleared and the lab machine's root cleared

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Branches on the author's go: 11 deleted, 48 archive/ tags then deleted, 9 kept, auto-delete on in all five repositories, read back from GitHub. The first count (2,138) was wrong - unpruned remote-tracking names - and is corrected in research structure-review-what-is and decision 2026-11-23-structure-branch-names. Root of ~/Projects/linux-phone-oco: worktrees, logs and upstream-queue out; now it holds the eight clones only.

Considered
: Deleting branches by API call each (GitHub's budget): one git push per repository instead.

Rejected
: Archiving the oco-data branches (ocoeco writes them) and walleye-wdt-pon-bites-procedure (an open item names it).

About
: structure-review

---


<a id="2026-11-23-rhizoid-assemble-tried"></a>
### rhizoid assemble v0.1.1 tried on a toy repository: the flow works; three refinements sent

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Steward's ergonomics check on a toy repo (base tag, two clean topics, two conflicting): a clean list tags int/toy/good/v1.0/N with base and every branch's sha, for and state in the message; a conflict exits 1 naming both branches and the path, and tags nothing; a wip/ branch in a list is refused; --reproduces names the paths that differ. Refinements sent to the rhizoid coordinator: (1) each run leaves a locked worktree (1.8 GB per kernel tree), which prune skips - say when one ends; (2) an unchanged list gets a new tag each run (four tags for one recipe) - reuse the tag whose recipe is equal; (3) tested_commit accepts 'HEAD' - resolve or refuse a name that is not a commit. Decision 2026-11-23-structure-kernel-topics-and-integration: test kernels are tags only.

Considered
: Moving an int/ branch to the newest tag (rhizoid's question).

Rejected
: Keeping int/ branches: nobody reads them; images name tags.

About
: structure-review

---


<a id="2026-11-23-rhizoid-v020-checked"></a>
### rhizoid v0.2.0 checked: the kernel flow is ready for the lanes' builders

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Steward's second ergonomics check on a toy repository. The three refinements hold: tested_commit HEAD is refused with the reason; an unchanged list prints its existing tag (unchanged=yes); --done TAG removes the tag's worktree; a conflict exits 1 naming both branches and the path, tags nothing, and leaves its worktree unlocked at the conflict. rhizoid status over an integration edge names a branch outside the scheme (a hand-made int/ branch), a tag shaped like an assembled one but without a recipe (made by hand), each topic's base against the newest release, each assembled tag's recipe read back, and a worktree left at a conflict with how to end it. The tag template and branch patterns now live in the lab's list file (rhizoid stays general; --lists is required). Left for the real check: a lab's first list reproducing an existing image byte for byte.

Considered
: Asking --done to take a conflicted worktree too: status already says how to end it.

Rejected
: Holding the lanes for more toy checks: the next evidence is a real image.

About
: structure-review

---


<a id="2026-11-23-rhizoid-flow-walked-for-walleye"></a>
### The kernel flow walked for walleye and surya: walleye may resume

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Steward, on the Top Coordinator's ask, walked walleye's path on rhizoid v0.2.0 against the disk. Walleye may resume: its first items (init-handover diagnose, stage 1 rerun) don't need the new kernel flow. Found: the kernel clone (~/Projects/surya-audio/linux) is shallow at v7.3; topic/ufs-match-android and topic/walleye-drv2624 exist only on the lab machine; audio-adsp-q6, fuel-gauge-rfc and the panel are .patch files; only 4 upstream-item rows exist, none for 6 walleye series, so the wrapper would refuse them; the build dirties the worktree (dt copy, Makefile line), so --done needs --force after the image is recorded; int/ tags are local only. surya's running kernel 29d92793b is 9 linear commits on origin/v7.2: it splits into about five topics and --reproduces will prove the split. To perfect beside the phone work: upstream-item rows (upstreams), series to topic branches with --reproduces until equal (lane builders), the lab-tools wrapper pushing int/ tags and ending worktrees, --fetch tried on a shallow clone (rhizoid). Note: steward-to-top-rhizoid-check.md.

Considered
: Holding walleye until the kernel lists exist.

Rejected
: Holding it: its next items run on the kernel already built; the move is parallel work.

About
: structure-review

---


<a id="2026-11-23-lpoco-bringup-kernel-assemble-and-publish-landed"></a>
### lpoco-bringup kernel assemble and publish landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: kernel assemble: the record checks of check-fork-tags.sh (topic with an upstream-item row, subject tags agree with tad q carried), then rhizoid assemble --json, its conflict report printed and exit 1; kernel publish: push the int/ tag and end rhizoid's worktree only once an image's kernel_tag names it. manifest [images.X] kernel_tag (int/ tags only). Lab-tools #330, read back from main.

Considered
: Doing the merge loop here: no, rhizoid owns it (decision 2026-11-23-structure-git-flows-run-on-rhizoid). Moving the entry plumbing in main.rs into kernel.rs: review's debt note, left.

Rejected
: Pushing the tag at assemble time: every try would then be public; an image names it first. Exit 2 for a conflict: the report names the two topics, so it is a refusal, exit 1.

About
: kernel-assemble-from-topics

---


<a id="2026-11-23-host-installs-a-release-binary-at-its-pin"></a>
### Host installs a release binary at its pin

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lpoco-host [tools.NAME] repository/tag/asset form: fetch asset and .sha256 from LPOCO_GITHUB (GitHub default), install only on hash match, stamp the tag, no cargo. Test first (failing), programmer review fixed: tag/asset escaping the URL, family names, untested validation and missing .sha256. Landed #331, released v0.44.0.

Considered
: Reusing LPOCO_RELEASE_BASE (it is lab-tools' own tag folder, not a repository's); a cargo fallback; a typed no-fallback instead of an empty list (left as a ratchet note).

Rejected
: Building rhizoid with cargo on the lab machine: the rhizoid coordinator asked for release binaries; hash is from the same release so it guards damage, not a replaced release (hash pinned in lab.toml is a follow-up).

About
: host-installs-cargo-tool-at-pin

---


<a id="2026-11-23-follow-holds-every-phone-s-lease-while-it"></a>
### follow holds every phone's lease while it installs

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #333/v0.44.1: lpoco host follow takes every phone's keeper lease for the whole install and gives it back on any exit; lease made whole and moved in; live lease never taken; real errors not waits; programmer review fixed 4 findings; 6 tests + unit tests.

Considered
: Calling devlab keeper take (a second program, a version skew during the very install that replaces it); renewing the lease during land_pin.

Rejected
: Keeping the old 'keeper came' recheck: it sees follow's own lease. Renewing: left open, follow rarely exceeds 90 min.

About
: host-follows-releases

---


<a id="2026-11-23-boot-img-trigger-per-base-landed-lab-tools-335"></a>
### boot.img trigger per base landed (lab-tools #335)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Built bootimg-trigger-per-base: generated boot image script plus kernel-install plugin / libalpm hook per base; proof in containers on Fedora (real kernel-install) and Arch (real pacman -U), Debian by hand. Review by programmer fixed: loud failure without initrd or entry dir, one trap, alpm loop skips a kernel without dtb, values that start with - or are empty refused.

Considered
: A plugin writing into KERNEL_INSTALL_STAGING_AREA (the review's advice): the real kernel-install run showed 90-loaderentry has already consumed it, so the image goes into the entry dir.

Rejected
: A cmdline escape for single quotes: refused instead, as deviceinfo does, so both files take one rule. Debian via qcom-phone-utils as the only path: kept as the alternative, the plugin is the one script for every base.

About
: bootimg-trigger-per-base

---


<a id="2026-11-23-bootimg-debian-real-install"></a>
### boot.img trigger: Debian through a real dpkg -i

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #339 (eba9fca): Debian container test installs a fake linux-image with dpkg -i (postinst runs /etc/kernel/postinst.d, systemd-boot bridge to kernel-install); seen failing (no initrd), plugin now finds Debian's initrd.img-VERSION; programmer review applied (exact name, not a glob; header says what is not proved).

Considered
: qcom-phone-utils on Debian instead of a plugin (not needed: the bridge works)

Rejected
: stubbing the initrd by hand in the test: the real initramfs-tools output is the stronger proof

About
: bootimg-trigger-per-base

---


<a id="2026-11-23-rhizoid-v032-checked"></a>
### rhizoid v0.3.2 checked; MAP.md and briefs name it

Project
: linux-phone-oco/docs

Entry date
: 2026-11-23

Done
: Checked rhizoid v0.3.2 (released binary, sha256 OK) against rhizoid.md (#776). bump lists all 11 pins of the graph in one place and reads well; 3 tool pins are behind (lpoco-attended in surya-lab 0.34.1 and google-walleye-lab 0.41.0, lpoco in lab-machine 0.44.2; latest 0.44.3) with no bump run yet. status: 54 checks, 17 drift - the 13 moved-by-hand lines are idealkb slice ones (records/*.sql, tables.toml's idealkb part) standing in every base, while follow calls the same files the base's own; topic/pmic-wdt-next-prep has no release under it. follow laid idealkb 0.25.0 into a copy of device-template exactly as follow.sh did (same lines, exit 0, equal trees). refresh names grenudi/linux a cutting (integration) and grenudi/sxmo-utils still a fork edge. lab-tools' kernel assemble/publish exist (lpoco 0.44.2); the host runs rhizoid 0.3.1 with no [[tool]] edge. bump now and cut tags not run on a toy (outward, covered by rhizoid's tests). MAP.md and the builder, phone-keeper, orchestration, walleye-coordinator and patrol briefs now name the rhizoid jobs (branch steward/rhizoid-v032-map, sent to orchestration who owns the briefs). Sign: walleye-kernel-series-to-topics sat at rank 7 because the steward's 2026-11-23 verdict said it did not block the phone work, MAP.md let a lab build 'as its build/ says' until it had a list with no item named, and builder.md named no kernel flow (only phone-keeper.md did).

Considered
: Landing the briefs myself, as the Top asked

Rejected
: Landing in docs' briefs: AGENTS.md makes them orchestration's; the branch is sent to it instead

About
: self-explaining-structure

---


<a id="2026-11-23-follow-rate-limit-of-every"></a>
### follow rate limit of every

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #340 (main 2bb7d99): a failed follow of a release stamps ~/.cache/lpoco-host/follow/tried (RELEASE START-SECOND); follow now waits for that release until every (less 60 s, systemd's AccuracySec) has passed since that run began; another release is tried at once; a landed follow deletes the stamp; no [follow] table, no limit. valid_every now accepts only units every_seconds reads (s, min, h, d, w). Proof: host/tests/follow.rs a_release_that_failed_is_not_tried_again_before_every_has_passed and a_newer_release_than_the_one_that_failed_is_tried_at_once_and_a_follow_that_lands_forgets (both seen failing first), a_release_that_failed_is_tried_again_once_every_has_passed, without_a_follow_table_there_is_no_every_and_so_no_rate_limit, unit follow::tests::an_interval_in_seconds_and_what_a_failed_try_still_waits. Review (programmer) fixed: a timer run held by its own stamp (slack), a stamp from a clock ahead holding for days, valid_every accepting units that silently turned the limit off, a swallowed write error. Not covered: no live systemd timer; stamp written non-atomically; a killed follow and failures before the install leave no stamp. Open on the item: cargo fallback. The release PR was not yet there when land --release ran.

Considered
: A back-off growing with each failure (kept for later, no failure history is kept).

Rejected
: Counting from the end of the failed run: the timer beat is from the start, so it would hold every timer run. A limit on every follow run, not only after a failure: an up-to-date check is cheap and a manual run should answer.

About
: host-follows-releases

---


<a id="2026-11-23-attended-release-built-not-landed"></a>
### attended releases when it changes: built, not landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Proof tests written and seen failing, then green: release_family.rs a_release_moves_lpoco_attended_only_when_attended_changed (release-plz fixture), dispatch.rs lpoco_attended_runs_at_its_own_version; release-plz.toml takes lpoco-attended and lpoco-manifest out of version_group lpoco; lpoco dispatcher OWN_VERSION skips the family check for attended. Branch builder/attended-release (lab-tools worktree, commit b68900f), NOT landed.

Considered
: release-plz bumps a package whose path dependency was released, so attended alone out of the group still moved at every family release because lpoco-manifest is in the group; taking manifest out too stops that.

Rejected
: Landing as is: the programmer review found (1) manifest out of the group skews the family version - a manifest-only change bumps only its dependents (bringup, lab, layer, host), not lpoco/health/tone/ffs-acm, so lpoco NAME refuses mixed versions; (2) lpoco-host FAMILY (host/src/lib.rs) and assets.yml still expect lpoco-attended-v<family version>. Manifest kept in the group: attended then moves with every release, which is the fault.

About
: attended-releases-when-it-changes

---


<a id="2026-11-23-attended-release-landed"></a>
### lpoco-attended tagged only when it changes: landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #342 (0f44973): lpoco-attended out of version_group, naming lpoco-manifest by its git tag (release-plz config reference has no setting against dependent bumps, so orchestration's option a); dispatcher and lpoco list take attended at its own version; lpoco-host FAMILY and assets.yml no longer carry it. Proofs: release_family a_release_moves_lpoco_attended_only_when_attended_changed (fixture with a file:// git dependency), lpoco_attended_names_lpoco_manifest_by_tag_not_by_path, dispatch tests; two programmer reviews.

Considered
: manifest out of the family too (skews versions); a hard link of lpoco for the dispatch tests (a copy raced: text file busy).

Rejected
: Path dependency kept (moves attended every release); manifest tag follow-up: nothing checks the pinned tag against new manifest keys (rhizoid bump moves it).

About
: attended-releases-when-it-changes

---


<a id="2026-11-23-manifest-releases-when-it-changes"></a>
### lpoco-manifest is tagged only when manifest/ changes

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Wrote the proof first (a release-plz fixture: a change outside the library leaves its version, a change in it moves the family together; seen failing), then took lpoco-manifest out of version_group in release-plz.toml (lab-tools #344). Review by the programmer found the fixture's second half passed whatever happened (the first change was still in history): fixed with a reset. lpoco-manifest ships a binary (lpoco manifest schema), so the dispatcher's OWN_VERSION now lists it too, with a dispatch test.

Considered
: Family members keep lpoco-manifest in changelog_include so a member moved only by a manifest release still gets an entry; the fixture asserts only the Cargo.toml version, because release-plz update does not tag.

Rejected
: A 'move only when needed' gate at each follower (the Rhizoid lane's reason: it judges every tag everywhere and an old pin stands behind for good).

About
: manifest-releases-when-it-changes

---


<a id="2026-11-23-follow-cargo-fallback-pinned"></a>
### follow's cargo fallback is pinned by a test

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #346 (main ac5f6a5): host/tests/follow.rs a_release_without_its_binaries_is_built_with_cargo - a listed release whose assets 404 is built with cargo install at its tag. It passed on its first run (the fallback came with prepare, #278), so it was not seen failing; the review confirmed it would fail without the fallback but I did not run it so. The last open end of the item; item marked done. Not covered: the cargo-built binary being the one checked and pinned (the cargo stub installs nothing); the lease is not renewed past 90 min; a pin ahead of the newest release with no asset retries every timer run.

Considered
: A stub that installs a host, to prove 'still checked and pinned': kept for later.

Rejected
: Treating 'cargo fallback' as a new feature: the decision rejects compiling from the timer as the normal path; the fallback only runs when no asset exists.

About
: host-follows-releases

---


<a id="2026-11-23-follow-installs-moved-tool-pins"></a>
### follow installs moved tool pins

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Built follow_tools in lpoco-host (lab-tools #348): moved [tools.*] installed under the leases, checked, stepped back. Review by programmer caught that the baseline check fails on the very tool being moved: fixed by judge_check_without.

Considered
: A staged lab.toml with the moved pins set to the installed ones, as the family path does

Rejected
: Staged lab.toml: needs rewriting each tool kind's lines (release tag, script rev); dropping the tool's own FAIL line is one pure function

About
: host-installs-moved-tool-pins

---


<a id="2026-11-23-transport-item-closed-on-its-proof"></a>
### Transport item closed on its proof

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Ran cargo test --workspace on lab-tools main 9833e04 (v0.44.8): all pass, so phone-declared-transport is done; the real-phone leftovers are the new item transport-real-phone-run.

Considered
: Building Phone::at addr for telnet/adb now

Rejected
: More host-side slices: they would prove nothing the phone has not said; the gaps need a real device run.

About
: phone-declared-transport

---


<a id="2026-11-23-kernel-assemble-reproduces"></a>
### kernel assemble: --reproduces and archive/ branches

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #351: --reproduces passed through with its verdict printed; archive/NAME branches taken, judged by commit subjects.

Considered
: Deriving the item from archive/NAME: the real branch archive/pmic-wdt-e123d3bff does not carry the item id (pmic-wdt-wake-in-suspend), so the subjects name it. Walleye's topics.toml says archive/ITEM while the code treats NAME as free text: vocabulary to align.

Rejected
: Passing a missing verdict as a pass (review finding): an old rhizoid that ignores the flag would look proven equal; now exit 2.

About
: kernel-assemble-reproduces-and-names

---


<a id="2026-11-23-attended-at-lpoco-manifest-0-44-5-gate-passes"></a>
### attended at lpoco-manifest 0.44.5: gate passes, failure not reproduced

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Ran the timer's gate in a fresh worktree on main at 0.44.4 and 0.44.5, under load, in the timer's env and with cold caches: all pass (69 attended tests). No change to lab-tools.

Considered
: A flaky test or a network race on the just-published tag; a stale host lpoco-attended on PATH (the suite passes with and without it).

Rejected
: Editing attended or its pin by hand: nothing fails, and the timer's next run lands the bump.

About
: attended-on-manifest-0-44-5

---


<a id="2026-11-23-lab-tools-builder-tool-timers"></a>
### lpoco host: user timers a tool ships

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: host-declares-tool-timers built and landed (lab-tools #353): timers/env_file/env on a release pin, units fetched from the tag, private env file, plan drift, review by the programmer subagent fixed 6 findings (plan printed env values, loose mode, no restart, scratch name, env quoting, label).

Considered
: Plan stays offline with a stored hash of what prepare wrote; a hash compare via systemd is-enabled.

Rejected
: Stored copy/hash of the written units: a second state to drift; fetching the tag's text at plan is the truth, and plan says 'not measured' when it cannot fetch.

About
: host-declares-tool-timers

---


<a id="2026-11-23-host-only-tools-skip-the-lease-window"></a>
### Host-only tools skip the lease window

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: follow_tools (lpoco host follow, moved [tools.NAME] pins) no longer waits for or takes any phone lease; moved_tools also skips the old names devlab and tone. README and no-now message updated. lab-tools #355.

Considered
: Keeping the [follow] window for tools (kept: the author's declared setting). Refusing family names for Script tools in manifest validation (reviewer's finding; not done, noted open).

Rejected
: A per-tool 'drives_phone' flag: nothing needs it while the family is the only phone-driving set, and the filter already excludes it.

About
: host-only-tools-skip-the-lease-window

---


<a id="2026-11-23-restart2-and-boot-to-bootloader-landed-attended"></a>
### restart2 and [boot.to_bootloader] landed; attended step waits for the manifest release

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #358: manifest [boot.to_bootloader] with validation and schema, restart2 helper bin in ffs-acm, tests seen failing first, reviewed by the programmer subagent (two tests that could not fail and an unconfined 'to' fixed).

Considered
: A new family crate lpoco-restart2 (needs release-plz changelog_include in every member); a second bin in ffs-acm needs none. Using the helper through a pushed file declared in device.toml, as walleye does.

Rejected
: Editing lpoco-attended's manifest pin by hand (a pin is moved by its mover); landing the attended step against a path manifest (it would not build from the released tag).

About
: linux-to-bootloader-by-restart2

---


<a id="2026-11-23-into-fastboot-sends-the-declared-restart2-helper"></a>
### into_fastboot sends the declared RESTART2 helper

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Moved attended's lpoco-manifest pin to 0.45.0 with rhizoid bump (#360); the into_fastboot step now pushes and runs [boot.to_bootloader] (#361), tests seen failing first, programmer review read.

Considered
: Refusing at step-making (so a dry run refuses) rather than at run time: a helper is only needed when the phone is not in fastboot.

Rejected
: Falling back to busybox 'reboot bootloader' when none is declared: it drops the argument.

About
: linux-to-bootloader-by-restart2

---


<a id="2026-11-23-restart2-slice3"></a>
### restart2 slice 3: a failing phone put is tested

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #363 (test only): attended/tests/attended.rs a_helper_that_cannot_be_pushed_is_never_run_and_the_step_says_what_the_push_said (seen failing first: the fake devlab could not fail a push; now put-fails does): with phone put failing the step exits 1 with what the push said, nothing is run as root, nothing rebooted, no boot. Closes one review note of slice 2.

Considered
: the dry-run-shows-refusal note: left open, it changes what a dry run prints for every device

Rejected
: Building restart2 static and declaring [images.restart2]/[boot.to_bootloader] in surya/walleye device.toml: those are the labs' own places, not lab-tools; item stays in-progress until the lpoco-attended release with #361 and the movers' pin bumps

About
: linux-to-bootloader-by-restart2

---


<a id="2026-11-23-attended-check-names-its-source"></a>
### attended: a check names its source

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Landed lab-tools #364 (main 124ec72): check_from, the dry run refuses a check with no source, a missing/empty/non-text file, a link out of the repository or text outside research/; scaffold writes a placeholder refused until filled. Proof attended/tests/sources.rs (seen failing first), scaffold.rs; whole lpoco-attended suite passes.

Considered
: Open now: release PR not yet open at the read-back (release-plz), labs' procedures must move to check_from when they bump (each lane's item), a research:ID row is not looked up, pins in examples/ stay until the release moves them.

About
: attended-check-names-its-source

---


<a id="2026-11-23-lab-tools-builder-lift-sees-groups"></a>
### lab-tools-builder: lift sees groups

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Landed lab-tools #366: lift flags a copied step group (lift-group) and a library's (use-library). Review by programmer subagent found a substring match on '-> Group' (GroupKind, Fn() -> Group parameter) and only crate:: stripped; fixed by a token-level return-type check and more prefixes, with tests.

Considered
: A kind enum instead of a bool (left as returns_group bool).

Rejected
: Matching the return type as text in the joined body: it flags GroupKind and parameters.

About
: attended-lift-sees-groups

---


<a id="2026-11-23-image-ensure-z21-landed"></a>
### image ensure z21 landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #368: lpoco bringup image ensure NAME, [images.NAME.recipe] in the manifest (control cycle and over-long cmdline refused), bringup/src/ensure.nix, nixpkgs.nix shared with shell.nix. Proof bringup/tests/ensure.rs (build, in the store, from the cache, wrong sha256 refused, leftover not taken; seen failing first as no verb). Measured on the lab: z21 from z20 + its dtb, built in the sandbox, equal to bdc0a891...; second run in the store; with the path deleted, from the cache. Programmer review fixed: control cycle, parts before control, seed hashing streamed and unreadable files skipped, cache errors said, private scratch dir, stdout/stderr split, sha2 0.11, test guard on avbtool 1.4.0.

Considered
: Building avbtool 1.3.0 from nixpkgs (one byte differs). Building the control before the parts (wasted minutes).

Rejected
: Nothing held back.

About
: image-recipe-ensure-z21

---


<a id="2026-11-23-kernel-try-heartbeat"></a>
### kernel-try-heartbeat: the hook's host side

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Landed lab-tools #370 (main read back): the try hook leaves a heartbeat on the ESP from its first second (test-boot.stage), three behavioural tests on stub commands, seen failing first.

Considered
: A timeout around sync; running the test under busybox sh (none on this host).

Rejected
: Holding the ESP mounted for 300 s: after switch_root it stays dirty under the real system (review finding). Treating test-boot.stage as the timed-out marker: it exists after every try.

About
: kernel-try-heartbeat

---


<a id="2026-11-23-kernel-builds-from-an-int-tag-in-the-nix-sandbox"></a>
### kernel builds from an int/ tag in the Nix sandbox

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Built [kernel_builds] and kernel.nix; five failed real builds taught the sandbox three things (unwrapped clang for the target, openssl lib path for a host tool, the unused -nostdlibinc argument); then the walleye kernel built to the same sha256 twice and an image from it by recipe equalled its declared sha256. Landed lab-tools #373.

Considered
: Putting the kernel in the existing recipe (control + parts): a kernel is made, not swapped in, so it is its own table. nix-build --check: two builds equal is the same claim.

Rejected
: A nixpkgs kernel derivation (linux_x_y): our tree is the int/ tag, not a nixpkgs source. Hand-built kernels as the lab's source of truth: not reproducible as recorded (research image-recipes-how-it-stands, 4).

About
: image-recipe-kernel-from-int-tag

---


<a id="2026-11-23-image-ensure-in-attended-landed"></a>
### image-ensure-in-attended landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools-builder: lab-tools #375. bringup --dry-run plan, attended boots recipe images through ensure; programmer review fixes (dry run fails on a failed plan, path parsed from the last line, --dry-run only for ensure).

Considered
: A plan computed at step construction in every run (review: spawns nix on each start); linking lpoco-bringup into attended as a crate (attended pins only the manifest).

Rejected
: Putting a failed plan in the step name only: the dry run would pass and the real run fail after the gates. Calling ensure's own code from attended: attended depends on the manifest by tag, not on bringup.

About
: image-ensure-in-attended

---


<a id="2026-11-23-avb-footer-in-rust"></a>
### AVB footer written in Rust

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: avb.rs (read, add_footer, verify); swap and bisect use it; ensure.nix drops avbtool and python; README updated; landed as lab-tools #377 after a programmer review whose three panic findings got failing tests first.

Considered
: the avbroot crate as a dependency (not needed: the NONE footer is a few fixed structs, held to avbtool by tests)

Rejected
: sha1 (sha1 0.10 and sha2 0.11 sit on different digest versions; no control uses it); keeping avbtool as a fallback (it would keep Python in the recipe sandbox)

About
: image-avb-footer-in-rust

---


<a id="2026-11-23-layer-pack-overlaps-refused"></a>
### layer pack: a path written twice is refused

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #380 (main): materialize refuses a path two items of one package write; refuse_overlaps (called in lpoco-layer pack before packing) refuses a path two packages of the layer write. Proof layer/tests/pack.rs a_path_two_files_of_one_package_both_write_is_refused (seen failing first, in a Nura-path form), a_path_two_packages_of_the_layer_both_own_is_refused. Review by programmer: no blocking finding; it found the cross-package gap (fixed) and that Layer::validate already refuses two declared files on one path. Item lpoco-layer-pack stays open: its other ends need nfpm/real package managers or a kernel build.

Considered
: Testing with Nura's /etc/deviceinfo collision: dropped, orchestration said to leave Nura deviceinfo out; the test uses declared files and the boot package instead. Known gap: a dtb ./a.dtb beside a.dtb is not seen as one path.

Rejected
: Marking the item done: its ends (kernel from [layer.kernel], real rpm/arch scriptlets, boot-deploy check) are unproved.

About
: lpoco-layer-pack

---


<a id="2026-11-23-nfpm-archive-form"></a>
### nfpm on the lab host: the archive form of a release pin

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #382: checksums + member in [tools.NAME]; 8 tests in host/tests/release_archive.rs; programmer review fixed a symlink member, a skipped broken checksums line, fmt. Real nfpm v2.49.0 installed and checked in a scratch home with root stubbed.

Considered
: Carrying checksums+member as one parsed Option (reviewer); sharing plumbing with install_release at the second use.

Rejected
: Not done in this run: the lab's own lab.toml, a lab-tools release, a real lpoco layer pack.

About
: nfpm-on-the-lab-host

---


<a id="2026-11-23-follow-moved-tool-and-token"></a>
### follow: moved tool pins and the token

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Took follow-never-locks-itself-out (the first row, nfpm-on-the-lab-host, waits for the host to follow 0.48.0 before [tools.nfpm] can be declared). Landed lab-tools #384: a family follow is not stopped by FAIL lines of tools it installs itself; the releases request carries GITHUB_TOKEN to api.github.com via curl stdin. Reviewed by the programmer subagent; its token-hygiene findings applied.

Considered
: Reading the token from gh auth or ~/.config/ideal-agent/token: the file is forbidden by the Top; gh auth and ETag left open.

Rejected
: Putting the token on curl's command line (visible in ps).

About
: follow-never-locks-itself-out

---


<a id="2026-11-23-follow-last-success-stale"></a>
### follow's last success, read by check

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: landed lab-tools #386 (main ed446eb): follow keeps its last success second in ~/.cache/lpoco-host/follow/ok (now runs only: up to date, followed, tools followed); lpoco host check says FAIL past 3 x [follow] every, ok within, not measured before the first. Review caught a lockout: the stale line failed follow's own baseline check; judge_check_without now ignores 'follow: FAIL, '. Proof: plan.rs two check tests, follow.rs stamp, stale-line and dry-run tests (seen failing first).

Rejected
: stamping on a dry run (a look that installed nothing); letting the stale line stop follow (it could never clear)

About
: follow-never-locks-itself-out

---


<a id="2026-11-24-follow-gh-token"></a>
### follow asks with gh's token

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: Landed lab-tools #388 (main 4d44c37, read back): with no GITHUB_TOKEN, follow runs gh auth token --hostname github.com --no-refresh (GH_PROMPT_DISABLED=1) for api.github.com urls only and sends it through curl's stdin. Proof: host/tests/follow.rs with_no_token_given_follow_asks_gh... (seen failing first), a_given_token_wins_and_gh_is_not_asked, gh_is_not_asked_for_a_url_that_is_not_githubs_api, a_gh_that_fails_or_prints_no_token_leaves_follow_anonymous. Programmer review applied: hostname pinned (else GH_HOST's token could go to github.com), no refresh or prompt, one is_github_api.

Considered
: ETag conditional requests: not needed once gh gives an authenticated read.

Rejected
: Reading the token file (forbidden). Not done from the review: a timeout on gh, retry without token on a 401 from a stale gh token, a line saying gh was tried.

About
: follow-never-locks-itself-out

---


<a id="2026-11-24-follow-401-retry"></a>
### follow retries anonymous on a 401

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-23

Done
: lab-tools #390: a stale gh login no longer locks follow out; test seen failing first; programmer review read, three points left open in the item

Considered
: a typed fetch error instead of matching the text; a note when the retry fires

Rejected
: retrying on 403: that is a rate limit, anonymous is lower

About
: follow-never-locks-itself-out

---


<a id="2026-11-24-follow-gives-gh-auth-token-a-timeout"></a>
### follow gives gh auth token a timeout

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #392: gh auth token is bounded to 10 s; a hang or a helper holding the pipe no longer stops follow. Test first, seen failing; programmer review found the grandchild case, fixed with a channel and a recv timeout.

Considered
: coreutils timeout (not on the tests' stubs-only PATH); killing a process group (needs libc)

Rejected
: joining the reader thread: a helper holding the pipe would block follow past the timeout

About
: follow-never-locks-itself-out

---


<a id="2026-11-24-a-deps-bump-releases-its-crate"></a>
### a deps bump releases its crate

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #394 and released it (#395): chore(deps) now releases; lpoco-attended v0.45.3 carries lpoco-manifest v0.47.0, which walleye waited for.

Considered
: matching any chore scope

Rejected
: allowing chore: release or chore(PKG): release: the release commit would open the next release PR for ever

About
: deps-bump-releases-its-crate

---


<a id="2026-11-24-land-re-runs-a-stuck-check-once"></a>
### land re-runs a stuck check once

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-machine #117: wait_checks in bin/land, tests/land-stuck.sh with a faked gh.

Considered
: gh run rerun --job

Rejected
: re-running without the log-ended test: a running job would be restarted

About
: land-reruns-a-stuck-check

---


<a id="2026-11-24-land-cancels-a-stuck-run-before-the-re-run"></a>
### land cancels a stuck run before the re-run

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-machine #119: the stuck path is gh run cancel, a bounded wait (LAND_CANCEL_WAIT, 120 s) for status completed, then gh run rerun; a refused cancel, a run that does not complete or a refused re-run stops land. tests/land-stuck.sh cases 5-7 (seen failing first), the fake gh refuses a re-run before a cancel.

Considered
: force-cancel (only for a run not answering the cancel); gh run rerun --job

Rejected
: re-running an in-progress run: orchestration says GitHub refuses; docs.github.com names no refusal text, so the test holds that on the orchestration's word

About
: land-reruns-a-stuck-check

---


<a id="2026-11-24-follow-never-locks-itself-out-the-last-four"></a>
### follow never locks itself out: the last four pieces

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #396, released v0.48.7: gone family member skipped, judge narrowed, lookalike and no-token tests.

Considered
: failing the install on a gone member (the old behaviour)

Rejected
: ignoring family members' FAIL lines in general: only a member follow itself skipped is ignored

About
: follow-never-locks-itself-out

---


<a id="2026-11-24-a-real-lpoco-layer-pack-with-nfpm-on-the-lab"></a>
### a real lpoco layer pack with nfpm on the lab

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Packed walleye's layer to .apk and .deb with nfpm 2.49.0 on the lab; read both; recorded names and sha256; read the stop (lpoco-layer not installed on the host) and ran the main-built binary without installing it.

Considered
: adding lpoco-layer to the host FAMILY here (a design change, not asked)

Rejected
: installing a built binary into ~/.local/bin: unreleased, outside follow's pins

About
: nfpm-on-the-lab-host

---


<a id="2026-11-24-lpoco-layer-released-the-host-cannot-follow-its"></a>
### lpoco-layer released; the host cannot follow its first new member

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed and released lpoco-layer as a family asset (v0.48.8), verified the asset; read the follow stop: an old follow cannot install a member only the new FAMILY names, and the new check fails on it.

Considered
: hand-installing lpoco-layer; running prepare now myself

Rejected
: patching past the stop: both change the shared lab host outside follow

About
: lpoco-layer-on-the-host

---


<a id="2026-11-24-follow-installs-a-new-family-member"></a>
### follow installs a new family member

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #400, released v0.48.9; the host's 0.48.7 follow cannot take it by itself (the same deadlock, once more), read at 06:38.

Considered
: journaling the extras (a second journal write is worse than the orphan: remove_dir_all then rename); ignoring a not-found member (rejected by orchestration)

Rejected
: hand-installing on the lab host from this session

About
: follow-installs-a-new-family-member

---


<a id="2026-11-24-walleye-packed-through-the-installed-lpoco-layer"></a>
### walleye packed through the installed lpoco-layer

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Re-packed walleye's layer with the installed lpoco layer 0.48.9; compared with the first pack; closed lpoco-layer-on-the-host.

About
: lpoco-layer-on-the-host

---


<a id="2026-11-24-layer-packs-are-reproducible"></a>
### layer packs are reproducible

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #402, released v0.48.10; the lab's follow installed it unaided; walleye packed twice with equal sha256.

About
: layer-pack-reproducible

---


<a id="2026-11-24-the-layer-s-real-packages-installed-by-each-base"></a>
### the layer's real packages installed by each base's manager

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #404 (tests): packages_in_containers.rs and bootimg_containers.rs now use real nfpm packages and apt, dnf, pacman and apk; the proof script passes for surya; recorded what is proven and what stays open.

Considered
: a pmOS container for boot-deploy (not in the host's images)

Rejected
: closing either item with Nura's boot-deploy untested

About
: lpoco-layer-pack

---


<a id="2026-11-24-suspend-cycle-trace-hook"></a>
### suspend cycle trace hook

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #406, released v0.48.11: lpoco-health suspend cycle --trace, fixtures only; no phone touched.

Considered
: a --pre/--post hook pair (the stopgap already has --before/--after)

Rejected
: clearing tracefs instead of restoring it

About
: lpoco-health-suspend-trace-hook

---


<a id="2026-11-24-host-a-watcher-that-cannot-be-probed-is-said-not"></a>
### host: a watcher that cannot be probed is said not measured

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #408, released v0.48.12 (with manifest 0.48.0); the item stays open on its named remaining parts.

About
: lpoco-host-rest

---


<a id="2026-11-24-host-rest-gadget-group-default-declared-targets"></a>
### host rest: gadget group default, declared targets; the script stays

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #411, released v0.48.13 (a) and (b); (c) not done: follow is stuck on a 403 without a token in its service.

About
: lpoco-host-rest

---


<a id="2026-11-24-follow-reads-tags-with-git-not-the-api"></a>
### follow reads tags with git, not the API

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #413, released v0.48.14; verified live that anonymous git ls-remote and asset download work.

About
: follow-reads-releases-without-the-api

---


<a id="2026-11-24-the-old-watcher-unit-copy-leaves-lab-machine"></a>
### the old watcher unit copy leaves lab-machine

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Checked the lab (0.48.14, check ok, watcher declared and running), removed the identical unit copy from lab-machine (#127).

About
: lpoco-host-rest

---


<a id="2026-11-24-bringup-init-shellcheck-console-check-ffs-acm"></a>
### bringup init: shellcheck, console check, ffs-acm cross build

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #415, released v0.49.0; no phone touched.

About
: bringup-init-finish

---


<a id="2026-11-24-the-layer-s-firmware-the-extractor-s-entry-never"></a>
### the layer's firmware: the extractor's entry, never the blobs

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #417 and released it; the Nura part recorded as waiting on the author's word.

About
: firmware-extract-declared

---


<a id="2026-11-24-lpoco-layer-export-a-tarball-and-a-makefile"></a>
### lpoco layer export: a tarball and a Makefile

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Landed lab-tools #419, released v0.49.2.

About
: layer-export-makefile

---


<a id="2026-11-24-image-ensure-rebuild"></a>
### image ensure --rebuild

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Built and landed image ensure --rebuild (lab-tools #423, 0.49.3). Programmer review found a stale-result hole (input-addressed output reused without running the builder): fixed with nix-build --check after the build.

Considered
: Parsing Nix's hash-mismatch message for the built sha256; nix-build --check alone (errors when the output is absent).

Rejected
: Parsing the mismatch message: fragile. Recursing the rebuild into the control: left open.

About
: image-ensure-rebuild

---


<a id="2026-11-24-layer-apk-bootimg-hook"></a>
### layer apk bootimg hook

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Built the apk boot.img hook (lab-tools #425, #427, 0.49.4). Proof in a real alpine:3.24 container with linux-lts.

Considered
: An apk trigger (nfpm cannot write one; rewriting the apk's control tar in Rust was too heavy); depending on a later trigger order (mkinitfs has no hook).

Rejected
: Waiting for /boot/initramfs-FLAVOR in the hook: kernel-hooks runs before mkinitfs's trigger, so it never exists then. The hook makes its own initramfs for the image.

About
: layer-apk-bootimg-trigger

---


<a id="2026-11-24-layer-apk-firmware-service"></a>
### layer apk firmware service

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Built the apk firmware rule (lab-tools #429, 0.50.0): OpenRC service mounts, package links.

Considered
: Linking in the script (first build); copying files like droid-juicer.

Rejected
: Links made by the script: the root is read-only at sysinit (review finding). Copying vendor blobs: the rule is that none is ever packaged or duplicated.

About
: layer-firmware-rule-plain-alpine

---


<a id="2026-11-24-apk-drops-deviceinfo"></a>
### apk drops deviceinfo

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-24

Done
: Removed Nura's deviceinfo and cmdline file from the apk (lab-tools #430, 0.51.0).

Considered
: Keeping deviceinfo for a later Nura target.

Rejected
: Keeping it: a second copy of [boot] that can drift; no Nura target is left (orchestration, decision 2026-11-24-plain-alpine-not-nura).

About
: layer-apk-drops-deviceinfo

---


<a id="2026-11-25-image-rebuild-changed-since"></a>
### image-rebuild-changed-since built and released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: lab-tools #434: image ensure --rebuild --changed-since REV; released 0.51.1 (#433). Review by programmer found a recipe whose control file changed passed unseen: fixed (Change::Control walks the control chain), tests' not-named assertions made exact, unreadable/unparsable REV tested.

Considered
: Comparing in git by file diff; reading the old manifest as typed Manifest instead, so formatting changes do not rebuild.

Rejected
: Choosing an image without a recipe: it has nothing to rebuild, so never chosen (the sibling item image-rebuild-proves-inputs names unproved seeds).

About
: image-rebuild-changed-since

---


<a id="2026-11-25-host-tool-pinned-sha256"></a>
### lpoco-host pins a release archive by its own sha256

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: lab-tools #435 (merged, read back from main: ArchiveHash::Pinned in host/src/lib.rs): [tools.NAME] takes sha256 = 64 hex digits and member = a path inside the archive (folders allowed) instead of checksums; tar reads .tar.gz and .tar.xz by format. Proof host/tests/release_archive.rs: an_archive_pinned_by_its_own_sha256_installs_a_member_inside_a_folder_and_stamps_the_tag, an_archive_whose_sha256_is_not_the_pinned_one_installs_nothing_and_stamps_nothing, a_pinned_sha256_that_is_not_64_hex_digits_or_that_lacks_a_member_or_comes_with_checksums_is_refused (seen failing first: sha256 was ignored). Review (programmer) found no blocker; its diagnostics, extra refused-member rows and README notes landed. Not yet released (no release PR seen at read-back). Next for orchestration: add [tools.shellcheck] (koalaman/shellcheck v0.11.0, asset shellcheck-v0.11.0.linux.x86_64.tar.xz, member shellcheck-v0.11.0/shellcheck, sha256 of that asset) to lab.toml once a release carries this. Limits: a changed sha256 or member with the same tag does not reinstall (bump the tag); tools_for still falls through to a bare release for combinations validation already refuses.

Considered
: an enum pin {Sums, Sha} instead of two optional fields (the reviewer's point): left, the change was small and validation runs first

Rejected
: stamping tag plus hash: more than this item needs; a separate checksums file for shellcheck: the release ships none

About
: host-tool-pinned-sha256

---


<a id="2026-11-25-image-rebuild-proves-inputs"></a>
### image --rebuild proves inputs

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: image-rebuild-proves-inputs landed (lab-tools #437, main 42aa8a1): --rebuild rebuilds each recipe input first; a seed input is named not proved. Review (programmer) caught a missing cycle guard, repeated rebuilds under --changed-since, a wrong 'seed' for a kernel build and a sha-collision pick; all fixed.

Considered
: Rebuilding kernel/dtb/ramdisk parts into the outer build; left open.

Rejected
: Failing on a seed input: it has no recipe to prove, so naming it is the honest result.

About
: image-rebuild-proves-inputs

---


<a id="2026-11-25-layer-real-distro-kernel-scriptlets"></a>
### layer: real distro kernel scriptlets

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: Three ignored container tests (lab-tools #439): Fedora kernel-core, Debian linux-image-amd64, Arch linux install after the layer's -boot package; boot.img accepted by image check; negative control failed as it should; reviewer's fake-initrd on Arch dropped.

Considered
: arm64 kernel packages in containers (needs qemu-user)

Rejected
: a stand-in kernel: it is what the item replaces

About
: layer-real-kernel-scriptlets

---


<a id="2026-11-25-layer-apk-via-nfpm-slice-1"></a>
### layer apk via nfpm: the release the index needs

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: Settled nfpm against Alpine 3.24's apk-tools in containers: unsigned nfpm apk signed and indexed in a container, installed by a clean 3.24 root trusting only the public key. Found nfpm leaves -rN out of pkgver; fixed in lpoco-layer (lab-tools #441, read back from main).

Considered
: renaming the file to the pkgver in the conveyor; changing the conveyor here

Rejected
: renaming in the conveyor: the layer should make a package whose file name and pkgver agree; the conveyor is another owner's, so not changed

About
: layer-apk-via-nfpm

---


<a id="2026-11-25-lab-tools-builder-attended-export"></a>
### lab-tools-builder: lpoco attended export

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: Built lpoco attended export and the library's --export mode (lab-tools #442, tests tests/export.rs seen failing first, programmer review fixed: names with ': ', phone sh|root only, 15 min limit, no decorative params). No phone reached.

Considered
: Exporting judgement as data (not derivable from closures); a later step could let a check state its expectation as data so the case is not vacuous.

Rejected
: params, run-on-phone steps, source parsing (see decision 2026-11-25-attended-export-scripts-not-judgement).

About
: attended-export

---


<a id="2026-11-25-tone-recording-out-of-the-tree"></a>
### tone recording out of the tree

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: Proof test first, seen failing on tone/a.wav; then took --weird.wav and tone/a.wav out and landed lab-tools #444. Tone tests now run each command in a scratch folder, check refused command lines leave it empty, and fail on any .wav in the crate or repository top. Release: none waiting (test-only change).

Considered
: Checking tracked files with git ls-files in the test.

Rejected
: git ls-files in a test: ties tests to a checkout; reading the two folders is the same check without git. A 'make -- --weird.wav' case in the refused list: that command is valid and writes the file, so it was my stand-in mistake, dropped.

About
: tone-recording-out-of-the-tree

---


<a id="2026-11-25-template-manifest-schema-the-pin-and-its-check"></a>
### template-manifest-schema: the pin and its check

Project
: linux-phone-oco/device-template

Entry date
: 2026-11-25

Done
: device.toml pins its lpoco-lab release on a #:schema first line; CI reads it with that release and the newest (device-template #44; programmer review fixed: the newest case was unproven).

Considered
: Schema as a release asset (not published today: the raw URL at the release tag serves it); a JSON-schema validator (none installed; lpoco-lab manifest check reads the same types).

Rejected
: Checking only the newest release: it cannot say which schema editors follow.

About
: template-manifest-schema

---


<a id="2026-11-25-install-steps-lift"></a>
### Install steps lifted into lpoco-attended

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-25

Done
: Lifted walleye's install plumbing as generic steps read_slot, mount_is_readonly, adb_write_partition (PR 446): write only an allow-listed partition of the slot the phone is not on, node must exist, image whole blocks and declared sha256 checked before the dd, read-back by sha256 after a flush. Programmer review fixed: no-slot partitions refused, missing node refused, leading dash refused, read-back flush.

Considered
: A manifest key for the allow-list; reading the read-back with iflag=direct.

Rejected
: A manifest key now: lpoco-manifest is pinned by tag and needs its own release; the procedure passes its device values. Block-device check (-b): the stand-in phone uses files, so -e. Size check against the partition: left for a later step.

About
: bringup-steps

---


<a id="2026-11-26-lab-tools-builder-named-connections"></a>
### lab-tools-builder: named connections

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: [connections.NAME] in lpoco-manifest (validated, plain-word names, schema regenerated); devlab phone find|sh|root|put --connection NAME (undeclared name refused, silent one fails naming the connection, named adb root via su -c sh unless user = root, default adb unchanged); lpoco-attended phone_on and install steps taking a Phone. Tests first, seen failing; programmer review: su scoped to named connections, named ssh needs addresses, README fixed.

Considered
: Gating su on the named connection only, so existing adb manifests keep their behaviour.

Rejected
: Export-mode log naming the connection (left: log format is read by others). A ConnectionName newtype (the rule is checked once in the manifest; phone_on fails at devlab).

About
: named-connections

---


<a id="2026-11-26-lab-tools-builder-attended-reads-connections"></a>
### lab-tools-builder: attended reads connections

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: lpoco-attended's manifest pin moved to lpoco-manifest-v0.50.0 (the pin edit and Cargo.lock), with a check --host test on a device.toml carrying [connections.android] adb root, seen failing first; landed lab-tools #450, release 0.46.1 landed #451, tag read back from main.

Considered
: Reading the device.toml through the pinned manifest in the test; the first fixture lacked addresses, which the new manifest requires (fixed in the fixture, not the schema).

Rejected
: A programmer subagent review: the change is a pin and one test, nothing to review in code; skipped to save tokens.

About
: attended-reads-connections

---


<a id="2026-11-26-way-back-back-on-in-lpoco-manifest-released-0-51"></a>
### way_back/back_on in lpoco-manifest, released 0.51.0

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: Wrote four failing manifest tests, then way_back/back_on in [kernels] with validation, schema and README; programmer review found only fmt; landed #452, release #453 landed, tag lpoco-manifest-v0.51.0 read back. Tried rhizoid bump for attended's pin: gate fails on old fixtures and the worktree is dropped.

Considered
: Hand-editing attended's pin (refused: only the mover moves a pin); a path dependency (refused by attended's Cargo.toml comment).

Rejected
: Landing the attended half without the pin: it cannot compile against 0.50.

About
: declared-way-back

---


<a id="2026-11-26-way-back-in-lpoco-attended-released-0-46-2"></a>
### way_back in lpoco-attended, released 0.46.2

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: Orchestration said to move attended's manifest pin by hand with the fixtures; wrote three failing attended tests, then back_to_known_good running way_back and waiting on back_on, leave_known_good skipping its down/up check; review fixes applied; landed #454, release #455, tag lpoco-attended-v0.46.2 read back.

Considered
: Skipping the already-running guard for a declared way_back: kept it reboot-only.

Rejected
: A rhizoid change for the gate loop: unneeded, the branch's own check is the gate.

About
: declared-way-back

---


<a id="2026-11-26-lab-tools-builder-adb-connection-user-root"></a>
### lab-tools-builder: adb connection user = root

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: devlab Phone runs adb root then a bounded wait-for-device once per Phone when an adb connection says user = root; adbd's refusal is a typed failure surfaced from find/at; landed #456.

Considered
: Polling adb shell id -u to prove root: the test stand-in cannot answer it, left for a real-phone proof. Caching only Ok: every caller builds a fresh Phone per attempt, so kept.

Rejected
: Unbounded wait-for-device (review: can hang the watcher).

About
: adb-connection-user-root

---


<a id="2026-11-26-lab-tools-builder-attended-way-back-on-signal"></a>
### lab-tools-builder: way backs on a signal

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: lpoco-attended 0.46.3 (lab-tools#458, release #459): stop.rs, signals end the run through the way backs owed (130/143/129), waits and gate commands cut by a signal, way-back calls leave the process group, end-of-run lines survive a dead terminal. Tests first, seen failing (INT, TERM, HUP, second signal during a slow way back, retry); programmer review fixed retry/fastboot waits, run_argv, SIGHUP prints, FAIL logged before the signal.

Considered
: A stop-aware sleep shared by retry and the fastboot wait.

Rejected
: Cutting collect's tail wait on a daemon holding the pipes, and a third-signal escape for a wedged way back: not in the proof, left.

About
: attended-way-back-on-signal

---


<a id="2026-11-26-lab-tools-builder-attended-collect-tail-bound"></a>
### lab-tools-builder: a bound on a call's output tail

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: lpoco-attended: the output of a call that has ended must end within --tail-limit (LPOCO_ATTENDED_TAIL_LIMIT, 30 s default, argenv-declared in lib and bin cli, passed on by lpoco attended run); expiry fails the step naming the bound and the owed way backs run; a signal ends the wait too (lab-tools#460). Test first, seen failing; programmer review fixed a race (ready output taken before any bound), README, and a refusal test.

Considered
: One shared tail deadline for stdout and stderr, counted from the call's exit; call-limit still counts from the start.

Rejected
: Reusing --call-limit for the tail (its default is none, which is the hang); a third-signal escape (the other item, left open).

About
: attended-step-groups

---


<a id="2026-11-26-third-signal-escapes-a-hung-way-back"></a>
### Third signal escapes a hung way back

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: Built attended-way-back-third-signal (lab-tools#462), reviewed by programmer: fixed end-of-run race and signals-before-way-back count.

Considered
: host-stray-attended is the next ready item

About
: attended-way-back-third-signal

---


<a id="2026-11-26-host-stray-lpoco-programs-named-and-taken-off"></a>
### host: stray lpoco programs named and taken off

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-26

Done
: Proof tests first (failing), then stray_programs/stray_paths in lpoco-host; check FAIL, plan rm, prepare now removal; programmer review fixed: unreadable bin dir is 'not measured', tests for pinned name, dir, sorting. Landed lab-tools#464.

Considered
: Counting a stray as FAIL blocks unattended follow until prepare now runs (intended, FAIL line names the cure); FAMILY is compiled in, so an older host against a newer install would call a new member a stray (not handled).

Rejected
: Removing by hand (item says lpoco host does it); name-only report without FAIL (a check that only prints is not a check).

About
: host-stray-attended

---


<a id="2026-11-27-recipe-static-binary-part"></a>
### recipe-static-binary-part built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-27

Done
: Failing proof test first; [part_builds] in the manifest; part.nix (build-std in the sandbox, static aarch64); ensure and --rebuild; programmer review, fixes (errors name the part, bin dots, scoped RUSTC_BOOTSTRAP, limits in README); landed lab-tools #466.

Considered
: musl pkgsStatic; cross rustc; vendor config for git deps

About
: recipe-static-binary-part

---


<a id="2026-11-27-part-ramdisk-packs-parts"></a>
### part-ramdisk-packs-parts done: real crate proved, ramdisk decision

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-27

Done
: Ran image ensure and --rebuild on walleye's real tools/walleye-reboot from a scratch manifest on the lab (no change to lab-tools code, none needed). Recorded the research, the ramdisk decision and two follow-ups.

Considered
: A new real-crate test in lab-tools: it would read walleye's repo, another place's; the stand-in test (ensure_part.rs) already covers the code path.

Rejected
: Editing walleye's device.toml: another session's place; handed on as walleye-adopts-part-builds.

About
: part-ramdisk-packs-parts

---


<a id="2026-11-27-part-busybox-recipe"></a>
### part-busybox-recipe: busybox as a nixpkgs part

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-27

Done
: Added the nixpkgs source to [part_builds] (manifest PartSource, part.nix, ensure_part), tests first: manifest edge cases, a nix build proved by --rebuild, a wrong-sha refusal; programmer review applied (source() a Result, edge tests, docs); landed as lab-tools#470, read back from main. gen_init_cpio split to part-gen-init-cpio-pin.

Considered
: Where a recipe form for C programs belongs: a nixpkgs attribute in the existing table was the least new surface.

Rejected
: A second recipe kind and porting build-busybox.sh into Nix (see the decision).

About
: part-busybox-recipe

---


<a id="2026-11-27-part-gen-init-cpio-pin"></a>
### part-gen-init-cpio-pin: the roof's writer, no pin

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-27

Done
: Compared gen_init_cpio and lpoco bringup initramfs build on walleye's real phone spec: same cpio. Decided no part; opened walleye-ramdisk-by-roof-writer.

Considered
: A static part from the kernel git; the roof's writer.

Rejected
: The part: a second way to make the same bytes.

About
: part-gen-init-cpio-pin

---


<a id="2026-11-27-author-image-factory-any-distro"></a>
### The author: a universal image factory, independent of distro and phone

Project
: linux-phone-oco/docs

Entry date
: 2026-11-27

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-27): "i think it would be best to look around and research how best to acheive this, so that we have a universal builder factory for images, basically distro packer, so we could make images for any distro, currently alpine is curation selected but the tool that builds, the factory shouldnt be dependant of selected upstream distro or current phone." 'This' is the goal he set: each phone has one rolling image - every part proven to work, in one build, rebuilt and tested on the phone on every change, installable with one command; a part counts as working only once it works inside that image. Orchestration queued one research-lead item, lab-tools image-factory-any-distro-any-phone, to run after walleye's current keeper run, one agent at a time.

Considered
: Queuing it as a build item: rejected - which factory to build on (an upstream one or our own in Rust) is a design turning point, so it is research ending in a decision first.

About
: agnostic-layer

---


<a id="2026-11-27-author-os-factory-any-device"></a>
### The author: os-factory (osfact), any device, phones first, grown inside lab-tools

Project
: linux-phone-oco/docs

Entry date
: 2026-11-27

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-27): "basically its so general that its like os factory, that currently uses linux for kernel and linux ecosystem, but its basically fit for any device not just scoped to smartphones, but we develop it from perspective of smartphones at the moment but the factory itself isnt limited to that by design. i mean, it would propably fit as a separate tool that lab-tools will include but the tool is more general than that. i think we could make a repo for it under grenudi/os-factory (osfact shorthand) or we could grow it under existing lab-tools infrastructure, to not do double work as it has a good infrastructure that any project needs, and we can grow it there in a way that would be easy to extract into standalone repo later, and use the same namings for now but under our one roof of tools for now." Orchestration amended lab-tools image-factory-any-distro-any-phone (no new item): scope any device, phones first; working name os-factory / osfact; the research also decides its home, the author's lean the default to test.

Considered
: A new item for the home question: rejected - the Top asked for one item, and the home is part of the same decision.

About
: agnostic-layer

---


<a id="2026-11-27-research-osfact"></a>
### Research: os-factory (osfact) decided - own Rust in lab-tools composing each format's installer

Project
: linux-phone-oco/docs

Entry date
: 2026-11-28

Done
: research-osfact (research-lead) answered lab-tools image-factory-any-distro-any-phone. Read the five named decisions, lpoco-layer, lpoco-manifest's [layer]/[boot]/[part_builds], lpoco-bringup's ensure, kernel assemble, and google-walleye-lab's walleye-rootfs and install procedures; read mkosi (man page and distribution/ folder), debos (actions), distrobuilder (sources) live and the rest from their docs. Recorded research osfact-what-we-have, osfact-image-builders-landscape (10 new sources), osfact-how-it-stands; decision 2026-11-27-osfact-own-rust-in-lab-tools; 8 lab-tools backlog rows (osfact-device-declaration .. osfact-extract-to-own-repo). Landed lab-tools#473: osfact/ home, boundary test (green in CI; fails with an lpoco crate added, checked), walleye_two_distros test (ignored, fails with --ignored: no bin target osfact). Phone step queued in google-walleye-lab's base for its keeper.

Considered
: Building on mkosi (unprivileged, widest distro set): its Python and its missing Alpine and Android boot image outweighed it. A test that runs unignored and fails: it would block lab-tools' CI and every landing; ignored with its reason and run on the lab host instead, as the container tests are.

Rejected
: grenudi/os-factory now (no second user yet); osfact inside lpoco-bringup (fails the boundary).

About
: image-factory-any-distro-any-phone

---


<a id="2026-11-28-author-accepts-osfact"></a>
### The author accepts osfact's decision

Project
: linux-phone-oco/docs

Entry date
: 2026-11-27

Done
: The author's word in orchestration's session, verbatim (2026-11-28): "Accept it" - to decision 2026-11-27-osfact-own-rust-in-lab-tools (our own Rust in lab-tools, its own crate osfact, composing each package format's installer). Orchestration marked the decision accepted and cleared the wait on osfact-device-declaration, so the osfact build chain is on the lab-tools conveyor, one agent at a time.

About
: agnostic-layer

---


<a id="2026-11-28-author-focus-osfact"></a>
### The author: focus on osfact, to see and touch the work as it grows

Project
: linux-phone-oco/docs

Entry date
: 2026-11-28

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-28): "what about osfact ? if walleye is safely parked, can we focuse efforts in this direction ? as it is what is required to actually have something to show our work by, and i would love to be able to see and touch fruits of our work as we develop, discover them piece by piece, chip by chip, kernel part by kernel part, feature by feature and so on, accumulating into working solution, into one". The Top: the osfact chain takes the slots back to back (the lanes waker puts lab-tools first while it has a ready item; walleye is parked), ordered as a walking skeleton. Orchestration put a new first item, osfact-walleye-alpine-skeleton: walleye's rolling image built by osfact for Alpine only from what is already proven, with its install.toml and one command that boots it from RAM through the declared way back; every later osfact row now grows that same image.

Considered
: Keeping the chain as the research ordered it (device-neutral tables, both distro profiles, then the two-distro image): rejected for the order - nothing the author can boot until the sixth item; the rows stay, after the skeleton. attended-pin-manifest-0-53 first: put second, as its size is not known (one failing scaffold test, its cause unread).

About
: agnostic-layer

---


<a id="2026-11-28-author-osfact-data-intelligible"></a>
### The author: osfact's data intelligible - autocomplete, errors while editing, relations checked

Project
: linux-phone-oco/docs

Entry date
: 2026-11-28

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-28): "and all of our data that osfact will use will be intelligable ? i mean autocomplete from rust will work and error checking during coding and relations checks and so on, unlike dead plain text config files, or how ?" Made a requirement of the osfact chain: every file osfact reads (device declaration, distro profile, parts, install.toml) is typed Rust with unknown fields refused, described by a JSON Schema generated from the same structs and pinned in each file's #:schema header (as device.toml already does with lpoco-manifest's), and cross-checked by osfact check. The skeleton's proof gains the typed, refusing structs; the schema and the check are the new rank-2 item osfact-typed-data-and-check.

Considered
: All of it in the skeleton's proof: rejected - its builder is already at work and the skeleton's point is a bootable image soonest; the typed structs cost nothing there (serde deny_unknown_fields), the schema publishing and relation checks are a piece of their own, right after.

About
: agnostic-layer

---


<a id="2026-11-28-osfact-install-slice"></a>
### osfact: the install dry run and the seam check

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Landed lab-tools #475: osfact install now --dry-run (argenv, install.toml into enums, serial named, flash and no-step plans refused), tests/no_names_in_source.rs, programmer review's six findings fixed.

Considered
: Building pack whole in one run: it moves ~1000 lines from lpoco-bringup and needs apk.static, which the host lacks.

Rejected
: Hard-coding walleye or Alpine in osfact's source: the seam check fails on it; names live in fixtures and declarations.

About
: osfact-walleye-alpine-skeleton

---


<a id="2026-11-28-osfact-boot-adapter-landed"></a>
### osfact boot adapter landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Moved avb, fdt and the header-v0 image from lpoco-bringup into osfact behind boot::BootFormat (lab-tools #476); os-word parsing now one place; test first, programmer review applied (stale docs, declaration wording, os-word refusal tests).

Considered
: bringup going through the trait; embedding osfact's Boot in the manifest

Rejected
: not done now: smallest change that moves the code; both are follow-ups

About
: osfact-boot-adapter

---


<a id="2026-11-28-builder-osfact-root-tree-apk"></a>
### osfact rootfs now landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Built osfact rootfs now (pkgformat interface, apk adapter, distro profile reader): proof test first seen failing, then green incl. the real build. The pin check caught that the fixture said Alpine 3.23 while the pinned hash is the v3.24 file (walleye's cli.rs default 3.24): fixed. apk --usermode leaves bbsuid 0111, so the adapter applies the database's owners and modes through fakeroot. Programmer review: fixed curl flags, tree root 0755, malformed database lines fail, required args in argenv; landed #478.

Considered
: Applying modes by ignoring unreadable files (rejected: the image would lose bbsuid); a per-arch pin now (kept as item osfact-pins-per-arch).

Rejected
: Editing osfact/CHANGELOG.md by hand: the changelog check refuses it without a version; release-plz writes it.

About
: osfact-root-tree-apk

---


<a id="2026-11-28-osfact-pack-now-landed"></a>
### osfact pack now landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Built osfact pack now (root image, boot image, install.toml) test first; real run passed; programmer review fixed (declaration checked before any build, one hash, refusals name file and key); CI caught bringup's Boot literal, fixed; landed #481.

Considered
: the root image as a ramdisk of the fastboot boot (not decided: skeleton item)

Rejected
: none beyond the decision

About
: osfact-pack-alpine-walleye

---


<a id="2026-11-28-osfact-root-to-ram"></a>
### osfact install runs: boot, push compressed, enter

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Built osfact install now (without --dry-run): Device trait with device::Live (fastboot boot, a root shell over TCP with marked command ends, a pushed stream closed at its end); install.toml gained [install.connection], push and enter steps, image compression, a shell way back. Tests (seen failing first): tests/install_run.rs on a stand-in device (order, sha256 mismatch, lost connection, no connection, host sum, switch-root refused, dry run) and tests/install_live.rs on loopback sockets. Not run on a phone: that is walleye's keeper's, witnessed.

Considered
: Where the receiver lives: kept as the plan's own command (data) rather than a script in osfact.

Rejected
: Copying walleye's phone.rs and modem_boot.rs push code: the follow-up is that walleye's procedure calls osfact instead (walleye lane); osfact has its own tested copy of the small parts it needs.

About
: osfact-root-to-ram

---


<a id="2026-11-28-builder-osfact-pack-ram-plan"></a>
### osfact pack writes the RAM root plan

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Built osfact-pack-writes-the-ram-root-plan: pack gzips the root tar, writes boot+push+enter from the declaration's install tables; tests first (failing), review by programmer: fixed silent drop of orphan tables, value-for-value plan test, boot-only plan test, gzip twice and compared, no partial file on failure.

Considered
: root_tar name shared with rootfs::make_image, Measured tuple as a struct, receive/port consistency check (review findings 6-9).

Rejected
: Not done now: taste items, noted here.

About
: osfact-pack-writes-the-ram-root-plan

---


<a id="2026-11-28-builder-manifest-device-arch"></a>
### manifest-device-arch built and released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Tests first (install_tables.rs, seen failing), osfact::declaration, manifest fields, schema regenerated, two pack_walleye tests changed to drop a table instead of misspelling it; programmer review: no defects; landed #484, released #485.

Considered
: Closed arch set vs free string; schema step type (opaque placeholder).

Rejected
: serial_env not added: not asked; walleye will meet the same refusal when it adds it.

About
: manifest-device-arch

---


<a id="2026-11-28-manifest-reads-serial-env-from-osfact-s-identity"></a>
### manifest reads serial_env from osfact's Identity

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Moved [device] into one osfact::declaration::Identity (codename, arch, serial_env); pack reads it, lpoco-manifest re-exports it; schema regenerated; tests: serial_env accepted and in schema, every [device] key of osfact's fixture accepted, pack refuses an unknown [device] key naming it. Landed lab-tools #487; programmer reviewed.

Considered
: Adding serial_env to the manifest's own Identity (a second definition, drift).

Rejected
: A second definition in lpoco-manifest: osfact's type is the one definition, as for arch.

About
: manifest-device-serial-env

---


<a id="2026-11-28-osfact-way-back-confirmed-and-plan-values-quoted"></a>
### osfact way back confirmed and plan values quoted

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Built and landed lab-tools #492: back_on host argv confirms the way back within its wait (retry, kill at the bound, a failed send still confirmed); to/root absolute and quoted, receive/command/check split and word-quoted, unquotable values refused at read. Programmer review: all findings applied except fastboot way back (follow-up item) and run-time expect panics on an unread Plan (left as a read-only invariant).

Considered
: back_on as TCP address; down-first detection

Rejected
: see decision 2026-11-28-osfact-way-back-confirmed-by-a-host-back-on

About
: osfact-install-way-back-confirmed-and-quoted

---


<a id="2026-11-28-builder-osfact-first-release"></a>
### osfact's first release, osfact-v0.1.0

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: release-plz.toml: osfact released (git_release_enable), version 0.1.0 with its changelog entry; assets.yml: an osfact job attaches osfact-x86_64 and its sha256 to osfact-vX.Y.Z; osfact/docs/README.md: how to install. Proof test lpoco/tests/release_osfact.rs seen failing first. Landed as lab-tools #496; read back from main: release osfact-v0.1.0 exists with both assets, sha256 -c OK; pack now on walleye's device.toml (main) and install now --dry-run list boot, push, enter, way back.

Considered
: release-plz tags the Cargo.toml version when no tag exists, so 0.1.0 is set by hand (confirmed by the release run). Programmer review found two weak checks (an upload-order assert that could not fail, a test pinning the moving version); both fixed.

Rejected
: A separate workflow file for osfact: the assets workflow already runs after Release and finds tags at HEAD. A test pinning version 0.1.0: it would turn main red at the next osfact release.

About
: osfact-first-release

---


<a id="2026-11-28-osfact-pack-a-relative-out-left-apk-without-its"></a>
### osfact pack: a relative --out left apk without its keys

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Reproduced walleye's UNTRUSTED APKINDEX on the lab machine (clean, no /etc/apk): only with a relative --out. Fixed in lab-tools #498 (out_dir absolute at the edge), released osfact-v0.1.1 (#499).

Considered
: Bringing Alpine's keys into the build (the item's guess): they already come from the pinned alpine-keys package.

Rejected
: Copying keys from the host or a second key source: the profile pin already names and checks them.

About
: osfact-pack-trusts-the-profile-keys

---


<a id="2026-11-28-osfact-receiver-job-control"></a>
### osfact receiver job control: built, held by a red main

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Receiver line gets </dev/null; pty (bash -i via script) stand-in tests, old line seen stopped first; PR 501 open.

Considered
: Taking walleye's Shell::background as is: osfact's shell() already sends the line alone, so only the input redirect was missing.

Rejected
: Hand-editing the lpoco/health/tone versions to 0.54.6 to get green: release machinery, its own item.

About
: agnostic-layer

---


<a id="2026-11-28-release-family-skipped-members"></a>
### Family versions after release 499

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Reproduced the skipped members in a release-plz fixture, added osfact to every family changelog_include, aligned lpoco, health, tone, ffs-acm to 0.54.6, landed lab-tools #503; main ci, Release, Assets, Packages green; the four 0.54.6 tags exist; release PR 504 (0.54.7) is the one bump for this fix, left for the usual landing.

Considered
: programmer review: only risk was the missing 0.54.6 tags and a double bump; checked after the merge, tags present, PR 504 goes 0.54.6 -> 0.54.7 once.

About
: agnostic-layer

---


<a id="2026-11-28-osfact-receiver-job-control-item-closed-released"></a>
### osfact receiver job-control item closed: released as osfact 0.1.2

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Found the first ready item already built and merged (#501) and released in #505 as osfact-v0.1.2 (fix is an ancestor of the tag; binary and sha256 assets present); closed it with its proof. Next ready: osfact-enter-observable (rank 1).

Considered
: Building osfact-enter-observable in the same run - left for the next builder, one item per run.

About
: osfact-receiver-job-control

---


<a id="2026-11-28-osfact-enter-observable-built"></a>
### osfact enter observable built and released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Built the run log, the shared enter lines and check_wait test-first over the loopback pty stand-in; reviewed by programmer; landed #506; released osfact 0.2.0.

Considered
: A Logged device wrapper over editing every call site.

Rejected
: A Python or shell glue for the edits (practice 21).

About
: osfact-enter-observable

---


<a id="2026-11-28-osfact-root-gets-the-links-install-scripts-would"></a>
### osfact root gets the links install scripts would make

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Surveyed the scripts apk skipped at pack, read from a real root's scripts.tar.gz; built root_links (profile-named link lists, required paths, no escape from the root); programmer review applied (path escape, source claims); landed #511, released osfact-v0.3.0.

Considered
: qemu-user via binfmt (a host dependency): not needed, the survey showed only busybox's links matter for boot.

Rejected
: A hard-coded busybox step in src/: the profile names the per-distro step.

About
: osfact-root-applies-package-scripts

---


<a id="2026-11-28-builder-osfact-enter-binds"></a>
### osfact enter binds built and released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: lab-tools #515 (binds; tests first seen failing; programmer review applied: the failing-mount test hit mkdir, dev-pts before dev now refused), released as osfact 0.4.0 in #514.

Rejected
: see decision 2026-11-28-enter-binds-are-a-named-list

About
: osfact-enter-binds

---


<a id="2026-11-28-lab-tools-builder-osfact-tables-one-reader"></a>
### osfact's tables read by osfact alone

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: osfact::declaration::check is the one strict reader of [device] and [install]; lpoco-manifest keeps install, arch, serial_env and later osfact keys as unread toml values with schema from osfact's types; lpoco-lab manifest check calls osfact. Tests written first, seen failing. Reviewed by programmer: fixed a corrupted SPDX header and a stale doc.

Considered
: A flattened rest map on [device] so later osfact keys pass.

Rejected
: Strict [device] in the schema: a flatten rest map cannot carry additionalProperties false, so the schema no longer flags an unknown [device] key (check does).

About
: osfact-tables-one-reader

---


<a id="2026-11-28-lab-tools-builder-ask-author-direct"></a>
### lab-tools-builder: ask_author through ntfy

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: lab-tools #523 landed: attended/src/notify.rs, LPOCO_ATTENDED_NOTIFY, tests/notify.rs with a stand-in ntfy server (seen failing first). Review fixes: header injection (Title one line, data-raw), poll errors said once, curl timeouts 2/5 s, token required, since from the server's stamp.

Considered
: Review items left: stale phone notification after a terminal answer or timeout; the http button posts without credentials, so the reply topic must be writable without auth or the button dropped; polling inside the wait loop blocks up to 5 s on a dead server.

Rejected
: Moving the poll to a thread now: the bound is small and the loop's stop flag is still read between calls.

About
: attended-ask-author-direct

---


<a id="2026-11-28-lab-tools-builder-notify-token-optional"></a>
### lab-tools-builder: notify token optional, tests pinned off the author's file

Project
: linux-phone-oco/docs

Entry date
: 2026-11-28

Done
: attended-notify-token-optional built and released (0.46.16, #525/#526). Orchestration's urgent message: my first tests flooded the author's phone via the default notify file; added common::quiet to all 9 test files plus a sentinel-HOME proof, landed with the fix.

Considered
: Ordering: the token fix should have shipped with the pin; the default-file fallback was the trap.

About
: attended-notify-token-optional

---


<a id="2026-11-28-osfact-schemas-and-check"></a>
### osfact: schemas from the types and osfact check

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Landed lab-tools #527 (read back from main e913bae): osfact::schema (draft-07 schema per file kind, committed, byte-equal test), osfact::relations and the schema and check commands; programmer review applied: check resolves image paths as install does, digests lowercase, --parts needs --device. Item stays in-progress, rest in its note.

Considered
: check sharing pack's declaration rules (arch, back_wait, partition_size): left as follow-up

Rejected
: Schema of [boot]: it keeps the lab's own keys, so additionalProperties false would flag them; a hand-written schema: one source is the types

About
: osfact-typed-data-and-check

---


<a id="2026-11-28-land-re-runs-a-completed-stuck-run-directly"></a>
### land re-runs a completed stuck run directly

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Test first (cases 8-9 failing), then rerun_stuck in lab-machine bin/land: completed run re-run with no cancel, otherwise cancel then re-run; one re-run, second stall refuses. Landed as lab-machine#161, read back from main. programmer review: no logic defect; anchored the re-run assertion.

Considered
: Fake gh built from the decision text of google-walleye-lab#1416, not captured GitHub output; first live stall confirms.

About
: land-reruns-a-stuck-check

---


<a id="2026-11-28-lpoco-host-releases-release-prs-land-by-timer"></a>
### lpoco host releases: release PRs land by timer

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: Looked at the chain: change -> release-plz PR (needs land --release, no checks) -> tag -> rhizoid-bump (hourly, lands and supersedes bumps by itself) -> lpoco-host-follow. Built lpoco host releases [now] and the [releases] table in lab-tools (#531), proof test first seen failing, programmer review applied (first PR in gh order, trust land's own released line, recheck clean main before land, AGENT_NAME signed).

Considered
: A workflow merging the release PR: GITHUB_TOKEN merges start no release workflow, so no tag; a PAT secret is not mine to create.

Rejected
: Landing in rhizoid-bump: another repo's tool and hourly. Waiting on a session: the cost the decision removes.

About
: bump-prs-land-in-the-release-chain

---


<a id="2026-11-28-osfact-check-shares-pack-s-refusals"></a>
### osfact check shares pack's refusals

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: lab-tools #533: relations::packable, one function for what pack needs of a declaration, called by check --device and pack; tests first (arch, back_wait, partition_size, no [boot], mistyped [boot]), reviewed by the programmer agent.

Considered
: Naming the boot field in the refusal; a named tuple instead of (Arch, Boot) (kept: two callers).

Rejected
: Leaving check passing a declaration with no [boot] (pack refuses it).

About
: osfact-typed-data-and-check

---


<a id="2026-11-28-author-agents-look-around-unprompted"></a>
### The author: do agents now look around on their own, without a nudge?

Project
: linux-phone-oco/docs

Entry date
: 2026-11-28

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-28): "does agents now know to not dig themselves too much into a problem but look around, look how its done in the world, look similar setups, solutions, look at the big picture of the whole project and so on, we dont need to nodge them with this manually ? as we had this conversation before and did some measures for it". The Top's finding: the hindrance rule lives in ideal-agent's coordinator card and look-around-first, not in the keeper or builder cards, and nothing in the data enforces it - that day still took nudges (iommu passthrough, stock Android's SMMU, the shell stall at check 13 three times). Orchestration queued ideal-agent a-repeated-stop-gates-the-next-run (the cards' line and the general ready rule, grenudi/ideal-agent #128) and docs ready-gates-a-repeated-stop (the first instance, in docs' ready query), both after the current walleye cut.

Considered
: A reminder in each brief only: rejected - it is in the coordinator card already and did not hold; the gate must be read off the data so a third run cannot be queued blind.

About
: self-explaining-structure

---


<a id="2026-11-28-research-stack-whole"></a>
### research-stack: the whole test stack against the standard one

Project
: linux-phone-oco/docs

Entry date
: 2026-11-28

Done
: Read walleye's osfact run, its init and judge, osfact install and the modem chroot from main and the kept runs (no phone touched). Found the check-13 shell loss is the harness (google-walleye-lab research walleye-osfact-check-13-is-the-harness-own-deadman, its failing test). Recorded research test-image-stack-whole-our-harness-vs-standard with 3 sources, decision 2026-11-28-test-image-boots-its-root-by-a-real-init, lab-tools items osfact-image-self-reboot-window, osfact-enter-by-switch-root, alpine-test-root-runs-its-services, and renewed the test-layer summary.

Considered
: cutting check 13 finer; Nura/pmbootstrap wholesale; LAVA's dispatcher

Rejected
: see the decision's rejected

About
: test-layer

---


<a id="2026-11-28-image-self-reboot-window-manifest-half"></a>
### Image self-reboot window: manifest half

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: lpoco-manifest: [images.NAME] self_reboot_window and Image::check_bounds (refuses bounds past the window, naming the steps; none declared refuses nothing; 0 refused at read); 5 tests, seen failing first; reviewed by programmer, findings fixed; landed as lab-tools #537, read back from main.

Considered
: Putting the check in lpoco-attended directly: it pins lpoco-manifest by released tag, so the field must be released first.

Rejected
: Hand-moving attended's pin: pins are moved by their mover only.

About
: osfact-image-self-reboot-window

---


<a id="2026-11-29-image-self-reboot-window-attended-half"></a>
### Image self-reboot window: attended half

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-28

Done
: lpoco-attended: Step::within(secs); boot_once of a memory-booted image opens its window (device_wait counts), bounded steps add, a boot another way or back_to_known_good ends it; Image::check_bounds refuses, naming the steps. 2 tests seen failing first, full suite green; programmer review: reset on other reboots, boot keeps its bound, limits documented; landed as lab-tools #541, read back from main.

Considered
: A pre-pass over every step so a real run is refused before the boot: steps are Rust closures run in order, so the program has no plan before it runs.

Rejected
: Refusing in a real run before the boot: not knowable without a plan; the dry run (the keeper's first run) is the gate. Unbounded steps count 0 s (not known yet), not refused.

About
: osfact-image-self-reboot-window

---


<a id="2026-11-29-osfact-enter-by-switch-root"></a>
### osfact enters a pushed root by switch-root

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-29

Done
: Landed lab-tools #543: Install.root_connection (ssh), WayBack.root_command, Device::connect_root/root_shell with defaults, Phase tracking so the way back goes over ssh after a handover (and also from the ramdisk shell when ssh ends non-zero); check required over ssh; binds and later steps refused with switch-root. Review by programmer fixed: lost handover answer is not a failure, ssh runs with -F /dev/null and no agent/control path, pipes drained, root_command is a raw shell line like command.

Considered
: A fixed handover line setsid switch_root ROOT CMD; a declared handover command per plan.

Rejected
: A declared handover command: its contract belongs to the ramdisk item, not guessed here. Treating ssh status 255 as a clean send: a refused connection gives the same code.

About
: osfact-enter-by-switch-root

---


<a id="2026-11-29-author-kernel-is-the-result"></a>
### The author: the result is one working kernel and its drivers; how does the kernel world organise this?

Project
: linux-phone-oco/docs

Entry date
: 2026-11-29

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-29): "i just get a feeling that our work is too smeared among instruments, when most of the work is the kernel, drivers ... the result of our work is one working kernel, and its drivers, not a bunch of workarounds ... i recently learned there is lore.kernel.org, and maybe there is a sense on researching this looking at how all this is organized with a perspective on how we do it, where gaps and overlaps are ... how we discover kernel topics/features and how we assemble it as a whole, one resulting complete kernel and test it, make sure there are no conflicts between features". Orchestration queued one research lead (capable model), kernel-work-organised-like-the-kernel-world, right after the running osfact builder, one agent at a time; walleye's rolling list item waits on its decision.

About
: self-explaining-structure

---


<a id="2026-11-29-research-kernel-org"></a>
### research-kernel-org: kernel work organised like the kernel world

Project
: linux-phone-oco/docs

Entry date
: 2026-11-29

Done
: Read walleye's topics, lists, int/ tags, dt/ and build/ from main and the kernel world (lore and b4, the qcom tree, linux-next, qcom-next premerge, KernelCI, sdm845/msm8998-mainline, pmOS's msm8998 kernel). Decided: all walleye kernel work in topics with board dts and defconfig inside, one proven list re-built and boot-tested on every topic change and refusing a conflict, sends only from a proven tag. Backlog in lab-tools (kernel-proven-list-gate) and google-walleye-lab; the failing check kernel-from-proven-list in walleye's health suite.

Considered
: per-release flattened branch, overlays, own KernelCI, linux-next base, daily timer

Rejected
: as in the decision's rejected

About
: self-explaining-structure

---


<a id="2026-11-29-kernel-propose-gates-the-proven-list"></a>
### kernel propose gates a topic into the proven list

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-29

Done
: Built lpoco-bringup kernel propose (lab-tools #547): record checks, rhizoid assemble into N+1, --build in its worktree, the keeper's health csv (check,result,run,tag); any refusal or error deletes the tag N+1 and leaves lists and device.toml; a pass writes known-good with test_run and tested_commit and names the tag in [images.NAME]. Found with real rhizoid 0.3.13: it rejects a run key and requires test_run plus tested_commit on known-good; rhizoid --done does not delete the tag; fixtures are its captured reports.

Considered
: A programmer review found a refusal could delete an existing proven tag (rhizoid returns unchanged:true), errors after the tag left N+1 behind, and health results not tied to the tag: all fixed in the landed commit.

Rejected
: Queueing the boot inside propose: the keeper and walleye lane own that; propose takes the results as a file. A scratch tag name: rhizoid names tags by count, so a refused tag is deleted instead.

About
: kernel-proven-list-gate

---


<a id="2026-11-29-lab-tools-builder-attended-window-bounds"></a>
### lab-tools-builder: attended window bounds fit the image

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-29

Done
: Two stages because attended pins a released lpoco-manifest: manifest boot_wait (#549, 0.58.0), rhizoid bump of the pin, then attended boot_once and check_from_within (#551, 0.46.22). Programmer review's three findings applied (at-most wording, edge test, sourced figure).

Considered
: One PR for both: impossible, the attended crate builds against the pinned tag.

Rejected
: Editing the pin by hand: rhizoid bump moved it.

About
: attended-window-bounds-fit-the-image

---


<a id="2026-11-29-alpine-test-root-services-part-1"></a>
### osfact enables services in the test root (part 1)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-29

Done
: Built [[enable]] (path, target) in osfact's distro profile, refusing a path wired elsewhere; fixture profile installs and enables the Alpine-packaged services; init scripts checked against captured package listings; a real root builds twice to the same bytes with the links read back. Landed lab-tools #553, read back from main; programmer review applied.

Considered
: A [[service]] name+runlevel table (osfact would know OpenRC); sysinit vs default runlevels follow Alpine's habit.

Rejected
: [[service]] with init knowledge in code: osfact names a package format, never a distro or init. pd-mapper and neard packaged here: not in Alpine, split into items.

About
: alpine-test-root-runs-its-services

---


<a id="2026-11-29-usb0-network-of-the-test-root"></a>
### usb0 network of the test root

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-29

Done
: Test first (osfact/tests/network.rs, seen failing), the [[file]] table, the profile's usb0 files and services, review by the programmer subagent applied (dnsmasq user, router/DNS options, bind-dynamic, symlink handling), landed as lab-tools #555 and read back from main.

Considered
: Whether networking finds usb0 at boot: assumed the switch_root init binds the gadget first; the on-phone run proves it.

About
: alpine-test-root-usb0-network

---


<a id="2026-11-29-lab-tools-builder-attended-bounds-enforced-at"></a>
### lab-tools-builder: attended bounds enforced at run time

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-29

Done
: lpoco-attended: a step's within bound is its deadline; each devlab call gets the time left (or --call-limit if less), the step fails naming its bound, way backs run (not held to it), no call is started with no time left. lab-tools #559, release v0.46.24 #560.

Considered
: Review (programmer): host-command calls, boot steps and string-matching of the call-limit error are not covered or are coupled; nested run_step clears the outer deadline (as step.clear already does).

Rejected
: Typed error from run_limited and a Deadline/Allowance newtype: left for a follow-up, the string match is local to one call site.

About
: attended-bounds-enforced-at-run-time

---


<a id="2026-11-30-kernel-send-setup-with-author"></a>
### Kernel send setup with the author

Project
: linux-phone-oco/docs

Entry date
: 2026-11-29

Done
: With the author, step by step: send clone ~/kernel-send (push disabled, his name and grenudi@gmail.com local); OpenPGP brain key BE108B810C249539A73700B0B81624403236590D derived with passphrase2pgp 1.3.0 (re-derivation proven with -c), his name as primary uid, salt uid revoked, 2y expiry, signing subkey 253706E0A9839D12 kept, identity key removed from the machine (sec#), revocation certificate and public key in ~/signing-tools, a self-contained passphrase2pgp source copy proven to rebuild offline; key on keys.openpgp.org with email verified; b4 0.15.2/patatt from distro packages, patatt sign|validate PASS; kernel.org web endpoint authorised for grenudi@gmail.com; b4 send --reflect delivered a test patch to his inbox only (test branch deleted). How-to in upstream/SENDING.md. Nothing sent to any list or maintainer.

Considered
: patatt-only ed25519 key; standard gpg key with offline Certify on USB; Gmail SMTP as the main route; a Yubico Security Key C NFC

Rejected
: patatt-only and file-based gpg: core in files, not in his memory; Gmail SMTP main: app password and rate limits, kept as fallback; Security Key C NFC: FIDO only, no OpenPGP. The first --reflect tries failed (no destination; endpoint wants a recognised list) - the how-to carries the working form.

About
: upstream-forks

---


<a id="2026-11-30-neard-packaged-part-1"></a>
### neard packaged and delivered (part 1)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: packaging/neard (APKBUILD from upstream 0.20, OpenRC script run with -n, conveyor.toml), a neard job in packages.yml, osfact/tests/packaged_neard.rs (seen failing first); alpine:3.24 abuild gave neard, -openrc, -doc, -dev; conveyor built, signed and installed it on aarch64. Landed #561 and #563.

Considered
: github tag tarball vs kernel.org snapshot: byte-equal sha512; a tag in the github-pages environment policy

Rejected
: kernel.org snapshot as source (check-apk-origin wants a public tag URL); a pushed tag as trigger (pages environment is main-only; loosening it is the repo owner's setting); -p as neard's default option (it takes a plugin list, caught in review)

About
: alpine-neard-packaged

---


<a id="2026-11-30-author-osfact-design-review"></a>
### The author: explain osfact's design to me - is it elegant, does it beat one-off Python builders?

Project
: linux-phone-oco/docs

Entry date
: 2026-11-30

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-30): "when it comes down to osfact i dont feel much confident with it yet, as it touches a lot of domains that im not yet familiar with and i dont really know the design our builders chose, i mean to understand how elegant it is, so that it really is what we aimed it to be, and really does gives advantages over making a bunch of oneoffs with python how its mostly done in the world and in the end all their work contributes to only their distribution". Orchestration queued one research lead, osfact-design-review-for-the-author, after walleye's running builder; the Top starts the session.

About
: agnostic-layer

---


<a id="2026-11-30-research-osfact-design-review"></a>
### Research: osfact design review for the author

Project
: linux-phone-oco/docs

Entry date
: 2026-11-30

Done
: Read osfact on lab-tools main c77a6b7 (0.7.2), its decisions, and walleye's use (device.toml, rootfs/osfact-alpine.toml, build/initramfs-osfact-*); compared with NixOS modules, Yocto, postmarketOS, mkosi, debos, mmdebstrap and OpenWrt's Image Builder. Explainer research/agnostic-layer/2026-11-30/osfact-explained.md; research osfact-design-review; decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro for the author's word; five change rows in lab-tools, osfact-part-unit first.

Considered
: Whether osfact's engine should change: no - its cut (format adapters, boot adapters, data) is the world's best one.

Rejected
: Adopting NixOS or Yocto's description language; parts as distro packages first (format-bound); keeping per-device profiles.

About
: agnostic-layer

---


<a id="2026-11-30-author-approves-osfact-parts-on-a-condition"></a>
### The author approves osfact's parts decision, on the condition of a researched design note first

Project
: linux-phone-oco/docs

Entry date
: 2026-11-30

Done
: Relayed by the Top Coordinator, the author's words verbatim (2026-11-30), on decision 2026-11-30-osfact-parts-are-declared-units-profile-is-the-distro: "I do, if the descission, and propesed design is itself done with a proper lookerout, research, consideration of whats best, with canons, software design and so on, then yes, all the domain language pieces, units considered, researched what makes a distro, the full picture is taken into the accound and seen how it all fits elegantly cleanly, selfexplanitory and so on ... just so we are sure we are striving for the best we can, and taking the best from world's experience". Orchestration recorded the approval with its condition and made the condition the first step of osfact-part-unit, before any code: osfact-part-unit-design-note (a researched design note, landed and reviewed by the canon), which osfact-part-unit and the remaining osfact rows wait on.

About
: agnostic-layer

---


<a id="2026-11-30-osfact-pack-switch-root"></a>
### osfact pack writes switch-root plans (0.8.0)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Failing tests first (4), then the declaration types and pack; the programmer review's points fixed (path match not substring, refusals name the declaration's keys, no expect); CI caught manifest/device.schema.json stale, regenerated; landed #566, released 0.8.0 (#567), read back from main.

Considered
: Putting the cross-field rules into declaration::check (the review's point): left to pack and install::read, which already hold them; moving them is a later cleanup.

Rejected
: A substring test for the old-root check: it misses 'test -d /mm' and hits /var/mm/x.

About
: osfact-root-to-ram

---


<a id="2026-11-30-osfact-way-back-after-success"></a>
### osfact install: a way back after a good run (after = way-back)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Failing tests first, then the plan field after (stay default, way-back): after every step the way back is sent (root ssh first after a switch-root) and confirmed by back_on; stay says the root stays in the report. Programmer review: a send that fails (ssh 255, ramdisk shell gone) must still be confirmed by back_on - go_back now shared with the failure path; tests added for that and for the ramdisk plan. Landed #570 (PR title fixed after the kind check), read back from main.

Considered
: A verb on the command line instead of a plan field: the plan is what the keeper edits and what pack writes.

Rejected
: Running the way back always after success: a real install stays in the root.

About
: osfact-root-to-ram

---


<a id="2026-11-30-osfact-declares-after"></a>
### osfact declares after

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: osfact's declaration reader takes [install] after, pack writes it into the plan, both schemas regenerated (osfact's and lpoco-manifest's device.schema.json, which embeds it); tests start from a device.toml (lab-tools #572, osfact 0.10.0, read back from main). CI once failed on the known flaky attended call-limit test (item attended-call-limit-test-flaky) and passed on re-run.

Considered
: Refusing after = way-back with a fastboot way back at read in install::read, so hand-written plans are covered too, not only pack.

Rejected
: A refusal in pack only: weaker, hand-written plans would still fail at run time after a good run, with the device already out of fastboot.

About
: osfact-pack-declares-after

---


<a id="2026-11-30-research-install-scripts-under-qemu"></a>
### Research: osfact install scripts under qemu-user

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: research-install-scripts (research-lead): looked at how apk/alpine-make-rootfs, pmbootstrap, mmdebstrap, debos, mkosi, Yocto, sysusers/rpm and NixOS get the packages' script effects; tried on the lab host an aarch64 Alpine root with apk.static as root of a user namespace with its own binfmt_misc and static qemu-aarch64 - every script ran, messagebus/klogd/dnsmasq/shadow and /sbin/init present, two builds differ only in machine-id and apk's log. Recorded research osfact-install-scripts-under-qemu, decision 2026-11-30-osfact-runs-package-scripts-under-qemu-user-in-a-user-namespace, items osfact-scripts-in-user-namespace and walleye-profile-drops-script-glue; failing test lab-tools osfact/tests/root_scripts.rs; item osfact-install-scripts-under-qemu done.

Considered
: declared effects (sysusers-like data), first-boot deferral, a VM per build, PRoot, a host binfmt entry

Rejected
: see the decision's rejected: each is unbounded, incomplete until boot, heavy, or needs root on the host

About
: agnostic-layer

---


<a id="2026-11-30-osfact-runs-package-scripts-in-a-user-namespace"></a>
### osfact runs package scripts in a user namespace

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Built osfact-scripts-in-user-namespace: osfact re-executes itself (osfact tree now) as root of unshare --map-auto --map-root-user --mount --kill-child; namespace binfmt_misc + pinned qemu-user (F flag) for a foreign arch; tar inside the namespace; tidy (backups, records, per_machine, shadow day); fixed umask and env. Programmer review found 8 points; fixed umask/env, tree-now guard, kill-child, strict tidy errors, dry-run shows the real command. Landed lab-tools #579.

Considered
: Failure leaves subuid-owned trees: kept, with the removal command in the error. Same-arch roots register nothing.

Rejected
: Keeping fakeroot for owners (a script's chown is in no database); a shell wrapper for umask (rustix umask instead).

About
: osfact-scripts-in-user-namespace

---


<a id="2026-11-30-osfact-design-note"></a>
### osfact design note: words, data, distribution x device

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Wrote lab-tools osfact/docs/design.md (backlog osfact-part-unit-design-note): the words, what makes a distribution, each fact's one home, walleye modem and NFC for Alpine and Debian, TOML vs a Rust program, a known shape, one distribution for every device, the canon principles, and the word 'part' left to the author (§9). Reviewed by the canon's programmer (15 findings: invalid TOML in examples, a false NFC claim, pd-mapper forced on walleye, contradicting merge rules, the Rust door's price, the usb0 address as a computed value today) and steward (9: home confirmed, 'part'/'image'/'try' collisions, commons homes, the brief first); all applied. Recorded research osfact-part-unit-design, decision 2026-11-30-osfact-declarations-stay-data-distribution-x-device (proposed, amends the parts decision), 15 concept rows, 18 sources.

Considered
: A Rust program as the declaration's source (the author's question); based_on with value overrides; a syn shape check now; top-level distributions/ in lab-tools.

Rejected
: See the decision's rejected: program-only, two doors now, a config language, templates in TOML, image.toml, value-overriding variants, a program shape check before its first user.

About
: agnostic-layer

---


<a id="2026-11-30-osfact-install-from-android"></a>
### osfact install starts from a phone in Android (from_android)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Failing test first (compile failure: no field, no method), then [install.from_android] read from device.toml, packed into the plan, run before step 1 through new Device::once (one try) and host (retried wait). Programmer review: probes and reboot must be single tries (a retried adb reboot and a 1 s probe kill gave false refusals), {serial} required in every argv, refusals tested, one argv_ok. Landed #587, read back from main.

Considered
: Putting the adb reboot in the way back's data; a Device method per adb/fastboot call.

Rejected
: A fixed adb reboot bootloader in code: the declaration says how a device reaches fastboot (the item's note). Retrying the reboot command: a side-effecting command is sent once.

About
: osfact-install-from-android

---


<a id="2026-11-30-osfact-part-built-and-landed"></a>
### osfact part built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Built osfact-part-unit (lab-tools #590) from design.md: part type with PartName newtype, tree lookup (device, distribution, commons; a name in two trees refused), compose (needs by Kahn order, ties by name; conflicts refused naming both), init, check of parts trees, schema part, --built. A programmer review found six defects (init tree failing check, same folder twice, repeated refusals, loop naming, unvalidated paths, control chars); fixed with tests before landing.

Considered
: Kahn order over DFS (needs first then name); a minimal OpenRC adapter inside compose until osfact-services-and-names-neutral; distribution key unpackaged for names with no package (neard) instead of an index lookup.

Rejected
: Reading docs' component list inside osfact (boundary: no outside base) - left as osfact-part-checks-against-bases; variants - own item.

About
: osfact-part-unit

---


<a id="2026-11-30-osfact-parts-root-measured-equal-to-today-s"></a>
### osfact parts root measured equal to today's

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Wrote the ignored real-build test parts_root.rs (lab-tools #594) comparing the roots of walleye's composed parts and today's profile; passes, 2044 entries equal. A first run failed on a missing [[emulator]], a second on /etc/machine-id (random per build) until per_machine was given to both.

Considered
: Review by the programmer agent: hashing moved into Rust, a pure difference function with a fast negative-control test, multiplicity kept, unreadable files named. A shared tests/common module is due on the third copy of fixtures() and scratch() (not done here).

Rejected
: Comparing the ext4 images: the tar of the tree is what the build keeps and lists file by file (not measured whether the images are equal too). Taking the profile as captured: it cannot build an aarch64 root with scripts on this host.

About
: osfact-parts-root-measured-equal

---


<a id="2026-11-30-part-keeps-one-meaning"></a>
### part keeps one meaning

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Renamed [part_builds] to [static_builds], the boot hook parts to inputs, attended --part to --stage, 85-parts.sh to 85-components.sh in lab-tools #597; each old word refused naming the new, tests per refusal; programmer review fixed README, the suite migration and --part=.

Considered
: Renaming attended's public part()/unknown_part too (done, so a lab bump renames in one change).

Rejected
: Keeping the old words as aliases: the item says refused, naming the new one.

About
: part-word-renames

---


<a id="2026-11-30-osfact-the-distribution-holds-only-the"></a>
### osfact: the distribution holds only the distribution

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Built and landed lab-tools #601 (read back from main). Moved the shared Alpine fixture to osfact/distributions/alpine/distribution.toml and made it the script-running Alpine (emulator pin, per_machine, no link_list); added distro::only_the_distro and compose's base-package rule; pointed pack/check/schema tests at it. Canon review: two points; the second (pack not exercised by CLI test) fixed, the first kept.

Considered
: Rule over every part of the tree vs only the selected parts: the distribution serves every device, so every part of the tree.

Rejected
: Refusing at distro::read: the root-build stage reads the composed profile, which legitimately carries files and links. A device-package list in the distribution: the parts already say what is a part's package.

About
: osfact-profile-is-only-the-distro

---


<a id="2026-11-30-osfact-script-build-measured-on-a-ci-runner-call"></a>
### osfact script build measured on a CI runner; call-limit test timing fixed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Added CI job osfact-scripts (lab-tools #603, landed, read back from main): what the runner says, apparmor userns sysctl lifted, e2fsprogs 1.47.2 built, root_scripts un-ignored passes. Fixed attended's call-limit test, whose bound counted the example's compile.

Considered
: Making the job continue-on-error (used only while measuring); a source of Alpine's mke2fs.

Rejected
: Building the host-binfmt fallback now: no host needs it. A fake clock for the call-limit test: the flaw was the clock's start, not the clock.

About
: osfact-scripts-on-ci-and-older-hosts

---


<a id="2026-11-30-builder-osfact-services-and-names-neutral"></a>
### Builder: osfact services and names neutral

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Built osfact's init adapter (openrc, systemd) and the distribution's [names] maps; proof test first seen failing, then green with the Debian fixture; programmer review applied (base-service wiring keeps its package, one service at two OpenRC levels allowed, empty/unsafe mapped names refused, preset path has one owner); landed lab-tools #607, read back from main.

Considered
: Making the real Debian root: needs the deb adapter (osfact-root-deb).

Rejected
: Index check of mapped names here: it is osfact-part-checks-against-bases'.

About
: osfact-services-and-names-neutral

---


<a id="2026-11-30-osfact-generates-the-ramdisk-from-the-parts"></a>
### osfact generates the ramdisk from the parts

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Built [ramdisk] in parts, its join in compose and osfact ramdisk now (ramdisk.rs, tests/ramdisk_from_parts.rs), review by the programmer (checks moved to compose, spec-fixed paths refused), landed as lab-tools #609.

Considered
: The list under the neutral name early-modules.list, not the hand ramdisk's display-modules.list; the busybox skeleton as the core part's files and a link, not in osfact.

Rejected
: A fixed busybox/sh skeleton in osfact (a device value in the tool); retiring walleye's hand ramdisks here (a device base is not mine to change).

About
: osfact-ramdisk-from-parts

---


<a id="2026-11-30-osfact-passes-over-a-parts-folder-s-readme-md"></a>
### osfact passes over a parts folder's README.md

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Test first (failed on 0.16.0 with the real parts/README.md), then tree::files skips README.md; docs rule and refusal text say so; scratch test pins that readme.md still refuses. programmer review applied. Landed #613.

Considered
: README.md only at the parts root; any depth chosen (a map in each README)

Rejected
: A changelog line by hand: release-plz writes it from the fix commit

About
: osfact-commons-readme-refused

---


<a id="2026-11-30-osfact-per-machine-files-absent-for-openrc"></a>
### osfact: per-machine files absent for OpenRC

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: per_machine_form in the distribution (empty default, alpine absent), settle_per_machine, schema, fixtures, docs; landed #617, released 0.17.0 (#618).

Considered
: A per-file form, a bool 'remove'; the author's look: dbus fails on an empty machine-id, systemd takes empty.

Rejected
: A per-file form or a bool: the form is the distribution's one fact, not each file's. Testing absence on debugfs stderr text: CI's real build showed stdout is empty for a missing path, so the check stats a known file first.

About
: osfact-machine-id-absent-for-openrc

---


<a id="2026-11-30-osfact-a-profile-s-own-apk-repository"></a>
### osfact: a profile's own apk repository

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-11-30

Done
: Looked first: neard published (front page, aarch64 APKINDEX 200), neard-openrc's init path captured from the apk. Test first (tests/own_repository.rs, failing), then [[repository]] in distro.rs, -X in apk.rs, key into a copied keys dir in rootfs.rs; programmer review fixed: a key never overwrites a trusted one, END line required, more refusals, no-repository case. Landed #619; real build holds neard.

Considered
: key as a pinned download from the pages (needs a non-tar fetch; trust from the network); key as a path relative to the profile (breaks when pack writes the composed profile elsewhere)

Rejected
: Key by path or by download: a profile that carries its public key text is whole after compose, and the test compares it to packaging/alpine/*.pub. Changing the shared distribution in the same change: it moves walleye's pack, so its own item.

About
: osfact-own-apk-repository

---


<a id="2026-12-01-orchestration-lanes-hand-slot-directly"></a>
### Lanes hand the slot to each other directly

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: Recorded the decision 2026-12-01-lanes-hand-the-slot-to-each-other-directly: walleye and lab-tools pass the slot without the Top

About
: agent-folder

---


<a id="2026-12-01-distribution-takes-our-repository"></a>
### The shared Alpine takes our repository

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: osfact-distribution-uses-our-repository: [[repository]] moved into distributions/alpine/distribution.toml, neard no longer unpackaged, proof test seen failing then passing, design.md updated; lab-tools #623, read back from main.

Considered
: Reviewer: key text in three copies; pinned the distribution's key to the packaging file by include_str. unpackaged field now used only by a test: left to its owner.

Rejected
: Editing the CHANGELOG by hand (release-plz writes it).

About
: alpine-neard-packaged

---


<a id="2026-12-01-osfact-check-form"></a>
### osfact check is one shell line

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Tests first (seen failing), shell_line form, schemas regenerated (osfact x2, manifest), names_path sees shell operators after the programmer review; landed #625.

Rejected
: see decision 2026-12-01-osfact-check-is-one-shell-line

About
: osfact-root-to-ram

---


<a id="2026-12-01-osfact-file-paths-checked"></a>
### osfact checks [[file]] paths at read

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: osfact refuses an absolute, empty, .. or repeated [[file]] path when a profile or part is read, naming it; one path rule (root_links::plain) shared; schema doc updated; real-build test asserts etc/network/interfaces. Landed #629, released 0.18.3.

Considered
: programmer review: compare repeats by components, one shared rule, schema doc - all taken.

Rejected
: Keeping the refusal at compose: later than read, after the build began.

About
: osfact-file-paths-checked

---


<a id="2026-12-01-lab-tools-builder-attended-bounds-host-commands"></a>
### lab-tools-builder: a bounded step's deadline covers host commands

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: attended-bounds-cover-host-commands: host_call (one place) cuts host commands and retry waits at the step's deadline; typed call::CallError; lab-tools #633, lpoco-attended 0.47.9. programmer review fixed: a vacuous test step, a wait error that dropped the last failure, a try begun at the bound.

Considered
: Binary-level tests for run_argv/ensure_image and way-back-not-held (review point 5): left as a follow-up.

Rejected
: Bounding only call_devlab again: the same hole would stay for gates and ensure.

About
: attended-bounds-cover-host-commands

---


<a id="2026-12-01-osfact-device-declaration"></a>
### osfact owns the device-neutral tables

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Built osfact-device-declaration: layer.rs and the Boot type moved into osfact, manifest re-exports, [[install.step]] typed, schemas regenerated, programmer review answered (clippy, bringup format check, replaced tests); lab-tools #635, osfact 0.19.0 #636.

Considered
: Moving the lab keys (gadget, to_bootloader) out of Boot: kept in it, so the table has one definition.

Rejected
: A shim keeping manifest::Boot beside osfact's (the duplication the item removes).

About
: osfact-device-declaration

---


<a id="2026-12-01-osfact-distro-profile-was-already-built-marked"></a>
### osfact-distro-profile was already built: marked done from its proof

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Picked the first ready build item (osfact-distro-profile, rank 13). Its work was already on main from earlier osfact items; ran its two proof tests in a fresh worktree of origin/main 93ce501: both pass. Marked done.

Considered
: Building more: nothing left of the item's note; the profile type, schema and both fixture profiles exist.

About
: osfact-distro-profile

---


<a id="2026-12-01-bringup-through-bootformat"></a>
### bringup routes image pack and check through osfact's BootFormat

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: lab-tools #639: lpoco-bringup image::pack/check look the format up by the manifest's [boot] format (osfact::boot::format); an unknown format is a refusal / one failed finding; 4 new tests, bringup suite and osfact boundary + seam green; programmer review applied (byte-equal default vs named, clean check).

Considered
: Moving the whole layer package model in the same change.

Rejected
: Moving layer/src/lib.rs as is: it names archlinux, debian, fedora, alpine in code and comments, so osfact's no_names_in_source seam test refuses it; opened osfact-layer-packing-seam for the choice.

About
: osfact-boot-and-pack

---


<a id="2026-12-01-osfact-package-table"></a>
### osfact [package] table, stage 1

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Built the [package] table in osfact's distribution.toml and its reader: packager, dependency form with operator spellings, bootimg tools, export target; alpine declares it; test seen failing first; reviewed by the programmer subagent; landed as lab-tools #641, read back from main.

Considered
: Moving the whole layer model in one change: about 1100 lines and 3000 lines of tests keyed on Format, with deb, rpm and archlinux distribution files that do not exist yet.

Rejected
: Dropping packager for [distro].format: format is osfact's adapter name, nfpm's key is its own word (archlinux), as the decision lists it.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-osfact-package-model-moves-in"></a>
### osfact nfpm model, stage 2a

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Moved the format-neutral package model and nfpm config from lpoco-layer into osfact::nfpm (lab-tools #643); distribution files for debian, fedora, archlinux carry [package] (table-only); layer reads each format's table by its [distro] format; proof osfact/tests/nfpm_model.rs (seen failing when debian's form was broken) and layer/tests/pack.rs each_format_reads_its_own_table; seam test unchanged and green; programmer review's findings fixed (row chosen by format not position, fedora repositories, debian names carried, table-only pinned by a test).

Considered
: Moving packages() and add_boot_trigger too: they branch on Format in ways the decision does not name as data (init glue, initramfs forms, boot trigger kind), so stage 2b needs orchestration's shape first.

Rejected
: Inventing the remaining per-format differences as [package] keys unasked; a layer-local copy of the tables for rpm and archlinux (duplicates the data the decision moved).

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-archive-never-holds-the-next-step"></a>
### A refused archive never holds a lane's next step

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: walleye's coordinator held the neard run behind asking the author to archive run 17's keeper (archive refused: a leftover task), against its brief's 'archive after, never before'; the brief now says the lease and run status decide, not the sidebar

About
: agent-folder

---


<a id="2026-12-01-run-17-wait-loop-stopped"></a>
### Run 17's endless pgrep wait stopped, its keeper archived

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: A walleye keeper's background wait used pgrep -f on a pattern in its own command line, so it never ended and the app refused to archive the session; stopped by orchestration on the author's word, session archived; the keeper brief now says to stop the session's own background tasks before the report

About
: agent-folder

---


<a id="2026-12-01-osfact-file-name-template"></a>
### osfact file_name template, stage 2b first slice

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: lab-tools #647: Format::file_name_for and APK_RELEASE became [package] file_name/release/[package.arch] in the four distribution files; osfact/tests/package_file_name.rs seen failing first (names from layer/tests/pack.rs 427-440). Programmer review found a re-substitution of values, a stray } passing and unchecked arch words: fixed by one-pass form_parts shared by check and file_name.

Considered
: Doing all of 2b in one change: too large for one reviewed landing; cut by mechanism, the value-form first.

Rejected
: Chained str::replace for the placeholders: a name or version containing {arch} is rewritten again.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-builder-osfact-package-mechanisms"></a>
### osfact package mechanisms landed (#650)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Typed [package] keys initramfs tool, boot_trigger kind, firmware kind, first_install in the four distribution files, read by osfact (unknown refused at read), mechanisms implemented once in osfact/src/mechanism.rs; lpoco-layer packages(), check(), add_boot_trigger() dispatch on them and on [distro] init. osfact/tests/package_mechanisms.rs (seen failing first) and all layer tests pass. Review by programmer: comment line of the kernel-install plugin changed (seam test bans distro names); silent-default gaps closed in check().

Considered
: Moving firmware_service and init dispatch through osfact::initsys::for_init (reviewer finding 4)

Rejected
: Reverting export_tree's Format::Deb index: kept, commented.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-osfact-firmware-service-moves"></a>
### osfact: firmware service and init preset answer move in (stage 2c)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Moved firmware_service and its script from lpoco-layer into osfact::nfpm; added InitSystem::presets_units and used it in layer for the four systemd checks; osfact/tests/firmware_service.rs. Landed as lab-tools #652, read back from main.

Considered
: Making firmware_service come from InitSystem now

Rejected
: Renaming LPOCO_FW_ROOT now: layer/tests/firmware_service.rs sets it; a separate change.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-osfact-seam-layer-level-tests-of-check-refusals"></a>
### osfact seam: layer-level tests of check refusals and join_scripts

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: lab-tools #656: check() delegates to check_table(layer, format, table) so a distribution table lacking first_install, initramfs, firmware or boot_trigger is refused (tested for each, with the real table accepted first); join_scripts public and tested (one shebang, None cases). 35 pack tests pass, clippy clean; programmer review found no defect.

Considered
: building a fake Format: the real tables always name every mechanism, so a table passed in is the least change

Rejected
: a test-only cfg seam: check_table is also the honest form of the rule

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-osfact-kernel-install-plugin-pinned"></a>
### osfact kernel-install plugin pinned by running it

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: lab-tools #658: osfact/tests/kernel_install_plugin.rs runs the plugin boot_trigger(KernelInstall) writes under sh against a stub image script (arguments, initrd search order, $5, the two failures, remove); a mutation of the add guard and output name fails two. Item stays in-progress: left are moving layer/tests of moved code into osfact/tests and tests of materialize, kernel_package, outside_links, bootimg_script.

Considered
: a golden text of the body (pins a comment, not behaviour)

Rejected
: golden file: it would fail on any comment edit and pin nothing about what the plugin does

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-lab-tools-builder-osfact-seam-tests"></a>
### lab-tools-builder: osfact tests its moved nfpm code

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Added osfact/tests/nfpm_files_kernel_bootimg.rs (12 tests): materialize, kernel_package with its link check, bootimg_script incl. a run with a stand-in mkbootimg, from the walleye fixture declaration; sources named per test. Seen: a mutation of outside_links failed 2 of them. Programmer review: sources named, a mutex against ETXTBSY, yaml of the kernel package added. Landed lab-tools #661, read back from main.

Considered
: moving layer/tests/pack.rs whole

Rejected
: deleting the layer/tests copies now: they still cover the lpoco-manifest path and packages() by format, which osfact does not hold

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-osfact-neutral-names"></a>
### osfact writes its own name, not lpoco's

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Test first (no_caller_name_in_what_osfact_writes) failed on LPOCO_ and 'generated by lpoco' in osfact/src; renamed to OSFACT_FW_ROOT, OSFACT_DTB_ROOT, 'generated by osfact'; layer and osfact tests pass; programmer review clean; landed lab-tools #665, read back from main. Consumers outside the repo (a device image exporting LPOCO_DTB_ROOT) were not checkable.

Considered
: A case-insensitive check; left narrow since doc comments still say lpoco-manifest.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-author-asks-bringup-on-the-composed-base"></a>
### The author asks: bring up on the composed base, with an on-phone check suite

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01, after walleye run 19 (relayed verbatim in part by the Top Coordinator): "why dont we run a small research on how things currently are ? ... we have a good design for osfact, that allows us to compose distro image, and we have a proper kernel composition. why not use it for bringing up as well ? ... that approach of using only the thing we are trying to bring up was relevant when we had nothing to work upon, now we do ... always add ontop of a working recepies, working composition of osfact so everything that was bringed up before stays up, and we can start supplying little test procedures on the phone, that will gather relevant logs, statuses and info on all that was made working, to monitor and notify lab if anything goes out of place, and silent on ok. ... that was our direction, we just had weaker tooling and weaker organizing system before. again, to look around, research, consider."

Recorded by orchestration; a research lead is queued for the next lab-tools slot: bringup-on-the-composed-base.

About
: bringup

---


<a id="2026-12-01-author-research-looks-inside-first"></a>
### The author: the composed-base research looks at our own project first

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01, amending the research on bring-up on the composed base (relayed verbatim by the Top Coordinator): "it should look around not only at that but at our own project, we have moved towards more than once, and its important to understand where things are in our organizing, again we already parts of that research earlier, so need to have awareness of them and of how our systems and directions are". The research's first and largest part is now inside our own project: earlier steps toward this direction, and how our organizing works now. The outside look comes after. Its decision says what it continues and what it changes, citing those records.

About
: bringup

---


<a id="2026-12-01-research-bringup-on-the-composed-base"></a>
### Research: bring-up on the composed base

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: Inside first through the bases (docs, google-walleye-lab, lab-tools, surya-lab): every piece exists - proven list and kernel propose, osfact parts with proving runs, lpoco-health, lpoco-lab watch's baseline, lpoco-attended - never joined on walleye (login none, the proven list behind all of parts-into-topics, asks off the phone). Recorded research bringup-on-the-composed-base-how-it-stands (material research/bringup/2026-12-01/), sources lava-interactive-tests, pmos-device-categorization, kernelci-regzbot, decision 2026-12-01-bringup-on-the-composed-base, test composed-base, lab-tools rows osfact-image-says-its-composition, health-watch-notifies-a-change, health-openrc-after-boot, attended-ask-on-the-device-screen; walleye's half (failing check composed-base.sh, four rows, proven list re-ranked) in google-walleye-lab.

Considered
: Lifting the composed-base check into lab-tools' suite now: lab-tools lands only through its builder; folded into osfact-image-says-its-composition.

Rejected
: LAVA/KernelCI as runner (Python, a farm for one phone); kernel-only composition (no silence); re-ordering the modem before touch.

About
: bringup

---


<a id="2026-12-01-author-asks-where-everything-currently-is"></a>
### The author asks for a drawn map of where everything currently is

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01, verbatim (relayed by the Top Coordinator): "can it also draw diagrams in .md like it did before, for a where-everything-currently-are.md on the docs (i like how another agent did diagram in .md) that will show all of our systems and their relations, (latest, the best way) and our latest flows, again the best way, what we have and what it is for, what it gives, and how what it gives is used further in the flow and sideartifacts like working usable machine (smartphone) systems and so on". Made by the composed-base research lead: research/bringup/2026-12-01/where-everything-currently-is.md (mermaid, in the style of research/agnostic-layer/2026-11-30/osfact-explained.md): the systems and their relations, a table of each system's purpose, product, next user and state (works, built not joined, designed) read from docs, google-walleye-lab and lab-tools main, the flows (conveyor, bring-up on the composed base, kernel to proven list, image to phone and back with the A/B fallback, upstream, records), the products, and what is not joined yet; linked from MAP.md.

Considered
: A file at the repository root as he named it: the root's files are the steward's; the research folder holds material and MAP.md points to it.

About
: bringup

---


<a id="2026-12-01-author-asks-where-the-bringup-table-is"></a>
### The author asks where the bring-up table is, and how a topic binds to a step

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01 (relayed verbatim in part by the Top Coordinator): "dont we have bring-up table for this ? ... a relation for topic/feature can be bound to a bringup item ... how do we actually have it ?". What we have: bringup_steps, bringup_step_edges (its group barely used) and step_status. But step_status.proven_on names one-off images (touch-input done on boot-z21.img, while run 19 found no touch), and no field ties a step to its kernel topic. Queued as docs row bringup-steps-done-on-the-base, following decision 2026-12-01-bringup-on-the-composed-base.

About
: bringup-steps

---


<a id="2026-12-01-osfact-writes-the-image-s-composition"></a>
### osfact writes the image's composition

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Built osfact-image-says-its-composition: compose::Image keeps each part's proving run; pack::composition_text and add_composition put usr/share/osfact/composition into the distribution's files (refused when a part sets the path). Tests: 7 in osfact/tests/composition.rs, the walleye check as fixture. Landed lab-tools #669 after a programmer review (two findings fixed: path set twice, written distribution tested).

Considered
: Writing the file in rootfs after the tree; chosen the profile's files so the tree build places and tars it like any file.

Rejected
: A kernel line from a device kernel list: the declaration's [layer.kernel] tag is what osfact reads today.

About
: osfact-image-says-its-composition

---


<a id="2026-12-01-composed-base-check-lifted-into-the-health-suite"></a>
### composed-base check lifted into the health suite

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Lifted walleye's composed-base check into lpoco-health's suite (lab-tools #672); the kernel mark is the device's value, a phone declaring none skips (not known yet); osfact's fixture copy removed, its test runs the suite check.

Considered
: Hardcoding -proven- in the suite (rejected below); checking only osfact's composition file.

Rejected
: A hardcoded -proven- mark: it is walleye's name; a device value in health.env says it per phone. Failing on phones with no mark: a phone that declares no composed base is not known yet, not broken.

About
: health-lift-composed-base-check

---


<a id="2026-12-01-health-once-after-boot-under-openrc"></a>
### health once after boot under OpenRC

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: after-boot command with argenv, OpenRC script, -openrc subpackage, tests; programmer review fixed: pidfile for stop, log file, test that the wait really waits, sh -n of the script; licence check caught the missing SPDX line

Considered
: a pure shell wait in the script (untestable on the host); command_background like neard (shows crashed after exit - same issue remains, unverified)

Rejected
: a Python or shell-logic wait: the wait and run are Rust, tested with the runner pointed at a fake

About
: health-openrc-after-boot

---


<a id="2026-12-01-author-asks-osfact-test-paths-and-argenv"></a>
### The author asks whether osfact's test paths go through argenv

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01, reading osfact's code (relayed by the Top Coordinator): he asked whether env!("CARGO_MANIFEST_DIR") with a hardcoded distributions/alpine/distribution.toml in an osfact test should go through argenv. The answer given: no. env! is read at compile time, and argenv is for a program's invocation surface. But the same path is spelled out in at least five osfact test files, some with their own manifest() helper. Queued as lab-tools row osfact-tests-share-paths.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-watch-notifies-a-change"></a>
### lpoco-lab watch tells the author when health changes

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: devlab/src/notify.rs (publish-only ntfy by curl, config and token on stdin, the notify file lpoco-attended uses) and watch.rs Alerting: one message per change. Review found the first key (whole verdict) would re-notify every boot because of the run stamp and evidence path, so it is keyed on the failing checks; token-off-argv and start-line tests added. Landed as lab-tools #679.

Considered
: Sharing the notify reader with lpoco-attended: a separate crate pinned by git tag, so a small publish-only copy; a shared crate is a follow-up.

Rejected
: Keying on the whole verdict line: it changes every run.

About
: health-watch-notifies-a-change

---


<a id="2026-12-01-builder-osfact-firmware-service-init"></a>
### osfact: firmware service takes the init's shape (#683)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: firmware_service(layer, init) in osfact/src/nfpm.rs now asks InitSystem::early_service (initsys.rs) for the service file, its mode, dependency and post-install; OpenRC's output is kept (layer/tests/firmware_service.rs, message pinned in full), systemd gets a oneshot unit 0644 enabled by systemctl. Test first, seen failing to compile; cargo test -p osfact -p lpoco-layer green; CI green; landed lab-tools#683, read back from main (early_service present).

Considered
: Review by the programmer subagent found: OpenRC failure message changed (fixed, pinned), unit mode 0755 (now per init), unknown init silently dropping the package (now expect), ordering Before=udevd would break by-partlabel mounts (now After=udevd, Before=udev-trigger, mirroring OpenRC need dev/before hwdrivers).

Rejected
: Reusing the layer's systemd preset + first_install guard for the firmware unit: the guard comes from the distribution's [package] table, not reachable from InitSystem without widening it; so the unit is enabled unless already enabled, and an upgrade re-enables a unit the user disabled.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-docs-schema-row-is-the-ask"></a>
### A docs schema row the owner files is its own go for a builder

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The lab-tools builder skipped bringup-steps-done-on-the-base (rank 5) because docs' schema is orchestration's, so a builder-ready row could never be built. builder.md and AGENTS.md now say a docs row with --needs build that orchestration filed or ranked is that ask, granted: a builder may change the schema, records/ and queries/ for it; the briefs stay orchestration's.

About
: agent-folder

---


<a id="2026-12-01-lab-tools-builder-a-bring-up-step-is-done-only"></a>
### lab-tools-builder: a bring-up step is done only on the proven list

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: Step record takes --topic; a done claim of a topic needs --proven-on proven/N and the topic in [lists.proven] of kernel/topics.toml; topic carried into step_status by the feed. Proof test seen failing, then passing; review fixes: regex anchored and key-order tolerant, topic trimmed (docs #1149).

Considered
: Reading the proven list from kernel/topics.toml in the record, so the base refuses at record.

Rejected
: A docs-side rule over step_status: the feed copies hand-written files and docs has no proven list; a topic on the generic bringup_steps row: topics are per device.

About
: bringup-steps

---


<a id="2026-12-01-author-asks-console-scale-from-device-data"></a>
### The author asks for a readable console scaled from the device's own data

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01, verbatim (relayed by the Top Coordinator): "yes, with a proper small research and look around, to do it the right way and to fit it in the right place without reinventing a wheel. and when such place found, basically what we do is we make our own distro in the open way using osfact as a tooling for that, but as we have discovered that doesnt limit us to one phone or one device even, with our organized composition. where i lead with that, that after research we can try to see the best place where scaling can be placed best so it is dynamic, based on resolution and dpi taken from device own data, or from device specific parts that we already have during composition. again, i cant say what the best place and the best proper way is, hence the research, i only have a small notion"
Context: the Pixel 2's tty is unreadable (1080x1920 at about 440 ppi; even a 32 px console font is under 2 mm). The Top suggested kmscon or a similar DRM console as an osfact part. Queued as research row console-readable-on-any-device.

About
: agnostic-layer

---


<a id="2026-12-01-lab-tools-builder-osfact-first-install-guard"></a>
### osfact: firmware service switched on at a first install only (#687)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: The firmware service's post-install (OpenRC and systemd, osfact/src/initsys.rs) takes the distribution's [package] first_install guard (mechanism::first_install_guard) instead of systemd's 'is it enabled' test, which re-enabled a unit the user had disabled; firmware_service gets the guard from layer. check_table refuses a systemd-preset format with a firmware service and no first_install. Tests first, seen failing (osfact/tests/firmware_service.rs, layer/tests/pack.rs); cargo test -p osfact -p lpoco-layer, fmt and clippy -D warnings green; programmer review done; landed lab-tools#687, read back from main.

Considered
: Dropping OpenRC's rc-update-show test (kept: idempotence on a reinstall; apk runs post-install on a first install only, so Alpine needs no first_install).

Rejected
: A second guard spelling for firmware: it is the same condition the preset uses, one mechanism.

About
: osfact-layer-packing-seam

---


<a id="2026-12-01-research-console-readable-on-any-device"></a>
### Research: a readable console on any device

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: research-lead: looked inside (walleye's panel driver reports 62x110 mm to DRM; the console shows 8x16, 0.9 mm rows; the lab font 16x32 would be 1.8 mm; osfact carries no display data) and outside (phoc, LVGL/buffybox, kmscon 10.1.2 and Fedora 45, fbcon, pmOS deviceinfo, kbd, Alpine). Decided 2026-12-01-console-scale-from-the-panels-own-size-at-boot. Failing test landed: lab-tools health check console-readable (lab-tools #689), test row console-readable. Backlog: lab-tools console-scale-step and osfact-part-console-readable (build, google-walleye), docs kmscon-auto-size-from-physical-size (waits the author), walleye walleye-console-readable-read-today and walleye-console-readable-composed (google-walleye-lab #1720).

Considered
: the kernel command line, fbcon choosing by mm, the device tree, osfact writing a font at composition, kmscon now, a step reading DRM at boot

Rejected
: all but the boot step, each with its reason in the decision: static or by hand, upstream-bound, duplicating DRM, or pixels-only (kmscon's auto size gives 1.0 mm on walleye)

About
: console-readable-on-any-device

---


<a id="2026-12-01-author-says-propose-kmscon-auto-size"></a>
### The author says propose kmscon's auto size from physical size, and use the second best meanwhile

Project
: linux-phone-oco/docs

Entry date
: 2026-12-01

Done
: The author, 2026-12-01, verbatim (relayed by the Top Coordinator): "yes, lets propose it(properly, like we have established working with upstreams, tracking, b4, and so on), and use the second best solution based on the research, while it isnt upstream". The upstreams lane looked around kmscon (no CONTRIBUTING; issues and PRs both taken; #30, #360, #531, #509; no existing request) and drafted an issue with an offer of a PR: upstream/kmscon/kmscon-auto-size-from-physical-size/ (state draft; the author posts it, or tells the Top to). The thread is on upstream/lore-watch.toml. The second best, the setfont step and the osfact part console/readable, is lab-tools' rank 1 and 2 (#1155).

About
: kmscon-auto-size-from-physical-size

---


<a id="2026-12-01-console-scale-step-built"></a>
### console-scale step built

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Built console-scale in lpoco-ffs-acm (lab-tools #691): reads panel mm and mode from the framebuffer ioctl, applies phoc's compute_scale rule, runs setfont -C /dev/ttyN [-d] ter-vHn on tty1..6. Programmer review fixed: libc::Ioctl type for musl, --vts as Uint, clamp test, README order.

Considered
: libdrm/modetest for the size (needs a dependency; fbdev carries the same width_mm/height_mm from drm_fb_helper); sysfs has no mm.

Rejected
: Reading the device tree's width-mm (duplicates DRM); scales above 4 (Terminus has no 40 px doubled).

About
: console-scale-step

---


<a id="2026-12-01-console-readable-part-and-its-package"></a>
### console/readable part and its package

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Built the commons part console/readable and the lpoco-console-scale package recipe, proof test first (seen failing), programmer review fixes (sources cited, recipe/workflow/script agreement test, dead before agetty dropped), licence header; landed as lab-tools #693 after a PR-title and licence-check fix.

Considered
: Shipping the step in the lpoco-health package: rejected, it would put the OpenRC script into lpoco-health-openrc beside a different service.

Rejected
: A part with the script as a [[file]]: the binary still needs a package, so the package carries both.

About
: osfact-part-console-readable

---


<a id="2026-12-01-builder-console-scale-delivered"></a>
### Builder: lpoco-console-scale apk delivered

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Test first (placeholder pkgver failed); APKBUILD pkgver 0.59.13 + sha512 of lpoco-ffs-acm-v0.59.13 archive, landed as lab-tools #695; manual Packages run on the tag succeeded; index read back lists both packages.

Considered
: Programmer review found the test pinned the release's literals; rewrote it to check invariants (not the placeholder, 3-part version, 128-hex sum for the source= file).

Rejected
: Pinning version and sum in the test: restates the recipe and breaks on every bump.

About
: lpoco-console-scale-delivered

---


<a id="2026-12-01-builder-apks-follow-releases"></a>
### Builder: apks follow releases

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-01

Done
: Packages' which-release step now sets console from the lpoco-ffs-acm-v tag on HEAD_SHA, as it does health; README and header say so; 3 tests, one running the step itself in a temp repo with tags (lab-tools #697).

Considered
: Setting pkgver/sha512 in the release commit: the conveyor's alpine.yml already seds pkgver from the tag and runs abuild checksum, so the hand-kept values are overwritten per run.

Rejected
: Text-match test of the workflow line (review: pins text not behaviour); neard auto-delivery (its tag follows upstream's version, hand-made by design).

About
: lab-tools-apks-follow-releases

---


<a id="2026-12-02-lab-tools-builder-osfact-test-paths"></a>
### osfact tests share their paths (#699)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Added tests/common/mod.rs; every test that spelled the shared Alpine distribution or defined manifest() takes it from there; cargo test -p osfact and clippy clean; programmer review found no defect, named leftover fixtures() copies.

Considered
: Sweeping fixtures() into common too: left, not in the item's proof.

Rejected
: A shared argenv for the paths: env! is compile time and a test is not an invocation.

About
: osfact-tests-share-paths

---


<a id="2026-12-02-health-suite-commons-part-the-health-apk-was"></a>
### health/suite commons part; the health apk was already published

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Found lpoco-health and lpoco-health-openrc already in the signed index at 0.59.16 (the item's note said packaging had only console-scale and neard; packaging/alpine is lpoco-health). Built the missing half: commons part health/suite, test first (seen failing: part in no tree), landed as lab-tools #701 after a programmer review (assertions tied to APKBUILD lines, one commit).

Considered
: Naming the services under systemd: the unit has no [Install], the timer carries it; the part's comment says so.

Rejected
: A new packaging/lpoco-health recipe: the existing one already builds the package and -openrc.

About
: lpoco-health-apk-in-our-repository

---


<a id="2026-12-02-osfact-boot-and-pack-closed-on-its-proof"></a>
### osfact-boot-and-pack closed: its proof already held on main

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Ran the row's proof against lab-tools main dd0aa8a9 in a fresh worktree: pack_v0, layer tests, osfact boundary all pass; closed the row done.

Considered
: Re-building the boot or packing seam: nothing left to build, the two halves landed earlier (#639, osfact-layer-packing-seam).

Rejected
: Taking the next ready row in the same run: the brief says one item.

About
: osfact-boot-and-pack

---


<a id="2026-12-02-osfact-root-apk-already-built"></a>
### osfact-root-apk: found already built, closed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Took the first ready lab-tools item. Read its decision and the code, ran rootfs_apk and pack_walleye with --ignored on lab-tools dd0aa8a9: both pass (ID=alpine, P:alpine-base, built twice equal; aarch64 root, boot.img, install.toml). Closed the item with that proof; nothing to land in lab-tools.

Considered
: Building a local apk repository (APKINDEX, signing) so a layer package google-walleye-config installs in the same transaction, as walleye-rootfs's design implied.

Rejected
: That local-repository build: the parts model (#590, #601) replaced the layer package and a repository of ours is already named in the profile (#619), so it would add a path nothing uses. The Debian half still names the package: osfact-root-deb should restate its proof when taken.

About
: osfact-root-apk

---


<a id="2026-12-02-lab-tools-rows-swept-against-main"></a>
### lab-tools' ready rows swept against main

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: After two builders closed rows already landed (osfact-boot-and-pack, osfact-root-apk), orchestration read each ready lab-tools row against lab-tools and google-walleye-lab main. Still needing code: osfact-root-deb (no deb adapter in osfact/src), notify-one-copy (devlab/src/notify.rs still there), osfact-repeated-paths-by-components (by_path keyed by string), osfact-pins-per-arch (pinned() takes no arch), attended-bounds-binary-tests. Lagging: osfact-way-back-fastboot-and-walleye-back-on (walleye's back_on already declared; osfact's half left) and walleye-profile-drops-script-glue (link_list gone, user=root left; the walleye lane's, now waits on it). Earlier the same day: osfact-layer-packing-seam closed (docs #1169), osfact-boot-and-pack and osfact-root-apk closed by builders (docs #1173, #1174), osfact-root-deb's proof restated (docs #1175).

About
: agent-folder

---


<a id="2026-12-02-osfact-deb-adapter-first-half"></a>
### osfact deb adapter, first half

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Built and landed lab-tools #703 (programmer-reviewed; five findings fixed). The real build is blocked on host tools: mmdebstrap, dpkg, apt are not installed here and a builder does not install them.

Considered
: Installing them with pacman/paru (a change of the shared host: the author's); nix for mmdebstrap (still needs dpkg and apt).

About
: osfact-root-deb

---


<a id="2026-12-02-osfact-deb-root-the-real-build-on-ci"></a>
### osfact deb root: the real build on CI

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Added CI job osfact-deb (ubuntu-24.04); first run showed the two builds differ; a diff step named the six ssh_host_* files; added distro field made_at_first_boot (debian data, schema, dry-run test); second run showed debugfs cat does not follow the os-release link, test now reads /usr/lib/os-release; third run green, landed as lab-tools #705, read back from main.

Considered
: Making per_machine_form per file; a second list was smaller.

Rejected
: Putting ssh host keys in per_machine: its one form (empty) would leave empty key files sshd refuses; absent for machine-id would change systemd's first-boot reading. A composite action for the e2fsprogs steps shared with osfact-scripts: left as a taste note, a second copy works.

About
: osfact-root-deb

---


<a id="2026-12-02-osfact-the-deb-root-for-a-foreign-machine-kind"></a>
### osfact: the deb root for a foreign machine kind

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: lab-tools #707: Deb::fetches gives the pinned qemu-user .deb (pool path from the profile's emulator source), rootfs unpacks a deb by ar + data.tar.xz, mmdebstrap gets --skip=check/qemu for a foreign root; tests first seen failing (compile), a unit test unpacks a real tiny deb, a dry run names every step; CI job osfact-deb built aarch64 twice, same bytes. The programmer review found no blocker; its test-quality and total-function findings were fixed.

Considered
: mmdebstrap's own qemu-user-static route (needs host binfmt, not the namespace's flag-F registration); unpacking one member only (left as item 2)

Rejected
: qemu-user-static: a transitional package with no binary; arch-test on the host: the registration is made inside the namespace

About
: osfact-root-deb

---


<a id="2026-12-02-osfact-unpack-only-the-emulator-program-from-its"></a>
### osfact: unpack only the emulator program from its deb

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Built step (2) of osfact-root-deb: Fetch.only, a deb unpacks one member (./usr/bin/qemu-aarch64); landed lab-tools #709, read back from main. Proof: rootfs_deb fetch and dry-run tests, a real ar+tar unit test with a second file left out.

Considered
: Archive::Deb{only} instead of a field (review): the smaller refusal of only on a tar.gz taken, no second archive kind coming.

Rejected
: A second constant for the member path: the profile's emulator program already names it.

About
: osfact-root-deb

---


<a id="2026-12-02-osfact-boot-only-fastboot-way-back-confirmed-by"></a>
### osfact: boot-only fastboot way back confirmed by back_on

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Landed lab-tools #711: WayBackCommand.command optional; pack reads back_on for a boot-only declaration and refuses a command there; schemas regenerated; docs line added.

Considered
: Refusing a boot-only plan without back_on at read.

Rejected
: Requiring back_on at read for every fastboot way back: it would break the boot-only declarations that declare none and gives them no place to say it.

About
: osfact-way-back-fastboot-and-walleye-back-on

---


<a id="2026-12-02-osfact-deb-pins-keyring-repository"></a>
### osfact deb: kept pins, keyring by package, our repository

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Built and landed lab-tools #713 (tests first, a programmer review, CI incl. the real Debian build). Review found: our key trusted only during the build (recorded as known limit in the follow-up), argv shape and wording fixed. The licence check caught the test key fixture, covered in REUSE.toml.

Considered
: Publishing the kept copy and repository: needs the author's place and signing key.

About
: osfact-deb-pins-keyring-repository

---


<a id="2026-12-02-author-asks-openrc-done-properly"></a>
### The author asks that lpoco-awake's OpenRC form follow how OpenRC does it

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: The author, 2026-12-02 (relayed verbatim by the Top Coordinator): "i suppose they will research how its done in the openrc world properly?" The lpoco-awake-openrc row now starts with a look-around recorded as research: Alpine and postmarketOS OpenRC services, keeping a phone awake under OpenRC, and asking the init system without assuming one.

About
: bringup-on-the-composed-base

---


<a id="2026-12-02-author-asks-debian-as-a-supported-base"></a>
### The author asks to consider Debian as a supported base

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: The author, 2026-12-02 (relayed verbatim by the Top Coordinator): "to consider switching to debian as another supported base as it has proper systemd ecosystem glibc and so on, to research and consider tradoffs and how significant are they for our phones. if our osfact works that should be no big deal, right ? and we have planned to enchance debian direction in osfact anyway, right ?"
Queued as research row debian-as-walleye-base, ranked to run next after the lab-tools builder on lpoco-awake-openrc, before further OpenRC-only work.

About
: base-distro

---


<a id="2026-12-02-lpoco-awake-openrc-form"></a>
### lpoco-awake OpenRC form

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Built the OpenRC form of lpoco-awake from the guides; programmer review fixed error_log, quiet unlock and added systemd/no-init tests.

Rejected
: A custom start/stop (breaks supervise-daemon); putting lpoco-awake into part health/suite (not every health user wants it).

About
: lpoco-awake-openrc

---


<a id="2026-12-02-research-lead-debian-as-walleye-base"></a>
### Research lead: Debian as walleye's base

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: Read our own steps (decisions 2026-11-19-base-distro-any-arm-base, 2026-11-20-walleye-distro-alpine-minimal, 2026-11-24-plain-alpine-not-nura; research base-distro/2026-11-19; rows osfact-root-deb, osfact-walleye-two-distros, conveyor-deb-lane, osfact-deb-publish-kept-and-repository; google-walleye-lab #1759). Measured on the lab host: Debian trixie and Alpine 3.24 package sets and units in containers (220 MB/167 vs 54 MB/99, amd64 proxy), osfact built from lab-tools main: check and pack --dry-run of walleye for both distributions. Read Mobian's and postmarketOS's own words. Recorded research debian-as-walleye-base-measured (material research/base-distro/2026-12-02/), decision 2026-12-02-walleye-debian-beside-alpine-first-on-a-measure, 4 sources; lab-tools items lpoco-health-and-ours-as-deb (11) and osfact-check-sees-a-distribution-gap (12); re-ranked osfact-root-deb 16->13, osfact-walleye-two-distros 17->14, conveyor-deb-lane 10->15, osfact-deb-publish-kept-and-repository none->16. In google-walleye-lab #1774: the failing test tests/host/osfact-debian-profile.sh (fails today: parts/lab/usb-access writes etc/conf.d/dnsmasq), walleye-debian-root-deb-parts unblocked of a dropped item and re-ranked, walleye-usb-access-base-neutral and the keeper's walleye-debian-root-boots-and-reports. No phone touched.

Considered
: Debian first now; not now; dropping Alpine once Debian works; building the apt repository first

Rejected
: See decision 2026-12-02-walleye-debian-beside-alpine-first-on-a-measure: Debian first now (stalls the bring-up for no failing part), not now (the OpenRC forms keep costing), the deb lane first (not needed for a lab image).

About
: base-distro

---


<a id="2026-12-02-author-asks-typed-system-relations"></a>
### The author asks whether relations between systems could be typed data

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: The author, 2026-12-02 before 11:29 +01:00 (the brief of this research was written at 11:29), in his words: "i understand that it touches inter systems, inter runtimes programms and environments that arent specified anywhere in one place as intelligable data (would be nice to research if that is so), and if that is so does it makes sense for us to make a proper rust system that will make these intersystems, inter runtimes relations intelligable, typed and not this string guessing game (and again, maybe someone already makes or made similar effort in the world) ? just wondering, probing a direction". Item typed-system-relations opened for the research.

About
: typed-system-relations

---


<a id="2026-12-02-typed-system-relations-researched"></a>
### Typed system relations: researched and decided

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: Read osfact's model on lab-tools main and google-walleye-lab tests/host/osfact-debian-profile.sh; measured the shell on main (walleye 222 .sh, 170 host tests, 45 touching osfact's model, 15 parsing parts' TOML by grep/sed); read NixOS, Guix, osbuild, mkosi, goss, testinfra, rosdep, Repology, systemctl --root, debian-packaging and osinfo-db from their sources. Recorded research typed-system-relations-osfact-is-the-model and decision 2026-12-02-system-relations-are-osfact-s-typed-model; landed the failing test lab-tools #717 (osfact/tests/init_reads.rs); three lab-tools build rows; the existing osfact-check-sees-a-distribution-gap now proven by that test.

Considered
: A new general model crate; adopting goss for root verification; the debian-packaging crate for dpkg data (left to the builder of osfact-verify-root to weigh).

Rejected
: A shell library of relations (string guessing in one file); jq over osfact's JSON in shell tests (parsing again); NixOS/Guix as the model (another OS).

About
: typed-system-relations

---


<a id="2026-12-02-tools-record-built"></a>
### Tools' record: the tools table, ikb tool, tad q tools

Project
: linux-phone-oco/docs

Entry date
: 2026-12-02

Done
: Built docs-tools-record: tables.toml tools (key project+id; models, ask, owner required; about), records/tool.sql, queries/tools.sql, bin/test-tool-record.sh in make verify, AGENTS.md row. Programmer review applied: blank checks use regexp (tab/newline), readback of ask/owner, scoped AGENTS.md grep.

Considered
: about as a link to a subject (like chips) - kept a plain line, a tool is not yet a subject

Rejected
: a project accepted only bare (as backlog does): the item's proof names the prefixed form, so both are taken

About
: docs-tools-record

---


<a id="2026-12-02-osfact-tool-recorded"></a>
### osfact recorded as the first tool

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: ikb tool for osfact: what it models (part, tree, compose, initsys, format adapters, relations) and how to ask it (crate, check, schema, pack --dry-run); the not-yet asks named as such. Proof: tad q tools returns it.

Considered
: Listing the init read paths and verify --root as present: they are not at osfact-v0.30.2.

Rejected
: Describing the planned asks as existing: a record says what the tag has; each item adds its ask when it lands.

About
: osfact-tools-record

---


<a id="2026-12-02-lpoco-health-console-scale-and-neard-as-deb"></a>
### lpoco-health, console-scale and neard as .deb

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Packed the three as .deb with nfpm (packaging/deb), added systemd units for console-scale and neard, proof test osfact/tests/packaged_deb.rs seen failing first, real half installs each in clean debian:trixie (lab-tools #719). Review by programmer: added ExecStart and ldd checks, conffile for neard's bus policy, container-made trees chowned.

Considered
: nfpm expands no variable in a path: binaries staged at fixed target/deb-bin and target/deb-neard. neard built in a trixie container from the APKBUILD's checksummed tarball.

Rejected
: Upstream --enable-systemd unit for neard (we keep one unit source beside neard.initd); an apt repository (decision says local parts via --built).

About
: lpoco-health-and-ours-as-deb

---


<a id="2026-12-02-ours-deb-for-arm64-under-qemu-user"></a>
### ours .deb for arm64 under qemu-user

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: The packaged_deb real test takes a machine kind; arm64 cross-builds the static binaries (aarch64 musl), builds neard in an arm64 trixie, packs with nfpm, installs each deb in an arm64 trixie container and checks dpkg arch and each binary's ELF e_machine. CI job osfact-deb-arm64 runs it; passed on #725.

Considered
: ubuntu-24.04-arm native runner: no qemu or cross linker, but the item's proof names qemu-user

Rejected
: Cross-compiling neard on amd64 with multiarch: more moving parts than building it in an arm64 container, which links against trixie's own libs

About
: ours-as-deb-arm64

---


<a id="2026-12-02-osfact-device-proven-composition"></a>
### osfact: a device declares each image's parts with their proving runs

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Built [[composition]] per distribution in device.toml, read by osfact's declaration reader, applied by compose and pack, kept unread by lpoco-manifest; test started from a device.toml, seen failing, then green; lab-tools #727 landed, read back from main.

Considered
: A part's own proven key kept as fallback for device parts; declared run wins and a differing own run is refused naming both (a value is set in one place).

Rejected
: Table name images/image: device.toml already has [images.NAME] (boot image files by sha256), a second meaning. Putting runs in the commons part's file: a run is per device. A Run newtype and a single declaration read (review notes 2, 3): left for a refactor, not needed by the proof.

About
: osfact-device-proven-composition

---


<a id="2026-12-02-suite-health-watch-take-a-connection"></a>
### suite, health and watch take --connection

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Declared --connection on lpoco lab suite, health and watch (devlab/src/cli.rs, README). Tests: suite latest --connection root reads [connections.root] (ssh key stand-in), unknown name refused naming declared ones for suite, health, watch; health and watch checked by their --help.

Considered
: Running health and watch for real against the ssh stand-in: a watch never ends and health goes on to hear/tests, so those two are asked what they take; the shared Device::on path is the one suite proves.

Rejected
: A per-command connection default in device.toml: the flag is what lpoco lab phone already does.

About
: bringup-on-the-composed-base

---


<a id="2026-12-02-console-readable-on-debian"></a>
### console/readable on Debian

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-02

Done
: Debian font-terminus -> console-setup-linux; console-scale finds Uni3-Terminus fonts by height (lab-tools #734). CI failed twice: the old console-scale tests read the runner's /usr/share/consolefonts; they now pin --fonts-dir.

Considered
: A font-name template in a Debian [[file]] env file: needs a systemd unit that reads it, none exists yet

Rejected
: Hard-coding the Debian name in the part: a commons part names no distribution

About
: console-readable-on-debian

---


<a id="2026-12-03-lab-tools-builder-an-ask-never-races-the-image-s-reboot"></a>
### lab-tools-builder: an ask never races the image's own reboot

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: Two changes. lab-tools #737 (lpoco-manifest 0.63.0): [images.NAME] self_reboot_hold, the script that holds the image's own reboot; refused at read when empty or beside no self_reboot_window. lab-tools #741 (lpoco-attended): a step that asks a person while the booted image's window is open first sends the hold (the window is over from there; the ask is not opened when the phone did not take it; --until FIRST_PROMPT sends it before it stops; --export files it), and where the image declares none the run is refused at that step, dry run too. Proof attended/tests/ask_in_window.rs, 7 tests on the init's rule scaled from 180 s to 5 s: an answer one second past the window still draws. The first four were seen failing before the code; the three added after the review (failed hold, --until then --from, --export) and the bounded ask were written before their fixes but only the export one was run failing. Reviewed by the programmer subagent, both halves; its findings fixed (--until/--from went around the rule; a bounded ask was judged before its hold; export dropped the hold). Not re-reviewed after the fixes. GitHub Actions was out 18:48-19:12 UTC on 2026-12-02; the run was then held by the author's order and resumed on 2026-12-03. The class: a wait on a person, which has no bound, placed inside a device's own deadman. Where else: walleye's touch-guided procedure asks after its boot and its PMIC procedure sends touch /tmp/hold by hand (both google-walleye-lab, its lane's to change when it takes the pin); surya-lab: not known yet, not looked up. The root: the runner's refusal at the dry run, this change.

Considered
: A Rust fake of the phone in place of the test's inline sh stand-in (the reviewer's note on practice 21): it follows the 30 other stand-ins of attended/tests; a shared Rust stand-in is a gap for the crate, not bent around here. Tracking a window across steps --from skips: a skipped boot opens none, so a resumed ask is asked as before; the hold is sent at the --until stop instead.

Rejected
: See decision 2026-12-02-a-person-is-never-asked-inside-a-running-self-reboot-window: the window following the ask's timeout, the rule in prose only, a pause released after the answer, a hold in each procedure's code, a longer devlab watch.

About
: attended-ask-outlasts-boot-fallback

---


<a id="2026-12-03-osfact-compose-format-json-the-composition-as"></a>
### osfact compose --format json: the composition as data

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: Built item osfact-composition-as-data, lab-tools #743. New module osfact::composition (Composed and its parts, projected from compose::Image); composing now records what each part resolved to and each wired service; initsys::Wiring's two options became one enum Wired (link or preset line); pack::add_composition returns its line instead of printing, so data and pack add the same file. Test first, seen failing; reviewed by the programmer subagent - its must-fixes taken (a zip of two lists replaced by a lookup by name, a test with proving runs, wording that claimed pack's declaration refusals).

Considered
: A file's reader in the answer now: left to its own items, since no type holds it yet. Marking nullable fields required in the schema: schemars then drops null and the validator refused osfact's own output, so they stay optional. jsonschema as a dev-dependency (38 crates, tests only) to validate against the published schema.

Rejected
: Flattening provenance into one set_by field per package: two parts can want one package, so each part lists what it resolved to instead. An Origin enum and a version field in the output: not needed by any asker yet. Loosening deny_unknown_fields for forward compatibility: the house rule is that unknown keys are refused; an asker pins osfact's tag.

About
: osfact-composition-as-data

---


<a id="2026-12-03-osfact-verify-root-built"></a>
### osfact verify --root built and landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: lab-tools #745: osfact verify checks a built root against its composition and prints pass|fail lines; tried first on walleye's kept proven/2 root (38 answers, all pass), then pinned by tests/verify_root.rs on that root slimmed and on a debian:trixie container capture. Reviewed by the programmer subagent: nothing blocking; taken - an own temp folder per open root, a systemctl that cannot run fails instead of passing as absent, lib/systemd/system, --commons and --with refused beside --composition, tests for .. and link loops. The proof test was written after the code, not seen failing first for the missing command; each failing case was seen to fail by taking the item away.

Considered
: Reading a tar in memory with the tar and flate2 crates against unpacking it with the host's tar: unpacking, since the crate already calls tar, systemctl --root needs a folder, and one reader then serves both. What systemctl's word means for a preset: enabled passes; disabled passes only when the root's next boot is its first (machine-id(5)); static, masked or anything else fails.

Rejected
: The debian-packaging crate for dpkg's status: a large dependency (its archive, signing and network parts) for two fields of a stanza; our reader is 15 lines, tested on a captured status. Checking a file's mode: a tar unpacked by the host's user keeps neither mode nor owner faithfully; said as not checked. Building the fixtures' roots by hand: both are captured (a real pack; a container after apt-get install).

About
: typed-system-relations

---


<a id="2026-12-03-drift-round"></a>
### Daily drift round 2026-12-03

Project
: linux-phone-oco/docs

Entry date
: 2026-12-03

Done
: First daily drift round (ideal-agent 0.3.86, decision 2026-12-02-drift-round-is-a-patrol-round), the 24 hours to 2026-12-03 05:43 +01:00, read-only from worktrees at origin/main. Rows - place: landings / new .sh with logic / new .py / landings not signed by the owner role (who-lands) / instruction lines flagged. docs: 45 / 1 of 1 / 0 / 44 (owner orchestration; 17 signed orchestration-renewed, 15 lab-tools-builder, 7 unsigned) / overlay-check 0 briefs over the limit (highest 11%), route-check 0. lab-tools: 40 / 0 of 0 / 0 / 34 (17 lpoco-host-releases, 16 lab-tools-builder, 1 unsigned) / not run (no agent folder, no AGENTS.md change). device-template: 5 / 1 of 1 / 0 / 1 unsigned / route-check 1. surya-lab: 5 / 1 of 1 / 0 / 1 unsigned / route-check 1. google-walleye-lab: 69 / 6 of 6 / 0 / 28 (owner walleye-coordinator 23; walleye-builder 15, walleye-keeper 10, orchestration-renewed 1, 2 unsigned) / route-check 1. ideal-agent: 27 / 1 of 1 / 0 / 23 (owner ideal-agent-builder 0 by that name; 16 unsigned, 5 research-lead, 2 agent) / route-check 1. Read: the one drift of the day is walleye's - two host tests with logic added after the way was on main (ideal-agent 0.3.75 at 11:32, item walleye-shell-logic-to-rust 'no new one added' at 11:37): tests/host/proven-2-image.sh (#1777, 12:18, 115 lines) and tests/host/proven-parts-one-list.sh (#1782, 13:09, 40 lines), both by walleye-builder.5ecfe5; they re-derive with awk what tools model - device.toml's [layer.kernel] tag, [images.proven-2], [[composition]] parts and runs, [health] mark and kernel/topics.toml's [lists.proven] (proven-parts-one-list.sh:19,33,35; proven-2-image.sh:27,28,99,106,108: the declaration and composition osfact compose --format json gives) and a built root's files and composition by tar and grep (proven-parts-one-list.sh:28-32; proven-2-image.sh:75-89: osfact verify, RootTree). None was added in the 16 hours and about 45 landings after 13:09, and the lane opened walleye-host-tests-read-osfact-compose and walleye-profile-tests-use-osfact-verify on 2026-12-03, so nothing new is filed for it. The other three walleye scripts landed before the way (08:11, 09:03, 11:05). docs' bin/test-tool-record.sh (#1204, 12:25) is already recorded (ideal-agent#140, item docs-record-tests-form). bin/check-licences.sh (sed, for; the same file in device-template, surya-lab, google-walleye-lab and ideal-agent) comes with the idealkb build: idealkb's, in the report only. Filed: problem agents-md-names-retired-landit (device-template, the two labs' copies named). ideal-agent AGENTS.md:14 is a route-check line-wrap reading ('Nothing of / ocoeco'), and who-lands reads orchestration-renewed as another role than orchestration: both ideal-agent's, in the report only. Not known yet: whether the unsigned landings other than the machine jobs (bumps, feeds, releases) have an agent behind them.

Considered
: Filing the two walleye scripts as a new sign in walleye's base.

Rejected
: A new walleye item: walleye-shell-logic-to-rust and the lane's two items of 2026-12-03 already carry it; a sign is filed once.

About
: docs-shell-logic-to-rust

---


<a id="2026-12-03-kmscon-design-research"></a>
### kmscon font size: design research before building

Project
: linux-phone-oco/docs

Entry date
: 2026-12-03

Done
: Built the topic first (grenudi/kmscon topic/auto-font-size-physical-size, 13 of 13 meson tests, pushed; the tag int/kmscon/phone/main/1 was also pushed), then the author asked for research and design before anything is built. Left the rhizcut graph edges, list file and PR text out of this repository (parked in the Top's session notes). Read phoc, mutter, KWin, kernel and systemd sources, wrote three research rows, one decision, DESIGN.md (summary, mermaid layers diagram, folded details) and a reply draft that asks the maintainer four questions. The author's words, 2026-12-03, kept here because this base is pinned at idealkb 0.25.0 and has no turn record: 'this should come with a proper design research, lookaround before we build anything. because i have some questions, of why making built in displays some special case, its a userspace program(or what) where the method for what we want is most fitting in it and so on. planned for research and design, and a small summary from it with a diagram (in markdown) if it will be fitting we will prepare for reply upstream to consult on the design first.' Earlier, 2026-12-03: 'yes, and done properly as a rhizcut that will track upstream and these changes as a topic, branch that will not prevent us from tracking upstream(while there are no colliding merges), so that we could use it while the changes arent upstream.'

Considered
: Options A to F in DESIGN.md.

Rejected
: Opening a PR before consulting.

About
: kmscon-auto-size-from-physical-size

---


<a id="2026-12-03-osfact-pack-pins-package-versions"></a>
### osfact pack pins package versions

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: lab-tools #748: the root build writes usr/share/osfact/packages and OUT/packages from the format's database; pack --pins FILE carries them as [[pinned]] into the composed distribution; the apk adapter installs them in four steps (empty database, world written, pins on the holder zz-osfact-pins, holder removed) and the build checks the root holds exactly its pins; the deb adapter refuses pins; a database that names a package without its version, or twice, is now refused instead of read short. Research apk-installs-pinned-versions-as-the-unpinned-install-does with its measures; two follow-up items. Reviewed by the programmer subagent: an empty pins file is refused, a pinned dry run says it lists the unpinned install.

Considered
: The class of the one stop on the way: the first measure ran apk with --no-scripts and found the pinned tree equal; the first real pack differed (a file's group, set by a script). An instrument that leaves out what the real run does cannot say the real run is equal: the later measures ran the scripts, and the ignored test is the real pack. Where else: any osfact measure taken with scripts off - none other known. The root: nothing cheaper than proving on the real pack, which the test does.

Rejected
: Three other ways to pin (the research, points 3-5); the versions inside the composition file (the decision).

About
: osfact-pack-pins-package-versions

---


<a id="2026-12-03-author-replies-on-kmscon-650"></a>
### The author posts his design consult on kmscon #650

Project
: linux-phone-oco/docs

Entry date
: 2026-12-03

Done
: The author posted his reply on kmscon/kmscon#650 himself on 2026-12-03 (https://github.com/kmscon/kmscon/issues/650#issuecomment-7374716902): REPLY-DRAFT.md plus links to DESIGN.md (docs #1231) and the working branch grenudi/kmscon topic/auto-font-size-physical-size. It answers kdj0c's go of 2026-12-02 with four design questions before the PR. Recorded as a session log because docs is pinned to idealkb 0.25.0, which has no ikb turn record.

About
: kmscon-auto-size-from-physical-size

---


<a id="2026-12-03-lab-tools-builder-attended-s-bounds-tested-at"></a>
### lab-tools-builder: attended's bounds tested at the binary; a boot keeps its bound

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: attended-bounds-binary-tests: five binary tests (gate, image ensure, way_back command cut at a 2 s bound; an owed way back past it; a bounded boot inside its bound and its window). Two failed first and showed Step::within dropped a boot's bound; fixed, README says it. lab-tools #751, lpoco-attended 0.47.29 (#752). programmer review: a passing case moved off a 2 s bound (flake), a dead stand-in branch removed, README's 'a gate has no timeout' corrected.

Considered
: A test that the cut process is killed (a file it would leave later): the test ends before it could show; the typed error is asserted instead.

Rejected
: Leaving the boot unbounded and marking the item done on the way_back tests alone: the proof names a bounded step's host command, and the done item of #633 claims gates and ensure are held.

About
: attended-bounds-binary-tests

---


<a id="2026-12-03-osfact-check-refuses-a-part-s-file-only-another"></a>
### osfact check refuses a part's file only another init reads

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: lab-tools #753, released as osfact 0.35.0 (#754): InitSystem::reads, initsys::Reads, the refusal in compose's add_part; init_reads.rs un-ignored and one test more (a unit on an openrc distribution); the suite, fmt and clippy pass; read back from main. The first ready item, lab-tools-apk-repository-keeps-released-versions, was not built: its change is in the package conveyor, another owner's - the item now says so and waits on it.

Considered
: The package half (index): left, three things not known yet are in the item's note. The programmer's review: etc/init.d out of OpenRC's list (the SysV generator), systemd's folders whole, etc/rc.conf added from openrc-run(8), one table of inits, the init resolved once per part.

Rejected
: Changing the conveyor's workflow from this session: not this role's place. Building the index check on a typed or cut fixture: it could not show a name absent.

About
: osfact-check-sees-a-distribution-gap

---


<a id="2026-12-03-osfact-check-index-the-package-half-of-the"></a>
### osfact check --index: the package half of the distribution gap

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: lab-tools #755: pkgformat index_names for deb and apk, pkgformat::Index, compose::not_in_index, check --index FILES; tests/index_holds.rs seen failing first (no Index, no not_in_index), then passing, the ignored one against trixie's real indexes too; CI's osfact-deb job runs it. Review by the programmer subagent: no blocking finding; taken from it - an empty --index list is refused, an index that does not read is one more refusal beside what composing found, tests for a service's init package, the apk side and one refusal per name. land refused twice before the merge: a commit title of 102 characters, then the PR title made from the branch name (two commits) and the two captured indexes not covered by REUSE.toml.

Considered
: Where the index comes from, the fixture's size and what --built means: decision 2026-12-03-check-reads-the-indexes-it-is-given.

Rejected
: A names-only cut of trixie's main index as the fixture; fetching at check.

About
: osfact-check-sees-a-distribution-gap

---


<a id="2026-12-03-osfact-switches-composed-units-on-at-build"></a>
### osfact switches its composed systemd units on at build

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: Took the first ready lab-tools item, osfact-systemd-root-first-boot-applies-presets. Looked around: machine-id(5) and systemd's Building Images Safely; measured in a debian:trixie container what a first-boot preset would change (18 units Debian leaves off; output kept in research/typed-system-relations/2026-12-03/debian-trixie-first-boot-preset-all.txt). Built in osfact (lab-tools #757): the init adapter says the commands that switch the composed units on at build (InitSystem::switch_on_at_build - systemd: preset enable-only on the named units, then is-enabled of each; OpenRC: none), the root build runs them after the profile's files are written and asks for the host's systemctl before the install, and distro::read refuses an init without an adapter. Tests first, failing; fmt, clippy and the workspace's tests pass; reviewed by the programmer subagent, whose findings changed the change: the build's own is-enabled question, the early ask for systemctl, the unknown init refused at read, and a test that proves "no other" with a unit and an earlier preset of its own. CI's Debian-root job failed once on a mirror timeout (curl 28, mirrors.edge.kernel.org) and passed on its re-run.

Considered
: Running the root's own systemctl in a chroot under the emulator instead of the host's with --root; moving the fixture helpers of tests/verify_root.rs into tests/common (left: the new test sits in that file).

Rejected
: A machine id absent or "uninitialized", and preset-all at build: both switch on what Debian leaves off (the decision says it whole).

About
: typed-system-relations

---


<a id="2026-12-03-the-kernel-record-check-reads-docs-and-the-lab"></a>
### The kernel record check reads docs and the lab base both

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: lab-tools #759: lpoco-bringup kernel assemble/propose --records takes several bases, DOCS:LAB; proof tests first, seen failing; checked on the real docs and google-walleye-lab bases with a stand-in rhizoid (nothing tagged). Reviewed by the programmer subagent: a base named twice now says so, the two-bases test pins the item and the order.

Considered
: A second option --lab-records; deriving the lab base from the lists file's repository; several --records. One PATH-like value was taken: one declared input, the same in LPOCO_RECORDS, and nothing guessed from a file's place.

Rejected
: Letting the first base win when two carry an item: the decision gives a row one home, and two rows drift apart unseen - refused, naming both. A split-bases test of propose: both verbs read the bases in one shared line before they part, so the assemble tests cover it.

About
: kernel-assemble-record-check-reads-every-base

---


<a id="2026-12-03-osfact-check-refuses-a-composition-of-an-unknown"></a>
### osfact check refuses a composition of an unknown distribution

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: Built item osfact-composition-unknown-distribution-refused: the proof test (osfact/tests/composition_distribution_known.rs, from a device.toml, running the command) seen failing, then green; relations::composed_distributions, distro::carried() from a build script, lpoco-layer asking it; reviewed by the programmer subagent (its findings 1, 3 and 5 fixed); lab-tools #761 landed and read back from main.

Considered
: Review finding 4 (a declaration with a built-tree problem and an unknown distribution reports only the first) left: the second check reads the declaration again, so reporting both would repeat a parse refusal.

About
: osfact-composition-unknown-distribution-refused

---


<a id="2026-12-03-lpoco-health-s-openrc-service-reads-started-not"></a>
### lpoco-health's OpenRC service reads started, not crashed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: Reproduced crashed on a real OpenRC (Alpine 3.24 container, OpenRC 0.63.2) with the script of lab-tools #676; found its stop did nothing either. Wrote the proof test first (health/tests/openrc_after_boot_state.rs, seen failing: status crashed, stop left the wait), then the script as a oneshot with its own start and stop; a CI job health-openrc runs the test with a musl build. Programmer review: nothing blocking; taken - stop waits for the process (--retry TERM/5), a poll in place of a fixed sleep, a longer settle time, an assertion that could not fail removed, the header reworded (systemd's oneshot here does not remain after exit). Landed lab-tools #763, read back from main.

Rejected
: Keeping start-stop-daemon's start and calling it with RC_SVCNAME unset, so it records nothing: rests on how it finds its service, which its manual does not state. Marking the service stopped from the process when the run ends (a wrapper calling rc-service): a service that changes its own state from inside, and a second program to keep. A start() that waits the 120 s itself: holds up the boot's remaining services. `lpoco-health after-boot` detaching and writing its pidfile itself: fork handling in Rust for what one shell line does; kept open if the pidfile's pid is ever seen given to another lpoco-health (it stays after the run). supervise-daemon: restarts what ends, the opposite of once. Shown stopped after the run, as systemd shows its oneshot inactive: OpenRC has no state a service enters by itself without one of the above.

About
: lpoco-health-service-reads-crashed-in-rc-status

---


<a id="2026-12-03-packages-pages-artifact-is-the-conveyors"></a>
### Two packages in one Packages run: the artifact names are the conveyor's

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: Read lab-tools' packages.yml, the conveyor's alpine.yml (v1.3.0), run 47194513302 and its artifacts, and the two Pages actions' action.yml: the reusable workflow names its pages artifact github-pages (the default) and its build artifact alpine-ARCH, per run, so a second call in one run collides; a caller cannot name either. The item waits on the conveyor; no lab-tools change.

Considered
: Whether lab-tools' calling the conveyor once per package is the fault: it is the conveyor's documented way for several packages in one repository.

Rejected
: One dispatched workflow run per package from lab-tools: bends around the conveyor's gap.

About
: packages-one-pages-deploy-per-run

---


<a id="2026-12-03-the-device-manifest-takes-an-image-s-unproven"></a>
### The device manifest takes an image's unproven_part

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-03

Done
: lab-tools #765 (lpoco-manifest 0.64.0, release #766): Image.unproven_part as osfact's PartName, the schema regenerated, manifest/tests/image_unproven_part.rs failing first then passing, README paragraph; reviewed by the programmer subagent (no findings; its note on dev() ending a run on an image without the key went into the README). Read back from main.

Considered
: Whether the key belongs to [[composition]] (osfact's run-less part) or the image; whether plan moves too.

Rejected
: See decision: composition-with-no-run, a plan key, a manifest cross-check of osfact's table.

About
: bringup-on-the-composed-base

---


<a id="2026-12-04-lab-tools-builder-osfact-keeps-a-boot-lease"></a>
### lab-tools-builder: osfact keeps a boot lease beside its steps

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-04

Done
: Item osfact-install-plan-renews-a-lease built and released (lab-tools #767, osfact-v0.38.0 by #768). New osfact/src/lease.rs: the Lease of [install.lease] with its checks and the line it writes, and a keeper that writes it on a fixed beat from a thread over the device's second connection (Device::second; device::Live opens a second session, log::Logged marks its lines second: in install.log). install.rs: the plan's lease, the read refusals, the dry run's lines, the run starting the keeper after the boot step and ending it before any way back. declaration.rs and pack.rs carry the table from device.toml; the three schemas regenerated (lpoco-manifest's device schema takes the table). Proof test first, failing (osfact/tests/install_lease.rs). A programmer review of the branch changed: the beat (was period plus the write's own time), the reach rule (more than two periods and a write's 10 s), no reconnect to the ramdisk's shell after the handover, the declaration's own check, the wording of stay beside a lease, a poisoned tally. lab-tools' CI started on #767 only 10 minutes after the pull request opened (land stopped once on no checks; a rerun landed it) and one job stuck in progress was rerun by land. Main's push CI of #766 failed in the Debian root job at its e2fsprogs step: not this change's, not read further.

About
: osfact-install-plan-renews-a-lease

---


<a id="2026-12-04-lab-tools-builder-a-boot-lease-is-one-image-s"></a>
### lab-tools-builder: a boot lease is one image's, and the emulator pin moved

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-04

Done
: Item install-lease-and-hard-limit-per-image. Tests first (the manifest's and the devlab one seen failing for the missing check; osfact's failed as not compiling, the new call not there yet), then: osfact's declaration reads [install.lease.IMAGE] (a table per image, the old per-device table refused naming the new form), pack takes --image and says the lease it carries before anything is built, Manifest::check_leases and its call in lpoco-lab manifest check; schemas regenerated, osfact's README and docs/README. Landed as lab-tools #771 and read back from main. On the way CI's foreign-root build failed on every pull request: Alpine v3.24 community had dropped qemu-aarch64-11.0.3-r0, the pinned emulator; the pin moved to 11.0.5-r0 (the same sha256 from two mirrors, tests/root_scripts.rs passing on the lab host) as lab-tools #774, landed first. In the full workspace run osfact/tests/install_live.rs a_receiver_that_never_listens_is_named_after_the_wait failed once and passes alone: it frees a port and expects nobody to take it, which a parallel test may.

Considered
: A programmer review of the branch: no fault in the reader or the pack path; taken - a manifest test that could not fail (now hard_limit 180 with no window), a message still saying the device's hard limit. Kept and named in the decision: the hard_limit-past-the-window refusal, pack::plan_text, and that osfact cannot check an --image name.

About
: install-lease-and-hard-limit-per-image

---


<a id="2026-12-04-drift-round"></a>
### Daily drift round 2026-12-04

Project
: linux-phone-oco/docs

Entry date
: 2026-12-04

Done
: Daily drift round (ideal-agent 0.3.94, decision 2026-12-02-drift-round-is-a-patrol-round), the 24 hours to 2026-12-04 05:43 +01:00, read-only from worktrees at origin/main. Rows - place: landings / new .sh with logic / new .py / landings not signed by the owner role (who-lands) / instruction lines flagged. docs: 51 / 7 of 7 / 0 / 27 (owner orchestration 23; lab-tools-builder 12, walleye-coordinator 7, agent 2, six roles 1 each) / overlay-check 0 briefs over the limit (highest 11%), route-check 0. lab-tools: 31 / 0 of 0 / 0 / 27 (lab-tools-builder 21, lpoco-host-releases 6; owner orchestration 1) / not run (no agent folder, no AGENTS.md change). device-template: 3 / 0 of 0 / 0 / 1 (agent) / route-check 0 new (the landit line filed 2026-12-03 stands). surya-lab: 2 / 0 of 0 / 0 / 1 (agent) / route-check 1, the landit line at AGENTS.md:41, filed 2026-12-03 as agents-md-names-retired-landit. google-walleye-lab: 60 / 4 of 7 / 0 / 21 (owner walleye-coordinator 35; walleye-builder 15, walleye-keeper 3, research-lead 1, orchestration 1, agent 1) / route-check 0 new. ideal-agent: 12 / 0 of 0 / 0 / 11 (agent 10, research-lead 1; the owner ideal-agent-builder 0 by that name) / route-check 0 over the ten changed cards and skills. Read by the round itself, one session (the author's one-agent-at-a-time). Walleye: tests/host/proven-3-image.sh (#1852, 2026-12-03 19:19, 128 lines, walleye-builder.f6fe43) is a third shell copy that reads device.toml's [images.proven-3] and kernel/topics.toml's [lists.proven] with awk (lines 31, 32, 104, 111, 113) - carried by the lane's own item walleye-proven-image-checks-one-tool, opened in the same landing, and by 22:54 the proven-4 check came as a Rust tool (tools/walleye-proven-image, #1864): the way reached the lane within the day. The one drift nobody carried: #1849 (18:13, walleye-builder.a7a5e5) added tests/host/power-supply-root.sh (a while-read parse of phone text, lines 7-13), battery-capacity-selftest.sh (57 lines) and charger-online-selftest.sh (42 lines) - new host logic in shell after the rule that a new script with logic starts in Rust (practice 21), while lab-tools proves its health checks from Rust tests; filed in walleye's base as walleye-health-selftests-in-rust. Docs: six research/osfact-boot-and-pack/2026-12-03/measure-N.sh (#1233, lab-tools-builder.e36649) are a research's own measures kept beside their .out, run once and named by no workflow - read as evidence, not drift; bin/check-licences.sh (29 lines, a for loop and sed) came with the build of ideal-knowledge-base 0.32.0 (#1236), idealkb's own file - in the report only. Signing: ideal-agent's ten landings and the four 'tables for things' landings (docs #1242, device-template #52, surya-lab #483, google-walleye-lab #1842) carry Landed-by agent.d2219f and agent.2fe271, a run with no role name, nine of them after ideal-agent #163 answered the first round's count - ideal-agent's, in the report only. Things (practice 49, idealkb 0.33.0, on main since 2026-12-03 15:28): tad q unanswered is empty in docs, surya-lab and google-walleye-lab and each base's things page holds 0 things, so what the day made (walleye-petter and the lease, osfact's lease and pins) against the eleven questions is not known yet.

Considered
: Filing proven-3-image.sh and the six research measures as signs; filing the unsigned landings in docs.

Rejected
: proven-3-image.sh: walleye-proven-image-checks-one-tool carries it and a sign is filed once. The measures: one-off research evidence, no standing code. The unsigned landings and check-licences.sh: ideal-agent's and idealkb's, outside what this patrol files.

About
: docs-shell-logic-to-rust

---


<a id="2026-12-04-lab-tools-builder-a-replaced-device-toml-form-is"></a>
### lab-tools builder: a replaced device.toml form is read one release more

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-04

Done
: lab-tools #779: a device.toml form a breaking release replaced is read one breaking release more with a warning (osfact::previous_form; first entry the device-wide [install.lease], until osfact 0.40); lpoco-lab manifest check passes on it and warns. Proof test seen failing first; fixture captured from google-walleye-lab's device.toml at d1f5fc95; the real binary passes that whole file. A review by the programmer subagent found a worse error for a table of both forms: fixed with a test before landing. manifest/README.md says the rule for the next breaking change.

Considered
: A grace read, a migration command, the follower's check as a warning (the item's three); for the grace's end: a named release enforced by the reader itself, a tripwire test at that release, or a note for a person.

Rejected
: Migration: this change needs the image's name, which only the lab knows, and rhizoid moves a pin line, never a table. The follower's check as a warning: it weakens every lab's check for the tool's own break. A tripwire test: it would stall release-plz's unattended release change. Regenerating the JSON schemas to admit the old form: the schema is the form of today.

About
: test-layer

---


<a id="2026-12-07-certify-mode-for-signing-identity"></a>
### Certify mode for the author's signing identity

Project
: linux-phone-oco/docs

Entry date
: 2026-12-07

Done
: On the author's ask (through the Top Coordinator), kernel-signing.sh gained 'certify FPR FILE.asc': rebuild the identity key (passphrase2pgp -c BE10...590D), check FILE holds FPR, gpg -u FPR! --quick-sign-key, export back over FILE, check-sigs must show a good sig from B81624403236590D, then remove only the primary's secret file (exit trap removes it on any stop) and require sec# with the signing subkey kept. Tested end to end in a throwaway GNUPGHOME with test words and a fake pinentry fixture: success, wrong words refused (exit 2, nothing imported), a file holding another key stopped at step 2 with the identity key removed. First use: the osctrl-arch packaging key B56544700E568C00613D8C329ACDD0882B1B1821.

Considered
: A sibling script; keeping the identity key on disk between certifications

Rejected
: A sibling script: the mode shares the build, self-test and salt/date steps, so it fits next to check/extend. Keeping the identity key on disk: the identity lives offline, so every certification rebuilds it and removes it again.

About
: upstream-forks

---


<a id="2026-12-08-land-three-items"></a>
### land: release-PR approvals, squash title, Cargo.lock

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-08

Done
: Three items of land, each test first and landed with the branch's own land: #246 squash title, #247 Cargo.lock in step, #248 release-PR runs held for approval approved. Pinned at c58344e (#249) and installed with lpoco host prepare now (which also enabled the declared rhizoid-bump.timer). This record landed with the installed land. A programmer review found a race (held runs register after land's first look) and three smaller points; all fixed before landing.

Considered
: Moving land into Rust first (decision 2026-12-08-land-stays-shell-for-three-fixes-its-move-to-rust-is-an-item); taking land-sees-a-completed-run-at-once too.

Rejected
: land-sees-a-completed-run-at-once left open: it changes the watch loop into a poll that reports each minute, larger than these three, and it is better done in the Rust move. Waiving the lock check on any Cargo.toml in the diff: a manifest elsewhere would let an unrelated lock through; paired by folder instead.

About
: land-approves-release-pr-runs

---


<a id="2026-12-12-system-health-and-osquery"></a>
### System health and osquery: researched and decided

Project
: linux-phone-oco/docs

Entry date
: 2026-12-12

Done
: Research lead (Lighthouse), on the author's turn of 2026-12-12 (moment an upper bound, from the brief's file time). Inventoried how health is known: phones by lpoco-health, the watch and the keeper's report; the lab machine by lpoco host check and timers only. Measured with osqueryi as the lab user what is left running (24 listeners, 17 transient units, 10 containers, 140 worktrees) and found osquery blind to the systemd --user manager. Checked osquery for postmarketOS (no Alpine package, build failure upstream) and osqueryd's cost here (34.6 MB, 4.0 s CPU in 7 h). Recorded research system-health-and-osquery-2026-12-12 with 8 sources, decisions 2026-12-12-osquery-reads-the-lab-machine-not-the-phones, -health-facts-land-as-a-named-select-history-stays-in-osctrl, -leftovers-are-a-query-of-the-lab-host, -lab-integrity-is-a-scheduled-snapshot-in-osctrl, and items lab-host-health, host-user-units-read, host-leftovers (lab-tools, failing tests named as proofs, for the lab-tools builder) and lab-integrity-schedule (Lighthouse). No phone or lab service touched.

Considered
: Phones as osctrl nodes; agents through osctrl's MCP server; USB events through osquery; a disk-trend store; osquery file_events FIM; exporting results per run into tad.

Rejected
: Each with its reason in the decisions: no musl build and lpoco-health already reads the phones; osctrl-mcp not packaged and needs an admin token; devlab and the kernel journal already see a phone's link; osctrl's daily differential is the trend; osctrl refuses file_paths and events; a copy of state with a second owner.

About
: lab-host-health

---


<a id="2026-12-12-packaging-the-distribution-way"></a>
### Packaging the distribution's way: researched and decided

Project
: linux-phone-oco/docs

Entry date
: 2026-12-12

Done
: Research lead (Lighthouse), on the author's turn of 2026-12-12 (moment an upper bound: when it reached this session). Read osfact's four distributions, each family's own setup means (Arch hooks on the lab machine, APKBUILD(5), pmaports#3045, dh_installsystemd), where lab-tools fights them (suite put, provision, host prepare, layer's post-install), and osquery's packages per family. Recorded research packaging-the-distribution-way-2026-12-12 (6 new sources), four decisions, items packages-set-up-the-distribution-way, health-device-package, suite-put-installs-packages-only and host-system-files-as-a-package (lab-tools, failing tests named as proofs, for the lab-tools builder). Nothing installed, no service changed.

Considered
: The conveyor building osquery per family; osctrl-arch carrying osquery 5.24.1; packaging the lab tools for pacman; a portable setup script per tool.

Rejected
: Each in the decisions: a 45-library C++ chain for phones we do not enrol; a long build for one table; pacman -Syu knows no keeper lease; it fights every family.

About
: packages-set-up-the-distribution-way

---


<a id="2026-12-12-orchestration-renewed-osfact-install-steps-first"></a>
### Orchestration renewed; osfact carrying out declared install steps ranked first in lab-tools

Project
: linux-phone-oco/docs

Entry date
: 2026-12-12

Done
: Renewed o-lpoco-o from the hand-over at ~232k; the old session confirmed nothing in flight. Gave walleye's renewed coordinator the slot (UFS known-good run 35, then step 2). Step 2's builder found it waits on osfact (google-walleye-lab #1924); recorded lab-tools item osfact-carries-out-declared-install-steps at rank 1 with decision 2026-12-12-ufs-step-2-by-osfact-carrying-out-declared-steps; ranked lighthouse's #1328/#1329 items 12-21.

Considered
: On the Top's question, whether the osfact piece and #1329's package items are one piece.

Rejected
: One piece (a shared principle, not shared code or proof); a lab-side second install beside osfact.

About
: agent-folder

---


<a id="2026-12-12-osfact-carries-out-declared-steps-first-landing"></a>
### osfact carries out declared install steps: write, read back, activate (first landing)

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-12

Done
: lab-tools #796: osfact/src/slot.rs and its hooks in install, pack, device, log and declaration; install-steps.toml beside install.toml; tests/install_slot_steps.rs (a stand-in phone on slot b, 14 cases, from walleye's fixture device.toml) and the scripts run by sh on files; the manifest's device schema regenerated. Reviewed by the programmer subagent: no way found to write the running slot or restart into the written one; its findings went in (tests of a slot that cannot be set back and of a slot that moved after its reading, the plan's sha256 checked as 64 lowercase hex, one value for the slot to set back, a staged copy removed after a failed push, no connection or lease in a plan of slot steps). land's check failed once on lpoco-attended's timing test (item attended-call-limit-test-flaky), passed on the next run.

Considered
: Looked around first: walleye's research walleye-ufs-step-2-needs-osfact-to-carry-out-install-steps, its proven procedures install-rootfs-on-the-pixel-2 and install-boot-on-the-pixel-2, and lab-tools' own lpoco-attended adb_write_partition - the write script, the slot read two ways and the set_active with its way back are theirs, lifted. The slot steps are a list of their own in the plan ([[install.slot_step]], an enum read by try_from) rather than new kinds of the flat RAM Step. The adb and fastboot calls are an adapter in code, as fastboot boot and ssh already are; the device declares only its values ([install.android]).

Rejected
: Carrying out all four parts in one landing: the start from the slot and the partition root wait on what walleye has not said (which root, rw or overlay, how the booted image reaches its bootloader) - orchestration's word was the plan types and the dry run first. Tightening declaration::check to refuse a place that is not NAME_{other}: another device's declaration may name one, so pack refuses it when it makes the plan. An allow-list of places in the plan: the list of writes is that list, and the lab's host test pins it. Guards the lab's procedures hold beyond these (battery, stored backup, GPT before and after the switch): they stay the lab's, run around the plan. iflag=direct on the read-back (the review's suspicion of a cached read): not known whether the phone's dd takes it; the proven script is kept as it is.

About
: osfact-carries-out-declared-install-steps

---


<a id="2026-12-12-osfact-starts-from-the-slot-it-wrote"></a>
### osfact starts a device from the slot it wrote and enters the root on its partition

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-12

Done
: lab-tools #799: slot_start.rs (partition root, way to the bootloader), SlotStep::Start, Device::root_send, pack's steps plan for an image (lease), the lease's first write before start returns, the stand-in phone shared in tests/common/phone.rs; 13 tests, whole workspace green; programmer review, its should-fix findings in. land refused the moved stand-in as a revert of #796's lines: landed with LAND_REVERT_OK=1, the move meant. docs-release-prs-land-by-timer was first in the query (in-progress) and waits on an event, not a build: no docs release PR was opened since v0.22.0 because no feat or fix commit landed on docs main; this record's commit is a feat, so the next release PR is its proof to read.

Considered
: Checking /proc/cmdline for androidboot.slot_suffix as the proof of the slot started: not built, walleye's images cut the bootloader's command line and no captured text says what stays.

Rejected
: Twice a .rs file was changed by a shell command (sd for three field lines in pack.rs, a here-document that rebuilt install_slot_steps.rs's head): against decision 2026-12-08-rust-through-the-ide; the rest by Edit and Write.

About
: osfact-boot-and-pack

---


<a id="2026-12-13-docs-release-prs-land-by-timer-proof"></a>
### docs' release PR 0.23.0 landed by the release timer: item done

Project
: linux-phone-oco/docs

Entry date
: 2026-12-13

Done
: lab-tools-builder took the first ready build item, docs-release-prs-land-by-timer (in progress, waiting only on its proof). Read the proof from what ran: docs #1334 (release 0.23.0) opened 2026-12-12T22:20:57Z, merged 22:30:50Z (gh pr list), landed by lpoco-host-releases.service (journal: 'docs: release PR #1334 (release-please--branches--main) landed' at 23:30:53 local; the run after it 'docs: no release PR'). 9 min 53 s, under the proof's 10 minutes; nothing built, the item marked done.

Considered
: The run that landed it started at 23:20:08 local and ended 23:30:53: one run of the timer's service took 10 min 45 s, most of it land's wait on the checks, so the margin under 10 minutes is 7 s. A release PR opened just after a run starts its docs turn would wait for the next run and take longer; not measured, so not known yet whether 10 minutes holds every time.

Rejected
: Waiting for a second release PR before closing: the proof asks for one landed by the timer, and it was; a tighter bound is a new item if orchestration wants one.

About
: docs-release-prs-land-by-timer

---


<a id="2026-12-13-osfact-stops-at-a-failing-enter-line"></a>
### osfact stops at a failing entry line: answered yes, held by a stand-in test

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-13

Done
: Read slot_start::enter, install::held, Started::run, run_slot_steps and the live device's status reader: every entry line's status is checked, so a mount ending 255 stops the run before switch_root. Added the stand-in fault overlay_mount_is_refused (status 255 and busybox's words from walleye's QEMU capture) and the test a_mount_the_image_refuses_stops_the_entry_at_that_line_with_its_status; the live shell test carries 255 over its socket. No source change; the test was seen failing against a mutant. Reviewed by the programmer subagent: nothing blocking; its two small points taken (255 through the live reader; the expected line taken from what was sent, not retyped). Landed lab-tools #803 (b83caa8f), read back from main. Left: osfact-a-failing-switch-root-says-nothing.

Considered
: land stopped twice before it went through: once on my own 9-minute bound (land-check takes longer), once in land-check on lpoco-attended tests/export.rs with 'ld terminated with signal 7 [Bus error]' linking a rust-script binary under the shared ~/.cache/rust-script (118 GB that day); disk and memory were free and the same check passed alone and on the next land. Not known yet why - perhaps two sessions building the same rust-script binary at once.

Rejected
: Changing the source to make the stop 'more explicit': it already stops, names the line and its status; a change would be for nothing. Making the hand step a tool-driven way back here: that is osfact-way-back-from-the-image-shell, its own item.

About
: osfact-stops-at-a-failing-enter-line

---


<a id="2026-12-13-osfact-a-failing-switch-root-says-its-status-and"></a>
### osfact: a failing switch_root says its status and words

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-13

Done
: Captured first, in QEMU with walleye's own tool: the backgrounded line ended 0 and said nothing with no init at the command. Changed the line to the foreground (lab-tools #807, osfact 0.41.2), test first and seen failing; the same tool then showed status 2 with the wrapper's reason, and the packed plan still handing over (4 of 4). Review by the programmer subagent: nothing blocking; taken: a lost answer is now said in the sshd error, the stand-in answers the good case from the passing capture, the capture is cut at the tool's own echo line.

Considered
: A status-and-words file in the image read by a second line; setting the handed-over mark only after the answer.

Rejected
: Both, see decision 2026-12-13-osfact-sends-switch-root-in-the-foreground. A RAM-path test of a failing line was not added: both paths build the line and run it through the same two functions.

About
: osfact-a-failing-switch-root-says-nothing

---


<a id="2026-12-13-quiet-window-for-the-author-s-game-test"></a>
### Lab machine's user timers paused for the author's game test

Project
: linux-phone-oco/docs

Entry date
: 2026-12-13

Done
: On the Top's word, the orchestrator stopped seven user timers at 20:12:35 UTC (arch-update, idealkb-update-pins, lpoco-host-clones, lpoco-host-follow, lpoco-host-releases, rhizoid-bump, tad-update-pins); quiet was read (load 0.32 then 0.06, no cargo/land/make, tvt-* containers idle); the test hung on pw-top and the Top stopped it; all seven restarted 21:00:33 UTC, is-active 7 active.

Considered
: Asking the lab-machine owner (b-lm-o) to pause them, as its resource

Rejected
: Waiting on the owner: its session refused messages (workspace trust approval), and the Top asked for the pause explicitly; the owner is told afterwards

About
: lab-host-health

---


<a id="2026-12-14-osfact-says-the-slot-s-retry-count"></a>
### osfact says a slot's tries after its activation; a start with no hand-over

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-14

Done
: lab-tools #811, osfact 0.42.0 (#812). Flags read back after set_active and said; hand_over = false on a start step, end to end from device.toml to the plan, the dry run and the run; lpoco-manifest's schema regenerated with osfact's (the first land stopped on it: the whole workspace's tests are run before land, not only osfact's). Review by the programmer subagent before landing: a failure-path test, the refusals and the flag's two forms were added from it. Also built in this run and NOT landed (the lanes' pause, docs #1359): rust-script-cache-owned, one commit f5fb78dc on lab-tools branch builder/rust-script-cache-owned, unpushed - the tests' rust-script cache under the target folder, and bringup/tests/ensure.rs's Nix store paths made the process's own; two pairs of make land-check started together showed no link failure, the ensure clash (fixed), and one run failing attended/tests/groups.rs:457, an 18 s wall-clock bound that holds the script's cold build, at load 21.

Considered
: A pack option that makes the no-hand-over plan from a device.toml whose start hands over (so one declaration packs both plans); judging the retry count against a declared number of tries.

Rejected
: The pack option: not asked by the item's proof, and the lane's procedure works on the plan; named for walleye's lane. Judging the count: how many tries a set_active gives is the device's own (1 on the Pixel 2, 7 in Qualcomm's source), so osfact says and the lab judges. Failing the activation when a flag is not named: a bootloader without these variables would then never be activated.

About
: osfact-says-the-slot-s-retry-count

---


<a id="2026-12-20-drift-round"></a>
### Daily drift round 2026-12-20

Project
: linux-phone-oco/docs

Entry date
: 2026-12-20

Done
: Daily drift round (ideal-agent 0.3.124, decision 2026-12-02-drift-round-is-a-patrol-round), the 24 hours to 2026-12-20, read-only from worktrees at origin/main. Rows - place: landings / new .sh with logic / new .py / landings not signed by the owner role (who-lands) / instruction lines flagged. docs: 2 / 0 of 0 / 0 / 1 (upstreams, #1367 the lore watch research row; the other is the scheduled feeds' data commit) / not run, no instruction changed (data and rendered pages only). lab-tools: 0 / 0 / 0 / 0 / not run. device-template: 0 / 0 / 0 / 0 / not run. surya-lab: 0 / 0 / 0 / 0 / not run. google-walleye-lab: 0 / 0 / 0 / 0 / not run. ideal-agent: 1 / 0 of 0 / 0 / 1 (a video-text builder, #235, one backlog row local-only-repo-landing; owner ideal-agent-builder) / not run, no card, skill or brief changed. Read by the round itself, one session: both landings by another role are single rows through the named records (a research row, a backlog item filed on the owner's base for a gap met, practice 26), each through a PR; no code, test or tool landed, so nothing to read against the tools' models or the eleven questions. No drift; nothing sent, nothing filed.

Considered
: Whether the ideal-agent row's note (a local-only repository committed and fast-forwarded with SHARED_CLONE_OK=1 because branch, the guard and land all need a remote) is a drift to send: it is the gap itself, recorded by the session that met it on its owner's backlog as local-only-repo-landing.

Rejected
: Filing it again as a sign: a sign is filed once, and it stands open with its owner.

---


<a id="2026-12-20-two-checks-together-share-nothing"></a>
### Two checks run together share nothing: rust-script-cache-owned landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: lab-tools #815. The 2026-12-14 commit (the checks' own rust-script cache under the target folder; ensure.rs control per process) rebased on main and proven by pairs of make land-check started together. First pair: one run failed attended's call tests - the other run's pkill -f 'sleep 7773' ended its daemon. Second pair: one run failed bringup/tests/ensure.rs - the recipe's ramdisk was one fixed store path both runs shared, and forget swallowed Nix's refusal; made strict, forget then showed a third: one test's forget took another test's control (same process) from under its build. Each made the run's or the test's own; the groups tests build their example before the clock (the 2026-12-14 18 s failure). Then two full pairs, load 15 and 21: four passes. The class: a test that names a thing host-wide (a cache folder, a content-addressed store path, a process by pattern) shares it with every other run. Where else: lab-tools' other tests were searched for pgrep/pkill and found clean; the device labs' and ideal-agent's tests not looked at - not known yet. The root: nothing cheaper than the fix seen; a pair of land-checks is the instrument that shows the class.

Considered
: Raising the 18 s bound; a lock around the shared cache; a second programmer review of the three test fixes.

Rejected
: A larger bound: it would still hold the cold build, whose length is the machine's load. A lock: runs would wait on each other and the cache would stay unbounded. The second review: the 2026-12-14 commit was reviewed, the delta is tests only and proven by the pairs; orchestration asked for the landing in the same turn.

About
: rust-script-cache-owned

---


<a id="2026-12-20-osfact-packs-a-start-left-to-itself"></a>
### osfact packs a start left to itself beside the hand-over, from one declaration

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: lab-tools #817, osfact 0.43.0 (#818). The key on the start step, InstallTables::left_to_itself deriving the second install, pack::left_to_itself_plan_text and write_steps_plans writing both files; both schemas regenerated; osfact/docs/README.md. Test first, failing; make land-check; a programmer subagent's review before landing found nothing serious (five low points, three named on the item).

Considered
: A pack option; named installs; a table of its own; removing a stale plan file from OUT.

Rejected
: The first three: decision 2026-12-20-osfact-a-device-s-second-install-its-start-left. Removing stale files: install-steps.toml has the same gap, so it is one change for both, not part of this item.

About
: osfact-packs-a-start-left-to-itself

---


<a id="2026-12-20-lab-tools-owner-two-host-refactors-landed"></a>
### lab-tools owner: two host refactors landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: Landed b-ot-rttc's two ready host branches, each rebased on main, checked (fmt, clippy, tests; land-check; CI) and read back from main: refactor-host-timer-units-three-copies as lab-tools #819 (released in lpoco-host-v0.61.0, #821) and refactor-host-lib-is-a-catch-all as #822. Behaviour unchanged; the unit texts are pinned by host/tests/timer_units.rs.

Considered
: Landing the stacked second branch as it was: it carried the first commit, so it was rebased --onto main once the first had landed (squash).

Rejected
: A second programmer review: both branches were reviewed by the programmer before they were handed over, and the owner read the timer diff whole.

About
: our-tools-refactor-to-the-canon

---


<a id="2026-12-20-lab-tools-owner-osfact-way-back-from-the-image-s"></a>
### lab-tools owner: osfact way back from the image's shell, and a second e2fsprogs source

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: Built osfact-way-back-from-the-image-shell test first through the programmer subagent, read its source diff, landed as lab-tools #824, released osfact-v0.44.0 with the lpoco family 0.61.2 (#826), read back from main. CI stopped three times on mirrors.edge.kernel.org not answering for e2fsprogs; landed lab-tools #825: the source is its own Makefile rule taking the first of two sources (cdn.kernel.org, then mirrors.edge.kernel.org) that gives the pinned sha256, proof lpoco/tests/e2fsprogs_sources.rs seen failing first. The first land of #824 also stopped on manifest/device.schema.json, which projects osfact's types and was regenerated.

Considered
: Caching the e2fsprogs build in CI: the fetch was the failure, and a cache miss would still meet one source.

Rejected
: Re-running the red jobs a third time: the mirror had failed three runs in a row.

About
: osfact-boot-and-pack

---


<a id="2026-12-20-lab-tools-owner-host-main-and-devlab-command"></a>
### lab-tools owner: host main and devlab command tree refactors landed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: Landed b-ot-rttc's two ready branches, each rebased on main and read back: refactor-host-main-is-an-amalgam as lab-tools #827 (with the assets.yml comment it asked for) and refactor-devlab-command-tree-typed-three-times as #830. Behaviour unchanged by their own pins.

Considered
: The first land of #827 stopped in land-check on a network SSL error fetching a git dependency inside an attended test; run again unchanged, it passed.

Rejected
: Changing the test for one network failure: seen once.

About
: our-tools-refactor-to-the-canon

---


<a id="2026-12-20-our-tools-refactor-first-round"></a>
### Our tools refactor, first round: three remark maps, seventeen refactors landed or filed

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: Wrote remark maps for lab-tools (67), tad (14) and argenv (13) as research rows in each tool's base. Refactored, each pinned first and programmer-reviewed: tad lib.rs, the installer layer, main.rs, the base layout, rows (with a data-loss fix, #176); argenv's conformance check off Python, the records check in CI, the CLI declared with argenv and its stricter exits apart; lab-tools host timers, lib.rs and main.rs, devlab's command tree, attended's lib.rs. Paused at the author's word with nothing building.

Considered
: Landing lab-tools refactors myself (orchestration kept decision 2026-12-09-one-lasting-owner-per-project); several builders at once (the Top asked for one at a time after the usage limit).

Rejected
: Behaviour changes inside a refactor (split into their own commits: argenv #87, tad #176); pins that rewrite themselves (golden and transcript pins now write .new and fail).

About
: our-tools-refactor-to-the-canon

---


<a id="2026-12-20-lab-tools-owner-the-started-slot-proven-an-image"></a>
### lab-tools owner: the started slot proven, an image's root sum declared

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-20

Done
: Built two osfact items test first through programmer subagents, read each source diff, landed and released both: osfact-image-proves-its-started-slot as lab-tools #832 (osfact-v0.45.0, #833) and manifest-names-an-image-s-root-sum as #834 (osfact-v0.46.0, lpoco-manifest-v0.66.0, #835). The second was built stacked on the first's commit and rebased onto main once the first had landed. Walleye's device.toml was read with the root-sum build before landing (osfact check: ok).

Considered
: Building the two side by side from main: both change osfact's declaration, pack and the generated schemas, so the second was stacked.

Rejected
: A second programmer review of each: the programmer wrote them under the canon and the owner read the source diffs; one slip is named - a use line in osfact/src/pack.rs was changed with sed -i by the subagent, its content right.

About
: osfact-boot-and-pack

---


<a id="2026-12-21-drift-round"></a>
### Daily drift round 2026-12-21

Project
: linux-phone-oco/docs

Entry date
: 2026-12-21

Done
: Daily drift round (ideal-agent 0.3.124, decision 2026-12-02-drift-round-is-a-patrol-round), the 24 hours to 2026-12-21, read-only from worktrees at origin/main. Rows - place: landings / new .sh with logic / new .py / landings not signed as the owner AGENTS.md names (who-lands) / instruction lines flagged. docs: 29 / 0 of 0 / 0 / 17 (8 builder--our-tools, 6 lab-tools-builder, 1 walleye's coordinator, 1 b-lt-rsco, 1 this patrol) / not run, no brief, AGENTS.md or skill changed (data and rendered pages only). lab-tools: 23 / 0 of 0 / 0 / 20 signed plus 3 unknown (10 lab-tools-builder, 7 lpoco-host-releases, 3 b-lt-rsco, 3 rhizoid bumps unsigned; 0 as the owner's title) / not run. device-template: 0 / 0 / 0 / 0 / not run. surya-lab: 0 / 0 / 0 / 0 / not run. google-walleye-lab: 43 / 0 of 0 / 0 / 32 signed plus 11 unknown (12 the coordinator under its new title, 9 builder, 6 orchestrator, 3 research, 2 keeper; the owner line names the old title) / not run. ideal-agent: 0 / 0 / 0 / 0 / not run. Read by three read-only researcher subagents, one per place that landed, strongest lines spot-checked by the round. Drift found and filed once each: in docs' base, problems e2fsprogs-source-rule-is-shell-logic, osfact-sha256-word-stated-twice, osfact-pack-leaves-a-stale-plan-file, lab-tools-landings-not-signed-as-the-owner (lab-tools) and device-less-builds-ride-walleyes-lane (docs); on walleye's backlog, walleye-slot-fallback-asks-osfact-not-its-text, walleye-charger-defconfig-upstream-item-waits-stale, walleye-version-words-in-the-tools-list, walleye-modem-daemons-listed-once, walleye-pack-twice-and-compare-is-a-tool, walleye-agents-owner-line-names-the-old-title. Sent with counts and lines to the top coordinator; no ideal-agent builder session was live, so the top relays what is ideal-agent's: who-lands cannot tell an owner from another role while sessions sign with launcher names or older titles and rhizoid's bumps sign nothing, and the count of new .sh misses a script kept as .txt. Not read, not known yet: lab-tools' host and devlab refactor bodies (#819 #822 #827 #830, moved code), walleye's walleye-modem-logs-whole sources and the rest of walleye-version-words, the 68 remark research rows, the rendered pages against the data.

Considered
: Filing each smaller line (tests under the host-wide temp dir with a process id, lab-tools #815 #832 #834; release_family.rs reading FAMILY from source text, older than the day; two turns with round moments 09:00:00 and 09:50:00; a sed -i slip a log names itself; walleye's tqftpserv check that skips on the new image, already item walleye-modem-tqftpserv-clean-reads-the-new-words). Overlay-check and route-check over the briefs.

Rejected
: Filing the smaller lines: each is either recorded by its owner already, older than the day, or not measured enough to call a sign; they go in the report only. The two checks: no instruction changed in the day, and the card runs them on what the day changed.

---


<a id="2026-12-22-drift-round"></a>
### Daily drift round 2026-12-22

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: Daily drift round (ideal-agent 0.3.124, decision 2026-12-02-drift-round-is-a-patrol-round), the 24 hours to 2026-12-22 12:42 CET, read-only from worktrees at origin/main. Rows - place: landings / new .sh with logic / new .py / landings not signed by the owner role (who-lands) / instruction lines flagged. docs: 2 / 0 of 0 / 0 / 0 (both the scheduled feeds' data commits, step_status and support_status only) / not run, no instruction changed. lab-tools: 0 / 0 / 0 / 0 / not run. device-template: 0 / 0 / 0 / 0 / not run. surya-lab: 0 / 0 / 0 / 0 / not run. google-walleye-lab: 0 / 0 / 0 / 0 / not run. ideal-agent: 0 / 0 / 0 / 0 / not run. No agent landed anything in the day (the lanes stand paused since 2026-12-20 evening); no code, test, tool or instruction to read against the tools' models, the decisions or the eleven questions. No drift; nothing sent, nothing filed.

Considered
: Whether a day with no agent landing needs an entry at all.

Rejected
: Leaving the day out: the rows go in the round's entry so the trend reads day by day, zeros included.

---


<a id="2026-12-22-surya-beside-walleye"></a>
### Surya beside walleye: the estimate

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: Read both labs' rows, runs, pages and device.toml, tried osfact check and compose on surya's declaration on the lab machine, read the public surya trees, wrote the estimate (research surya-beside-walleye). No phone touched. The turn's time is its note's file time, not a clock reading.

Considered
: Re-dating surya's November claims so they read as current

Rejected
: Re-dating: nobody measured them since, and the 30-day rule exists for that

About
: xiaomi-surya

---


<a id="2026-12-22-surya-gaps-for-owners"></a>
### Surya's gaps filed for their owners, its tables pulled

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: osfact's missing boot format filed for lab-tools, the template's older wording for device-template, the 30-day rule's effect on a paused phone for docs; four surya rows closed that its own base had proven; both labs' parts and steps pulled by the feed. Lab-tools' README was read and matches.

About
: xiaomi-surya

---


<a id="2026-12-22-surya-on-debian"></a>
### Steward: surya sorted for a bare Debian, the plan made again

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: Went through surya's nine kernel commits, lab/, ucm/, patches/, adsp/, sleep/, ui/, provision/, its 14 health checks, device.toml and what the Nura image gives silently; checked each against the Debian archive's indexes and package contents of the day. Wrote surya-on-debian.md, corrected surya-beside-walleye.md (the kernel says 7.1.0; no EFI format is needed), reshaped surya-lab's queue (its PR 502) and filed four lab-tools items. The author's turn is timed by when the Top's message reached this session; when he said it is not known. No phone was touched, nothing was built.

Considered
: Alpine first as the estimate picked; Debian testing as the base; 6.18 at once; the EFI disk-image format

Rejected
: Each with its reason in decision 2026-12-22-surya-debian-first-a-clean-replacement

About
: xiaomi-surya

---


<a id="2026-12-22-surya-steps-by-osfact"></a>
### Steward: surya's steps marked free of osfact or waiting for its new shape

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: The author asked whether osfact had taken on writing to devices, then had it redesigned, with surya as a clean first use. Marked each of the fourteen steps, took the installing out of osfact-efi-disk-image, and wrote down what surya asks of osfact with its evidence. Read in osfact 0.46.0 (src/pack.rs): a declaration without [install] still packs, so no image needs the writing side. Both turns are timed by when the Top wrote them into its notes. Nothing was built.

About
: xiaomi-surya

---


<a id="2026-12-23-tools-and-bundles-begun"></a>
### Steward: lab-tools drawn as it is; the rest of the picture handed over

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: Read the crates from cargo metadata and their sources; changed no tool. Handed over at 156k tokens of context, past the renewal mark: a fresh steward goes on from backlog tools-and-bundles-picture.

About
: tools-and-bundles-picture

---


<a id="2026-12-23-osfact-designed-as-tools"></a>
### osfact designed as tools that work together

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: Read osfact, its users and both phones' declarations; designed the cut between making and installing, checked it on paper against walleye, surya on Debian and an SD card; had it reviewed independently and redrew it; wrote the rule on tools and bundles with the steward's picture. Landing 1 is being built.

Considered
: Three tools, with writing and starting apart; a shared crate for fastboot and adb; splitting [boot] now.

Rejected
: Writing and starting apart: a failed write would leave the phone with nobody to bring it back. The other two wait: no second user is ready, and [boot]'s line is not where it seemed.

About
: our-tools-refactor-to-the-canon

---


<a id="2026-12-23-osfact-claim-passes-to-b-of-it"></a>
### osfact's redesign claim passes to b-of-it

Project
: linux-phone-oco/docs

Entry date
: 2026-12-22

Done
: The claim of decision 2026-12-22-walleye-osfact-pin-held-for-the-redesign (osfact, and what its design moves in manifest, layer, bringup, attended) passes from b-ot-rttc, past renewal and cutting nothing, to b-of-it--builder--osfact--interworkable-tools (local_53ff01b8), started by the Top on the same brief. Its branches land through a fresh lab-tools owner briefed for that series only; walleye's osfact pin stays held.

About
: base-graph

---


<a id="2026-12-23-tools-and-bundles-whole"></a>
### Steward: all our tools and bundles drawn, the rule tested and given its home

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: Read every tool repository on main; wrote the evidence and the page's drawing; put the rule in the software canon (its PR 64); filed six findings with their owners. Changed no tool. b-of-it's part of the page kept, its rule's wording amended.

About
: tools-and-bundles-picture

---


<a id="2026-12-23-osfact-maker-knows-no-device-landed"></a>
### osfact redesign landing 1 landed and released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: b-lt-o--builder--lab-tools--owner (renewed 2026-12-23, brief from orchestration: land the osfact redesign's branches as b-of-it sends them, nothing else) read the diff of builder/osfact-maker-knows-no-device (one commit, already on main's tip), landed it as lab-tools #839, read release PR #840 (versions and changelogs only: osfact 0.47.0, lpoco-manifest 0.67.0, lpoco family 0.62.0) and landed it; tags osfact-v0.47.0, lpoco-manifest-v0.67.0, lpoco-v0.62.0 read back from origin. Before the release, main's osfact check --device and lpoco-lab manifest check were run on google-walleye-lab's present device.toml: both read it.

Considered
: land refused the branch first: 26 lines main added lately to osfact/src/declaration.rs are taken out. Compared: every code line of them stands in the branch's install_tables.rs, plan.rs, pack.rs or declaration.rs; only three reflowed lines of the module comment differ. Landed with LAND_REVERT_OK=1, the move being meant.

Rejected
: Starting host-timers-replace-cron (the picking query's first lab-tools row, lab-tools #795 open since 2026-12-09): lab-tools stays paused but for these landings, on orchestration's brief. Moving lpoco-attended's or walleye's pins to the new release: pins are rhizoid's, and walleye's osfact pin is held (docs #1417).

About
: osfact-maker-knows-no-device

---


<a id="2026-12-23-osfact-keeps-a-root-s-pinned-apks-landed"></a>
### osfact redesign landing 1a landed and released, after one held try

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: b-lt-o--builder--lab-tools--owner read the diff of builder/osfact-keeps-a-root-s-pinned-apks and landed it. First try (5965e5ed, lab-tools #841): CI job 'osfact builds a foreign root' failed in tests/root_scripts.rs - rootfs now's keep step found no file for alpine-base-3.24.4-r0.apk; held, the log sent to b-of-it, the PR closed. Second try (b8f6eb35): read what changed since the first, landed as #843; the job's three tests passed, the two that had never run in CI among them. Release PR #844 read (versions and changelogs only) and landed: osfact 0.48.0, lpoco family 0.62.1, lpoco-manifest 0.67.1; tags read back from origin.

Considered
: Whether the item is done while its title says apk and deb alike: deb refuses and names its own item, osfact-deb-pack-installs-pinned-versions (landing 1b, in progress), so this one is recorded done for apk and says so.

Rejected
: Leaving #841 open while the fix was built: orchestration's brief has no turn end with a PR open, and land opens a new one for the same branch. Landing rhizoid's bump #842 (lpoco-manifest 0.67.0 for lpoco-attended): pins are not this session's.

About
: osfact-keeps-a-root-s-pinned-apks

---


<a id="2026-12-23-walleye-osfact-to-0-48-edge-held"></a>
### walleye's osfact pin moved to 0.48.0 with its edge still held

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: On the Top's word and walleye's go (no phone run), rhizoid moved walleye's osfact pin 0.46.0 -> 0.48.0 (google-walleye-lab #2045, checks passed, read back from main): the osfact edge was restored only in orchestration's worktree for that one bump run and the file put back, so docs' main kept it held throughout (decision 2026-12-22-walleye-osfact-pin-held-for-the-redesign). The redesign's claim passes from b-of-it to b-of-it-2--builder--osfact--interworkable-tools; landing 4's release still waits for the Top.

Considered
: Landing the edge restore, bumping, and landing the hold again

Rejected
: Two graph landings with the edge open between them: the hourly timer could carry a later osfact release into walleye in that window

About
: base-graph

---


<a id="2026-12-23-drift-round"></a>
### Daily drift round 2026-12-23

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: Daily drift round (ideal-agent 0.3.124, decision 2026-12-02-drift-round-is-a-patrol-round), the 24 hours to 2026-12-23 about 05:40 CET, read-only from worktrees at origin/main. Rows - place: landings / new .sh with logic / new .py / landings not signed as the owner AGENTS.md names (who-lands) / instruction lines flagged. docs: 43 / 2 of 3 / 0 / 22 signed, none as the owner's title (7 surya's coordinator, 6 builder--osfact, 3 walleye's coordinator, 2 steward, 2 lab-tools-builder, 1 upstreams, 1 this patrol) / overlay-check on the agent folder: no brief over the limit (highest bring-up.md 11%); no brief or AGENTS.md changed. lab-tools: 7 / 0 of 0 / 0 / 6 signed plus 1 unknown (3 lab-tools-builder, 3 lpoco-host-releases) / not run. device-template: 1 / 0 of 0 / 0 / 1 unknown (the ikb pin job) / not run. surya-lab: 25 / 1 of 5 / 0 / 22 signed plus 3 unknown (16 lane-coordinator--surya--owner, 5 steward, 1 orchestrator; the owner line names surya-coordinator) / route-check AGENTS.md: 1 (line 43, landit; a line of 2026-11-17, not the day's). google-walleye-lab: 42 / 0 of 0 / 0 / 39 signed plus 3 unknown (22 as the owner) / route-check AGENTS.md: 0. ideal-agent: 3 / 0 of 0 / 0 / 2 signed agent plus 1 unknown / not run, no card or skill changed. Read by four read-only researcher subagents, the strongest lines spot-checked by the round. Drift filed once each: docs' base, problem osfact-debian-trial-scripts-are-kept-shell-logic (#1455); walleye's backlog, walleye-modem-and-gadget-checks-grow-in-shell and walleye-install-test-reads-the-pin-by-sed (#2060); surya's backlog, surya-debian-root-check-is-shell-logic and surya-agents-owner-line-names-the-old-title (#526). Seen and not filed again: walleye-pack-twice-and-compare-is-a-tool worsened (pack-charger.sh.txt, #2020), walleye-modem-daemons-listed-once worsened (the awk pipe four times in modem-up); three walleye signs of 2026-12-21 closed. Report only, ideal-agent's or the top's: the steward landed claims and queue in surya-lab (#499, #501-#503) against its card's never, whether by the author's word not known yet; ideal-agent #237, a decision and src/ideas.rs, landed as agent.d2219f in ideal-agent-builder's repository; Landed-by: unknown on the idealkb pin job's landings in every place; the .sh count misses shell kept in Rust strings, .awk and .sh.txt; surya's things.json holds no thing for what the day made; device-template #69 leaves an open ask (whether the base takes 0.40.1's tables.toml) only in its commit body; lab-tools osfact/tests/maker_knows_no_device.rs:89,123 reads module paths as text, with its reason given. Sent with counts and lines to the top coordinator and to ideal-agent's builder. The round's own slips: its first walleye PR #2058 met a moved main and was closed for #2060; this entry was refused once for a wrong --project and lands after the problem, whose commit message names it. Not read, not known yet: most of lab-tools' 6,680 added lines (deb.rs, rootfs.rs, kept.rs, plan.rs), walleye's modem_boot.rs and walleye-rmtfs-fsg-oem, surya's read_off.rs and procedure pages, docs' six new research pages, the rendered pages against the data, the eleven questions for the day's new tools.

Considered
: Filing each reported line as its own item; filing the steward's landings in surya-lab on surya's backlog.

Rejected
: One item per line: the lines of one check or one cause go in one item for its owner, so the queue is not flooded. Filing the steward's landings: whether the author asked for them is not measured, and the way is ideal-agent's and the top's to judge, so it goes in the report.

---


<a id="2026-12-23-lab-tools-owner-osfact-series-petter-restart2"></a>
### osfact's series landed; lpoco-lease-petter and restart2 released

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: b-lt-o--builder--lab-tools--owner landed, each read first: osfact 1b #847 (0.49.0), retired lease form #849 (0.50.0), image-set #852 (0.51.0), services_off #855 (0.52.0), a part's address #858 (0.53.0), verify #860 (0.53.1), first-boot files #862 (0.54.0); stacked branches rebased with the landed commit dropped. Then lpoco-lease-petter #865 (tag lpoco-lease-petter-v0.1.0) and restart2's static release #867 (on lpoco-ffs-acm-v0.62.10), both built by a subagent from walleye's sources to the contract settled with orchestration and both coordinators, reviewed by a second subagent, their assets downloaded and their sums checked. init-starts-a-program is being built on a branch.

Considered
: The petter named its watchdog only after opening it, and opening arms it: raised, and --watchdog-driver became required, read from sysfs before the open (surya's research 2026-11-18-surya-pmic-bite-restarts). The review found an unguarded boot held by a renewed lease up to the hard limit: orchestration chose the window. Releases #861, #864, #866 and #869 were landed by the lab host's timer lpoco-host-releases, not by this session; each held versions and changelogs only. One existing osfact test failed once under load (item install-slot-start-test-timed-under-load).

Rejected
: A new tool for reboot-to-a-word: restart2 in lpoco-ffs-acm is walleye-reboot already. Naming the watchdog after the open: it arms the wrong one all the same. Re-opening the watchdog's path after the check: the same node is opened through /proc instead. One release per branch for the last two osfact branches was not kept: the host timer landed them.

About
: lease-petter-shared

---


<a id="2026-12-23-osfact-takes-a-package-the-lab-keeps-to-itself"></a>
### osfact takes a package the lab keeps to itself

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: Built [package_files] in device.toml and image-set.json version 2 (may_not_be_passed_on) on a lab-tools branch and sent it to lab-tools' owner; proven by an offline Debian pack from empty folders, not on a phone. Image-install (landing 4) not started; its hand-over is at the end of the builder's brief.

Rejected
: A review's finding that a file's package which is only a dependency came from a repository without a word: it is refused now, not taken silently.

About
: osfact-takes-a-package-the-lab-keeps-to-itself

---


<a id="image-install-cut"></a>
### image-install takes over osfact's device side

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: Built landing 4 of decision 2026-12-23-osfact-makes-images-image-install-installs-them: crates image-set and image-install, osfact without install and plans, release wiring, a migration note in image-install/README.md, a test of the sides marked sides-are-said-first (grenudi/one-overview) with whole crates as sides. Proved by a first pack from empty folders with old and new code, offline from walleye's kept packages: everything byte-equal. A fresh review found two real gaps, both closed: check without --image passed a declaration with a lease that no plan could be made of, and a plan older than its images could boot them.

About
: image-install-is-a-tool

---


<a id="2026-12-23-lab-tools-owner-renewed-init-starts-a-program-done"></a>
### lab-tools' owner renewed; init-starts-a-program read back and recorded done

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: The renewed owner (started by the scheduled lab-tools-builder task, made the owner by orchestration's word, from the hand-over lab-tools-how-it-stands) read #873 back from main c626e13b: osfact 0.56.0, the lpoco family 0.63.0, lpoco-manifest 0.69.0. init-starts-a-program is done with its proof. Two rows got what the first look found: osfact-file-names-its-reader has no second case yet, init-says-ready-without-usb0 is still so after #872.

Considered
: Building init-says-ready-without-usb0 from the picking query before the owner's order came: left, the order is orchestration's.

Rejected
: Landing #875 as it is: it pins lpoco-attended to lpoco-manifest 0.68.0, which has no [[boot.start]]; asked orchestration for rhizoid's bump to 0.69.0.

About
: init-starts-a-program

---


<a id="2026-12-23-lab-tools-owner-the-order-landed"></a>
### lab-tools' renewed owner: the order landed - udev, the bumps, two osfact follow-ups, image-install, the two health items

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: Eight landings and their releases read back from main (lab-tools-how-it-stands has the list and versions). Landing 4 was rebased three times and reviewed by a programmer subagent before it landed; its one should-fix (the image-install asset job) was taken. The two health items were each built by a builder subagent, reviewed by a programmer subagent, read by the owner and landed: no-declaration (#888) and the arm64 .debs (#890), whose assets were downloaded and checked against their sums on lpoco-health-v0.64.2.

Considered
: Landing b-of-it-2's two follow-ups after landing 4, as first ranked: the Top set them before it. Attaching neard's .deb: left, GPL-2.0-only asks for its source beside it.

Rejected
: Starting a land again when its output stayed empty: it was alive; three runs raced and were lost (how-it-stands, ways learned). Landing #875 (lpoco-manifest 0.68.0): no [[boot.start]] in it; closed for #877.

About
: image-install-is-a-tool

---


<a id="2026-12-23-walleye-step-feed-renewed"></a>
### orchestration: walleye's step rows renewed from its base after its cleanup

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: The Top's finding from walleye's lab cleanup (landing 6 re-pointed two step claims at docs' proof ids): docs' copy of walleye's step rows still named removed tests. feed-device-steps was re-run for google-walleye alone; its claims now read: banner-on-console proof banner-seen (was tests/host/banner-check.sh), stock-kernel-runs-our-init proof massstorage-window-read (was tests/host/massstorage-read.sh), crash-window crash-window-read, gadget-enumerates gadget-enumerates, boot-image-packs tests/host/land-check-rebuild.sh, charger-online partial on research charger-root-run-47, modem-seen done (modem-run-42-stays-up) and modem-registered partial (modem-run-46-set-mode). tad canon and tad check pass. One claim dropped: display-boots-any-order, a step docs does not know (item walleye-step-display-any-order).

Considered
: Running every feed (bin/run-feeds.sh): it also fetches public data and every other device, more than this finding.

Rejected
: Editing step_status by hand: the feed is the one writer of a device's claims.

About
: bringup-steps

---


<a id="2026-12-23-surya-edges-restored-walleye-migration-bump"></a>
### orchestration: surya's lpoco edges restored after its Debian start; surya's osfact and walleye's three edges bumped on purpose

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: Surya's first Debian start from memory ran, outcome (a) (surya-lab #589; surya's coordinator's word, read by the Top). On that word: surya's lpoco-attended and lpoco-manifest edges are back in the graph (the '# held: ' prefixes and the HELD line taken off); they stand behind at 0.47.50 and 0.71.1 for the timer. Surya's osfact moved 0.60.0 -> 0.61.0 by rhizoid 0.5.1 with the osfact edge in a scratch graph only: branch rhizoid/bump/osfact-0.61.0 on surya-lab (device.toml and the parts' #:schema lines), pushed, not landed - surya's builder sets osfact_sha256 and distribution_sha256 there and takes the health check's schedule back. Surya's osfact and image-install edges stay out of the graph (off the timers); image-install stays 0.1.0, the only release. Walleye's one migration (its coordinator's ask, the Top's word): osfact 0.54.0 -> 0.61.0, lpoco-bringup and lpoco-lab 0.62.8 -> 0.65.1, made by rhizoid with the three edges in a scratch graph, the three bump commits put on one branch rhizoid/bump/walleye-image-install-migration, pushed and left open for walleye's builder (item walleye-image-install-migration); walleye's three edges stay held in the graph until it lands. Walleye has no image-install pin: its builder declares 0.1.0 on that branch.

Considered
: Restoring walleye's three edges now: the timer would then open its own branches beside the migration's.

Rejected
: Three branches for walleye, as rhizoid makes them: walleye asked for one migration.

About
: base-graph

---


<a id="2026-12-23-lab-tools-owner-night"></a>
### lab-tools' owner, the night: the hand-over's pin, the timer on systemd, the boot image at pack time; ready to renew

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: After a usage limit: #896 recorded done; #898 (lpoco-attended on lpoco-manifest 0.71.0) looked at, marked ready and landed, lpoco-attended 0.47.50 read back for surya; #900 osfact-systemd-part-names-a-timer by the osfact builder's four points, released as osfact 0.61.0 with CI's real Debian build passing its new test; #902 lpoco-layer-pack-device-debs-whole, released as lpoco-layer 0.65.2 and osfact 0.61.1. Two rows filed on others' asks (image-install-plan-names-its-declaration, osfact-systemd-part-names-a-timer) and one left by the device debs (bootimg-made-on-the-phone-by-a-program). The hand-over row is rewritten for the renewed owner.

Considered
: Building init-hands-over-to-a-root: the Top's builder had it; this owner built none and released nothing of it by hand, the host timer landed its release.

Rejected
: Writing an empty NAME-config package so the row's proof reads as met: walleye declares no file, and the run now says so instead.

About
: lpoco-layer-pack-device-debs-whole

---


<a id="2026-12-23-shown-on-a-phone-surya-first-debian-start"></a>
### Shown on a phone: surya's Debian root started from memory on lab-tools' hand-over, petter, image-install and health .deb

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: As surya's coordinator and orchestration told it on 2026-12-23 (the numbers are surya-lab's research, landed by its keeper; cite that, not this line): first try, the hand-over at 17 s of uptime, systemd up at 24 s, lpoco-health 35 pass and 0 fail, and the old system came back. So init-hands-over-to-a-root (lpoco-bringup 0.65.0), image-install 0.1.0's switch-root, lpoco-lease-petter and the lpoco-health arm64 .deb of 0.64.2 are shown on a phone. Three rows were filed from it and two got surya's measured facts: lpoco-health-lab-pieces-asks-the-package-tool, osfact-image-carries-its-date-as-the-clocks-floor, lpoco-health-report-says-what-its-clock-rests-on; osfact-writes-a-phone-without-slots (partlabel alone, sdX letters move), health-sound-checks-without-a-graphical-session.

About
: image-install-is-a-tool

---


<a id="2026-12-23-one-flow-and-lab-layout-recorded"></a>
### orchestration: the one-flow and lab-layout design recorded after the Top's reading

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: A steward subagent wrote the design from both labs at main and the lane coordinators' answers; the Top read it and changed five things (one petter fall-back on both phones; the hour's health read at its end; console/readable first on surya; shared parts before hardware; a refusal proven on purpose), added as section 13. Recorded: research phone-lab-layout-look-around with its material, decision 2026-12-23-one-lab-layout-and-the-flow-to-the-default, lab-tools items devlab-judges-against-n (5), promote-procedure (7, after refactor-attended-lib-is-the-whole-runner at 6 and with lease-petter-falls-back-to-a-choice at 7), shared-parts-before-hardware (8); ranks for surya's road (lpoco-health-lab-pieces-asks-the-package-tool 1, osfact-writes-a-phone-without-slots and image-install-plan-names-its-declaration 2, the two clock rows 3, console-readable-on-debian 4); orchestration's two rows that duplicated lab-tools' owner's dropped. The labs' own pieces go to their coordinators for their bases.

Considered
: Filing the labs' pieces in their bases myself: their queues are their coordinators'.

About
: one-flow-to-the-default

---


<a id="2026-12-23-walleye-edges-restored-after-migration"></a>
### orchestration: walleye's osfact, lpoco-bringup and lpoco-lab edges restored after its migration; image-install's edge added

Project
: linux-phone-oco/docs

Entry date
: 2026-12-23

Done
: Walleye's image-install migration landed (google-walleye-lab #2177, 288e66a3: osfact 0.61.0, lpoco-bringup and lpoco-lab 0.65.1, image-install 0.1.0 by bin/install-image-install.sh). On walleye's coordinator's ask the three held edges are back as they stood (their HELD comments and unpinned entries taken out), and a new edge moves image-install by the version line of bin/install-image-install.sh. rhizoid 0.5.2's dry run reads all four: image-install current at 0.1.0; osfact behind to 0.61.1, lpoco-bringup and lpoco-lab to 0.65.3, for the timer. The merged bump branch rhizoid/bump/walleye-image-install-migration is deleted.

Considered
: Keeping the edges held until walleye's Debian root work: walleye asked for them back now.

About
: base-graph

---


<a id="2026-12-23-attended-reply-path-on-a-real-ntfy"></a>
### ask_author's reply path proved on a real ntfy server

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-23

Done
: Ran lpoco-attended's example procedure (main ebbd51c9) against ntfy-sh 2.26.0 from the nixpkgs pin, served on 127.0.0.1 in a transient unit that ended with the run; scripted a reply for another id and the prompt's own; kept the server's stored messages and the run log as research material; item done. No change to lab-tools: the run showed no fault.

Considered
: Making the test's stand-in answer with the captured lines, or a kept test that starts a real ntfy: the stand-in's lines already have the real shape (event, message, time), and CI has no ntfy.

Rejected
: A send to ntfy.sh on a test topic: a post to an outside service that a local server of the same program makes needless. Reading the author's notify file for its server: it holds his token.

About
: attended-ask-author-direct

---


<a id="2026-12-24-image-install-plan-names-its-declaration"></a>
### A plan names its declaration

Project
: linux-phone-oco/lab-tools

Entry date
: 2026-12-24

Done
: Builder subagent built it on image-install (src/declaration.rs, install_tables::values_read); owner read the diff, rebased after lpoco 0.65.4, landed #911, read image-install 0.2.0's binary back against its sum.

Considered
: Summing the parsed types (a new optional field would then refuse every older plan); a top-level table; calling the key sha256 (it would be compared with sha256sum of the file).

Rejected
: Treating a plan with no such table as a previous form that is refused: walleye's hand-made plan would stop reading; it is said as not checked instead.

About
: image-install-plan-names-its-declaration

---


<a id="2026-12-24-the-template-is-the-one-layout-of-a-phone-s-lab"></a>
### The template is the one layout of a phone's lab

Project
: linux-phone-oco/device-template

Entry date
: 2026-12-24

Done
: device-template #77 (f0a85b2) landed: a new lab starts as walleye's and surya's stand, with a CI job proving a lab made from it passes its checks. Items template-from-the-one-layout, template-stale-rendered-pages and device-template-says-osfact are done. Found, not changed there: surya's steps tests read research/ (proof.rs, from_memory_tests.rs), against the rule that no tool reads it; [install.partition_root] takes only NAME_{other}, so a one-slot phone cannot say where its default lives; boot-chain.toml and proven-images.toml have no schema and no producer, so no new repository can take them; the pins of ideal-agent (layout-check) and text-tidy have no rhizoid edge; the flow's judge and promote steps are not yet one command (devlab-judges-against-n, promote-procedure).

Considered
: Carrying boot-chain.toml and proven-images.toml as the design's section 9 and walleye's note say; keeping docs/ with a render target.

Rejected
: boot-chain.toml and proven-images.toml: land refuses a new data file with no schema and no producer is recorded; that check was not bypassed. docs/: nothing renders it. An osfact parts check in the template's CI: it would need an osfact pin no edge moves.

About
: template-from-the-one-layout

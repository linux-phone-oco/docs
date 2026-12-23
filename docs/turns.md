<!-- Generated from data/ by tad. Do not edit by hand. -->

# Turns

<a id="2026-12-03-215118"></a>
### 2026-12-03-215118

At
: 2026-12-03T21:51:18+01:00

By
: author

Text
: qued somewhere properly, as a tool in our toolset that agents will be able to use to check whats actually draws on the screen, the simple version for a buffer for now, and we dont need anything more yet since most of our work is nowhere close to needing something more than the tty

About
: 2026-12-03-agents-read-the-phone-s-screen-by-a-framebuffer-snapshot


<a id="2026-12-03-215452"></a>
### 2026-12-03-215452

At
: 2026-12-03T21:54:52+01:00

By
: author

Text
: with ability to stream as a video, if that wouldnt be too much trouble, so we could actually record videos through it if needed

About
: 2026-12-03-the-phone-s-framebuffer-is-also-recorded-as-video


<a id="2026-12-03-220001"></a>
### 2026-12-03-220001

At
: 2026-12-03T22:00:01+01:00

By
: author

Text
: not only record, i mean its concern is mostly passing the buffer stream, and viewing it realtime or making an image or a video is another concern, as i understand it (best to figure out with a proper small research)

About
: 2026-12-03-the-phone-s-screen-is-a-stream-and-its-consumers


<a id="2026-12-03-231456"></a>
### 2026-12-03-231456

At
: 2026-12-03T23:14:56+01:00

By
: author

Text
: ill call that direction kernel-ide to not confuse with general kernel work . ... can we que the kernel-ide direction to be after ufs properly done

About
: rust-ide-compdb-in-kernel-builds


<a id="2026-12-06-000000"></a>
### 2026-12-06-000000

At
: 2026-12-06T00:00:00+00:00

By
: author

Text
: pause schedules and lanes for now

About
: 2026-12-01-lanes-hand-the-slot-to-each-other-directly


<a id="2026-12-07-140302"></a>
### 2026-12-07-140302

At
: 2026-12-07T14:03:02+01:00

By
: author

Text
: why is this taking so long ? is this thanks to the state of things that ONE is aimed to prevent ?

About
: land-reruns-a-stuck-check


<a id="2026-12-07-140445"></a>
### 2026-12-07-140445

At
: 2026-12-07T14:04:45+01:00

By
: author

Text
: Yes, record it

About
: land-reruns-a-stuck-check

After
: 2026-12-07-140302


<a id="2026-12-08-203907"></a>
### 2026-12-08-203907

At
: 2026-12-08T20:39:07+01:00

By
: author

Text
: Yes, start it

About
: land-approves-release-pr-runs


<a id="2026-12-09-004726"></a>
### 2026-12-09-004726

At
: 2026-12-09T00:47:26.485+00:00

By
: author

Text
: Yes, switch

About
: land-moves-into-rust


<a id="2026-12-09-114828"></a>
### 2026-12-09-114828

At
: 2026-12-09T11:48:28+01:00

By
: author

Text
: (a) Keep our copy

About
: osfact-root-scripts-ci-pin-404


<a id="2026-12-12-000000"></a>
### 2026-12-12-000000

At
: 2026-12-12T00:00:00+00:00

By
: author

Text
: lets bring back the linux-phone-oco lanes and resume what we were working on(making sure the agents are updated with the latest ideal-agent). the phone walleye is connected

About
: 2026-12-01-lanes-hand-the-slot-to-each-other-directly


<a id="2026-12-12-185423"></a>
### 2026-12-12-185423

At
: 2026-12-12T18:54:23+01:00

By
: author

Text
: and lets make a research for lpoco/docs/ composed there into descissions somewhere, the right way. reflecting on how we get system health and what part of it can osquery do, how better and why . do you get the idea, can you fillout the gaps that i may have missed ?

About
: lab-host-health


<a id="2026-12-12-190609"></a>
### 2026-12-12-190609

At
: 2026-12-12T19:06:09+01:00

By
: author

Text
: ye, we should also consider just making a proper packaging for distros that we use through osfact, alpine, deb, arch etc , and maybe even reconsider proper ways how what are software does should be done in each distro, like we have discovered with the lighthouse that arch doesnt need poop scripts shenanigans to setup the system for a package, that it has user.d or something and so on, and i suppose, each distro has its own ways

About
: packages-set-up-the-distribution-way


<a id="2026-12-13-190936"></a>
### 2026-12-13-190936

At
: 2026-12-13T19:09:36+01:00

By
: author

Text
: surya isnt connected, its lane stays paused all the same, right ?

About
: xiaomi-surya


<a id="2026-12-14-014000"></a>
### 2026-12-14-014000

At
: 2026-12-14T01:40:00+01:00

By
: author

Text
: can we wrap to another pause the linux phone lanes, when it will be best ? i mean naturally finish on some working stable state. and let lane coordinator write a story in .md of what we have acheived this run, in simple general words for wide audience to understand, yet with details and links to speciffics where possible, and infographics where it would suit (no overdoing it) and the stories to be placed somewhere like docs/progress_log_stories or something, fill the gaps of what i may have missed or dont know or dont understand ? what do you think ?

About
: agent-folder


<a id="2026-12-20-090000"></a>
### 2026-12-20-090000

At
: 2026-12-20T09:00:00+01:00

By
: author

Text
: let the orchestration lane work in parallel where they dont collide

About
: agent-folder


<a id="2026-12-20-095000"></a>
### 2026-12-20-095000

At
: 2026-12-20T09:50:00+01:00

By
: author

Text
: can we also spawn refactoring programmer agent ? that will first of all refactor linux mainlining tools of ours, then, tad, and argenv. to make them be in alignment to practices, especially every-layer-is-a-top, and also writes remarks of where the codebase conceptully does something out of alignment, where concerns are mixed where it makes no proper sense, where it became amalgamma-mixture of all sorts, and so on(think what actually so on is best to take into consideration and how). how that agents work can be best interconnected with other agents, so that they dont collide ? and so that that refactor agent always works on something

About
: our-tools-refactor-to-the-canon


<a id="2026-12-20-190409"></a>
### 2026-12-20-190409

At
: 2026-12-20T19:04:09+01:00

By
: author

Text
: let all lanes gently come to natural finishes of what they are doing, and then pause each one, so that they finish all the ongoing progress they are at, and then pause, before taking in next/new task

About
: agent-folder


<a id="2026-12-22-232500"></a>
### 2026-12-22-232500

At
: 2026-12-22T23:25:00+01:00

By
: author

Text
: nice, lets resume walleye lane then, and look how far away walleye is from a state in which surya in, and what exactly surya needs to be done with latest walleye organizings of osfact, labtools and so on(really so on, not just my word, need to actually look around what we have, how things are organized at the moment, write some .md for it, we already have such in roots of repos but need to make them up to date, and so on), so that surya is not a mess, of pmos and different shells, so that we have surya in the same state of basic, bare linux with packag menagment distro from os fact and so on, and no shitty shell, and systems covered in health check, fill the table we have in ikb/tad on bringup, and see what can be done next, like, surya is already much further than walleye, and we could focus on real ground breaks like cameras, gps, and so on, and i think this first estimate might be better to be done with another agent, like stuard that we had or something, what do you think ?

About
: surya-beside-walleye


<a id="2026-12-22-234219"></a>
### 2026-12-22-234219

At
: 2026-12-22T23:42:19+01:00

By
: author

Text
: "boot it beside the old system" no beside the old system, we only convey our work on the sound the proper topic way and so on, and we ditch the rest, as i understand there isnt much beside that, we move what fits into proper system and ditch the rest like sxmo, pmos and so on. with carefull consideration by an agent and comparison. i think its a natural opportunity to advance debian direction with surya, in proper ways that we have discovered working with walleye, what do you think ?

About
: 2026-12-22-surya-debian-first-a-clean-replacement

After
: 2026-12-22-232500


<a id="2026-12-22-234715"></a>
### 2026-12-22-234715

At
: 2026-12-22T23:47:15+01:00

By
: author

Text
: "and surya's boot format is new to osfact too." as i see it this is improper separation of concernes in osfact that slipped in by agents, i mean look at what osfact was meant to be, and why now it concerns with how exactly image gets on a phone, and in what state a phone is. i mean, its nice to have but as a separate concern, first of all osfact concern is to make an image, and another aspect of it/a crate or something writes images on phones/devices(not really tied to soc devices). do i get it right, or have i missed something or i have warped picture of it ?

About
: our-tools-refactor-to-the-canon

After
: 2026-12-22-234219


<a id="2026-12-22-235417"></a>
### 2026-12-22-235417

At
: 2026-12-22T23:54:17+01:00

By
: author

Text
: we need not only that but the refactoring/redesign agent that we have, that will see the full picture and align it with practices/canons, like we had before, especially everylayer is a top, hexagonal architecture, plugs and adapters and so on. and walleye lane isnt concern about that while we have that work as its tools are version pinned. and i think it makes sense to do this before the work on surya starts, on in parallel where surya doesnt depend on osfact tools bundle, so that the surya will be fresh clean usage of the tool done properly in all regards not only splitted device writer , as this "They're also tangled in: the code that packs an image imports types from the install code." tangled in looks like a major concern that leads to a shitty mess of a code. so that basically the osfact is not a monolyth its just a bundle of interworkable tools, with proper separation of concerns, contracts at seams, formats, done in perfect alignment with practices and canons. do you see it ?

About
: our-tools-refactor-to-the-canon

After
: 2026-12-22-234715


<a id="2026-12-22-235739"></a>
### 2026-12-22-235739

At
: 2026-12-22T23:57:39+01:00

By
: author

Text
: this refactoring agent needs to work with other agents especially steward, because we already have a bunch of tools and bundles, and maybe they can figure out the whole picture of these tools and what goes into which bundle and how each tool can stay small and independent of a bundle, bundle may depend on a tool but a tool isnt, or something, again, needs to be grasped into clear picture by an agent/agents

About
: tools-and-bundles-picture

After
: 2026-12-22-235417


<a id="2026-12-23-010903"></a>
### 2026-12-23-010903

At
: 2026-12-23T01:09:03+01:00

By
: author

Text
: another point to advance in debian direction

About
: debian-as-walleye-base


<a id="2026-12-23-010754"></a>
### 2026-12-23-010754

At
: 2026-12-23T01:07:54+01:00

By
: author

Text
: what do you mean by download ? we already have a concept of making a repo like arch-repo, and packaging and serving with such repo, does it makes sense to do something similar for this ?

About
: osfact-keeps-a-root-s-pinned-apks


<a id="2026-12-23-135654"></a>
### 2026-12-23-135654

At
: 2026-12-23T13:56:54+01:00

By
: author

Text
: agents shouldnt stall on awaiting something from me, something that they can research,lookaround,design the best way, in alignment with our ways and so on.

About
: agent-folder


<a id="2026-12-23-212000"></a>
### 2026-12-23-212000

At
: 2026-12-23T21:20:00+01:00

By
: author

Text
: since syrya boots image, if it done properly, composed onto base image with topics, osfact and so on(actually fill so on based on best we have), does it makes sense for surya to have it and write last tryed image as default, and the same for walleye, with this composed image sharing (properly, not copied over) best things we have discovered, like automatic font scale of the tty, and have it all as a flow, where newly composed image with latest compositions (new topics, features, modules, etc) ran with boot from ram/fastboot or something and when its stable and covered with health tests(in proper established way, suit(need to actually look the best we have)) then its written as new default and the work continues ?

About
: 2026-12-01-bringup-on-the-composed-base


<a id="2026-12-23-212406"></a>
### 2026-12-23-212406

At
: 2026-12-23T21:24:06+01:00

By
: author

Text
: "systems that replace the whole image and keep your own data apart from it, such as ChromeOS and NixOS." i dont see how that fits , what data we want to carry over ? we want the composition to work perfectly, not dependent of some outer states in the system, users files and configs arent no where near to be our concern, or what is this about, what am i missing ?

About
: 2026-12-23-the-default-is-the-newest-proven-composition


<a id="2026-12-23-225643"></a>
### 2026-12-23-225643

At
: 2026-12-23T22:56:43+01:00

By
: author

Text
: "Nothing is written to either phone's storage; that stays your word." i already gave a word, why do you make this a gatekeeper when the gate isnt about it me its about quality and agents and you understanding a purpose can sustain, strive for it without me gatekeeping it ?

About
: 2026-12-23-the-default-is-the-newest-proven-composition

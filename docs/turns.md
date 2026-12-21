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


<a id="2026-12-21-132353"></a>
### 2026-12-21-132353

At
: 2026-12-21T13:23:53+01:00

By
: author

Text
: yes. lets ask lighthouse or other agent with this context to analyze each point , and compose a research where each point is analyzed like the author of osctrl asks, and the research researches (reuses previous research for arch if it was written somewhere) the best proper way for each distro family that are concern here , and compares how it was properly done for arch package without sideffect-scripts that touch/init system outside packaging/distro ways, and if there something similar going on with the osctrl or its already done the best way possible, the proper distro way. and the research goes to possible courses of actions, where we might propose some pr's if needed, or just form some replies and test if his arch package can be already used like from [grenudi] repo meaning we can archive it. and so on. what i may have forgot ? do you get the direction ?

About
: osctrl-upstream-packaging

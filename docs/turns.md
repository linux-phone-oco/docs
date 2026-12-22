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


<a id="2026-12-21-135844"></a>
### 2026-12-21-135844

At
: 2026-12-21T13:58:44+01:00

By
: author

Text
: on the draft . "pre_remove: your reading is right" - " looks right to me" . we never claim anything global, like "thats how it is in the world. thats what the world is" and so on, we only have our small perspective and we are always open and prominent that this is only a perspective

About
: osctrl-upstream-packaging

After
: 2026-12-21-132353


<a id="2026-12-21-140201"></a>
### 2026-12-21-140201

At
: 2026-12-21T14:02:01+01:00

By
: author

Text
: also a collapsable note on how it was done, would be appropriate as we did before, enchanced that, im not an expert in any of these fields and dont claim to be

About
: osctrl-upstream-packaging

After
: 2026-12-21-135844


<a id="2026-12-21-140325"></a>
### 2026-12-21-140325

At
: 2026-12-21T14:03:25+01:00

By
: author

Text
: the parts where we refference some knowledge can be made into actual references to where did we got that picture, instead of just wordings "looks right to me. As far as I know, pacman "

About
: osctrl-upstream-packaging

After
: 2026-12-21-140201


<a id="2026-12-21-141652"></a>
### 2026-12-21-141652

At
: 2026-12-21T14:16:52+01:00

By
: author

Text
: "What worked for me was copying the old key and certificate ..." does that part makes sense regardless of our arch package ? i mean, no one is using our arch package instead of us, if this talks only about scenario of moving from our package to his this can be dropped, if its universal and talks about any previous installment of osctrl and how it can move to a proper packaged installment than it fits. which is it, do i get it right, what am i missing ?

About
: osctrl-upstream-packaging

After
: 2026-12-21-140325


<a id="2026-12-22-002720"></a>
### 2026-12-22-002720

At
: 2026-12-22T00:27:20+01:00

By
: author

Text
: "* `osctrl-initdb.service`: compared with osctrl-arch's [unit](...), [yours](...) is the same step with two extra conditions, so it looks tighter than mine. In my test it made the cluster with C.UTF-8, UTF8 and data checksums.
* `post_install`/`post_upgrade`" can we make mentions of files like these into links onto real code exerpts of his own pr on github or something ?

"* a `tmpfiles.d` file with `d /opt/osctrl/config 0750 root osctrl`, and a `z` `… 0640 root osctrl` line per config;
* a `sysusers.d` file for the user."

and parts like this being real collapseble code exerpts, if these files arent too big we can depict them in full in collapsed element.
and think of the rest of the message in that way. how also we can make it visually more readable, less dense without losing detail

About
: osctrl-upstream-packaging

After
: 2026-12-21-141652


<a id="2026-12-22-003528"></a>
### 2026-12-22-003528

At
: 2026-12-22T00:35:28+01:00

By
: author

Text
: [quoting the note's bullets: what was tested (run 50747090712 at 79dde56 against 724caf1), how (four container runs), the public script and logs, "the sources are linked where each point uses them"]

this doesnt belong in how it was done. this "how it was done" is aimed to be more general, and these are too project specific .
", building on what I learned packaging osctrl for Arch in grenudi/osctrl-arch." in that sense this part can also be replaced with something like: . for each subject, programming language, software, package, concept, i make a small-to extended research before acting with llms, then design/tests based on the research, then action based on the research->design/tests. i say that so its perfectly clear that im not an expert, that level of detail that comes from my works comes from such approach and not from me knowing a lot of things, and the approach isnt perfect, it still not better that hands on experience. Giving all that, thank you for communicating with me.

what do you think ?

About
: osctrl-upstream-packaging

After
: 2026-12-22-002720


<a id="2026-12-22-004412"></a>
### 2026-12-22-004412

At
: 2026-12-22T00:44:12+01:00

By
: author

Text
: can we prepare a series of pr's based on his latest code so that we dont just hang suggestions like this in the air ?
"On Arch I think it could be declared instead of scripted." and does it make sense or it perceives as awkward and rude ? i mean, we dont want to suggest like it matters for us that the author will take it in, it doesnt, im just weighing would it be a more convenient way to read the suggestion, it will be in the flash in the actual code base, and if he needs it he has a convenient way of taking it. what do you think ?

another point about "[quoting draft 5's answers: initdb, chgrp, pre_remove, dependencies, /opt, hardening, .sig, the certificate move, small things, From here, the author-only notes]" if it all basically "looks good to me" no need for such exess detail, code exerpts and prases why its even better, just looks good to me, we havent noticed any friction, we have nothing to add of value

## His turn, 2026-12-22 (why DEB and RPM untouched?)

"with DEB and RPM untouched" why they are untouched, is it because it is already established codebase of the author ? i mean, if its easy for us giving that we already have some context, research, have links to the proper ways of those distros, and already have some pipelines for testing in containers, isnt it the same as arch, just a contribution where we can help and where it will help and will not be unasked stepping on his foot ?

About
: 2026-12-22-osctrl-suggestions-as-branches

After
: 2026-12-22-003528


<a id="2026-12-22-004853"></a>
### 2026-12-22-004853

At
: 2026-12-22T00:48:53+01:00

By
: author

Text
: "with DEB and RPM untouched" why they are untouched, is it because it is already established codebase of the author ? i mean, if its easy for us giving that we already have some context, research, have links to the proper ways of those distros, and already have some pipelines for testing in containers, isnt it the same as arch, just a contribution where we can help and where it will help and will not be unasked stepping on his foot ?

About
: 2026-12-22-osctrl-declared-account-for-every-family

After
: 2026-12-22-004412


<a id="2026-12-22-025407"></a>
### 2026-12-22-025407

At
: 2026-12-22T02:54:07+01:00

By
: author

Text
: what is the absolute minimum that is asked of me by the author ?

About
: 2026-12-22-osctrl-1294-answered-with-the-short-reply

After
: 2026-12-22-004853


<a id="2026-12-22-025609"></a>
### 2026-12-22-025609

At
: 2026-12-22T02:56:09+01:00

By
: author

Text
: post this short reply for now

About
: 2026-12-22-osctrl-1294-answered-with-the-short-reply

After
: 2026-12-22-025407


<a id="2026-12-22-025840"></a>
### 2026-12-22-025840

At
: 2026-12-22T02:58:40+01:00

By
: author

Text
: "in case it's handy: sysusers-tmpfiles, or Arch alone: arch-sysusers-tmpfiles." is this supposed to be a link to the actual branches and code ? dont we have fork and branches as a new repo under grenudi so we can have actual links, or how do we have it ? also lets rework the draft given that we already made a short comment, now what we have in the draft is basically the same contribution work, and we make it where it fits, and rework the draft accordingly

About
: 2026-12-22-osctrl-1294-answered-with-the-short-reply

After
: 2026-12-22-025609


<a id="2026-12-22-025941"></a>
### 2026-12-22-025941

At
: 2026-12-22T02:59:41+01:00

By
: author

Text
: Fork and push

About
: 2026-12-22-osctrl-1294-answered-with-the-short-reply

After
: 2026-12-22-025840

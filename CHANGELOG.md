# Changelog

## [0.23.2](https://github.com/linux-phone-oco/docs/compare/v0.23.1...v0.23.2) (2026-12-27)


### Bug Fixes

* **schema:** declare composed_pages in docs' own tables.toml, for tad 0.20.0's check ([#1649](https://github.com/linux-phone-oco/docs/issues/1649)) ([cc2a64a](https://github.com/linux-phone-oco/docs/commit/cc2a64ac042bace9f99238fbc2a2e70dd414ddf7))

## [0.23.1](https://github.com/linux-phone-oco/docs/compare/v0.23.0...v0.23.1) (2026-12-24)


### Bug Fixes

* make mask changes only what differs from origin/main ([#1590](https://github.com/linux-phone-oco/docs/issues/1590)) ([0afc01e](https://github.com/linux-phone-oco/docs/commit/0afc01e02a1e0023758c0c70eaa9700a7edf3724))

## [0.23.0](https://github.com/linux-phone-oco/docs/compare/v0.22.0...v0.23.0) (2026-12-12)


### Features

* **decisions:** a start is a declared step; the way back reaches the bootloader first ([#1333](https://github.com/linux-phone-oco/docs/issues/1333)) ([338caae](https://github.com/linux-phone-oco/docs/commit/338caaea1b5f33ab48f5083a0a1c30923b7897a5))

## [0.22.0](https://github.com/linux-phone-oco/docs/compare/v0.21.0...v0.22.0) (2026-12-09)


### Features

* the tables for things and their answers, as idealkb's next release lays them ([#1242](https://github.com/linux-phone-oco/docs/issues/1242)) ([be47d7d](https://github.com/linux-phone-oco/docs/commit/be47d7d2d675e9b28f3fe65adb5cce5ef6a79ba8))
* things.abbr, the abbreviation an agent's name keeps for a thing ([#1288](https://github.com/linux-phone-oco/docs/issues/1288)) ([df10f94](https://github.com/linux-phone-oco/docs/commit/df10f946a686b3c745934532ab989574171a00fa))
* **tools:** a tools table - what each tool models and how to ask it (ikb tool, tad q tools) ([#1204](https://github.com/linux-phone-oco/docs/issues/1204)) ([87a69ae](https://github.com/linux-phone-oco/docs/commit/87a69ae81ed9814a15c8ca7bda44b336650200fc))
* turns table, the author's turns as said (idealkb ikb turn) ([#1210](https://github.com/linux-phone-oco/docs/issues/1210)) ([a0a9c32](https://github.com/linux-phone-oco/docs/commit/a0a9c32287dfd3a5b8b74a639a0b2a7d97d24eaa))

## [0.21.0](https://github.com/linux-phone-oco/docs/compare/v0.20.0...v0.21.0) (2026-12-01)


### Features

* backlog field image_sha256, the go's image (idealkb --image-sha256) ([#860](https://github.com/linux-phone-oco/docs/issues/860)) ([2306e67](https://github.com/linux-phone-oco/docs/commit/2306e676b0f4c9db646e0abafb2ec97473802728))
* **device-layer:** a step of a kernel topic is done only on the proven list ([#1149](https://github.com/linux-phone-oco/docs/issues/1149)) ([a126fa4](https://github.com/linux-phone-oco/docs/commit/a126fa4974319e4be4fc7cd2b33530e14c4edbad))
* **graph:** [[pins]] coverage of lab.toml [tools] and the labs' attended steps crates ([#807](https://github.com/linux-phone-oco/docs/issues/807)) ([bf703b8](https://github.com/linux-phone-oco/docs/commit/bf703b8cdd12e8b55b3a337bd6f389cb31de165d))
* **graph:** [bump] land through ideal-agent's land, for the rhizoid-bump timer ([#795](https://github.com/linux-phone-oco/docs/issues/795)) ([c908682](https://github.com/linux-phone-oco/docs/commit/c908682c93a6aff03ac14acfa2e9a7a88db982ff))
* **graph:** lpoco-attended's lpoco-manifest tag as a tool edge, moved by rhizoid-bump ([#803](https://github.com/linux-phone-oco/docs/issues/803)) ([830a908](https://github.com/linux-phone-oco/docs/commit/830a90844a9e6c461e89ea6b0c785d416c493fcd))
* **graph:** moved_by on the three timer-moved edges (follow, tad, idealkb) ([#792](https://github.com/linux-phone-oco/docs/issues/792)) ([e7a0ade](https://github.com/linux-phone-oco/docs/commit/e7a0ade99097d551c9d16effcb56cdbb52d2c1ba))
* **graph:** rhizoid's own pin in lab.toml as a tool edge, so bump moves it ([#777](https://github.com/linux-phone-oco/docs/issues/777)) ([ff8b98f](https://github.com/linux-phone-oco/docs/commit/ff8b98f7d0b677e91e56ec8f03056d5bdb51512c))
* **graph:** the kernel fork's integration edge and import, sxmo-utils' and the kernel's clones ([#772](https://github.com/linux-phone-oco/docs/issues/772)) ([5c5085d](https://github.com/linux-phone-oco/docs/commit/5c5085dbc9aba6c2fc9c34798d804452aadfffe0))
* make land-check, the graph read by this host's rhizoid; the decision to check at land ([#804](https://github.com/linux-phone-oco/docs/issues/804)) ([baa5639](https://github.com/linux-phone-oco/docs/commit/baa5639cd14b41233b5ac3d11cea4a12ca70998e))
* rhizoid.graph.toml, the project's repository graph, with the attended pins and their gate ([#767](https://github.com/linux-phone-oco/docs/issues/767)) ([cb42fce](https://github.com/linux-phone-oco/docs/commit/cb42fce0c8c8a3af722bf3cd7f07c86a8e0c44ee))

## [0.20.0](https://github.com/linux-phone-oco/docs/compare/v0.19.0...v0.20.0) (2026-11-21)


### Features

* **backlog:** keeper release by name from any folder ([#740](https://github.com/linux-phone-oco/docs/issues/740)) ([61dbf55](https://github.com/linux-phone-oco/docs/commit/61dbf5515b41906c9fd403165a98f4307c0b0bc2))
* **backlog:** keeper-release-hardening from the review of [#323](https://github.com/linux-phone-oco/docs/issues/323) ([#744](https://github.com/linux-phone-oco/docs/issues/744)) ([3177545](https://github.com/linux-phone-oco/docs/commit/317754589bab313be30e2e25187ff022bee38e9a))
* **backlog:** walleye stage 1 - login = key first, then pre-boot gates; install steps lift later ([#735](https://github.com/linux-phone-oco/docs/issues/735)) ([4d10ec9](https://github.com/linux-phone-oco/docs/commit/4d10ec9ad3b93b31835d33689260b4db42296996))

## [0.19.0](https://github.com/linux-phone-oco/docs/compare/v0.18.0...v0.19.0) (2026-11-20)


### Features

* a backlog item can be dropped: closed without doing, with its reason ([#588](https://github.com/linux-phone-oco/docs/issues/588)) ([a058188](https://github.com/linux-phone-oco/docs/commit/a0581883739c9c64f7015814155ad0de9b73043d))
* backlog may name a witness and the go until when it is open ([#553](https://github.com/linux-phone-oco/docs/issues/553)) ([465978d](https://github.com/linux-phone-oco/docs/commit/465978da8f2567177fc1c9b9657fdcfd2ac02b1c))
* **backlog:** attended prompt and answer files, run --from, skip steps already done ([#672](https://github.com/linux-phone-oco/docs/issues/672)) ([8cae19c](https://github.com/linux-phone-oco/docs/commit/8cae19cbaaf8b09b89800eba5bdf64598a73fbf7))
* **backlog:** attended-binary-shipped; kernel-try-cmdline first, a keeper waits on it ([#661](https://github.com/linux-phone-oco/docs/issues/661)) ([0540e6c](https://github.com/linux-phone-oco/docs/commit/0540e6cde1ed4ef75b0dae3728caa2ca93814dd5))
* **backlog:** attended-eof-is-no-answer first - a non-interactive run waits on the answer file ([#721](https://github.com/linux-phone-oco/docs/issues/721)) ([1a75397](https://github.com/linux-phone-oco/docs/commit/1a753974255bfeada6ee3f5d42f9e1c2058ed960))
* **backlog:** attended-ready-on-host - ready means the installed tools read the device ([#666](https://github.com/linux-phone-oco/docs/issues/666)) ([c85a7b8](https://github.com/linux-phone-oco/docs/commit/c85a7b8ac44a8ea8a0d29748911eeb4dbdfcaee6))
* **backlog:** attended-scaffold done, session log ([#660](https://github.com/linux-phone-oco/docs/issues/660)) ([722778b](https://github.com/linux-phone-oco/docs/commit/722778b463f327f7c164453af335c61836db2545))
* **backlog:** attended-step-library and kernel-try-cmdline for the surya and walleye attended runs ([#645](https://github.com/linux-phone-oco/docs/issues/645)) ([45c9440](https://github.com/linux-phone-oco/docs/commit/45c944028a37b670c929b9479ce9b53c339090f4))
* **backlog:** host-clones-commons-only, never move the author's own repositories ([#691](https://github.com/linux-phone-oco/docs/issues/691)) ([f734ae1](https://github.com/linux-phone-oco/docs/commit/f734ae10008fc0839935b191b722a6604ba72c57))
* **backlog:** host-clones-fresh first, the stale-clone fault came back ([#678](https://github.com/linux-phone-oco/docs/issues/678)) ([ef45983](https://github.com/linux-phone-oco/docs/commit/ef459834463d1aadc850fefd3210cbbb2ffd4e38))
* **backlog:** kernel-try-heartbeat from surya, beside the usb timeline ([#664](https://github.com/linux-phone-oco/docs/issues/664)) ([1522596](https://github.com/linux-phone-oco/docs/commit/15225967af086ba2d3e1165bb432e72d8cdd9f50))
* **backlog:** kernel-try-usb-timeline from surya, host-clones-fresh for stale shared clones ([#659](https://github.com/linux-phone-oco/docs/issues/659)) ([947732c](https://github.com/linux-phone-oco/docs/commit/947732c8595f913b7fe802edda72b7001d9e3024))
* **backlog:** lpoco-attended first slice released as lpoco-attended-v0.29.0 ([#640](https://github.com/linux-phone-oco/docs/issues/640)) ([e3519d5](https://github.com/linux-phone-oco/docs/commit/e3519d52bd44d03580eed280da4185eece7f2619))
* **backlog:** lpoco-attended takes the author's shape, an entry file of named steps ([#635](https://github.com/linux-phone-oco/docs/issues/635)) ([f715b9a](https://github.com/linux-phone-oco/docs/commit/f715b9a64dce5abe16c9b2ee31b289e6d84e2977))
* **backlog:** lpoco-attended, the shared runner for attended sequences, at rank 1 ([#634](https://github.com/linux-phone-oco/docs/issues/634)) ([9631c31](https://github.com/linux-phone-oco/docs/commit/9631c31614d763e25125d7dbcdf7c4b0917482b6))
* **backlog:** manifest-attended-keys done (v0.32.0), session log ([#663](https://github.com/linux-phone-oco/docs/issues/663)) ([b3f24c2](https://github.com/linux-phone-oco/docs/commit/b3f24c2bec2c3b0dbe2cfeaced3e4ae8ae63c774))
* **backlog:** step groups' two open ends - way back settled, lift sees groups ([#712](https://github.com/linux-phone-oco/docs/issues/712)) ([8c2712f](https://github.com/linux-phone-oco/docs/commit/8c2712f11437b5156910210f95ce2024a14c0e45))
* **backlog:** the bisect and hold test flakes are done (lab-tools [#241](https://github.com/linux-phone-oco/docs/issues/241)) ([#636](https://github.com/linux-phone-oco/docs/issues/636)) ([bbc6790](https://github.com/linux-phone-oco/docs/commit/bbc6790ad43dce1a678eaf9908b447052ce663ca))
* **backlog:** the lpoco-attended runner landed, its step library is open (lab-tools [#243](https://github.com/linux-phone-oco/docs/issues/243)) ([#639](https://github.com/linux-phone-oco/docs/issues/639)) ([81e88cd](https://github.com/linux-phone-oco/docs/commit/81e88cd2b24076518c998f26df29f42de418cf1b))
* **backlog:** weigh what we built against shelf tools (Renovate, lift check, git-rhizoid) ([#696](https://github.com/linux-phone-oco/docs/issues/696)) ([83ef40f](https://github.com/linux-phone-oco/docs/commit/83ef40f2899ca84255a1d674c7a3e44b03c492f2))
* **bringup:** display-any-order and storage-full-speed; briefs claim the step a proof shows ([#702](https://github.com/linux-phone-oco/docs/issues/702)) ([2bf4340](https://github.com/linux-phone-oco/docs/commit/2bf4340c7317485de17f4a5d45284d920c85308d))
* **chips:** chip knowledge upstream first; docs keeps one product-agnostic row per part number ([#648](https://github.com/linux-phone-oco/docs/issues/648)) ([d44ca8f](https://github.com/linux-phone-oco/docs/commit/d44ca8fa0eff2dbf47465c67967a4487fc9f36c6))
* **decisions:** attended keys get homes in lpoco-manifest, ahead of the rest ([#662](https://github.com/linux-phone-oco/docs/issues/662)) ([404577a](https://github.com/linux-phone-oco/docs/commit/404577a171dc4a551acc12e644fe59a861abd58e))
* **decisions:** attended steps name the physical act; a bench backend does it ([#655](https://github.com/linux-phone-oco/docs/issues/655)) ([a2017be](https://github.com/linux-phone-oco/docs/commit/a2017be59ca64a403d37e815dfd3cfe8736e1949))
* **decisions:** phone reached by its declared transport; no-password is no blocker ([#715](https://github.com/linux-phone-oco/docs/issues/715)) ([b8d9b78](https://github.com/linux-phone-oco/docs/commit/b8d9b784d130c067e58dfc5d569b8dd74c3cc539))
* **decisions:** procedures chain by named step groups with their own way back ([#694](https://github.com/linux-phone-oco/docs/issues/694)) ([b89cd91](https://github.com/linux-phone-oco/docs/commit/b89cd914d452c9ab4abd7a1271487743b0caf21a))
* **decisions:** procedures chain by named step groups with their own way back ([#695](https://github.com/linux-phone-oco/docs/issues/695)) ([25b78dc](https://github.com/linux-phone-oco/docs/commit/25b78dc6fd24b916bbf9e74ddaa5f13f5674eb24))
* **decisions:** procedures chain small device-agnostic steps, one step type for both runners ([#638](https://github.com/linux-phone-oco/docs/issues/638)) ([ab2d9f9](https://github.com/linux-phone-oco/docs/commit/ab2d9f904c19e948e767da873d11406237b29f14))
* **decisions:** procedures in one shape, procedures/NAME.rs over lpoco-attended ([#646](https://github.com/linux-phone-oco/docs/issues/646)) ([4889694](https://github.com/linux-phone-oco/docs/commit/488969421027f65dd441529ed8092c85a8d25071))
* **decisions:** procedures read their values from the named device's device.toml ([#651](https://github.com/linux-phone-oco/docs/issues/651)) ([a29ed59](https://github.com/linux-phone-oco/docs/commit/a29ed59b0fa064e2d75ca19d5bc1115572cc0e84))
* **decisions:** the bring-up graph page, Cytoscape.js and dagre on the rows' JSON ([#703](https://github.com/linux-phone-oco/docs/issues/703)) ([73dd239](https://github.com/linux-phone-oco/docs/commit/73dd23904f0ed1c2fedde4c86d73b617f7d92be5))
* **decisions:** the host follows releases - binaries in release CI, a follow timer ([#667](https://github.com/linux-phone-oco/docs/issues/667)) ([52a2a6b](https://github.com/linux-phone-oco/docs/commit/52a2a6b0e87208065c58e1771270e98810d6d53a))
* **face:** a Bring-up guide on the front page leading to the guidebook, the steps and the tables ([#554](https://github.com/linux-phone-oco/docs/issues/554)) ([26610a9](https://github.com/linux-phone-oco/docs/commit/26610a962b48b186b4909e88df07862596a84431))
* **face:** the bring-up steps against each phone, a view of the face like the devices' ([#551](https://github.com/linux-phone-oco/docs/issues/551)) ([7c381ef](https://github.com/linux-phone-oco/docs/commit/7c381ef884bd435240009e0f8400f54621f11d43))
* **guidebook:** the bring-up guidebook, rendered from the steps by make render ([#548](https://github.com/linux-phone-oco/docs/issues/548)) ([e1f5083](https://github.com/linux-phone-oco/docs/commit/e1f5083789a549d02c8fdb0f11ec663f38af5c62))
* **pages:** the bring-up graph is the Graph tab of the steps page, with full screen and details ([#717](https://github.com/linux-phone-oco/docs/issues/717)) ([5dd993f](https://github.com/linux-phone-oco/docs/commit/5dd993f304725bdd0e220e7b532f25fb11445a33))
* **pages:** the bring-up graph page, a tab per device, drawn from docs/graph/bringup.json ([#706](https://github.com/linux-phone-oco/docs/issues/706)) ([bfb462a](https://github.com/linux-phone-oco/docs/commit/bfb462a4ccb7d3a82301662edf980e6178865315))
* **pages:** the graph opens folded by stage, searches, filters open steps, and is measured at 1500 ([#707](https://github.com/linux-phone-oco/docs/issues/707)) ([7e89493](https://github.com/linux-phone-oco/docs/commit/7e89493f78847247b00847b5e29492efbc226c1d))
* **pages:** the graph's node labels are short, the whole title on hover ([#710](https://github.com/linux-phone-oco/docs/issues/710)) ([3b68d64](https://github.com/linux-phone-oco/docs/commit/3b68d649d3fd61bcc3c8d00da29b951957d86644))
* **queries:** bringup-chain --goal STEP gives a goal and what it needs ([#531](https://github.com/linux-phone-oco/docs/issues/531)) ([093978a](https://github.com/linux-phone-oco/docs/commit/093978a4ac9d6f1ec3900658e5048bd622244db8))
* **queries:** milestone-steps reads a milestone's step terms from the bases' claims ([#539](https://github.com/linux-phone-oco/docs/issues/539)) ([cd76ff7](https://github.com/linux-phone-oco/docs/commit/cd76ff726ad8c493afd8766f096e852eecc6f3ff))
* **queries:** milestones name goal steps - step:daily-usable-phone@DEVICE ([#540](https://github.com/linux-phone-oco/docs/issues/540)) ([b6e0ef4](https://github.com/linux-phone-oco/docs/commit/b6e0ef4c52df8e8646bf0032da75c046c2eef645))
* **queries:** prior-art gives a subject's research and each cited source with what we take ([#534](https://github.com/linux-phone-oco/docs/issues/534)) ([9d12b02](https://github.com/linux-phone-oco/docs/commit/9d12b024eeb298bb2eda76a330662f0a97cbf5f3))
* **records:** component - and the parts the phone steps had none for ([#538](https://github.com/linux-phone-oco/docs/issues/538)) ([1cf7f7e](https://github.com/linux-phone-oco/docs/commit/1cf7f7ef8ce2797667d4c39cd41ba27a96467250))
* **records:** landscape - a record for the map of others' projects and efforts ([#537](https://github.com/linux-phone-oco/docs/issues/537)) ([ae58fb7](https://github.com/linux-phone-oco/docs/commit/ae58fb7f347a032cbcf2d765c9112163ebe1ac0d))
* **steps:** hardware proven in a no-shell test layer; the shell is a later stage ([#603](https://github.com/linux-phone-oco/docs/issues/603)) ([2ad2297](https://github.com/linux-phone-oco/docs/commit/2ad229747d13da6c01fe983a48bf7ea7a2cf20e1))
* **verify:** the steps' shape is checked - every stage has a step, no phone step is loose ([#533](https://github.com/linux-phone-oco/docs/issues/533)) ([f11869a](https://github.com/linux-phone-oco/docs/commit/f11869ab01112f14e841abe980c64c7dfd4fe234))


### Bug Fixes

* **backlog:** lpoco-attended cites the one decision for the attend rule ([#637](https://github.com/linux-phone-oco/docs/issues/637)) ([aec8265](https://github.com/linux-phone-oco/docs/commit/aec826575ceb70816120ea9cd8fa21f1e735749d))
* **ci:** the feeds job commits a table it fills for the first time ([#547](https://github.com/linux-phone-oco/docs/issues/547)) ([91e9a34](https://github.com/linux-phone-oco/docs/commit/91e9a34e44089b32208da1c4b04d69d53b1163ed))
* **data:** lpoco-layer-pack note no longer carries a copy of its row's fields ([#625](https://github.com/linux-phone-oco/docs/issues/625)) ([5552486](https://github.com/linux-phone-oco/docs/commit/555248667a7f4c60a34a69ea11743e92903159f7))
* **data:** Nura's AI policy date in the source and research rows too ([#584](https://github.com/linux-phone-oco/docs/issues/584)) ([5b3bb17](https://github.com/linux-phone-oco/docs/commit/5b3bb17d068d4550d979e62d09a58eee8f5def21))
* **data:** Nura's AI policy was adopted on 2026-02-18, proposed on 02-16 ([#583](https://github.com/linux-phone-oco/docs/issues/583)) ([78afb9b](https://github.com/linux-phone-oco/docs/commit/78afb9b1a8ac2c7f0d388e1f44fee5801b745cbb))
* **pages:** install tad's DuckDB before the face's data is made ([#552](https://github.com/linux-phone-oco/docs/issues/552)) ([954fe6f](https://github.com/linux-phone-oco/docs/commit/954fe6faa7b4fdd1f8f2c98e83d0481ee7a0b16e))
* **pages:** the graph legend's swatch border shows in dark; the backlog item says what was seen ([#718](https://github.com/linux-phone-oco/docs/issues/718)) ([af8344c](https://github.com/linux-phone-oco/docs/commit/af8344c830ab545513a007a520f85383d7d45ba4))

## [0.18.0](https://github.com/linux-phone-oco/docs/compare/v0.17.0...v0.18.0) (2026-11-18)


### Features

* **device-layer:** the steps contract - a steps table and the record step ([#529](https://github.com/linux-phone-oco/docs/issues/529)) ([6daa886](https://github.com/linux-phone-oco/docs/commit/6daa88693c6902494fa9c4272b7de700571b37c5))
* feat: sxmo backoff item names the workaround it stands behind ([#518](https://github.com/linux-phone-oco/docs/issues/518)) ([f39db81](https://github.com/linux-phone-oco/docs/commit/f39db8198fb48c3d8245890ed4ecf3daa6fbb899))
* **feeds:** feed-device-steps pulls each device base's step claims into step_status ([#530](https://github.com/linux-phone-oco/docs/issues/530)) ([a40cd94](https://github.com/linux-phone-oco/docs/commit/a40cd947af80e94a270c761af3ece89febb17ca3))

## [0.17.0](https://github.com/linux-phone-oco/docs/compare/v0.16.0...v0.17.0) (2026-11-18)


### Features

* **data:** seed the generic bring-up steps, edges and stages through the records ([#505](https://github.com/linux-phone-oco/docs/issues/505)) ([b25f066](https://github.com/linux-phone-oco/docs/commit/b25f066502e474aedd2885ab94d3d55836821648))
* feat: the pin says why each own file is kept ([#513](https://github.com/linux-phone-oco/docs/issues/513)) ([a97dca4](https://github.com/linux-phone-oco/docs/commit/a97dca4c36e1c67706965be531854332b40027b7))
* **schema:** bring-up step tables, stage rows, records and query bringup-chain ([#503](https://github.com/linux-phone-oco/docs/issues/503)) ([57d4630](https://github.com/linux-phone-oco/docs/commit/57d4630123df6d02378c6ad9c076329bc1d28e2b))
* the device layer in device-layer/, served to the device bases by docs ([#514](https://github.com/linux-phone-oco/docs/issues/514)) ([a1c60a5](https://github.com/linux-phone-oco/docs/commit/a1c60a53c44590688b6f6fa3485c019701de314f))

## [0.16.0](https://github.com/linux-phone-oco/docs/compare/v0.15.0...v0.16.0) (2026-11-18)


### Features

* feat: docs backlog can name the hardware an item needs ([#483](https://github.com/linux-phone-oco/docs/issues/483)) ([8c12ba0](https://github.com/linux-phone-oco/docs/commit/8c12ba0614801ad37469eb009eeae290ed294da3))


### Bug Fixes

* **briefs:** keeper, research and walleye builder pick with tad q ready ([#489](https://github.com/linux-phone-oco/docs/issues/489)) ([1a67e92](https://github.com/linux-phone-oco/docs/commit/1a67e9239fdb5fd76074be324c87df5ec6a0b3e0))
* **briefs:** the lab-tools builder picks with tad q ready ([#487](https://github.com/linux-phone-oco/docs/issues/487)) ([b544f71](https://github.com/linux-phone-oco/docs/commit/b544f71beadb23ea91040e9b29b0c3b379059e79))
* **briefs:** the lab-tools builder skips an item that waits outside the base ([#481](https://github.com/linux-phone-oco/docs/issues/481)) ([ee340fe](https://github.com/linux-phone-oco/docs/commit/ee340fe9190d27402411a08603ee13d6c2db76a9))

## [0.15.0](https://github.com/linux-phone-oco/docs/compare/v0.14.0...v0.15.0) (2026-11-18)


### Features

* feat: decisions say what they supersede, amend, bind and are tracked by ([#462](https://github.com/linux-phone-oco/docs/issues/462)) ([fae3b3d](https://github.com/linux-phone-oco/docs/commit/fae3b3d7e6f903ef777835cbd8ecf08157899dc8))
* feat: upstreams name their fork; items name where carried and who reviewed ([#458](https://github.com/linux-phone-oco/docs/issues/458)) ([9ad9b57](https://github.com/linux-phone-oco/docs/commit/9ad9b57d4caf0322e2e5f09c8e70adc22c10b236))

## [0.14.0](https://github.com/linux-phone-oco/docs/compare/v0.13.0...v0.14.0) (2026-11-18)


### Features

* docs: backlog takes blocked_by (a wait that clears itself); waits not empty ([#365](https://github.com/linux-phone-oco/docs/issues/365)) ([2742783](https://github.com/linux-phone-oco/docs/commit/2742783c12ba6df11722e7595bc80d50a29c21c4))
* docs: linux-phone-oco's five principles, cited by id and never restated ([#374](https://github.com/linux-phone-oco/docs/issues/374)) ([f7b0d1c](https://github.com/linux-phone-oco/docs/commit/f7b0d1c44221f518c47119ce2a2719b6d9cfa3a5))
* docs: the hardware catalogue (one shape for every base), the cable's general rows ([#388](https://github.com/linux-phone-oco/docs/issues/388)) ([18354c9](https://github.com/linux-phone-oco/docs/commit/18354c9623760d8a6c4d9606b8b4d822c8bb7b83))


### Bug Fixes

* backlog-status and backlog-needs refuse a write that matches no item ([#414](https://github.com/linux-phone-oco/docs/issues/414)) ([84b573e](https://github.com/linux-phone-oco/docs/commit/84b573e5d03b9c2c6c48712e7005a9e87aac52fd))

## [0.13.0](https://github.com/linux-phone-oco/docs/compare/v0.12.0...v0.13.0) (2026-11-17)


### Features

* backlog: gather-into-device-base done (lab-tools [#82](https://github.com/linux-phone-oco/docs/issues/82)) ([#351](https://github.com/linux-phone-oco/docs/issues/351)) ([c134e20](https://github.com/linux-phone-oco/docs/commit/c134e2023f2bc20c07ab617a72a38ecf8326277e))
* **feeds:** docs pulls each device base's parts; unread, stale or unclaimed shows as not known yet ([#355](https://github.com/linux-phone-oco/docs/issues/355)) ([317c9b1](https://github.com/linux-phone-oco/docs/commit/317c9b1518c1b6540789504d4eb5b61a274d452f))


### Bug Fixes

* **feeds:** install tad's pinned DuckDB before the feeds run ([#356](https://github.com/linux-phone-oco/docs/issues/356)) ([7632404](https://github.com/linux-phone-oco/docs/commit/7632404cbd1d6c0b901608abc84b3fecba7a6d84))

## [0.12.0](https://github.com/linux-phone-oco/docs/compare/v0.11.0...v0.12.0) (2026-11-17)


### Features

* walleye vendor-gadget3 built and landed, try queued ([#345](https://github.com/linux-phone-oco/docs/issues/345)) ([bce989a](https://github.com/linux-phone-oco/docs/commit/bce989a0c95f820eb4d5433c2512c2ce4c1e1a2d))

## [0.11.0](https://github.com/linux-phone-oco/docs/compare/v0.10.0...v0.11.0) (2026-11-17)


### Features

* a backlog item names its device; lane-next, and phone-next needs --device ([#260](https://github.com/linux-phone-oco/docs/issues/260)) ([9ec7b72](https://github.com/linux-phone-oco/docs/commit/9ec7b726a33fcfde38ffc227611f7b0ffec33f89))
* walleye boot image variants c and d recorded, with what public sources say of the v0 header ([#254](https://github.com/linux-phone-oco/docs/issues/254)) ([7c0f6ba](https://github.com/linux-phone-oco/docs/commit/7c0f6bad59e460a680c9927d04785081505dd3db))

## [0.10.0](https://github.com/linux-phone-oco/docs/compare/v0.9.0...v0.10.0) (2026-11-17)


### Features

* the first walleye kernel, initramfs and boot images are built (records) ([#243](https://github.com/linux-phone-oco/docs/issues/243)) ([4c84451](https://github.com/linux-phone-oco/docs/commit/4c84451fbf7d2370a949bb005d8c1575c759ae88))

## [0.9.0](https://github.com/linux-phone-oco/docs/compare/v0.8.0...v0.9.0) (2026-11-17)


### Features

* docs follows idealkb 0.8.4: an agent starts with ikb --help and ikb help RECORD ([#238](https://github.com/linux-phone-oco/docs/issues/238)) ([e55ac2e](https://github.com/linux-phone-oco/docs/commit/e55ac2efc8b34f2c8195576a8929289a9624f4b0))


### Bug Fixes

* docs follows idealkb 0.9.1: no IKB.md, ikb page prints ([#241](https://github.com/linux-phone-oco/docs/issues/241)) ([93b230d](https://github.com/linux-phone-oco/docs/commit/93b230d2f01f03900941ec92659fa06cafcc1ebf))
* docs: IKB.md is no longer kept; ikb --help and ikb help RECORD are the page ([#240](https://github.com/linux-phone-oco/docs/issues/240)) ([b2ad526](https://github.com/linux-phone-oco/docs/commit/b2ad526f379acaf577a301fc6fa9edc5acab070a))

## [0.8.0](https://github.com/linux-phone-oco/docs/compare/v0.7.0...v0.8.0) (2026-11-17)


### Features

* docs follows idealkb 0.8.1: upstream records seeded from the queue ([#221](https://github.com/linux-phone-oco/docs/issues/221)) ([fbf6b2d](https://github.com/linux-phone-oco/docs/commit/fbf6b2de6638f2aa68bb790647058a5a9bcf50be))

## [0.7.0](https://github.com/linux-phone-oco/docs/compare/v0.6.0...v0.7.0) (2026-11-17)


### Features

* docs declares idealkb's upstream tables (empty): where knowledge can flow, what is sent ([#217](https://github.com/linux-phone-oco/docs/issues/217)) ([cbec011](https://github.com/linux-phone-oco/docs/commit/cbec0116e08e37a3b1d3cc42d56f023e88daf390))
* docs follows idealkb 0.7.1 and records with ikb: IKB.md, machine records named ([#215](https://github.com/linux-phone-oco/docs/issues/215)) ([9c0fcc4](https://github.com/linux-phone-oco/docs/commit/9c0fcc4713ca9995295eff56364b81c20f8029f2))

## [0.6.0](https://github.com/linux-phone-oco/docs/compare/v0.5.0...v0.6.0) (2026-11-17)


### Features

* **docs:** phone-next, the keeper's one item in one row ([#202](https://github.com/linux-phone-oco/docs/issues/202)) ([9b028df](https://github.com/linux-phone-oco/docs/commit/9b028df4d53a25513f723331bc6c29bc42e639c8))

## [0.5.0](https://github.com/linux-phone-oco/docs/compare/v0.4.0...v0.5.0) (2026-11-17)


### Features

* docs follows ideal-knowledge-base 0.4.0: briefs first ([#190](https://github.com/linux-phone-oco/docs/issues/190)) ([62a7b60](https://github.com/linux-phone-oco/docs/commit/62a7b60d591e8c9b62fe8017c8c057af5122149c))

## [0.4.0](https://github.com/linux-phone-oco/docs/compare/v0.3.0...v0.4.0) (2026-11-17)


### Features

* audio-mic's answer leads with its summary; research material in dated folders ([#186](https://github.com/linux-phone-oco/docs/issues/186)) ([00afdde](https://github.com/linux-phone-oco/docs/commit/00afdde1431c37410528cd5bcb2306748bf05a59))
* the face from docs' own data: no ocoeco observe ([#182](https://github.com/linux-phone-oco/docs/issues/182)) ([480170d](https://github.com/linux-phone-oco/docs/commit/480170d6cdb5de01a9ee8c8764ce04af0dc4cccc))

## [0.3.0](https://github.com/linux-phone-oco/docs/compare/v0.2.0...v0.3.0) (2026-11-17)


### Features

* docs follows ideal-knowledge-base 0.1.0: the short entry, next, find, row and recent ([#180](https://github.com/linux-phone-oco/docs/issues/180)) ([a094eb9](https://github.com/linux-phone-oco/docs/commit/a094eb9e6b3c1897b04667ffc9a5eac3f3dcd201))
* feat: the Pixel 2 and 2 XL tracked beside surya, from published sources (all unknown) ([#177](https://github.com/linux-phone-oco/docs/issues/177)) ([ce464d6](https://github.com/linux-phone-oco/docs/commit/ce464d6e9f05d09115bc294aa6fa2c7a07aeb588))

## [0.2.0](https://github.com/linux-phone-oco/docs/compare/v0.1.0...v0.2.0) (2026-11-17)


### Features

* Every record names what it is about; tad q about gives a subject's whole knowledge ([#170](https://github.com/linux-phone-oco/docs/issues/170)) ([bfb5853](https://github.com/linux-phone-oco/docs/commit/bfb5853bf9df7594d59860839abb6dba326fbacc))
* feeds and the status derivation as named records; devlab's filing as a record; tad 0.6.0 ([#115](https://github.com/linux-phone-oco/docs/issues/115)) ([5789774](https://github.com/linux-phone-oco/docs/commit/57897747e77f3cac65a2e548af4066451c826452))
* linux-phone's face, drawn in CI from its open database ([#82](https://github.com/linux-phone-oco/docs/issues/82)) ([d72b13b](https://github.com/linux-phone-oco/docs/commit/d72b13bd5cac387e536961fd65d3cd629b350ea9))
* one database for linux-phone: every place's records, through named records ([#118](https://github.com/linux-phone-oco/docs/issues/118)) ([ccc6e74](https://github.com/linux-phone-oco/docs/commit/ccc6e74e314a6cb4f783f41b41328a123f44de1f))
* support status looks past skips to each test's latest measurement ([#158](https://github.com/linux-phone-oco/docs/issues/158)) ([b5c0222](https://github.com/linux-phone-oco/docs/commit/b5c022217f1ae3be63b9e2ae3b12e10d578dc27e))
* Support status read off the suite's results, beside what was judged ([#86](https://github.com/linux-phone-oco/docs/issues/86)) ([ba01aae](https://github.com/linux-phone-oco/docs/commit/ba01aaeee8dc51403c46f437a6def2cf490b8515))
* tad q coverage: each device's parts no test proves work ([#151](https://github.com/linux-phone-oco/docs/issues/151)) ([8afdf9c](https://github.com/linux-phone-oco/docs/commit/8afdf9ce2833cb46127b07c43e56fb0061f6a048))
* Tests: a known gap counted apart from a failure, in every run ([#98](https://github.com/linux-phone-oco/docs/issues/98)) ([b6f5db4](https://github.com/linux-phone-oco/docs/commit/b6f5db48a1ed634babefeb565e2bfaa706a415c6))
* the phone keeper: one owner of surya, its queue, its hand-over ([#162](https://github.com/linux-phone-oco/docs/issues/162)) ([b517df8](https://github.com/linux-phone-oco/docs/commit/b517df87f49946c4e5156ace6431e418c486e3c2))
* the phone's queue in the author's order: deep sleep first ([#168](https://github.com/linux-phone-oco/docs/issues/168)) ([87f9eb4](https://github.com/linux-phone-oco/docs/commit/87f9eb4640fb39680d8e573e750ccacce980217f))
* the sensor hub's way decided: the registry kept current, steps on the phone's queue ([#176](https://github.com/linux-phone-oco/docs/issues/176)) ([02edd49](https://github.com/linux-phone-oco/docs/commit/02edd49f36d92b512ac96741b12939bf4835653e))


### Bug Fixes

* the one-database decision's about pointed nowhere ([#119](https://github.com/linux-phone-oco/docs/issues/119)) ([0956e27](https://github.com/linux-phone-oco/docs/commit/0956e27ed75d4605b90c4f444e2f0de20bb09928))
* the phone's queue reads in the author's order, waiting items in their place ([#169](https://github.com/linux-phone-oco/docs/issues/169)) ([fb831b2](https://github.com/linux-phone-oco/docs/commit/fb831b2ce94088727c0201cf9bba8bd1491d7147))

## 0.1.0 (2026-11-16)


### Features

* **data:** a fresh-install plan, prepared but not run ([#7](https://github.com/linux-phone-oco/docs/issues/7)) ([0bdbff5](https://github.com/linux-phone-oco/docs/commit/0bdbff518d76c882c615bd5b40808959c743a65c))
* **data:** export the community's claims, to be drawn beside our checks ([#57](https://github.com/linux-phone-oco/docs/issues/57)) ([b640902](https://github.com/linux-phone-oco/docs/commit/b640902d3a0bf9b3fc5c7b44a8f75a86f33bc1e7))
* **data:** four of surya's parts no longer unknown - each follows its evidence ([#51](https://github.com/linux-phone-oco/docs/issues/51)) ([98c8c5c](https://github.com/linux-phone-oco/docs/commit/98c8c5ca5d8a26b915d33560836229d4b15c5b4d))
* **data:** Linux Phones tells its essence - its idea for anyone, and its workings ([#48](https://github.com/linux-phone-oco/docs/issues/48)) ([55e0319](https://github.com/linux-phone-oco/docs/commit/55e031977e63243b866018e3c0f4d37cd957863d))
* **data:** milestones - the path of Linux Phones and of surya, on three horizons ([#41](https://github.com/linux-phone-oco/docs/issues/41)) ([d4f4f80](https://github.com/linux-phone-oco/docs/commit/d4f4f802ae0de50ddf68cf652bead6a6772ac7c6))
* **data:** Nura boots and is reachable; no shell access without credentials ([#6](https://github.com/linux-phone-oco/docs/issues/6)) ([52819aa](https://github.com/linux-phone-oco/docs/commit/52819aa1d52078c391a27bebe9f512aa29be2a39))
* **data:** phosh-usb - the PC loses the phone over USB under Phosh ([#14](https://github.com/linux-phone-oco/docs/issues/14)) ([24c64c3](https://github.com/linux-phone-oco/docs/commit/24c64c38c3198be506326f9e55076204fbe5ade1))
* **data:** plasma-silent - sound works after writing the chips' volume; not yet persistent ([#17](https://github.com/linux-phone-oco/docs/issues/17)) ([7a10c36](https://github.com/linux-phone-oco/docs/commit/7a10c364859fffa60e222824ae78e467593af335))
* **data:** plasma-silent and a second tas2562 bug (volume writes not reaching the chips) ([#16](https://github.com/linux-phone-oco/docs/issues/16)) ([2da79d4](https://github.com/linux-phone-oco/docs/commit/2da79d409af5775583f98ffa40ce74a0e9441ab9))
* **data:** shells, microphone and an org board in the backlog ([#13](https://github.com/linux-phone-oco/docs/issues/13)) ([e67e79f](https://github.com/linux-phone-oco/docs/commit/e67e79f41f2e4c9733a6c67cd92b82298ff9cfa1))
* **data:** stereo speakers on surya, and the two upstream items they need ([#12](https://github.com/linux-phone-oco/docs/issues/12)) ([4eca37d](https://github.com/linux-phone-oco/docs/commit/4eca37dd3de0e5981771986845b85ee20303f742))
* **data:** test runs - one line per run with its counts, and the latest runs filed ([#28](https://github.com/linux-phone-oco/docs/issues/28)) ([634c464](https://github.com/linux-phone-oco/docs/commit/634c464f063ad46899d2fbe1091ffa4261444a16))
* **data:** the ADSP crash item settled ([#59](https://github.com/linux-phone-oco/docs/issues/59)) ([25d2aee](https://github.com/linux-phone-oco/docs/commit/25d2aeedee6b8b4f7b2d6d5094cee79b14767cf1))
* **data:** the ADSP crash loop is understood and stopped on the phone ([#10](https://github.com/linux-phone-oco/docs/issues/10)) ([d816352](https://github.com/linux-phone-oco/docs/commit/d816352d7c2e3569f56580b4bb6c197f9fc7ce32))
* **data:** the ADSP crashes after resume, and a kernel component ([#30](https://github.com/linux-phone-oco/docs/issues/30)) ([f92337c](https://github.com/linux-phone-oco/docs/commit/f92337c4622af634a38f4cc9f1ccd5276ef6cf8e))
* **data:** the ADSP wake-up crash narrowed - rare, early in a boot ([#33](https://github.com/linux-phone-oco/docs/issues/33)) ([a427240](https://github.com/linux-phone-oco/docs/commit/a4272403b82fe5f1b4fa59e66c6abe16d73bb3cb))
* **data:** the boot hang, the ADSP crash loop and off-state charging, recorded ([#8](https://github.com/linux-phone-oco/docs/issues/8)) ([8bb7568](https://github.com/linux-phone-oco/docs/commit/8bb75684f73ef01ea74c70fd7661cfb4871bad6f))
* **data:** the cameras' fault, understood - no sensor described; the wiring known ([#53](https://github.com/linux-phone-oco/docs/issues/53)) ([309d3ea](https://github.com/linux-phone-oco/docs/commit/309d3ea2bd563007341872820c8ed50502b61bb6))
* **data:** the device template - the conveyor for any phone, designed ([#32](https://github.com/linux-phone-oco/docs/issues/32)) ([4ec2109](https://github.com/linux-phone-oco/docs/commit/4ec2109a2290a74902c54bbdf9863fe03e869f8c))
* **data:** the feature catalog - 46 capabilities of a modern phone against Android, iOS and Linux ([#19](https://github.com/linux-phone-oco/docs/issues/19)) ([2cf8f19](https://github.com/linux-phone-oco/docs/commit/2cf8f1995d6c0e3bc0fcb87aa32c14e0bc134f6b))
* **data:** the first automatic test runs on surya (Sxmo, 2026-11-10) ([#25](https://github.com/linux-phone-oco/docs/issues/25)) ([2b15121](https://github.com/linux-phone-oco/docs/commit/2b15121dae5195b221ff82fc52bb9dc167f9ca91))
* **data:** the first devlab flash - the suspend crash now reproducible, a check to correct ([#45](https://github.com/linux-phone-oco/docs/issues/45)) ([abb2066](https://github.com/linux-phone-oco/docs/commit/abb2066d54d7f1512564790e14aab337cfe6e2bf))
* **data:** the idea of Linux Phones in Russian ([#50](https://github.com/linux-phone-oco/docs/issues/50)) ([e4aedd8](https://github.com/linux-phone-oco/docs/commit/e4aedd8599b8b2b0da565a1a23df0a4c4e959a7d))
* **data:** the landscape - what postmarketOS and Mobian offer the conveyor ([#36](https://github.com/linux-phone-oco/docs/issues/36)) ([18ea436](https://github.com/linux-phone-oco/docs/commit/18ea436a74b64ba901c8098e9da2b5dcb948cb2b))
* **data:** the microphone codec comes up ([#55](https://github.com/linux-phone-oco/docs/issues/55)) ([426141a](https://github.com/linux-phone-oco/docs/commit/426141a086f9c8ec6bb629c26da3601fb083b149))
* **data:** the microphone test kernel is built; a safe second-boot-entry plan for the test ([#24](https://github.com/linux-phone-oco/docs/issues/24)) ([1a72431](https://github.com/linux-phone-oco/docs/commit/1a724316b640752a00f4ca1385053655bcc3b1e5))
* **data:** the microphone's chain nearly whole; which speaker is the bottom one ([#54](https://github.com/linux-phone-oco/docs/issues/54)) ([6c24d21](https://github.com/linux-phone-oco/docs/commit/6c24d21a63452904ae4a05e79218d12ab6596e44))
* **data:** the microphone's route is set; the stream does not start yet ([#56](https://github.com/linux-phone-oco/docs/issues/56)) ([1e61618](https://github.com/linux-phone-oco/docs/commit/1e616188bd8f784779246e3bb3720e249de999cd))
* **data:** the phone, confirmed for real ([#4](https://github.com/linux-phone-oco/docs/issues/4)) ([4c8c97d](https://github.com/linux-phone-oco/docs/commit/4c8c97d617626c9e4f9e60b5bd68f3c6039bb158))
* **data:** the project's own data in Russian - a translations table, by machine ([#43](https://github.com/linux-phone-oco/docs/issues/43)) ([1e0c661](https://github.com/linux-phone-oco/docs/commit/1e0c661822c3a37fe0eae0fcf503e243f0d2cc91))
* **data:** the Rust toolset for any phone; the WCD kernel boots ([#34](https://github.com/linux-phone-oco/docs/issues/34)) ([fe8fa18](https://github.com/linux-phone-oco/docs/commit/fe8fa1892945d66a29cb919e2962bae0251ef2fb))
* **data:** the session log - the conveyor in Rust, self-watching health, the microphone narrowed ([#37](https://github.com/linux-phone-oco/docs/issues/37)) ([f97e75d](https://github.com/linux-phone-oco/docs/commit/f97e75d38c6453321f44376eb4fe9e00722222e4))
* **data:** the session log for 2026-11-10 - what was done, considered and rejected ([#27](https://github.com/linux-phone-oco/docs/issues/27)) ([2ff823c](https://github.com/linux-phone-oco/docs/commit/2ff823c6e09170944f36003cdaea09db84a4db83))
* **data:** the surya speaker works ([#11](https://github.com/linux-phone-oco/docs/issues/11)) ([6219abb](https://github.com/linux-phone-oco/docs/commit/6219abb1f6274d46eba2cd554024657eeed3bc6e))
* **data:** the suspend crash's trigger found and fixed in the lab; the check corrected ([#46](https://github.com/linux-phone-oco/docs/issues/46)) ([55ee6ae](https://github.com/linux-phone-oco/docs/commit/55ee6ae6b00baded08438c8d063e052366f0c851))
* **data:** the tas2562 volume bug is fixed - Plasma's silence explained; both patches queued ([#29](https://github.com/linux-phone-oco/docs/issues/29)) ([81e7a43](https://github.com/linux-phone-oco/docs/commit/81e7a432d4d19211d9ac9668b8173e9eb5c1576d))
* **data:** the USB flapping fixed; a shell-free base and the TTY-first shell recorded ([#47](https://github.com/linux-phone-oco/docs/issues/47)) ([4ff014b](https://github.com/linux-phone-oco/docs/commit/4ff014bbe5f940c76f464b6b299a7c0be2534583))
* **data:** the WCD boot analysed - a bus clash, then clocks off mid-init ([#35](https://github.com/linux-phone-oco/docs/issues/35)) ([b2ae42e](https://github.com/linux-phone-oco/docs/commit/b2ae42edd0d4e4b00e2919d0d745c513d936577f))
* **data:** the workings of Linux Phones in Russian ([#52](https://github.com/linux-phone-oco/docs/issues/52)) ([5e48058](https://github.com/linux-phone-oco/docs/commit/5e4805815414594c9508244d87b1460d8e86803e))
* **data:** the wrap-up pass - settled with reasons ([#58](https://github.com/linux-phone-oco/docs/issues/58)) ([d0d0182](https://github.com/linux-phone-oco/docs/commit/d0d0182afd0604e85dcb82e23bfbc347c21e3da7))
* **data:** upstream-sxmo-profile - the Sxmo device profile for surya, ready to send ([#26](https://github.com/linux-phone-oco/docs/issues/26)) ([9ca3b14](https://github.com/linux-phone-oco/docs/commit/9ca3b14528cda593515a3a79d1fdaad8a2a0fe12))
* **feed:** kernel work on surya's device tree, from sm7150-mainline ([#23](https://github.com/linux-phone-oco/docs/issues/23)) ([325abe7](https://github.com/linux-phone-oco/docs/commit/325abe7ae88267fd7203e3606a2dda3fba7a338e))
* **feed:** the mobile shells' latest releases ([#31](https://github.com/linux-phone-oco/docs/issues/31)) ([475bb27](https://github.com/linux-phone-oco/docs/commit/475bb27f3585a56d8a7cf80a5e6e05b4acc7bb0b))
* **feed:** the postmarketOS wiki's status fields, beside our own evidence ([#21](https://github.com/linux-phone-oco/docs/issues/21)) ([b19ddde](https://github.com/linux-phone-oco/docs/commit/b19dddec109eed2c32dcd634451d14a25c479db0))
* schema for device/component/status tracking, RFC-style docs ([#1](https://github.com/linux-phone-oco/docs/issues/1)) ([bbe722e](https://github.com/linux-phone-oco/docs/commit/bbe722ee162d2e590406047ca86e3dfec2836b37))
* SQL is back: make sql, tad engine in setup, the recipe ([#71](https://github.com/linux-phone-oco/docs/issues/71)) ([a316057](https://github.com/linux-phone-oco/docs/commit/a31605792b51ab607cefc53f572eb842253b68c1))
* the engine's matrix rule - the support page becomes a device-by-component grid ([#18](https://github.com/linux-phone-oco/docs/issues/18)) ([9f876a6](https://github.com/linux-phone-oco/docs/commit/9f876a6474631dca247bc24d7e7878c4677616bc))


### Bug Fixes

* _config.yml is actually valid YAML ([#3](https://github.com/linux-phone-oco/docs/issues/3)) ([4f4ba71](https://github.com/linux-phone-oco/docs/commit/4f4ba71395f8b0f9f29e4a2fd4b9683e40c14be5))
* **data:** the claim that a machine heard the speakers is withdrawn ([#49](https://github.com/linux-phone-oco/docs/issues/49)) ([d7680d2](https://github.com/linux-phone-oco/docs/commit/d7680d2957b3e462a8e64fa89156ed9f5e8c9120))
* **data:** the distro is Nura now ([#5](https://github.com/linux-phone-oco/docs/issues/5)) ([6f79a41](https://github.com/linux-phone-oco/docs/commit/6f79a4143a17fbece6652e3b5068e724e4f75738))
* **feed:** no date column, so an unchanged wiki changes nothing ([#22](https://github.com/linux-phone-oco/docs/issues/22)) ([d4795f9](https://github.com/linux-phone-oco/docs/commit/d4795f99163b4c73e8d223615547ea46f88316ab))
* the docs begin their own history at 0.1.0; the template's is cleared ([#74](https://github.com/linux-phone-oco/docs/issues/74)) ([43f79d8](https://github.com/linux-phone-oco/docs/commit/43f79d85ac93721dec2ee23d38863aec01ea61f5))
* the first release is 0.1.0: release-please is told so ([#75](https://github.com/linux-phone-oco/docs/issues/75)) ([b240472](https://github.com/linux-phone-oco/docs/commit/b24047205effabb6bb0dc8b9e648da6dcd6a00cc))

## Changelog

The docs' own history begins with their first release. Until 2026-11-12 this file and the manifest carried
the history of the template they were made from (creation-guidelines/text-as-data-template, 1.0.0 to 1.2.0):
that history is the template's, kept in its repository.

# lore.kernel.org: others' work relevant to us (2026-11-29)

This is a read-only search of lore.kernel.org/all for the subjects in lore-research-relevant-work: who works on each, where their series stands, and which ones a lane should try on a phone (`b4 shazam MESSAGE-ID` in the author's clone, or `git am` of the lore mbox) before writing its own. Queries were made through lore's Atom search (`?q=…&x=A`), and threads were read through `MESSAGE-ID/t.atom`. Nothing was sent, and no account was used.

**How to read the states.** "Reviewed" and "replies" are counts read off the thread on 2026-11-29. No thread was read whole. A claim about a thread's content is quoted from its cover letter or from one reply.

## Try on a phone: these touch what we are bringing up now

| Subject | Series (message-id) | Who | Where it stands | Why for us |
|---|---|---|---|---|
| MSM8998 clocks | `20261019-msm8998-fix-clocks-v1-1-370949e4d8a0@oss.qualcomm.com` (10 patches, MSM8998/8996 Pro/SDM660 clocks) | Dmitry Baryshkov | v1, 28 messages, Konrad Dybcio reviewing each patch on 2026-10-20 | The cover letter says MSM8998 resets shortly after unused clocks are turned off when booted without `clk_ignore_unused`, and again while the modem starts. Walleye boots on msm8998 v7.3: if our cmdline carries `clk_ignore_unused`, this is the upstream fix for why. **Try** on walleye (patches 01–03 are msm8998's). |
| MSM8998 interconnect | `20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com` (8 patches: binding, provider, dtsi nodes, consumer paths) | Dmitry Baryshkov | v1, 18 messages; Konrad replied; an AI review bot flagged sdhc2 | The cover letter: with no consumer voting, "masters such as MDSS or UFS run o[n boot rates]". This bears directly on walleye's UFS gear and OPP work (ufs-match-android, the UFS OPP table) and the display. **Try** on walleye before the UFS OPP dtsi is written. |
| Pixel 2 panel graph | `20261114-display-msm-of-graph-v4-0-b8de044c6c1b@oss.qualcomm.com` | Krzysztof Kozlowski | v4, Reviewed-by Baryshkov | The bindings will require a DSI→panel OF graph endpoint. walleye-board-dts and walleye-panel-s6e3fa5 must describe the panel with a graph endpoint, or dtbs_check fails once it lands. **Adopt**: change our dts, no try needed. |
| TAS2557 (walleye amp) | `20261120004414.1686884-1-morf3089@gmail.com` (v4, 2 patches) | Gianluca Boiano | v4, 2026-11-20; David Heidelberg replied | Walleye's amplifiers. We already carry Boiano's v3 as decided (chip-series-in-fork-linux). **Rebase onto v4** and give a Tested-by if it plays. |
| q6afe clock vote | `20261016063536.598610-1-val@packett.cool` (RESEND v2) | Val Packett | resend 2026-10-16, after v2 in May | A response-type mismatch in the q6afe clock vote that walleye-audio-adsp-q6 runs through. **Try** with the ADSP series. |
| MSM8998 UFS, Hynix quirks | `20261004-b4-ufs-sony-v1-0-54e71c95ba62@protonmail.com` (u-boot, 8 patches) | Petr Hodina | u-boot v1, 27 messages, Neil Armstrong and David Heidelberg reviewing | Sony Yoshino (MSM8998) with the same Hynix needs as our ufs-hynix-quirks topic: extended HS sync length, NO_PURGE, restricted TX lanes. It is u-boot, not Linux, so there is nothing to apply. Its quirk table and the reviewers' replies are evidence for our decision 2026-11-19-walleye-ufs-no-sync-length-quirk. **Read it** before ufs-hynix-quirks is dropped or sent; Petr is the person to compare notes with. |

## Watch: relevant, nothing to try yet

| Subject | Thread | Who | Note |
|---|---|---|---|
| PMI8998 fuel gauge | `20251124-pmi8998_fuel_gauge-v1-0-dd3791f61478@ixit.cz` (RFC 8 patches) | David Heidelberg for Joel Selvaraj and others | 34 messages, last reply 2025-11-27 (Konrad), Baryshkov and Rob Herring review. **No v2 in a year.** Our walleye-fuel-gauge-rfc carries patches 1–3. A Tested-by from walleye is worth more if a v2 comes, so watch for it. |
| Qualcomm QGauge | `20261112…` 0/5 (Val Packett, 2026-11-12) | Val Packett | A newer-generation fuel gauge (qcom_qg), not PMI8998. Not ours; it shows who is active on power-supply for Qualcomm. |
| pm8916_wdt | `20260914085451.891675-7-triet.hoang.dev@gmail.com` (v2 6/8) | Triet Hoang | DEFINE_SIMPLE_DEV_PM_OPS conversion of pm8916_wdt.c, the file our pmic-wdt-gen2 and pmic-wdt-wake-in-suspend series change. If it lands first, our suspend patch rebases onto `pm_ptr()` ops. **Re-check our series' base** when the hold lifts. |
| MSM8998 PCIe root port | `20260611-wake-v2-20-2744251b1181@oss.qualcomm.com` | Krishna Chaitanya Chundru | Moves the PCIe PHY and GPIOs in msm8998.dtsi. Our dts patches that touch msm8998.dtsi rebase over it. |
| Pixel 2 XL board | `20210305213235.398252-1-caleb@connolly.tech` | Caleb Connolly | The only Pixel 2 board dts ever posted (taimen, 2021). It was not merged. Prior art for walleye-board-dts: cite it, and ask Caleb (now Casey Connolly) to review ours. |
| MSM8998 NFC | `20220225215642.3916-1-jami.kettunen@somainline.org` | Jami Kettunen | nxp-nci on msm8998 OnePlus 5/5T (2022). The pattern for walleye's NFC node. The nxp-nci driver had a CVE fix in 2026 ("allow GPIOs to sleep"), already in mainline. |
| Yoshino dts fixes | `20260610-topic-june26_dts_fixes-v1-1-…` | Konrad Dybcio | Konrad maintains msm8998 boards. He is the likely reviewer of walleye-board-dts. |

## Not found

- **s6e3fa5:** no thread. Nobody has posted this panel; our driver would be the first.
- **drv2624:** no driver thread. It is only named in a SHIFTphone 8 dts (Caleb Connolly, 2024). Ours would be the first driver.
- **msm8998 IPA (v3.1):** nothing. Recent IPA work is sc8180x (v4.1, Robert Ijtsma, 2026-11-26) and a netdev cleanup (Willem de Bruijn, 2026-11-29). IPA v3.1 is not in mainline, and nobody is posting it.
- **arm-smmu msm8998-mdss identity:** no thread since Marc Gonzalez's LPASS context-bank work (2024-08). There is no upstream answer for the MDSS SMMU identity.
- **Google walleye/taimen/wahoo:** nothing since 2021 apart from the above.

## Who to know

- Dmitry Baryshkov: msm8998 clocks and interconnect, a reviewer everywhere.
- Konrad Dybcio: Qualcomm dts maintainer side.
- Krzysztof Kozlowski: bindings.
- David Heidelberg: fuel gauge, TAS2557 replies, Xiaomi boards.
- Petr Hodina: MSM8998 UFS in u-boot.
- Gianluca Boiano: TAS2557.
- Val Packett: q6afe, QGauge.
- Caleb/Casey Connolly: Pixel 2 XL, msm8998 OnePlus.

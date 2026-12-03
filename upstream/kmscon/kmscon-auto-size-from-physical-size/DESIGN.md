# Where a readable console font size belongs: design summary

Item: kmscon-auto-size-from-physical-size (kmscon/kmscon#650). Written 2026-12-03, research and design only: no code is built, nothing is posted upstream.
Decision: 2026-12-03-console-scale-stays-in-kmscon-consult-first. Research: kmscon-who-knows-the-panel-size, scale-rules-of-the-compositors, reported-panel-sizes-lie. Sources are cited by id in those rows.

## In short

1. **Who knows the panel's size?** The kernel. DRM reads it from the panel's EDID, or the panel's driver sets it, and every program gets it as the connector's `mmWidth`/`mmHeight`. Nothing new is needed from the kernel.
2. **Who decides what text size is readable?** Whoever draws the text. The kernel's own consoles do not decide it: fbcon looks at pixels only, `drm_log` has a scale that a person sets, and systemd's `FONT_SCALE` is set by a person. The compositors (phoc, mutter, KWin) each decide it for their own interface, and each carries its own copy of the same filter. kmscon draws its own text and replaces fbcon, and it already chose "automatic" as its default (#531), so this decision is already its own.
3. **Is "built-in" the right test?** Not on its own, and no compositor uses it as a test of trust. phoc has no such test. mutter and KWin reject a size of zero and a size that is an aspect ratio (KWin also anything under 3 mm). KWin uses "built-in" for something else: how far the eyes are from the screen, so a different target density for a phone, a tablet and a laptop. What keeps a lying size from doing harm is the cap (the screen keeps 360x540 logical pixels), not the connector type. "Built-in" is a cheap guess that the size came from the panel's own driver. It is the maintainer's wording, so it stays the safe default; whether it should be the only case is a question for him.
4. **Recommendation:** keep the logic in kmscon, as a lower bound on the automatic size; keep the filter in one function so that "built-in only" or "any connector with a plausible size" is one line; ask the maintainer which, before a PR. A shared place (a library, the kernel) does not exist today. The kernel could do the same for `drm_log`, later, with the same rule.

## Who knows what

```mermaid
flowchart TB
    subgraph hw["The panel"]
        P["EDID, or the panel driver's own numbers<br/>(width and height in mm)"]
    end
    subgraph kernel["Kernel (DRM)"]
        K["connector display_info.width_mm / height_mm<br/><b>owns the fact</b>: passes it on, does not judge it<br/>(width_cm * 10, no check)"]
        F["fbcon: font by pixel size only<br/>drm_log: scale set by hand, default 1"]
    end
    subgraph early["Early userspace"]
        V["systemd-vconsole-setup:<br/>FONT, FONT_SCALE (100% or 200%) set by hand"]
        H["hostnamed Chassis:<br/>handset, tablet, laptop, desktop"]
    end
    subgraph console["Console program"]
        M["kmscon: automatic font size (#531)<br/>pixels only today<br/><b>owns its font choice</b>"]
    end
    subgraph comp["Compositors"]
        C1["phoc: ceil(dpi/180), cap 360x540, six aspect sizes"]
        C2["mutter: 135 dpi target, same six aspect sizes"]
        C3["KWin: target dpi by device class, under 3 mm invalid"]
    end
    P --> K
    K -- "libdrm mmWidth, mmHeight" --> M
    K -- "same, per output" --> C1 & C2 & C3
    H -. "KWin reads it" .-> C3
    K --> F
    V -. "no size input" .-> F
    M -. "proposal #650: lower bound 16 * scale" .-> M
```

Reading it: the arrow from the kernel is the same for everyone, and each consumer then applies its own filter and its own rule. That is three copies of one filter today, which is the sign that a shared piece is missing, but no library holds it (libdisplay-info can tell a size from an aspect ratio in the EDID; the kernel does not use it).

## The layers, one by one

<details>
<summary>The kernel</summary>

- DRM keeps the size in `drm_display_info` (`width_mm`, `height_mm`). For a monitor it comes from the EDID, as `width_cm * 10` with no check. For a fixed panel without an EDID the driver must set it (the header says so).
- EDID 1.4 lets a zero byte mean "the other byte is an aspect ratio", and libdisplay-info reads it that way. The kernel does not, so sizes such as 16x9 or 160x90 arrive as if they were millimetres.
- fbcon chooses its font with `get_default_font(xres, yres)`: pixels only, with a preference for a bigger font on a high resolution. `fbcon=font:TER16x32` overrides it. `drm_log` (the kernel's boot log on DRM) has an integer `scale` parameter, default 1.
- So the kernel owns the fact, and has no rule from fact to font. A rule there would be new kernel policy; it would help `drm_log` and fbcon users, not kmscon users, because kmscon replaces fbcon.
</details>

<details>
<summary>Early userspace and the init system</summary>

- systemd's `vconsole.conf` has `FONT=` and, since systemd 262, `FONT_SCALE=` (100% or 200%). Both are set by a person or the distribution. Nothing reads the panel.
- hostnamed gives the chassis type (handset, tablet, laptop, desktop, ...), which KWin already uses to choose a target density. On a phone it is the more reliable test of "this is a small screen held close" than the connector type.
</details>

<details>
<summary>Console programs: kmscon</summary>

- kmscon replaces the kernel's text console with its own, on DRM. Its font size is its own: `--font-size`, and `0` for automatic (the default since #531, 10.0.4). The automatic rule today is `min(2 * width / 120, height / 40)`, at least 16 px.
- #30 (2012) did not trust the monitor's size and added `--font-dpi`; #360 removed it because kmscon did not read a DPI. #650 would use the size for the first time, which is why the maintainer asked for a filter.
</details>

<details>
<summary>Compositors</summary>

| | rule | invalid sizes | built-in test |
|---|---|---|---|
| phoc | `ceil(dpi / 180)`, cap so that 360x540 logical pixels remain | six aspect sizes: 16x9, 16x10, 160x90, 160x100, 1600x900, 1600x1000 | none |
| mutter | nearest supported scale to dpi / target; target 135 dpi, 110 dpi over 20 inches | the same six, and zero | for the display name, lid, orientation; not for scale |
| KWin | dpi / target, clamped, cap by minimum logical size; target by device class (laptop 125, tablet 130, phone 135, external 96, TV 30.5) | under 3 mm in either axis | picks the device class, with hostnamed's chassis |

KDE bug 490777 is the case against trusting any connector: an external HDMI screen reported about 0.2 mm, which is not zero. KWin's answer was a plausibility floor, not a connector test.
</details>

<details>
<summary>Why not only "built-in"? What the numbers say</summary>

- A lower bound `max(current rule, 16 * scale)` can only make the font bigger. On a lying external screen the worst case is the cap: at 1920x1080 the cap is 3, so the bound is 48 px (a 40x22 grid). Bad, and still readable and fixable with Ctrl+Minus.
- On a real dense external screen (a 15.6" 4K portable monitor, about 282 dpi) the same rule gives scale 2, a good result that "built-in only" would deny.
- A 14" 1920x1080 laptop (158 dpi) and a 27" 4K monitor (163 dpi) get scale 1 with either test.
- So the choice is between safety against a rare lie and usefulness on a rarer-still dense external screen. It is the maintainer's code to protect, hence the question.
</details>

<details>
<summary>Options weighed</summary>

| option | for | against |
|---|---|---|
| A. Lower bound in kmscon, built-in connectors only (the maintainer's wording; what the topic branch does) | smallest surface; no lie from an external screen can reach it | ignores dense external screens; the connector type is a proxy for the trust, not the trust |
| B. Lower bound in kmscon, any connector with a plausible size (zero, under 3 mm, aspect sizes rejected), same cap | what the compositors do; the cap bounds the harm | a plausible lie gets through |
| C. A, with the device class from hostnamed as well | right target for phone, tablet, laptop | a new dependency (D-Bus) in a console; more than #650 needs |
| D. A shared rule in a library | one copy of the filter | no home for it: libdisplay-info parses EDID and does not set policy; a new library for 20 lines is out of proportion |
| E. In the kernel (fbcon, `drm_log`) | one place for every kernel console | new kernel policy; does not reach kmscon; slow to land |
| F. A configuration value only (`--font-scale`) | no heuristic | does nothing for the first screen on a phone with no keyboard, which was the point |
</details>

## Questions for the maintainer

1. Is a lower bound on the automatic size, from the physical size, the right place in kmscon (rather than, say, a scale option)?
2. Built-in connectors only, or any connector whose size looks plausible, with the 360x540 cap as the limit on harm?
3. With several screens, should the densest built-in screen set the bound (what the topic does), or each screen its own bound (`scaled` mode)?
4. Is it fine to keep the filter and the rule in one small header with its own unit test?

The draft reply that asks these is in `REPLY-DRAFT.md` in this folder.

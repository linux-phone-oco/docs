# Reply on kmscon/kmscon#650: consult on the design first

Posted by the author on 2026-12-03 10:05 UTC: https://github.com/kmscon/kmscon/issues/650#issuecomment-7374716902
It answers kdj0c's comment of 2026-12-02 ("Feel free to send a PR for this", built-in connectors only, known wrong values filtered). The design behind it is `DESIGN.md` in this folder. Below is the text as posted, read back from GitHub.

---

Thanks, that's encouraging. Before I send a PR, I'd like to check the shape with you, because I looked at how others do this and two points are not obvious.

**Where it lives.** The kernel owns the fact (DRM gives every program the connector's `mmWidth`/`mmHeight`, from the EDID or from the panel's driver) but has no rule from size to font: fbcon picks by pixels only, `drm_log` has a `scale` parameter set by hand, and systemd's `FONT_SCALE` is set by hand. Compositors (phoc, mutter, KWin) each decide it for their own UI, with their own copy of the same filter. Since kmscon replaces fbcon and already chooses the size itself in automatic mode, I think this belongs in kmscon, as a lower bound on the automatic size: `max(current rule, 16 * scale)`, with phoc's `scale = ceil(dpi / 180)` capped so that 360x540 logical pixels remain. It can only make the font bigger, and on a 14" 1920x1080 laptop (158 dpi) nothing changes.

**What to trust.** You suggested returning a size only for built-in connectors and filtering known wrong values. Looking at the compositors: none of them uses "built-in" as a test of trust. phoc has no such test; mutter and KWin reject a size of zero or one of the six known aspect-ratio pairs (16x9, 16x10, 160x90, 160x100, 1600x900, 1600x1000), and KWin also anything under 3 mm, after an external HDMI monitor that reported about 0.2 mm (KDE bug 490777). KWin uses built-in for something else: the viewing distance. The 360x540 cap is what limits the harm of a wrong size: on a 1920x1080 screen it is a scale of 3, so 48 px.

So my questions:

1. Is a lower bound on the automatic size the shape you want, rather than a scale option?
2. Should it apply to built-in connectors only (DSI, eDP, LVDS, DPI), as you wrote, or to any connector whose size passes the filter (non-zero, at least 3 mm, not an aspect-ratio pair)? Built-in only is safer; any connector would also help a dense external screen, such as a 15.6" 4K portable monitor (about 282 dpi), and I'm happy with either. I would keep the choice in one function.
3. With several screens, should the densest built-in screen set the bound (my first idea, simple), or each screen its own bound in `scaled` mode?
4. Is a small header with the calculation and its own unit test (`tests/test_panel.c`) fine, or would you rather have it in `terminal.c` or `video.c`?

I have a working branch (tests pass, `meson test` 13 of 13, and the numbers check out against the 1080x1920, 62x110 mm panel in the issue: scale 3, 48 px), and I'll adjust it to your answers before opening the PR.

The full design analysis, with where each fact lives, how phoc, mutter and KWin decide, and the options I weighed, is here: https://github.com/linux-phone-oco/docs/blob/main/upstream/kmscon/kmscon-auto-size-from-physical-size/DESIGN.md

The working branch: https://github.com/grenudi/kmscon/tree/topic/auto-font-size-physical-size

(Prepared with the help of an AI assistant.)


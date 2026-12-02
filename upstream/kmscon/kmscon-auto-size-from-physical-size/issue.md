On phones the automatic font size (`font-size=0`) chooses a font that is too small to read, because it looks at pixels only. Would you take a change that also uses the physical size the DRM connector reports, for built-in panels? I can send the PR.

### What happens now

`terminal_get_auto_font_size()` (src/terminal.c) picks `min(2 * width / 120, height / 40)`, and at least 16 px. Nothing in the calculation depends on how big the screen physically is.

On a Google Pixel 2 (walleye) running mainline Linux, the panel is 1080x1920. Its panel driver (Samsung S6E3FA5, not yet upstream) declares 62 x 110 mm, which reaches userspace as the connector's mmWidth/mmHeight. That is about 443 dpi:

- now: `min(2*1080/120, 1920/40)` = 18 px, which gives a grid of 120 x 106 cells. A row is about 1.0 mm tall, and it cannot be read without a magnifier.
- with the rule below: 48 px (24x48 cells), a grid of 45 x 40. A row is about 2.75 mm tall, roughly what phone UIs use.

Ctrl+Plus fixes it by hand, but a console on a phone often has no keyboard, and the first screen should already be readable.

### The rule

Phosh's compositor already does this, and Mobian and postmarketOS use it on many phones: `phoc_utils_compute_scale()` in phoc's `src/utils.c`.

- `dpi = height_px * 25.4 / height_mm`
- `scale = ceil(dpi / 180)`, at least 1, and capped so the screen still has at least 360 x 540 logical pixels.
- The physical size is ignored when it is really an aspect ratio, as some vendors report (16x9, 16x10, 160x90, 160x100, 1600x900, 1600x1000).

For kmscon this could be a lower bound on the automatic size, and the current rule stays as it is:

```
font_height = max(current_rule, 16 * scale)
```

Taking the maximum means it only ever makes the font bigger, and only when the screen is dense. A 14" 1920x1080 laptop is about 158 dpi, so its scale is 1, its lower bound is 16 px, and nothing changes (the current rule gives 27 px). The same holds for 4K desktop monitors and 13"-14" high-resolution laptops: the current rule already gives more than `16 * scale` there. In practice it changes phones and other small panels.

### Not trusting bad sizes

I saw the 2012 discussion in #30 about not trusting the sizes monitors report. #360 removed `--font-dpi` because kmscon did not read a DPI from the monitor. To stay safe, the lower bound could apply only when:

- the connector is built in (`DRM_MODE_CONNECTOR_DSI`, `eDP`, `LVDS`, `DPI`), where the size comes from the panel driver or the panel's own EDID;
- the size is non-zero and is not one of the aspect-ratio values above.

Otherwise the current pixel rule stays as it is. Since `scaled` is now the default multi-monitor mode, the lower bound could be computed per display, from that display's own mode and size. With per-screen rotation, dpi would be taken from the panel's native mode and size, which do not change when rotated.

### Questions

1. Is this direction welcome? Or would you prefer a different shape, such as an option to turn it on, or the bound applied to every connector type?
2. Would you take it as a small PR to `terminal_get_auto_font_size()` and the DRM display code (to pass mm_width/mm_height through), with a unit test for the size calculation?

This was researched and drafted with help from an AI assistant. I checked the numbers against the panel driver's source; I have not yet read them back from the running connector with modetest.

# A readable console on any device: where its scale is chosen (2026-12-01)

The material behind research rows `console-readable-inside`, `console-readable-landscape` and the hand-over
`console-readable-on-any-device-how-it-stands`, and decision `2026-12-01-console-scale-from-the-panels-own-size-at-boot`.
Question (the author, session log 2026-12-01-author-asks-console-scale-from-device-data): where and how is the text
console's scale chosen from the device's own data, so one composition serves every device.

## Inside: what we already carry (read from main, 2026-12-01)

| what | where | what it says |
|---|---|---|
| panel size | linux `topic/walleye-panel-s6e3fa5` (v7.3-1-gdb21bdf17c85), `drivers/gpu/drm/panel/panel-samsung-s6e3fa5.c` | mode 1080x1920, `.width_mm = 62, .height_mm = 110`, copied into `connector->display_info` |
| how it reaches userspace | `drivers/gpu/drm/drm_fb_helper.c` (same tree) | the first connected connector's `width_mm/height_mm` become fbdev `var.width/var.height`; DRM's GETCONNECTOR gives `mmWidth/mmHeight` (modetest -c prints them) |
| density | from the two above | 1920 px / 110 mm = 17.45 px/mm = 443 dpi |
| the console today | docs research walleye-display-defconfig-glass-witnessed | the author saw 135x120 cells on the glass: the kernel's 8x16 font, a row 110/120 = 0.92 mm |
| the lab's font | google-walleye-lab `parts/lab/console-font.toml`, procedures/steps/src/touch_guided.rs `font_command` | kbd + font-terminus, `setfont -C /dev/tty1 ter-v32n` (16x32): a row 1.83 mm; run 21 (#1714) never read whether it applied |
| osfact's device data | lab-tools `osfact/schema/declaration.schema.json`, `parts/`, walleye `device.toml`, `parts/` | nothing about the display: identity, layer, boot, install; parts carry kernel config, packages, files, services |
| the composed base | docs decision 2026-12-01-bringup-on-the-composed-base | the root says what it composes (`/usr/share/osfact/composition`); a commons part rides every device's root |
| the kernel's own pick | linux v7.3 `lib/fonts/fonts.c` `get_default_font` | pixels only (prefers a bigger font past ~20000 cells); built-in fonts end at TER16x32; fbcon takes fonts up to 64x128 since Samuel Thibault's patch (Helge Deller, 2024) and KD_FONT_OP_SET_TALL (6.2) |

## Outside: who scales from the panel's physical size, and how

| who | what it does | take / add / does not fit |
|---|---|---|
| phoc (Phosh's compositor; Mobian, pmOS Phosh) `src/utils.c` `phoc_utils_compute_scale`, main 2026-11-27 | scale = ceil(dpi / 180), dpi from the output's physical height; never below 1, capped so the logical screen stays >= 360x540, fractional steps only from that cap; physical sizes that are aspect ratios (16x9, 160x90...) are ignored | **take the rule**: the phone ecosystem's own answer; walleye: 443/180 -> 3, cap min(1920/540, 1080/360) = 3 -> scale 3 |
| KWin / Plasma Mobile | computes a default output scale from physical size the same way (not read in source here) | same pattern, not needed beyond phoc |
| LVGL DRM / fbdev drivers (buffybox: unl0kr, buffyboard, f0rmz; pmOS) | `lv_display_set_dpi(hor_res * 25.4 / mmWidth)` from the connector, or from fbdev `var.width`; `--dpi` overrides | precedent that pmOS's console-side tools read DPI from DRM at start; buffyboard leaves the tty's font to fbcon |
| postmarketOS deviceinfo | `deviceinfo_screen_width/height` in pixels only; no DPI or console font variable | does not fit: no physical size, and a per-device value by hand |
| kmscon 10.1.2 (github.com/kmscon/kmscon, 460e9fa), Fedora 45's console since Oct 2026 | `font-size=0` (default since 10.0.4) picks `min(2*width/120, height/40)`, at least 16 px: pixels only. `--font-dpi` was removed (#360). Per-screen rotation (10.1.0). Alpine edge: `kmscon` 10.0.0 in **testing** | where the console is going; its auto size gives 18 px on walleye (2*1080/120) = 1.0 mm: worse than fbcon 16x32. Add later: its auto size from connector mm (an upstream proposal, the author's word first) |
| drm_log (`DRM_CLIENT_LOG`, Jocelyn Falempe, 2024) | `drm_log.scale=N` integer scale of the kernel log client | log only, not a tty; a hand value |
| systemd-vconsole-setup, Debian console-setup, Arch | a font named by hand (`FONT=ter-v32n`), no DPI; NixOS dropped `hardware.video.hidpi` | does not fit |
| kbd 2.10 (Alpine main) `setfont -d` | doubles a font in both directions (12x24 -> 24x48, 16x32 -> 32x64) | **take**: every cell size 16 x scale from Terminus alone |
| font-terminus 4.49 (Alpine main) | ter-v12..ter-v32 (heights 12-32) | **take** |
| font-spleen 2.3.0 (Alpine community) | 32x64 among others | not needed: ter-v32n doubled is 32x64 |
| libdrm-tests (Alpine main) | `/usr/bin/modetest`, `-c` prints each connector's size in mm | **take** for the check, independent of the step it checks |

## The arithmetic

A console row is one font cell. Row height in mm = panel side in mm / rows (no pixels needed).

| walleye 62x110 mm, 1080x1920 | cell | rows x cols | row height |
|---|---|---|---|
| kernel default | 8x16 | 120 x 135 | 0.92 mm |
| lab part today | 16x32 | 60 x 67 | 1.83 mm |
| phoc's scale 3 x 16 px | 24x48 (ter-v24n, setfont -d) | 40 x 45 | 2.75 mm |
| scale 4 | 32x64 (ter-v32n -d) | 30 x 33 | 3.67 mm |

Threshold the check states: **2.2 mm**. phoc's rule keeps a logical pixel at no more than 1/180 in, so a 16 px cell
is at least 16/180 in = 2.26 mm wherever the cap does not bind. Android's 16 sp body text, 16/160 in = 2.54 mm, is
the same order; Material's comfortable reading sizes on a phone sit there.

## Vectors weighed

1. **Kernel command line** (`fbcon=font:TER16x32`, chosen by osfact per device): static, largest built-in 32 px =
   1.83 mm on walleye; a value by hand. Rejected.
2. **fbcon/kernel picks by mm** (`get_default_font` given width_mm, larger built-in fonts or integer scaling): the
   right place in principle, but upstream work in a console the ecosystem is leaving (Fedora 45 -> kmscon), no font
   above 32 px built in, and nothing upstream without the author's word. Rejected now.
3. **Device tree** (`width-mm`/`height-mm` of panel-common): the driver's input; walleye's driver already reports
   its size. Read by userspace it duplicates DRM. Kept only as the fix for a device whose panel reports 0x0.
4. **osfact at composition** (a device part declares mm, osfact writes `/etc/conf.d/consolefont`): not dynamic (a
   variant panel, an external display), duplicates the driver, per-device hand data. Rejected; osfact's role is to
   carry the commons part.
5. **A console step reading DRM at boot** (chosen): reads the connected connector's mm and mode, applies phoc's
   rule, sets ter-vH (doubled when H > 32) on every VT with kbd's setfont. The device gives only what its kernel
   already reports. A commons osfact part `console/readable` carries kbd, font-terminus and the step for every
   distribution; later, the same rule proposed to kmscon's auto size, and the part moves to kmscon.

Cost: the step is a small Rust command (one ioctl read, one formula, one exec) in lab-tools, ~3 agent-hours with
host tests; the part ~1 hour; walleye's proof one composed run.

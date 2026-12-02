# Send notes: kmscon, automatic font size from the panel's physical size

This is a proposal to kmscon (github.com/kmscon/kmscon) that its automatic font size use the DRM connector's physical size, by phoc's rule. It goes as an issue first, with an offer of a PR.
- Docs backlog row: kmscon-auto-size-from-physical-size.
- Decision: 2026-12-01-console-scale-from-the-panels-own-size-at-boot.
- The author's go, 2026-12-01: session log 2026-12-01-author-says-propose-kmscon-auto-size.

The author reads `issue.md` and posts it himself, or tells the Top Coordinator to post it. No agent posts it before that word.

## How kmscon takes contributions (read 2026-12-01)

- There is no CONTRIBUTING file; `.github/` holds only workflows. Outside contributors open both issues and PRs directly: #509 `scaled` (a PR from a newcomer, reworked by the maintainer), #647, #646.
- The maintainer is kdj0c (Jocelyn Falempe), who reviews and merges. He also wrote the kernel's drm_log.
- **#30 (2012).** The first author intended to read DPI from the monitor. He backed off after mjg59's post on unreliable EDID sizes, and added `--font-dpi`. The issue answers this by trusting only built-in connectors.
- **#360 (2026-04).** It removed `--font-dpi`, since "it's only a multiplier, kmscon doesn't read DPI from the monitor".
- **#531.** Auto became the default size (10.0.4).
- **#509 / #533.** `scaled` became the default multi-monitor mode.
- **#485.** The 8x16 font gained scaling "for high DPI displays".
- No existing issue or PR asks for physical size, HiDPI or phones. Searched: dpi, hidpi, phone, physical, mobile, scale, font size.
- **Code at 460e9fa.** `src/terminal.c:560` `terminal_get_auto_font_size()` uses pixels only. `src/video/drm_shared.c` `bind_display()` already holds the `drmModeConnector` (mmWidth/mmHeight, connector_type). Unit tests live in `tests/test_*.c`.

## The numbers in the issue, and where each comes from

| Number | Source |
|---|---|
| 1080x1920, 62 x 110 mm | the s6e3fa5 panel driver on linux `topic/walleye-panel-s6e3fa5` (research console-readable-inside) |
| 443 dpi | 1920 * 25.4 / 110 |
| 18 px now, 120 x 106 cells, row 1.03 mm | kmscon's rule, `min(2*1080/120, 1920/40)` = 18; 1080/9 = 120 and 1920/18 = 106; 18 / 17.45 px per mm |
| scale 3, 48 px, 45 x 40 cells, row 2.75 mm | phoc's rule: `ceil(443/180)` = 3; the cap is `floor(min(1080/360, 1920/540))` = 3 |
| phoc's rule and constants | phoc main 51808950 (2026-11-27), `src/utils.c`: `phoc_utils_compute_scale`, `MIN_WIDTH 360`, `MIN_HEIGHT 540`, `MAX_DPI_TARGET 180`, `phys_size_is_aspect_ratio` |
| 14" 1920x1080 laptop unchanged | 309 x 174 mm: 158 dpi gives scale 1 and a bound of 16 px; the current rule gives `min(32, 27)` = 27 |

**Posted 2026-12-02 08:41 UTC by the author: kmscon/kmscon#650.**

His posted text is `issue.md`, corrected in two lines:
- The panel driver (S6E3FA5) is named as not yet upstream.
- The numbers were checked against the driver's source, not yet read back from the running connector with `modetest -c`.

When walleye reads `modetest -c`, that measurement can go into a comment on the issue.

## The command (the author's, from the docs clone at main)

**Dry run.** This opens github.com in his browser with the title and body filled in. Nothing is posted until he presses Submit:

```
gh issue create --repo kmscon/kmscon --title "Automatic font size: use the panel's physical size on high-DPI built-in displays" --body-file upstream/kmscon/kmscon-auto-size-from-physical-size/issue.md --web
```

**Post.** The same command without `--web`. It prints the issue URL:

```
gh issue create --repo kmscon/kmscon --title "Automatic font size: use the panel's physical size on high-DPI built-in displays" --body-file upstream/kmscon/kmscon-auto-size-from-physical-size/issue.md
```

gh is logged in as grenudi (the author's public GitHub identity). gh 2.104 has no `--dry-run` for issues, which is why `--web` serves as the dry run.

## After it is posted

1. Record it with `ikb upstream-state --id kmscon-auto-size-from-physical-size --state sent --sent-on DATE --forwarded https://github.com/kmscon/kmscon/issues/N`.
2. Set `issue = N` in its `upstream/lore-watch.toml` entry. The daily watch then reads its comments.
3. If the maintainer says yes, the PR comes next. It goes on a branch of our kmscon fork (`rhizoid` fork, which needs the author's go for a first fork) and contains:
   - the bound in `terminal_get_auto_font_size()`;
   - mm and connector type passed up from `bind_display()`;
   - a test in `tests/` for the size calculation (walleye, a 14" laptop, 0 mm, 16x9 mm).

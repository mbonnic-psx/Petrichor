# Petrichor

*Rain on dry ground.*

An Obsidian theme built from overcast light, wet glass, and lightning you see
before you hear. Dark and light, both authored in full.

Petrichor sells a feeling but it is judged on readability. It is built for
four-hour writing sessions, not for screenshots — where atmosphere and
legibility conflict, legibility wins. Body text holds better than 9:1 contrast
in both modes, and every accent colour was measured rather than eyeballed.

![Petrichor — a note in reading mode, dark, with the rain overlay on](screenshot.png)

![Code, tables, links and tags — near-monochrome syntax highlighting, yellow reserved for what you can click](screenshot-code-table.png)

## Install

**From Obsidian** — Settings → Appearance → Themes → Manage, then search for
Petrichor. *(Not yet listed in the community browser.)*

**Manually** — download `theme.css` and `manifest.json` from the
[latest release](https://github.com/mbonnic-psx/Petrichor/releases)
into `YourVault/.obsidian/themes/Petrichor/`, then select Petrichor under
Settings → Appearance.

## Three tiers

Each layer sits on the one below it and can be removed without touching it.

**Base** — the palette, mapped through Obsidian's own CSS variables. Always on.
Ships alone as a complete theme; delete everything else and nothing breaks.

**Texture** — static atmosphere. A faint wash over the workspace, callouts
restyled as weather advisories, a downpour streak down the margin of quotes,
softened shadows on anything that floats. No animation, no runtime cost.

**Motion** — animated rainfall and irregular lightning. **Off by default.**

## Rain

Rain is opt-in and the theme never switches it on by itself. Everything in the
motion tier is gated behind a `petrichor-rain` class on `<body>`, and a single
switch drives both effects — turning on the rain brings the lightning with it.

**The switch.** Install
[Style Settings](https://github.com/mgmeyers/obsidian-style-settings), then
Settings → Style Settings → Petrichor → *Rain*. It persists across reloads and
registers an Obsidian command, so you can bind a hotkey under Settings →
Hotkeys and call the weather off mid-paragraph.

The plugin is not a dependency. Without it no settings block is read, no class
is ever set, and the theme is exactly what it is with it — complete, and dry by
default. What the plugin adds is the switch, not the theme.

**Without the plugin** you can still try the rain for the current session. Open
the developer console (`Ctrl+Shift+I`, or `Cmd+Opt+I` on macOS) and run:

```js
document.body.classList.add('petrichor-rain')
```

That clears on the next reload, and it is the only route available: Obsidian
themes are CSS-only, and CSS cannot put a class on `<body>` by itself. A
persistent switch needs the plugin.

**Reduced motion is respected completely.** With `prefers-reduced-motion` set,
the rain is never painted at all — not merely paused. Frozen streaks pinned
across an editor would be worse than no rain, and ambient rainfall is exactly
the kind of drifting motion that triggers vestibular symptoms.

One consequence worth knowing in advance: if you have reduced motion enabled,
the toggle will appear to do nothing at all. That is the feature working, not a
broken switch.

## Palette

| | Token | Role |
|---|---|---|
| ⬛ `#12151b` | `--ptr-abyss` | deepest background, sidebars |
| ⬛ `#1b2029` | `--ptr-slate` | primary editor background |
| ⬛ `#252c37` | `--ptr-overcast` | panels, modals, code blocks |
| ⬛ `#3a4553` | `--ptr-drizzle` | borders, dividers, inactive UI |
| ⬜ `#a8b3c1` | `--ptr-mist` | muted and secondary text |
| ⬜ `#dce3ec` | `--ptr-pane` | normal text |
| 🟨 `#ffd97a` | `--ptr-strike` | lightning accent — interactive only |
| 🟩 `#6fb3a8` | `--ptr-verdigris` | secondary accent — tags, internal links |

Light mode is a separate palette rather than an inversion, with both accents
re-cut darker so they stay legible against a pale ground.

`--ptr-strike` is the signature and it marks things you can click, nothing
else. Internal links and tags take verdigris instead — partly a look, partly
arithmetic: a link-heavy note in yellow would swamp the screen.

Syntax highlighting is deliberately near-monochrome. Two accents will not carry
a conventional seven-colour scheme, and inventing five more hues would break
the palette to serve a minority of notes.

## Building

`theme.css` is generated. Edit the matching file in `src/` and rebuild — never
edit `theme.css` directly, the next build erases it.

```bash
./src/build.sh
```

The numeric filename prefixes are the cascade order. To deploy into a test
vault automatically, set `PETRICHOR_VAULT` or put the vault path on the first
line of a `.vault-path` file at the repo root.

Use a throwaway vault, never a real one — a theme mid-edit can make the UI
temporarily unusable.

## License

[MIT](LICENSE) © 2026 Matthew Bonnichsen

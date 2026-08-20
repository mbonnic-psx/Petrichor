# CLAUDE.md

Context for Claude Code working in this repository. Read this before making changes.

## Project

**Petrichor** — an Obsidian theme built from overcast light, wet glass, and lightning you see before you hear.

Repo: `obsidian-petrichor` · Tagline: *Rain on dry ground.*

The theme sells a feeling, but it is judged on readability. It is built for four-hour writing sessions, not for screenshots. **If a change makes body text harder to read, it is wrong regardless of how good it looks.** When atmosphere and legibility conflict, legibility wins every time.

## Repository layout

```
.
├── theme.css            # GENERATED — do not hand-edit
├── manifest.json        # name, version, minAppVersion, author, authorUrl
├── versions.json        # version → minAppVersion map
├── README.md
├── LICENSE
├── screenshot.png       # 1000×600+, primary marketing asset
└── src/
    ├── 00-tokens.css          # palette + spacing/radius variables ONLY
    ├── 01-base.css            # Obsidian variable overrides
    ├── 02-texture.css         # static rain texture, callouts, blockquotes
    ├── 03-motion.css          # animated rain + lightning (opt-in)
    ├── 04-style-settings.css  # @settings block — metadata, NOT a tier
    └── build.sh               # concatenates src/*.css → theme.css
```

`theme.css` is a build artifact. Edit the matching file in `src/`, then run `./src/build.sh`. Never edit `theme.css` directly — the next build will silently erase the change.

## Palette

Defined once in `src/00-tokens.css`. Every other file references these variables. **A raw hex value anywhere outside `00-tokens.css` is a bug.**

| Token | Hex | Role |
|---|---|---|
| `--ptr-abyss` | `#12151b` | deepest background, sidebars |
| `--ptr-slate` | `#1b2029` | primary editor background |
| `--ptr-overcast` | `#252c37` | panels, modals, code blocks |
| `--ptr-drizzle` | `#3a4553` | borders, dividers, inactive UI |
| `--ptr-mist` | `#a8b3c1` | muted and secondary text |
| `--ptr-pane` | `#dce3ec` | normal text — daylight through a rained-on window |
| `--ptr-strike` | `#ffd97a` | lightning accent — links, active states |
| `--ptr-verdigris` | `#6fb3a8` | secondary accent — tags, internal links |

`--ptr-strike` is the signature. It marks things you can click and nothing else. If more than roughly 5% of a screenshot is yellow, pull it back.

## Architecture: three tiers

Each tier layers on the previous one and can be disabled independently.

1. **Base** (`01-base.css`) — recolor via Obsidian's own CSS variables. Always on. Ships alone as a complete, usable theme.
2. **Texture** (`02-texture.css`) — static effects only: faint vertical gradient on the workspace, callouts styled as weather advisories, blockquotes with a downpour-streak left border, softened modal shadows. No animation, no runtime cost.
3. **Motion** (`03-motion.css`) — animated rainfall overlay and irregular lightning flashes. **Off by default.** Gated behind `body.petrichor-rain`, which the user opts into via the Style Settings toggle declared in `04-style-settings.css`. That is the only persistent route — CSS cannot set a class on `<body>`, so without the plugin the class can only be applied from the devtools console, and it clears on reload.

If a change to tier 2 or 3 requires touching tier 1, stop and reconsider — the tiers are supposed to be additive.

`04-style-settings.css` is not a fourth tier. It paints nothing and overrides nothing; it is the `@settings` comment block the Style Settings plugin parses to build the rain toggle. Delete it and the theme renders identically — only the switch disappears. It is not a dependency either: without the plugin no block is read, no class is set, and the theme is complete on its own.

## Hard rules

- **Overlays must set `pointer-events: none;`** — a full-workspace `::before` without it makes the entire app unclickable. This is the single most likely way to ship a broken release.
- **Respect `prefers-reduced-motion`.** Every animation in `03-motion.css` lives inside `@media (prefers-reduced-motion: no-preference)`. Ambient rainfall is exactly the kind of motion that triggers vestibular issues.
- **Prefer variable overrides to class selectors.** `--background-primary` survives Obsidian updates; `.cm-s-obsidian .markdown-preview-view` does not. Reach for a direct class selector only when no variable exists, and leave a comment explaining why.
- **Never animate `top`, `left`, `width`, or `height`.** Use `transform` and `opacity` so the compositor handles it. Rain is a `translateY` loop on a repeating gradient.
- **Lightning must be irregular.** Randomized delays and uneven timing. A metronome flash reads as a broken monitor, not weather.
- **No JavaScript.** Obsidian themes are CSS-only. Behavior belongs in a plugin.
- **No external assets.** No web fonts, no remote images, no CDN links. Themes must work offline and are reviewed for it.
- **Light mode is not optional.** `.theme-light` becomes overcast daylight: pale grey-blue, low contrast, same two accents. It must never be left unstyled.

## Development loop

```bash
# symlink the repo into a test vault
ln -s "$PWD" /path/to/TestVault/.obsidian/themes/Petrichor

# after editing anything in src/
./src/build.sh
```

Then in Obsidian: **Settings → Appearance → Themes**, or `Ctrl/Cmd+P → "Reload app without saving"` if changes don't pick up.

Use a **throwaway test vault**, never a real one. A theme mid-edit can make the UI temporarily unusable.

## Review checklist

Check every visual change against all of these before committing:

- [ ] A note over ~2000 words, read end to end in reading mode
- [ ] Editing mode with live preview on
- [ ] Headings h1–h6 — the scale should still feel like a scale
- [ ] Tables, callouts, code blocks, and inline code
- [ ] Graph view — accents are easy to lose against dark backgrounds
- [ ] Search results, quick switcher, and command palette
- [ ] Light mode, same passes
- [ ] Motion tier both on and off, and with reduced-motion forced on

## Commit conventions

- Present tense, lowercase, scoped: `base: soften h1 weight`, `motion: fix lightning timing`, `tokens: warm the mist grey`
- One visual concern per commit — palette and layout changes stay separate so regressions can be bisected
- Bump `manifest.json` and `versions.json` in the same commit, never separately

## Releasing

Community theme distribution expects `theme.css` and `manifest.json` at the repository root on the default branch, plus a tagged GitHub release matching the manifest version. Listing in the community browser requires a PR to `obsidianmd/obsidian-releases`.

Obsidian theme manifests are leaner than plugin manifests — there is no description field, so the GitHub repo description and `screenshot.png` carry all the marketing. Shoot the screenshot on a note containing headings, a callout, a code block, and a table; that is what people scan for.

**Verify the current requirements against Obsidian's developer docs before submitting.** The review checklist changes and this section may be stale.

## Out of scope

Do not add these unless asked:

- Style Settings knobs beyond the rain toggle — the `@settings` block itself ships in `04-style-settings.css`, but a rain-intensity slider and a lightning toggle separate from rain were both weighed and deliberately left out. Lightning stays fused to rain: splitting the class was free before 1.0 and is breaking after.
- Alternate color variants beyond dark/light
- Custom or bundled fonts
- Anything that requires a plugin to be installed in order to look correct
- Snippets that belong in a user's vault rather than in the theme

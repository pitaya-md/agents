---
name: pitaya-themes
description: Pitaya themes, a manifest and two stylesheets. Use when creating, changing, testing, or publishing a theme or its options, fonts, and icons.
---

# Pitaya themes

A theme is a folder with `pitaya.json`, `light.css` and `dark.css`. The `pitaya` command makes it and checks it:

```sh
pitaya create warm-notes --theme
cd warm-notes
pitaya check
pitaya dev --vault ~/Notes
```

If `pitaya` is missing, run `npm install -g @pitaya.md/cli`. `dev` copies the theme to the vault again on every change, and Pitaya reloads it. It does not end by itself: use `--once` to copy and exit, and `--clean` to remove the copy. Ask which vault to use. The person turns the theme on in Settings, on the Appearance page.

## Manifest

```json
{
	"id": "warm-notes",
	"name": "warm-notes",
	"displayName": "Warm Notes",
	"description": "Warm paper by day, embers by night.",
	"author": "Your Name",
	"version": "0.1.0",
	"requires": "0.1.0",
	"colorschemes": { "light": "light.css", "dark": "dark.css" }
}
```

`name` is the same as `id`: lowercase letters, digits and hyphens. Both stylesheets are required. Versions are `MAJOR.MINOR.PATCH`, without a suffix.

## Stylesheets

Put everything under the class of the theme and the scheme:

```css
body.theme-warm-notes-light {
	color-scheme: light;
	--bg-primary: #fbfaf6;
	--bg-secondary: #f2efe8;
	--text-primary: #2a2621;
	--text-muted: #756d62;
	--accent: #b84f35;
	--border: #ded7ca;
}
```

`dark.css` has the same variables under `body.theme-warm-notes-dark`.

1. Use variables first. All of them are in [references/variables.md](references/variables.md).
2. Use the selectors of [references/selectors.md](references/selectors.md) only for what no variable changes. Pitaya is not a browser: it knows those selectors, and other rules have no effect.
3. For switches and colors that people can adjust, and for fonts, icons and pictures, read [references/options-and-files.md](references/options-and-files.md).

Rules that hold everywhere:

- Text needs a contrast of 4.5 to 1 with its background, and the line that shows the keyboard 3 to 1. Compute it, in both schemes, also for muted text and for text on the accent.
- No `@import`, no addresses on the internet, no `!important` against what the person chose. `filter`, `backdrop-filter` and animations have no effect.
- A stylesheet over 200 KB fails the check, and one over 50 KB warns.

You cannot see the result from a terminal. Say what to look at: a note while writing and while reading, the command palette, a menu, the settings, and both schemes.

## Publish

Only when the person asks, because it makes a public release:

1. The project is the root of a public repository on GitHub, with everything committed and the `release.yml` that `create` wrote.
2. `pitaya check --strict` passes.
3. `pitaya publish` the first time, then `pitaya publish patch`, `minor` or `major`. It asks before it pushes: let the person answer, and do not pass `--yes` for them.

The first time it also opens a request in the Marketplace. `pitaya status` shows what the Marketplace has.

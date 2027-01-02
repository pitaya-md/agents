# Options, fonts, icons and pictures

## Options

People change them in Settings, on the Appearance page. List them in `pitaya.json`:

```json
{
	"options": [
		{ "id": "wide-rows", "type": "toggle", "name": "Wide rows", "group": "Sidebar" },
		{
			"id": "headings", "type": "select", "name": "Headings", "default": "plain",
			"choices": [
				{ "value": "plain", "name": "Plain" },
				{ "value": "colorful", "name": "Colorful" }
			]
		},
		{ "id": "surface", "type": "color", "name": "Surface", "default": { "light": "#ffffff", "dark": "#1e1e2e" } },
		{ "id": "radius", "type": "number", "name": "Corner radius", "default": 6, "min": 0, "max": 20, "step": 1, "unit": "px" }
	]
}
```

`id` and the `value` of a choice have lowercase letters, digits and hyphens. `unit` is `px`, `em`, `rem` or `%`. `description` and `group` are optional. Pitaya puts them on `body`:

| Type | On `body` |
| --- | --- |
| `toggle` | The class `option-wide-rows` while it is on |
| `select` | The class of the choice, such as `option-headings-colorful` |
| `color`, `number` | The variable `--option-surface`, and the class `option-surface` while the person has a value of their own |

```css
body.theme-warm-notes-light {
	--bg-primary: var(--option-surface, #ffffff);
}

body.theme-warm-notes-light.option-wide-rows .file-tree-item {
	border-radius: var(--option-radius, 6px);
}
```

Keep the `id` of an option in later versions, or people lose what they chose.

## Files

Paths start at the folder of the stylesheet and stay inside the theme. Addresses on the internet and `data:` do not work. Every file needs a name of its own, also across folders, because a release has no folders. Check that the license of each file allows publishing it.

**Fonts** are `.ttf` or `.otf`, never WOFF, with all letters and digits. Declare each with `@font-face`, always with a bold one, and end the list with a generic family:

```css
@font-face {
	font-family: "Warm";
	src: url("fonts/warm-bold.ttf");
	font-weight: 700;
}

body.theme-warm-notes-light {
	--font-ui: "Warm", system-ui, sans-serif;
}
```

**Icons** are `.svg` up to 64 KB, drawn in one color, without text, filters or masks. Each place has a variable: `--task-checkbox-icon`, `--task-checkbox-checked-icon`, `--list-bullet-icon`, `--callout-<type>-icon`, `--file-tree-folder-icon`, `--file-tree-folder-open-icon`, `--file-tree-file-icon`, `--tree-arrow-icon`, `--tree-arrow-open-icon`. The value is `url("icons/done.svg")`, or an icon that Pitaya has, by its Lucide name: `lucide-star`.

**Pictures** are PNG, JPEG, WebP or SVG, up to 8,192 pixels a side. They go behind `.app-shell`, `.app-sidebar`, `.app-main` or `.markdown-surface`, with the size `cover`, `contain` or `100% 100%`:

```css
body.theme-warm-notes-dark .app-shell {
	background: #1b1a20 url("images/dusk.jpg") center / cover no-repeat;
}
```

Pitaya lays the background color over the picture as much as reading needs, so choose a dark picture for the dark scheme and a light one for the light scheme.

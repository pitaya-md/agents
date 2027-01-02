# Selectors of a theme

Put the class of the theme before each: `body.theme-warm-notes-light .callout`. Use `body[data-theme-scheme="dark"]` for a rule that follows the scheme.

## Notes

| Selector | What it is |
| --- | --- |
| `.markdown-surface` | The text of a note, while writing and while reading |
| `.markdown-surface h1` to `h6`, `a`, `blockquote`, `pre`, `li`, `tbody tr`, `hr` | Parts of it. `ul`, `ol` and `li` take text, background and space above, not borders or corners |
| `.markdown-tag`, `.cm-tag` | A tag while reading, and while writing |
| `.task-checkbox` | The box of a task, with `data-state="checked"` or `"unchecked"` |
| `.callout`, `.callout-title` | A callout: background, corners, inner space, and a border on the left |
| `.note-embed` | Another note inside this one |
| `.note-header-title` | The title above the note |
| `.note-properties-card`, `.note-property-name`, `.note-property-value`, `.note-property-tag-chip` | The properties |

## Controls

| Selector | What it is |
| --- | --- |
| `[data-slot="button"]` | Every button, with `data-variant` `default`, `secondary`, `outline`, `ghost` or `destructive` |
| `.icon-button` | A button with only an icon |
| `[data-slot="input"]` | A field |
| `[data-slot="switch"]`, `[data-slot="switch-thumb"]` | A switch, with `data-state` |
| `[data-slot="slider-track"]`, `[data-slot="slider-range"]`, `[data-slot="slider-thumb"]` | A slider |
| `[data-slot="command-item"]`, `.search-result` | A row of results, with `aria-selected` |

## Window

`.app-shell`, `.app-titlebar`, `.app-content`, `.app-sidebar`, `.app-ribbon`, `.app-right-sidebar`, `.app-main`, `.tab-bar`, `.tab-trigger`, `.statusbar-item`, `.file-tree-item` (with `data-kind="file"` or `"folder"`, and `.active` for the open file), `.settings-window`, `.settings-sidebar`, `.settings-section`.

A theme cannot hide or resize the window, the sidebar or the settings, so that people can always choose another theme. In the settings, a background or text color without a contrast of 3 to 1 has no effect.

## Popups

`[data-popup-surface]`, `[data-command-surface]`, `[data-slot="dialog-content"]`, `[data-slot="popover-content"]`, `[data-slot="alert-dialog-content"]`, `[data-slot="dropdown-menu-content"]`, `[data-slot="context-menu-content"]`, `[data-slot="select-content"]`.

On macOS and Windows the last four are menus and alerts of the system, and a theme does not change them.

## States

`:hover` works on links, tags, table rows, `.task-checkbox`, `.note-embed`, `.note-property-name`, `.note-property-value`, switches, sliders, fields, buttons, `.tab-trigger`, `.file-tree-item` and rows of results. Fields, buttons, tabs, files and results also take `:focus`; all of those but fields take `:active`.

## Backgrounds

- `linear-gradient` between two colors works on these selectors. `blockquote`, `pre` and `.callout` take only `to right` or `to left`.
- Radial, conic and repeating gradients, and several backgrounds, have no effect.
- Pictures work only on `.app-shell`, `.app-sidebar`, `.app-main` and `.markdown-surface`.

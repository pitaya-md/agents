# Variables of a theme

Set them under `body.theme-<id>-light` and `body.theme-<id>-dark`. What you leave out keeps the value of Pitaya.

## App Surfaces

`--bg-primary`, `--bg-secondary`, `--bg-tertiary`, `--bg-elevated`, `--bg-hover`, `--bg-active`, `--bg-selected`, `--bg-code`, `--bg-tag`, `--background`, `--foreground`, `--card`, `--card-foreground`, `--popover`, `--popover-foreground`

## Text, Accent, Links, and Borders

`--text-primary`, `--text-secondary`, `--text-muted`, `--text-disabled`, `--text-placeholder`, `--text-on-accent`, `--accent`, `--accent-hover`, `--accent-active`, `--accent-subtle`, `--accent-border`, `--accent-text`, `--brand`, `--brand-hover`, `--brand-active`, `--brand-subtle`, `--brand-border`, `--brand-text`, `--link`, `--link-hover`, `--link-broken`, `--border`, `--border-subtle`, `--border-strong`, `--border-focus`, `--ring`

## Typography

`--font-ui`, `--font-editor`, `--font-mono`, `--ui-font-size`, `--ui-font-weight`, `--ui-line-height`, `--editor-font-size`, `--editor-font-weight`, `--editor-line-height`, `--editor-paragraph-spacing`

## Icons

`--task-checkbox-icon`, `--task-checkbox-checked-icon`, `--list-bullet-icon`, `--callout-<type>-icon`, `--file-tree-folder-icon`, `--file-tree-folder-open-icon`, `--file-tree-file-icon`, `--tree-arrow-icon`, `--tree-arrow-open-icon`

## Components and Chrome

`--btn-primary-bg`, `--btn-primary-text`, `--btn-primary-hover`, `--input-bg`, `--input-border`, `--input-focus-ring`, `--menu-bg`, `--menu-border`, `--menu-shadow`, `--menu-hover`, `--modal-bg`, `--modal-border`, `--modal-shadow`, `--tooltip-bg`, `--tooltip-text`, `--sidebar-bg`, `--sidebar-border`, `--sidebar-tree-guide`, `--settings-group-bg`, `--settings-group-border`, `--settings-group-divider`, `--settings-group-radius`, `--settings-row-height`, `--settings-row-inset`, `--settings-row-inset-icon`, `--settings-row-icon`, `--tab-bg`, `--tab-active-bg`, `--tab-accent`, `--statusbar-bg`, `--statusbar-border`, `--scrollbar-thumb`, `--scrollbar-hover`, `--scrollbar-track`, `--scrollbar-width`, `--scrollbar-radius`, `--shadow-raised`, `--shadow-floating`, `--shadow-floating-pill`, `--shadow-primary`, `--shadow-overlay`, `--surface-raised`, `--surface-raised-hover`, `--hairline`, `--fill-quiet`, `--fill-quiet-strong`, `--fill-selected`, `--button-height-xs`, `--button-height-sm`, `--button-height-md`, `--button-height-lg`, `--control-height-sm`, `--control-height-md`, `--control-height-lg`, `--input-height-md`, `--row-height`, `--row-radius`, `--workspace-card-radius`, `--workspace-card-shadow`, `--titlebar-height`, `--radius`

## Graph

`--graph-text`, `--graph-line`, `--graph-node`, `--graph-node-unresolved`, `--graph-node-focused`, `--graph-node-tag`, `--graph-node-attachment`

## Status Colors

`--status-error`, `--error-bg`, `--status-error-foreground`, `--status-error-border`, `--status-error-on-solid`, `--status-success`, `--success-bg`, `--status-success-foreground`, `--status-success-border`, `--status-success-on-solid`, `--status-warning`, `--warning-bg`, `--status-warning-foreground`, `--status-warning-border`, `--status-warning-on-solid`, `--destructive`, `--destructive-foreground`

## Editor, Syntax, and Markdown

`--syntax-keyword`, `--syntax-string`, `--syntax-comment`, `--syntax-number`, `--syntax-function`, `--syntax-type`, `--syntax-operator`, `--syntax-property`, `--syntax-heading`, `--syntax-meta`, `--caret-color`, `--editor-selection-bg`, `--editor-search-match-bg`, `--editor-search-match-active-bg`, `--markdown-content-width`, `--markdown-content-gutter`, `--markdown-block-radius`, `--markdown-block-spacing`, `--markdown-code-font-family`, `--markdown-code-font-size`, `--markdown-inline-code-color`, `--markdown-link-mark-color`, `--markdown-highlight-color`, `--markdown-code-padding-inline`, `--markdown-code-padding-block`, `--markdown-callout-padding-block`, `--markdown-callout-padding-inline-start`, `--markdown-callout-padding-inline-end`

## Headings and Tags

`--heading-font-weight`, `--normal-weight`, `--inline-title-margin-bottom`, `--h1-font-size`, `--h2-font-size`, `--h3-font-size`, `--h4-font-size`, `--h5-font-size`, `--h6-font-size`, `--h1-color`, `--h2-color`, `--h3-color`, `--h4-color`, `--h5-color`, `--h6-color`, `--tag-bg`, `--tag-active-bg`, `--tag-text`, `--tag-active-text`, `--tag-font-size`, `--tag-font-weight`, `--tag-border-radius`, `--tag-padding`

## Callouts

`--callout-<type>-color` and `--callout-<type>-bg`, for `note`, `abstract`, `info`, `todo`, `tip`, `success`, `question`, `warning`, `failure`, `danger`, `bug`, `example` and `quote`.

## Notes

- People can choose their own fonts, sizes and accent, which win over the theme.
- `::-webkit-scrollbar` has no effect. Use the variables of the scrollbar.
- Keep the same variables in both stylesheets.

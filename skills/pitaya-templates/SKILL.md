---
name: pitaya-templates
description: Pitaya note templates. Use when creating, testing, or publishing a template for new notes.
---

# Pitaya note templates

A template is a Markdown file with values that Pitaya fills in, and a `pitaya.json` that says where its notes go. The `pitaya` command makes the project:

```sh
pitaya create meeting --template
cd meeting
pitaya check
pitaya dev --vault ~/Notes --once
```

If `pitaya` is missing, run `npm install -g @pitaya.md/cli`. `dev --once` adds the template to the vault, and `dev --clean` removes it. Ask which vault to use. Do not edit `.pitaya/templates` yourself.

## `pitaya.json`

```json
{
	"id": "meeting",
	"name": "Meeting",
	"description": "Notes of a meeting, with what was decided.",
	"kind": "note",
	"version": "0.1.0",
	"author": "Your Name",
	"body": "template.md",
	"targetFolderPattern": "Meetings/{{ date.year }}",
	"fileNamePattern": "{{ date.today }} {{ note.title }}",
	"askName": true,
	"customPlaceholders": {
		"time": "now | date(\"HH:mm\")",
		"place": "Room 2, {{ date.today }}"
	}
}
```

- `id` has lowercase letters, digits and hyphens. `version` is `MAJOR.MINOR.PATCH`, without a suffix.
- `targetFolderPattern` is the folder of new notes. Empty is the root of the vault.
- `askName` asks the person for the name of the note.
- `customPlaceholders` are values of this template. Each is an expression, or a text with `{{ }}` in it. A plain text without `{{ }}` reads as the name of a value and gives nothing.

## `template.md`

```md
---
date: {{ date.today }}
tags: [meeting]
---

# {{ note.title }}

Started at {{ time }}.

## Decisions

- [ ] 
```

Values: `now`, `date.today`, `date.year`, `date.month`, `date.day`, `date.week`, `note.title`, `note.fileName`, `note.folder`, `vault.name`, `vault.path`, `template.name`.

Filters, after `|`: `date("yyyy-MM-dd")`, `slug`, `lower`, `upper`, `title`, `trim`, `default("text")`, `replace("from", "to")`. Dates use `yyyy yy MM M dd d HH H mm m ss s ww w`.

A name that Pitaya does not know stays in the note as it was written, so check the spelling. There are no conditions or loops.

## Publish

Only when the person asks, because it makes a public release:

1. The project is the root of a public repository on GitHub, with everything committed and the `release.yml` that `create` wrote.
2. `pitaya check --strict` passes.
3. `pitaya publish` the first time, then `pitaya publish patch`, `minor` or `major`. It asks before it pushes: let the person answer, and do not pass `--yes` for them.

The first time it also opens a request in the Marketplace. `pitaya status` shows what the Marketplace has.

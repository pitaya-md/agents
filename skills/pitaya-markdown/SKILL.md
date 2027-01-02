---
name: pitaya-markdown
description: Syntax of Pitaya notes. Use when writing or fixing links, embeds, callouts, properties, tags, or tasks with dates.
---

# Pitaya Markdown

A note is a plain `.md` file: GitHub Markdown, with tables and task lists, plus what is below.

Save with the `pitaya` command when you have that access. Change files directly only when the person opened the vault folder for you, and never inside `.pitaya/`.

## Properties

YAML between `---` lines, at the very start of the note:

```md
---
icon: 🌱
tags: [writing, project/pitaya]
aliases: [Launch]
status: draft
due: 2027-02-01
done: false
---
```

- Dates are `YYYY-MM-DD`. Checkboxes are `true` or `false`. Quote text that has `: ` or begins with `[`, `{`, `#` or `@`.
- `icon` counts only when it is one emoji.
- Keep the keys that the other notes of the folder use. Do not rename or remove keys that you were not asked about.
- A value that looks like `0198f1c2-7d0a-7c3e-9b1d-3f4f5a6b7c8d` is a choice or a person that Pitaya knows by its id. Leave it as it is.

## Links and embeds

| Write | Result |
| --- | --- |
| `[[Note name]]` | Link to a note, by name or by path from the root of the vault |
| `[[Note name\|other text]]` | The same link with another text |
| `[[Note name#Heading]]` | Link to a heading |
| `[[Note name#^id]]` | Link to the paragraph that ends with ` ^id` |
| `![[Note name]]` | Shows that note here |
| `![[photo.png\|300]]`, `![[photo.png\|300x200]]` | A picture with a width, or a width and a height |
| `[text](https://example.com)` | A page of the web |

Write `|` in these links without a backslash, except inside a table, where it needs one. Use a path, such as `[[Work/Plan]]`, when two notes have the same name. Link only to notes that exist, unless the person wants a link to a note that they will write.

## Tags

`#tag` in the text, or the `tags` property without `#`. Letters, digits, `_`, `-`, and `/` for levels: `#project/pitaya`. The first character is a letter or `_`, so `#2024` is not a tag.

## Callouts

```md
> [!warning] Before the release
> Make a backup.

> [!tip]- Folded until someone opens it
> `+` in place of `-` starts open.
```

Types: `note`, `abstract`, `info`, `todo`, `tip`, `success`, `question`, `warning`, `failure`, `danger`, `bug`, `example`, `quote`. Any other type looks like `note`.

## Tasks

```md
- [ ] Send the draft 📅 2027-02-01 14:00 ⏰ 13:30
- [ ] Pay the rent 📅 2027-02-05 🔁 every month on the 5th
- [x] Call Ana ✅ 2027-01-15
```

- `📅` is the day it is due, with a time if there is one.
- `⏰` is the reminder: a time on the due day, or a date and a time.
- `🔁` takes `daily`, `weekly`, `monthly`, `yearly`, or `every 2 weeks`. `when done` after it counts from the day the task was done.
- `✅` is the day it was done.

## The rest

- `==highlight==`, `%%comment that only the editor shows%%`, and footnotes with `[^1]`.
- Formulas: `$x^2$` in a line, `$$` around a block. Diagrams: a code block with the language `mermaid`.

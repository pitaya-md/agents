---
name: pitaya-databases
description: Pitaya databases, folders whose notes are rows. Use when creating or changing a table, board, calendar, or gallery, or its rows, columns, and filters.
---

# Pitaya databases

A database is a folder. Each note directly inside it is a row, and the properties of the notes are the columns. The note with the name of the folder holds the settings:

```text
Projects/
  Projects.md         settings, under the property `database`
  Website refresh.md  row
```

Save with the `pitaya` command when you have that access: `write` for a new row or a new database, `edit` for one that exists. Change files directly only when the person opened the vault folder for you.

## The settings note

```md
---
database:
  version: 1
  views:
    - id: table
      type: table
      name: Open
      columns: [status, owner, due]
      filters:
        - { key: status, op: is_not, value: Done }
      sort:
        - { key: due, dir: asc }
    - id: board
      type: board
      name: Board
      group: status
    - id: calendar
      type: calendar
      name: Calendar
      date: due
---
```

- `version` is always 1. `database` needs at least one view, and each view an `id` of its own and a `type`: `table`, `board`, `calendar` or `gallery`.
- `columns` are keys of properties, in order. Without it, the view shows all.
- `group` is the property of the columns of a board. A table can have it too. `date` is the property of a calendar.
- A gallery shows the first picture in the text of each row.
- `defaultView` beside `views` is the `id` of the view that opens first.
- `order` in a view is the order that the person gave by hand, by title. Keep it.
- Filters all have to match. `op`: `is`, `is_not`, `contains`, `not_contains`, `is_empty`, `is_not_empty`, `gt`, `gte`, `lt`, `lte`. `value` can be a list for "any of these", `$today`, or `$me`. A checkbox only takes `is` with `true` or `false`.
- `$title` is the name of the row and `$edited` the time of its last change. Both work in `filters` and `sort`.

When you change one view, keep everything else in the property as it is, also keys that are not in this list. Text below the property is the description of the database.

## Rows

```md
---
status: In progress
owner: Ana
due: 2027-02-01
---

What the row says, in Markdown.
```

The title of a row is the name of its file. Notes in folders inside the folder are not rows.

Before you add a row, read one or two that exist, and use the same keys and the same form of the values.

## Choices with an id

When Pitaya knows a property as a select or a person, notes hold an id such as `0198f1c2-7d0a-7c3e-9b1d-3f4f5a6b7c8d`, not the word. Filters hold it too. A word in its place shows as an unknown value. To find the id:

- From a row that already has that choice.
- In the vault folder, from `.pitaya/schema/properties.json`: the property by its `key`, then the option by its `label`. Only read that file. An access from the cloud cannot reach it.

If you cannot find it, leave the property out and tell the person which value to choose in Pitaya. New choices are made in the app.

In a new database, plain words as above work: Pitaya reads the type of a property from its values.

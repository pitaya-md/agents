---
name: pitaya-canvas
description: Pitaya canvases, .canvas files with cards and arrows. Use when creating or changing a canvas, mind map, or board of ideas.
---

# Pitaya canvas

A `.canvas` file is JSON in the open format [JSON Canvas 1.0](https://jsoncanvas.org/spec/1.0/), which Obsidian reads too.

The `pitaya` command works only with notes, so you need the vault folder to write a canvas. Without it, tell the person, and offer a note with a `mermaid` diagram.

```json
{
	"nodes": [
		{ "id": "9b1d3f4f5a6b7c8d", "type": "group", "x": -40, "y": -60, "width": 720, "height": 260, "label": "Launch" },
		{ "id": "1f0c2a9be47d6a31", "type": "text", "x": 0, "y": 0, "width": 280, "height": 120, "text": "## Idea\n\nIn **Markdown**.", "color": "5" },
		{ "id": "a7c3e9b1d3f4f5a6", "type": "file", "x": 360, "y": 0, "width": 280, "height": 160, "file": "Work/Plan.md" }
	],
	"edges": [
		{ "id": "c8d0198f1c27d0a7", "fromNode": "1f0c2a9be47d6a31", "fromSide": "right", "toNode": "a7c3e9b1d3f4f5a6", "toSide": "left", "label": "becomes" }
	]
}
```

## Cards

Each has `id`, `type`, `x`, `y`, `width` and `height`. `x` and `y` are the top left corner, and `y` grows downward.

| `type` | Fields |
| --- | --- |
| `text` | `text`, in Markdown |
| `file` | `file`, the path from the root of the vault. `subpath`, such as `#Heading` |
| `link` | `url`. Pitaya shows the address, not the page |
| `group` | `label`. A card is in a group when it lies inside of it |

Cards later in the list are drawn on top, so put groups first.

## Arrows

`fromNode` and `toNode` are ids of cards. `fromSide` and `toSide` are `top`, `right`, `bottom` or `left`. An arrow points at `toNode`; `"toEnd": "none"` takes the point away, and `"fromEnd": "arrow"` adds one at the start.

`color` of a card or an arrow is `"1"` red, `"2"` orange, `"3"` yellow, `"4"` green, `"5"` cyan, `"6"` purple, or a code such as `"#0a84ff"`.

## Layout

- Cards of 240 to 400 wide, with at least 60 between them. Give a text about 30 of height for each line.
- Let the arrows go one way: left to right, or top to bottom.
- Leave 40 around the cards of a group, and more at the top for its name.

## Changing one that exists

Keep every card, arrow and field that you were not asked about, also those you do not know, and the ids. After writing, check that the file is valid JSON, that no id repeats, and that each arrow leads to cards that exist: Pitaya leaves out an arrow without them.

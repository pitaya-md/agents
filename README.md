# Pitaya for agents

Skills that teach an agent to work with [Pitaya](https://pitaya.software): your notes and memories, and the themes, templates, databases and canvases that you make.

They follow the [Agent Skills](https://agentskills.io/specification) format, so most agents can read them.

## What do you want to do?

| You want the agent to | Skill |
| --- | --- |
| Find things in your notes, remember, and change notes | [`pitaya`](skills/pitaya/SKILL.md) |
| Write notes with links, callouts, properties and tasks that Pitaya understands | [`pitaya-markdown`](skills/pitaya-markdown/SKILL.md) |
| Make or change a database, its views and its rows | [`pitaya-databases`](skills/pitaya-databases/SKILL.md) |
| Draw a canvas or a mind map | [`pitaya-canvas`](skills/pitaya-canvas/SKILL.md) |
| Make a theme and publish it | [`pitaya-themes`](skills/pitaya-themes/SKILL.md) |
| Make a note template and publish it | [`pitaya-templates`](skills/pitaya-templates/SKILL.md) |

An agent reads only the descriptions at first, about 240 tokens for all six, and opens a skill when it needs it.

**Only one of them?** This works with almost every agent, and asks which one you use:

```sh
npx skills add pitaya-md/agents --skill pitaya-themes
```

**Already connected in the Pitaya app?** Connect has installed its own `pitaya` skill for Claude Code or Codex, with your vault in it. Installing `pitaya` with `npx skills` replaces that copy, and the agent no longer knows your vault. Add only the others:

```sh
npx skills add pitaya-md/agents -g --skill pitaya-markdown pitaya-databases pitaya-canvas pitaya-themes pitaya-templates
```

## Install all of them

If you used Connect, do not use the lines with `npx skills` below. Use the one above.

### Installed and checked by us

On Linux, on January 2, 2027: each one installs the skills and lists them.

| Agent | How |
| --- | --- |
| Claude Code 2.1.358 | `claude plugin marketplace add pitaya-md/agents`, then `claude plugin install pitaya@pitaya` |
| Codex 0.180.0 | `codex plugin marketplace add pitaya-md/agents`, then `codex plugin add pitaya@pitaya` |
| GitHub Copilot CLI 1.0.129 | `copilot plugin marketplace add pitaya-md/agents`, then `copilot plugin install pitaya@pitaya` |
| Gemini CLI 0.74.1 | `gemini extensions install https://github.com/pitaya-md/agents` |
| OpenClaw 2026.9.2 | `openclaw plugins install pitaya --marketplace pitaya-md/agents`, which asks you to trust the source |
| OpenCode 1.19.6 | `npx skills add pitaya-md/agents -g -a opencode` |

### From the documentation of each one

We have not tried these yet. [Tell us](https://github.com/pitaya-md/agents/issues) if one does not work.

| Agent | How |
| --- | --- |
| Claude on the web and in the app | Upload this repository as a plugin in [Customize](https://claude.ai/customize/plugins). To get new skills, upload it again |
| Cursor | Clone this repository into `~/.cursor/plugins/local/pitaya`, then run **Developer: Reload Window**. A team can import the address of this repository in **Dashboard > Plugins & MCPs** |
| Antigravity | `agy plugin install https://github.com/pitaya-md/agents` |
| Kiro | **Powers > Add Custom Power > Import power from a repository URL**, with the address of this repository |
| Hermes Agent | `npx skills add pitaya-md/agents -g -a hermes-agent` |
| Goose, Zed, Windsurf, Cline, Amp, Warp, Junie, Qwen Code, Kilo Code and [others](https://github.com/vercel-labs/skills/blob/main/docs/agents.md) | `npx skills add pitaya-md/agents -g`, and choose yours |
| Any other that reads skills | Copy the folders of `skills/` to its skills folder. Many read `~/.agents/skills` |

## Notes in the cloud

An agent on a machine without your vault, such as Claude Code on the web, needs three things:

1. The `pitaya` skill, installed as above.
2. An access: in Pitaya, create one for a cloud agent, choose its folders, and put the line in the `PITAYA_AGENT` variable of that machine. The line is a secret.
3. Network access to npm and to your sync server.

An access that reads writes memories only. One that edits also writes, moves and deletes notes in its folders. Canvases need the vault folder, so they do not work there.

The [`pitaya` command](https://github.com/pitaya-md/cli) does the work. If it is missing, the skills install it with `npm install -g @pitaya.md/cli`.

## License

MIT. See `LICENSE`.

The name and the logo of Pitaya are not part of the license.

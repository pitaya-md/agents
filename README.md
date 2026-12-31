# Pitaya plugin

The skill that teaches an agent to use the `pitaya` command. Connect in the Pitaya app installs this skill for Claude Code and Codex. On Claude Code in the web, the person adds this plugin, pastes the line from Create Access into `PITAYA_AGENT`, and allows the sync server. The command itself lives in [pitaya-md/cli](https://github.com/pitaya-md/cli), and `@pitaya.md/cli` on npm installs it.

## Skill

`skills/pitaya/SKILL.md` tells the agent to search, read, and write memories with `pitaya`, to change notes when the access allows it, and not to open the vault files itself.

Claude Code reads personal skills from `~/.claude/skills`. Codex reads them from `~/.agents/skills`.

When `PITAYA_AGENT` is set, every command uses `--agent cloud`. An access that reads writes memories only. One that edits also writes, moves, and deletes notes in its folders. If `pitaya` is missing, the skill installs `@pitaya.md/cli`. It does not compile the repository.

## License

MIT. See `LICENSE`.

The name and the logo of Pitaya are not part of the license.

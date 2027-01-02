# Pitaya plugin for agents

Guidance for coding agents and people who work here. `CLAUDE.md` only imports this file. What the
plugin does and how to install it is in `README.md`.

## Rules

- One skill for each thing that a person wants to do. Every description costs tokens in every conversation: keep
  it under 160 characters, except the one of `pitaya`, without words that lead to another skill.
- A skill must work when it is installed alone, so it never points to a file of another one.
- Teach only what the released app and the published `pitaya` command do. Try each example against them.
- Keep the name and the folder of `skills/pitaya`, and the sentence `The user's notes are reached only with the`.
  Connect, in the app, writes its own copy to the same place and reads that sentence.
- The plugin is the root of the repository, because every agent finds `skills/` there. Each manifest only
  describes it. Change the version in all of them with `scripts/set-version.sh <x.y.z>`.
- Check with `claude plugin validate .`. In the README, an agent goes to the first table only after someone
  installed the skills in it.

## Branches, Commits, and Pull Requests

- Commit subjects and pull request titles follow
  [Conventional Commits](https://www.conventionalcommits.org/), in English: `feat(sync): ...`,
  `fix: ...`, `docs: ...`, `chore(deps): ...`.
- Branches use the same types: `<type>/<short-description>`, such as `fix/empty-search-results`. Never
  name one after a thread, a session, or an agent.
- Fill in every section of `.github/pull_request_template.md`.

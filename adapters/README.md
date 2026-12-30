# Installing Measure Twice in your agent

Measure Twice is a standard Agent Skill: a `SKILL.md` plus `references/` and `templates/`. Copy the whole `skills/measure-twice/` folder.

| Agent | Where it goes | Notes |
|---|---|---|
| Claude Code | `<project>/.claude/skills/measure-twice/` (or `~/.claude/skills/measure-twice/` for all projects) | Say "use measure-twice to …" or just describe the feature. |
| Codex | your Codex skills folder if your version supports skills; otherwise add `AGENTS.snippet.md` to `AGENTS.md` | The snippet points the agent at the skill files in the repo. |
| Cursor | copy the folder into the repo (e.g. `tools/measure-twice/skills/measure-twice/`) and add `cursor/measure-twice.mdc` to `.cursor/rules/` | The rule tells Cursor when to read the skill. |
| Kiro | not needed for specs — Kiro writes the same files. Measure Twice can continue a Kiro spec and Kiro can continue a Measure Twice spec. | Add `audit.md` / `review.md` habits by copying `references/review.md` into a manual steering file if you like. |
| Amazon Quick | Customize → Skills → Create → import the folder contents (or paste SKILL.md and add references/templates as files) | Cloud agent: use `adapter: request-file` with the watcher so builds and tests run on your machine. |
| Anything else | paste `SKILL.md` into the system prompt or project rules and keep the folder in the repo | The agent reads references and templates on demand. |

After installing, try: *"Use measure-twice: add the ability to pin notes to the top of the list."*

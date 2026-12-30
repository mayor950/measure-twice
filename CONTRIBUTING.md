# Contributing

Issues and pull requests are welcome.

- Keep the skill agent-neutral. Host-specific instructions go in `adapters/`.
- Keep Kiro compatibility: don't rename spec files or change task syntax; add new files instead.
- Changes to the workflow should update `SKILL.md`, the matching `references/*.md`, and the example if it is affected.
- The watcher must stay standard-library only (Python) and dependency-free (PowerShell), and must never execute request content.

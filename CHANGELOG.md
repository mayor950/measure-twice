# Changelog

## 0.1.1
- Windows: new `run-watcher.cmd`; the watcher and self-test run the script text directly, so execution policy and the "from the internet" prompt no longer block them.

## 0.1.0 — unreleased
- Named Measure Twice (曾用名 Gongbi).
- Skill with triage, Feature / Bugfix / Quick specs (Kiro-compatible on disk), gates, change requests, audit log.
- Loop Engineering: per-task discover → execute → verify → fix (≤ 3) → persist; fixed code and visual checklists; context hygiene; instruction-style errors; promote repeated failures to lint rules or tests.
- Visual layer: design-system authority and `templates/design-system.html`; per-spec `prototype.html` with deep links per state; dev-only preview harness with fixtures.
- Reference-driven design (`references/inspiration.md`): references studied before new screens; learn structure, never copy assets.
- Reuse before build (`references/reuse.md`): open-source candidate table, licence allow-list, new runtime dependencies are a risk area approved at the design gate.
- Fresh-judge review (sub-agent or cold read) with state-matrix evidence and scope check.
- Verification watcher (Python + PowerShell) for agents without a shell, with self-test.
- Visual templates redone: `design-system.html` with three skins (Clear / Press / Night), side-by-side compare, contrast tables, playable motion, every component state and linked page samples; prototypes with in-app settings, realistic data and transitions; `visual.md §1` now states the minimum bar for a design-system page.
- Adapters for Claude Code, Codex, Cursor, Kiro, Amazon Quick; notes-app example with a working prototype.

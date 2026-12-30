# Measure Twice

**Measure twice, cut once — spec-driven development for any AI agent.**

Measure Twice is an Agent Skill you can install in any AI coding tool — Claude Code, Codex, Cursor, Kiro, Amazon Quick and others. It makes the agent triage the request first, write the spec (requirements / design / tasks), stop at gates until a person approves, then build one task at a time with real builds and tests, and finish by checking every acceptance criterion against evidence.

The name is the carpenter's rule: measure twice before you cut once, because a wrong measurement costs a minute and a wrong cut costs the board. Here the measuring is the spec and the gates; the cut is the code.

Give it a feature request or a bug report and your agent will:

1. **Triage** it — direct change, quick spec, feature spec or bugfix spec — and never rush anything that touches data, money, auth or deletion.
2. **Write the spec** — `requirements.md` (EARS) or `bugfix.md`, `design.md`, `tasks.md` — in Kiro's on-disk format.
3. **Look before drawing, reuse before building** — study a few strong reference pages (competitors, template galleries such as the Framer marketplace) and search open source for anything generic, with licences checked and every new dependency approved by you.
4. **Show you the screens** — for anything users will see, a clickable `prototype.html` with every state, width, theme and language, at the design gate.
5. **Stop at gates** with a five-line summary and at most three questions, each with a recommended answer.
6. **Build through Loop Engineering** — one task at a time: discover → execute → verify (machines + a fixed checklist it cannot edit) → fix at most 3 times → persist. Works even when the agent cannot run a shell.
7. **Scaffold a dev-only preview page** with fixtures for every state, so real components can be checked without real data.
8. **Review with a fresh judge** — every acceptance criterion ✅ or ❌ with evidence, every state with a screenshot, every unplanned file flagged.

[中文说明](README.zh-CN.md)

> Status: v0.1 — early. The full workflow is being trialled on a real project. Feedback welcome.

## Where it comes from

1. **Kiro's spec workflow, from its public documentation** — requirements, design and tasks; EARS acceptance criteria; bugfix specs; quick specs; steering. Re-implemented from the public docs as a portable skill. Not affiliated with Kiro or AWS.
2. **Practice from a real full-stack website the author built and launched alone** — Loop Engineering; a design-system preview page, a clickable prototype per spec and a preview harness in the code; looking at references before designing; searching open source before writing; and a verification watcher for AI agents that cannot run commands. See [loop.md](skills/measure-twice/references/loop.md), [visual.md](skills/measure-twice/references/visual.md), [inspiration.md](skills/measure-twice/references/inspiration.md) and [reuse.md](skills/measure-twice/references/reuse.md).

## Why

Coding agents are fast at writing code and bad at knowing when to stop and ask. Kiro showed that a spec in between fixes most of that. Measure Twice takes that workflow out of the IDE so it works in Claude Code, Codex, Cursor, Amazon Quick or any agent that can read a skill — and adds what you need when the person approving the work is a product owner rather than an engineer:

| | |
|---|---|
| **Loop Engineering** | Discover → Execute → Verify → Fix (≤ 3) → Persist per task. Fixed checklists the agent can't edit, binary results, clean context between tasks, errors written as instructions. |
| **Visual layer** | Design-system authority, a clickable prototype per spec with deep links to every state, and a dev-only preview harness with fixtures in the codebase. |
| **Reference-driven design** | Before a new screen, 3–8 references are studied (what to learn, what to avoid); the prototype cites them. Structure is learned, assets are never copied. |
| **Reuse before build** | Generic needs are searched in open source first: licence (allow-list in config), maintenance and size go in a candidate table; every new runtime dependency is approved at a gate. |
| **Automatic triage** | One entry point. Small things stay small; risk areas always get full gates; UI changes switch the visual layer on. |
| **Gates for humans** | ≤ 5 lines, ≤ 3 questions, recommendation first. Approve from your phone. |
| **No silent guesses** | Open items are `[NEEDS CONFIRMATION]` with a recommended answer. |
| **Change requests** | If the spec is wrong mid-build, the agent stops, proposes a versioned change, and waits. |
| **Audit log** | Every gate, every call made between gates, every verification run — resumable by a new session. |
| **Fresh-judge review** | Run by a sub-agent (or a cold read) that never saw the implementation chat. Evidence per row, state matrix, scope check, and checks that failed twice get promoted to lint rules or tests. |
| **Works without a shell** | A tiny watcher runs only whitelisted commands when the agent drops a request file. |
| **Fits your existing docs** | Specs cite your decision records and write back to them; they don't replace them. |
| **Human-only list** | Production, deployments, payments, secrets and deletion are written up as steps, never executed. |
| **Kiro-compatible** | Same folders, file names and task syntax. Switch between Kiro and any other agent freely. |

See [docs/compared-with-kiro.md](docs/compared-with-kiro.md) for the full mapping.

## Quick start

1. Get the code — `git clone https://github.com/mayor950/measure-twice` — and copy `skills/measure-twice/` into your agent's skills folder ([adapters/README.md](adapters/README.md) lists the paths for Claude Code, Codex, Cursor, Kiro and Amazon Quick).
2. Optional: copy `skills/measure-twice/templates/config.md` to `<project>/.measure-twice/config.md` and fill in your authority docs, verification commands and human-only list.
3. Ask your agent:

```
Use measure-twice: let users pin up to 10 notes to the top of their list.
```

Other things you can say: *"spec this bug: …"*, *"quick spec: …"*, *"continue note-pinning"*, *"status of note-pinning"*.

## How it works

```
request ─▶ triage ─▶ requirements / bugfix ─▶ G1 ─▶ design + prototype.html ─▶ G2 ─▶ tasks ─▶ G3
                                                                                         │
   close-out ◀─ review by a fresh judge ◀─ preview harness ◀─ Loop per task ◀────────────┘
   (promote checks)  (✅/❌ + evidence)     (all states)      discover → execute → verify → fix ≤3 → persist
                                                                     │
                                                    change request (versioned, gated)
```

Files per spec, in `.kiro/specs/<name>/` by default:

| File | Written at | Purpose |
|---|---|---|
| `requirements.md` or `bugfix.md` | G1 | what and why, EARS acceptance criteria, out of scope, open questions |
| `design.md` | G2 | interfaces, data, screens & states, correctness properties, file plan, risk check |
| `references.md` | G2 (new screens) | reference study: what to learn, what to avoid, synthesis |
| `prototype.html` | G2 (UI only) | clickable prototype; `#w=375&theme=dark&loc=zh&state=empty` links to one cell |
| `tasks.md` | G3 | traceable tasks with `_Requirements_`, `_Depends_`, `_Verify_` |
| `audit.md` | throughout | gates, decisions, change requests, task log |
| `review.md` | end | fresh-judge review: criteria, checklists, state matrix, scope, promoted checks |

A complete worked example is in [examples/notes-app](examples/notes-app) — open its `prototype.html` in a browser.

## Verification for agents without a shell

```
agent  ─▶ .measure-twice/requests/run.request   "pin-t03-1 check"
watcher ─▶ runs only the commands listed for "check" in .measure-twice/watch.json
agent  ◀─ .measure-twice/requests/status.json + .measure-twice/logs/pin-t03-1.log
```

Python (any OS) and PowerShell (Windows, no Python needed) watchers are in [tools/watcher](tools/watcher). The request text is never executed.

## Repository layout

```
skills/measure-twice/        the skill: SKILL.md, references/, templates/
tools/watcher/        verification watcher (Python + PowerShell)
adapters/             install notes and snippets per agent
examples/notes-app/   a full spec, start to finish
docs/                 comparison with Kiro, design principles
```

## FAQ

**Do I need Kiro?** No. If you use Kiro too, both tools read and write the same spec files.

**Does it write code without approval?** Not for anything beyond a direct change. Feature and bugfix work waits at each gate; after the tasks gate it runs all tasks unless your config says to pause after each one.

**Which language are the specs in?** The user's language by default; set `language:` in the config to fix one.

## Disclaimer

Measure Twice is an independent project. It is not affiliated with, endorsed by or sponsored by Amazon, AWS or the Kiro team. "Kiro" is used only to describe file-format compatibility; the workflow was re-implemented from Kiro's public documentation.

## License

MIT — see [LICENSE](LICENSE).

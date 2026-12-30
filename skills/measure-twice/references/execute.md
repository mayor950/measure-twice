# Execute — mechanics of the Loop

`loop.md` is the method. This file is the mechanics: task order, verification adapters, waves, change requests, commits.

## Task order
Pick the first task that is not `[x]` and whose `_Depends:_` are done. Mark it `[-]`, run the Loop (Discover → Execute → Verify → Fix ≤ 3 → Persist), then `[x]` with a task-log row:
`| time | task | files changed | machine: id → result · checklist: n/n |`
Blocked after the cap: leave `[-]`, add `⛔ Blocked: <reason>` under the task, write the instruction-style report in `audit.md`, stop.

## Dependency waves (hosts with sub-agents)
Wave 1 = tasks with no unmet dependencies, run concurrently, each sub-agent getting only its task, the spec, the steering and the checklists. Wave 2 starts when wave 1 is verified. Tasks editing the same file never share a wave. Without sub-agents, run the same order sequentially. A fresh sub-agent per task is also the simplest way to keep context clean.

## Verification adapters (`.measure-twice/config.md → Verify`)
| Adapter | When | How |
|---|---|---|
| `commands` | the agent can run shell commands | run the commands mapped to the kind; read exit codes and output |
| `request-file` | the agent can write files but not run commands (cloud agents, sandboxes, locked-down machines) | write one line `<id> <kind>` to `.measure-twice/requests/run.request`; the human-started watcher (`tools/watcher/`) runs only whitelisted commands; poll `.measure-twice/requests/status.json` until its `id` equals yours and `state` is `done`, `failed` or `rejected`; read the log it names |
| `manual` | neither | give the human the exact command; ask for the output |

- Request ids: `<spec-short>-t<task>-<attempt>` (letters, digits, `_`, `-`, ≤ 40), e.g. `pin-t03-2`. Only a status whose id matches yours counts.
- Watcher health: heartbeat older than ~60 s, or a request not picked up within ~30 s → ask the user to start the watcher, then continue. Full runs can take minutes; poll every few seconds up to the configured timeout.
- **Dev-environment operations** (seed, reset, migrate the dev database, restart the dev server) are watcher kinds too. Before a destructive one, tell the user what data it deletes. Production operations are never kinds; they are 🙋.

## Change requests
Raise a CR when the approved spec (including the prototype) is wrong, impossible, contradicts existing code, or misses a case that matters:
```
### CR-02 (2026-01-05) — affects tasks 4, 5
Spec says: 2.3 WHEN … THEN …   (or: prototype.html#state=empty shows …)
Problem: …
Proposal: …
Impact: requirements 2.3 → v1.1; design Screens & states; task 5 split
Decision: pending
```
Update affected documents, bump minor versions, present the CR as a gate. Mechanical deviations (a rename, a split for the size limit) are not CRs — log them under Decisions & assumptions.

## Commits
Config policy: `none` · `per-task` · `per-spec`. Message `<type>(<scope>): <summary>` + `Spec: <name> · Task: <n>`. Never push, publish or deploy without explicit approval.

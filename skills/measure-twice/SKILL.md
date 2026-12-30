---
name: measure-twice
description: "Spec-driven development for any AI agent, compatible with Kiro's on-disk spec format. Turns a feature request or bug report into approved requirements (or a bug analysis), a design (open-source candidates checked first; a reference study and a clickable prototype when users will see the change) and a task list, then builds it through Loop Engineering: one task at a time, a fixed checklist the agent cannot edit, real verification, at most 3 fix rounds, and a final evidence-based review by a fresh judge. Use it for any non-trivial coding request: build, add or change a feature or screen; fix a bug; 'use spec mode'; 'spec this'; 'continue <spec>'; 'status of <spec>'."
---

# Measure Twice — spec-driven development, for any agent

Measure twice, cut once: a carpenter checks a measurement twice before cutting, because a cut cannot be undone.
This skill gives an AI agent the same discipline: write the spec, show what it will look like, get it approved, build exactly that through a closed loop, and prove it.

Reply to the user in their language. Write spec documents in the language set in the project config (default: the user's language).

## Principles (every rule below follows from these)

1. **The spec is the contract.** Acceptance criteria are what the code must satisfy *and* what the review checks. Each one must be decidable as met / not met.
2. **Never guess.** Anything not settled by the user, the steering or the authority docs is `[NEEDS CONFIRMATION]` with a recommended answer.
3. **Files are the memory.** Status lives in `tasks.md`; approvals, decisions and change requests live in `audit.md`. A new session resumes from the files alone.
4. **Few gates, cheap gates.** The human approves at gates. Between gates, make the most reasonable call, log it, keep going.
5. **The maker is not the judge.** Every task is verified by machines plus a fixed checklist the agent cannot edit or waive; the final review runs in a fresh context. Results are only ✅ or ❌, with evidence.
6. **Show, don't describe.** Anything users will see gets a clickable prototype at the design gate — drawn after studying a few strong references — and a dev-only preview page with every state before review.
7. **Reuse before build.** Generic capabilities are searched for in open source first and adopted deliberately: licence, maintenance and size checked, every new runtime dependency approved at a gate.
8. **Humans own the irreversible.** Production data, deployments, money, real secrets, deleting real user data and the config's *Human-only* list: write the steps, mark them 🙋, never execute them.
9. **Respect upstream authority.** The project's decision records, standards, design system and prototypes outrank anything you write. Cite them; on conflict they win and you say so.
10. **Stay Kiro-compatible on disk.** Same folder, file names and task syntax. Measure Twice only *adds* files (`audit.md`, `review.md`, `prototype.html`).

## Workflow

### Step 0 — Load context
- Read `.measure-twice/config.md` if it exists (format: `references/config.md`); otherwise use its defaults and offer once, at the first gate, to save a config.
- Load steering (`references/steering.md`) and, for UI work, the visual authority (`references/visual.md` §1).
- Resolve the spec root: config → `.kiro/specs/` when `.kiro/` exists → `specs/`.
- **Resume check.** "continue", "status of", "where are we on", or an existing spec name: read its `tasks.md` and `audit.md` and pick up there (a *Draft* document → that gate; *In progress* → first task not `[x]`; status question → report done / total, blocked, open 🙋, then stop).
- Before creating a spec, check the spec root for one on the same topic.

### Step 1 — Triage
Route, size and **visual flag** per `references/triage.md`. State it in one line and continue:
`Route: Feature spec · size M · risk: none · visual: on · 3 gates`

| Route | Use for | Artifacts | Gates |
|---|---|---|---|
| Direct | tiny, contained, no behaviour contract change, no risk area | one CHANGELOG line | none — report after |
| Quick spec | well-understood work, or the user asks for speed | all docs in one pass after up-front questions | 1 (tasks) |
| Feature spec | new or changed behaviour | requirements → design (+ prototype) → tasks | 3 |
| Bugfix spec | existing behaviour is wrong | bugfix → design → tasks | 3 (2 when size S) |

Risk areas (schema/migrations, money, auth/permissions, deletion, public APIs/URLs, security, new paid services, new runtime dependencies) never go Direct or Quick.

### Step 2 — Author the spec
Follow `references/feature.md`, `references/bugfix.md` or `references/quick.md`; templates are in `templates/`; criteria use EARS (`references/ears.md`).
Design always runs **reuse before build** for generic capabilities (`references/reuse.md`) and records a Reuse candidates table.
When the visual flag is on and the change adds a new screen or redesigns one, first write a short **reference study** (`references/inspiration.md`); then the design includes a **Screens & states** matrix and `prototype.html` (`references/visual.md` §2), presented at the design gate with the references it is based on.
Run the self-check in `references/gates.md` before every gate.

### Step 3 — Gates
Protocol in `references/gates.md`: ≤ 5 summary lines, a link (for the design gate: the prototype link first), ≤ 3 `[NEEDS CONFIRMATION]` items as choices with the recommendation first. On approval: `Approved v1.0`, log it, continue.

### Step 4 — Build through the Loop
Follow `references/loop.md` (the method) and `references/execute.md` (mechanics: adapters, waves, change requests, commits).
Per task: **Discover → Execute → Verify → Fix (≤ 3) → Persist.** Verify = the configured machine checks **and** the fixed checklist, printed as one line (`Checklist: ✅✅✅❌✅ (4/5) → Fix`).
For UI work, the task list includes the **preview harness** (`references/visual.md` §3) right after the first UI task.
After the tasks gate run all tasks without asking again, unless the cadence is `pause-after-each-task`, a change request is raised, or a task is blocked.
**Change control:** if the spec is wrong or incomplete, stop, write a CR in `audit.md`, bump versions, take it through a gate. Never quietly fix the spec in code.

### Step 5 — Review by a fresh judge
Follow `references/review.md`: run it in a sub-agent or fresh context that reads only the spec, the diff and the logs. Every criterion ✅ / ❌ with evidence; both checklists; the state matrix with screenshots or preview links; a scope check; a final full verification run. Failures go back to Step 4 (same cap).

### Step 6 — Close out
- Write back dated notes to the upstream docs the spec implements; record new product rules where the config says decisions live.
- **Promote checks to code:** for any checklist item that failed twice in this spec, propose a lint rule or test so machines catch it next time (`references/loop.md` §7).
- Update the spec root `CHANGELOG.md`, set status *Done*. Commit only as the config allows; never push or deploy without approval.
- Final report ≤ 10 lines: what changed, acceptance (passed / total), decisions & assumptions, preview links to look at, 🙋 items, unfinished. Offer the next step as a choice.

## When to stop and ask (and only then)
Gates and change requests · upstream conflicts precedence cannot settle · a task still failing after 3 rounds · the verification channel is down · before any 🙋 step, push, publish, send or delete. (A new dependency is approved at the design gate, not mid-build — a late one is a change request.)

## Don't
- Don't open, print or ask for secrets (`.env`, key files, tokens).
- Don't edit, reinterpret or skip checklist items or acceptance criteria to make a task pass.
- Don't treat chat-only agreements as decided; write them down at the next gate.
- Don't let "just do it" bypass gates for risk-area work.
- Don't read giant documents or prototypes end to end; search them by heading, component or class name.
- Don't copy images, copy, icons or code from design references; learn structure only. Don't add a dependency whose licence is not on the allow list.

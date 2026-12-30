# Feature spec

Files in `<spec root>/<feature-name>/` (kebab-case): `requirements.md` → `design.md` (+ `prototype.html` when visual) → `tasks.md`, plus `audit.md` from the start and `review.md` at the end.

## A. requirements.md (template: templates/requirements.md)
1. **Introduction** — the problem, who has it, what changes for them.
2. **Sources** — authority documents, issues or user statements; every requirement points to one.
3. **Requirements** — `### Requirement N: <title>`, a user story, numbered EARS criteria. Cover unhappy paths: invalid input, empty states, permissions, limits, concurrency, timeouts.
4. **Out of scope** — never empty.
5. **Non-functional** — only what matters (performance budgets, accessibility, i18n, privacy, cost).
6. **Open questions** — every `[NEEDS CONFIRMATION]` with a recommendation.

**Gate G1 — requirements.**

## B. design.md (template: templates/design.md)
Read the relevant code first (search by symbol/route/component). Then write:
- **Overview**, **alternatives considered**.
- **Architecture** — a mermaid diagram when more than two components interact.
- **Components and interfaces** — per API: method + path, validated input, output, errors, idempotent or not.
- **Data models** — fields, migrations, existing rows.
- **Reuse candidates** — for every generic capability, the open-source candidate table and verdicts (`reuse.md`). Write "none needed" with a reason when nothing applies.
- **References** (visual flag on, new or redesigned screen) — the reference study and its synthesis (`inspiration.md`), done before the prototype.
- **Screens & states** (visual flag on) — the state matrix (`visual.md` §2) and the link to `prototype.html`; build the prototype now from the visual authority and the reference synthesis.
- **Error handling.**
- **Correctness properties** — invariants for all inputs; property-based tests when the project has a library, else example tests per property.
- **File plan** — every file to create or modify, estimated lines, requirements served. This is what the review's scope check compares against.
- **Risk & human-only check** — one line per risk area.
- **Testing strategy** — unit, integration, e2e; verification kinds; preview harness route.

**Gate G2 — design.** With the visual flag on, the summary leads with the prototype link, the state count ("6 states × 2 widths × 2 themes × 2 languages") and "Based on: <references>". Every new runtime dependency is one line of the summary, each approved by the human.

### Design-first variant
Write `design.md` (and the prototype) first from the user's architecture, sketch or constraints, derive `requirements.md` (still EARS, still with out-of-scope), and present both at one combined gate before tasks.

## C. tasks.md (template: templates/tasks.md)
- Each task is one Loop: small enough that one verification run proves it (rule of thumb ≤ ~300 changed lines).
- Every task lists `_Requirements:_`, `_Depends:_`, `_Verify:_`.
- Full traceability both ways (requirements ↔ tasks, properties ↔ tests).
- Tests in the same task as the code, or right after.
- Visual flag on: a **Preview harness** task right after the first UI task, covering every matrix row with fixtures (`visual.md` §3).
- Each approved new dependency gets its own task (install, wire up, verify build and size budget).
- Human-only steps are separate 🙋 items, never executed.
- Always end with **Fill test gaps** and **Write back**.
- Optional sub-tasks use `- [ ]*`.

**Gate G3 — tasks.** Then status *In progress* and Step 4 starts.

# Loop Engineering

A method for letting one AI agent build a full-stack product for a person who does not read code. It was developed on a real production web app, where the agent wrote all of the code and a product owner approved the work. Its core rule: **the agent must not be both player and referee.**

```
Discover → Execute → Verify → Fix → Persist
    ↑                          |
    └──── not passed (≤ 3) ────┘
```

## 1. Discover (per task, ~1 minute, no questions unless blocked)
Before touching code, write a short plan into the task log in `audit.md`:
- scope of this task (one sentence) and what is explicitly not part of it;
- expected files (from the design's file plan);
- the acceptance criteria and checklist items this task can affect.
Read only what the task needs, searching by symbol, route or component. If information is missing and the spec cannot settle it, that is a CR, not a guess.

## 2. Execute
Complete, runnable changes only — no `...`, no placeholder TODOs standing in for required behaviour. Follow the steering and the project's standards. Respect the file-size limit; split instead of growing.

## 3. Verify — two layers, both mandatory
1. **Machine checks** through the verification adapter (`execute.md`): lint, types, tests, build, budgets — whatever the task's `_Verify:_` kind maps to.
2. **Checklist** — the fixed list from `.measure-twice/config.md` (`Checklists → Code`, plus `Visual` when the visual flag is on; defaults in §8). Go through every item, mark ✅ or ❌, print one line:

```
Machine: check → done (pin-t03-1)
Checklist: ✅✅✅✅✅✅ code (6/6) · ✅✅✅❌✅✅✅ visual (6/7) → Fix
```
Any ❌ in either layer means not passed. There is no "mostly passed".

## 4. Fix — capped
- Fix only the failed items; leave passing code alone; verify again.
- **At most 3 rounds.** After the third failure stop and report, written as instructions someone can act on (§6):
```
⛔ Loop cap reached (3/3) — task 3 needs a human:
- Visual 4: radius 12px on NoteCard (src/features/notes/NoteCard.tsx:41) — tokens allow 8 or 16; replace `rounded-[12px]` with `rounded-card`
- Machine: list.prop.test.ts fails for empty lists — sort() returns undefined at list.ts:18
Reporting a problem is worth more than hiding it.
```

## 5. Persist
- Mark the task `[x]` and add the task-log row (files, verification id, checklist line).
- Record **why** this approach was chosen when there was a real alternative (one line under Decisions & assumptions).
- **Context hygiene:** carry into the next task only the final state and the decision record. Drop failed attempts and debug output. If errors from one task pile up over 3 rounds, start the next task from a clean context (or a fresh sub-agent) that reads the files, not the chat.
- Suggest a next step; don't start unplanned work.

## 6. Error messages are instructions
Every failure you report — to yourself, a sub-agent or the human — names the file, the line, the current value and the exact replacement or next action.
- ❌ "The colour looks off." ✅ "NoteCard.tsx:23 uses `text-blue-500`; replace with `text-muted` (token `--muted`)."
- ❌ "Layout is broken on mobile." ✅ "At 375 px the pin button overflows (prototype.html#w=375&state=normal shows it inside the card); add `shrink-0` to PinButton and `min-w-0` to the title."

## 7. Guardrails
| Guardrail | Rule |
|---|---|
| Anti-sycophancy | The checklist and acceptance criteria are hard gates. Never write "basically meets", "looks fine", "minor issues only". |
| Context hygiene | §5. A new task starts from files, not from accumulated chat. |
| Iteration cap | 3 fix rounds per task (config `max-fix-rounds`). Optional `max-tool-calls-per-task` budget. |
| Idempotent guard | The **dev environment is agent-operable** only through whitelisted operations (e.g. `db-setup`, `db-reset` kinds in the watcher); before a destructive dev operation say exactly what data it deletes. **Production is human-only.** APIs state whether they are safe to retry. Code that moves money, credits or rankings needs unit tests **and** a local run, and a human confirms before release. |
| Maker ≠ judge | Checklists are owned by the humans (config). The agent cannot edit, reinterpret or waive an item; if an item is wrong for this project, raise a CR. The final review runs in a fresh context (`review.md`). |

**Promote checks to code.** Any checklist item that failed twice in one spec is a signal: at close-out, propose turning it into a lint rule, a type, or a test (e.g. an ESLint rule that rejects literal colours) so the machine layer catches it and the checklist gets shorter over time.

## 8. Default checklists (used when the config has none)
**Code (6)**
1. No placeholders or omitted code; no commented-out blocks left behind.
2. Types are explicit at boundaries; no escape hatches (`any`, `@ts-ignore`, unchecked casts or the language's equivalent).
3. Errors are handled, not swallowed; user-facing errors say what the user can do.
4. User-facing text comes from the project's message files when the project has i18n; no hard-coded copy.
5. Files stay within the project's size limit.
6. No secrets, tokens or environment-specific URLs in code.

**Visual (7)** — see `visual.md` §4.

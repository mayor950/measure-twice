# Review — a fresh judge

The agent that wrote the code is a biased judge of it. The review makes the judgement mechanical and moves it to a context that did not write the code.

## Who reviews
- **Host has sub-agents:** start a reviewer sub-agent with only: the approved spec documents (incl. `prototype.html`), the checklists from the config, the diff (or the list of changed files), the task log and the final verification log. It must not see the implementation chat.
- **No sub-agents:** do a *cold read* — reload the spec and checklists from disk (not from memory), judge every row before looking at your own task notes, and write the evidence first, the verdict second.
- The reviewer cannot change criteria or checklist items. Disagreement with a criterion is reported as a proposed CR, not applied.

## Inputs
A **fresh full verification run** (the config's widest kind, plus `e2e` when a core flow was touched), the preview harness when the visual flag is on.

## Produce review.md (template: templates/review.md)
1. **Acceptance criteria** — one row per criterion (or E-n / U-n): ✅ / ❌ + evidence (test name, `file:line`, log line, screenshot). No evidence → ❌.
2. **Checklists** — code and (visual on) visual, as the one-line format from `loop.md` §3, per theme where relevant.
3. **State matrix** (visual on) — one row per screen × state: screenshot paths or harness links; ✅ only with a screenshot that matches the prototype or the human's confirmation (`visual.md` §5).
4. **Scope check** — files actually changed vs the design file plan; each extra file needs a reason; unexplained extras are ❌.
5. **Regression** — full run passes; U-n pass for bugfixes.
6. **Dependencies & assets** — every new entry in the lockfile diff is in the reuse table with an approved Adopt verdict and an allowed licence; every image in the UI has a recorded source; nothing was copied from design references.
7. **Promote checks** — checklist items that failed twice during the build, with the proposed lint rule or test.
8. **Unfinished** and **🙋** items.

Only ✅ or ❌. A ❌ sends the task back to the Loop (same cap); what cannot be fixed stays listed and the user decides between *Blocked* and *Done with exceptions*.

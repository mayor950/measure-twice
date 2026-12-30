# Audit Log — note-pinning

## Gates
| Time | Gate | Document & version | Decision | Notes |
|---|---|---|---|---|
| 2026-01-05 10:12 | G1 | requirements v0.1 | approved → v1.0 | Q1 = 10 |
| 2026-01-05 10:40 | G2 | design v0.1 + prototype | approved → v1.0 | new dev dependency fast-check approved |
| 2026-01-05 10:52 | G3 | tasks v0.1 | approved → v1.0 | |

## Decisions & Assumptions
- 2026-01-05 10:30 — Timestamp instead of boolean (see design, alternatives).
- 2026-01-05 11:20 — Split the limit check from `pin.ts` into `pinLimit.ts` for the 200-line rule (mechanical, not a CR).

## Change Requests
- none

## Task Log
| Time | Task | Plan (Discover) | Files changed | Machine (id → result) | Checklist |
|---|---|---|---|---|---|
| 11:02 | 1 | column + migration only | db/migrations/0012_pinned_at.sql | pin-t01-1 → done | code 6/6 |
| 11:25 | 2 | endpoints + tests; no UI | src/server/notes/pin.ts, pinLimit.ts, __tests__/pin.test.ts | pin-t02-1 → failed (409 code) · pin-t02-2 → done | code 6/6 |
| 11:41 | 3 | query + PBT | src/server/notes/list.ts, __tests__/list.prop.test.ts | pin-t03-1 → done | code 6/6 |
| 12:05 | 4 | two components, 6 states | PinButton.tsx, PinnedSection.tsx (+ tests) | pin-t04-1 → done · pin-t04-2 → done | round 1: visual 6/7 (radius 12 → token 16) · round 2: code 6/6 · visual 7/7 |
| 12:20 | 5 | harness + fixtures | app/dev/note-pinning/page.dev.tsx, fixtures.ts | pin-t05-1 → done | code 6/6 |

# Review — note-pinning

| Item | Value |
|---|---|
| Reviewer | fresh sub-agent (spec + diff + logs only) |
| Based on | requirements v1.0 · design v1.0 · tasks v1.0 |
| Final verification | `pin-review-1` (check) → done |
| Result | ✅ all passed (10/10 criteria · 48/48 cells) |

## 1. Acceptance Criteria
| Criterion | Result | Evidence |
|---|---|---|
| 1.1 | ✅ | pin.test.ts "pins an unpinned note" |
| 1.2 | ✅ | pin.test.ts "unpin restores order" |
| 1.3 | ✅ | pin.test.ts "rejects the 11th pin with PIN_LIMIT"; screens/list-pin-limit-375-light-en.png |
| 1.4 | ✅ | PinButton.test.tsx "rolls back on error"; screens/list-pin-failed-375-light-en.png |
| 2.1 | ✅ | list.prop.test.ts P1 (200 runs) |
| 2.2 | ✅ | list.test.ts "orders by updated_at within section" |
| 2.3 | ✅ | pin.test.ts P2 |
| 3.1 | ✅ | list endpoint has no per-device state (list.ts:12) |
| NFR p95 < 300 ms | ✅ | logs/pin-review-1.log: bench p95 41 ms (local) |
| Out-of-scope respected | ✅ | scope check below |

## 2. Checklists
- Code: ✅✅✅✅✅✅ (6/6)
- Visual (light): ✅✅✅✅✅✅✅ (7/7) · Visual (dark): ✅✅✅✅✅✅✅ (7/7)

## 3. State Matrix
| Screen · state | Cells | Evidence | Result |
|---|---|---|---|
| Note list · normal | 8 | screens/list-normal-*.png vs prototype.html#state=normal | ✅ |
| Note list · loading | 8 | screens/list-loading-*.png | ✅ |
| Note list · empty | 8 | screens/list-empty-*.png | ✅ |
| Note list · error | 8 | screens/list-error-*.png | ✅ |
| Note list · pin-limit | 8 | screens/list-pin-limit-*.png | ✅ |
| Note list · pin-failed | 8 | screens/list-pin-failed-*.png | ✅ |

## 4. Scope Check
| Changed file | In file plan? | Reason if not |
|---|---|---|
| src/server/notes/pinLimit.ts | no | split from pin.ts for the 200-line rule (audit 11:20) |

## 6. Promote Checks
| Checklist item | Failed | Proposed rule / test |
|---|---|---|
| Visual 4 (radius from tokens) | once | — (below threshold of 2) |

## 8. 🙋 Human-only / please look
- Run migration 0012 on production before deploying.
- Optional: look at `/dev/note-pinning?w=375&theme=dark&loc=zh` on your phone.

> Status: Approved v1.0 · Based on: requirements v1.0

# Design Document

## Overview
Add a nullable `pinned_at` timestamp to notes, a pin/unpin endpoint, and sort by `(pinned_at IS NULL, updated_at DESC)`.
**Alternatives considered:** boolean `pinned` — rejected: a timestamp costs nothing and leaves room for "recently pinned" later without another migration.

## Components and Interfaces
| Method & path | Purpose | Input | Output | Errors | Idempotent |
|---|---|---|---|---|---|
| PUT /api/notes/:id/pin | pin | — | note | 404, 409 PIN_LIMIT | yes |
| DELETE /api/notes/:id/pin | unpin | — | note | 404 | yes |

## Data Models
- `notes.pinned_at timestamptz NULL` · migration 0012 — dev: agent (`db-reset`) · production: 🙋
- Existing rows: NULL (unpinned)

## Reuse Candidates
| Need | Candidate | Licence | Last release | Adoption | Size / bundle | Ships to users? | Alternatives | Verdict |
|---|---|---|---|---|---|---|---|---|
| Property-based tests for P1 | fast-check | MIT | within 3 months | ~5M/week | dev only | no | hand-written loops | **Adopt** (dev-only, approved at G2) |
| Optimistic update + rollback | TanStack Query mutations | MIT | already a dependency | — | 0 (already shipped) | yes | custom state | **Adopt** (no new dependency) |

## References
No new screen — the pinned section extends the existing note list, so the project's standing references apply (design/references.md). No new study.

## Screens & States
Visual authority: design/system.html · Prototype: [prototype.html](prototype.html)
| Screen | State | Prototype link |
|---|---|---|
| Note list | normal (pinned + regular) | prototype.html#state=normal |
| Note list | loading | prototype.html#state=loading |
| Note list | empty | prototype.html#state=empty |
| Note list | error (list failed) | prototype.html#state=error |
| Note list | pin-limit (11th pin) | prototype.html#state=pin-limit |
| Note list | pin-failed (rolled back) | prototype.html#state=pin-failed |
Widths 375 / 1280 · Themes light / dark · Locales en / zh → 6 × 2 × 2 × 2 = 48 cells.
Preview harness: `/dev/note-pinning` (`app/dev/note-pinning/page.dev.tsx`, fixtures for all 6 states).

## Correctness Properties
- P1: For all lists, every pinned note precedes every unpinned note.
- P2: Pin/unpin never changes `updated_at`.

## File Plan
| File | New / modify | Est. lines | Serves |
|---|---|---|---|
| db/migrations/0012_pinned_at.sql | new | 3 | 1.1–1.2 |
| src/server/notes/pin.ts | new | 60 | 1.1–1.4 |
| src/server/notes/list.ts | modify | +4 | 2.1–2.2 |
| src/features/notes/PinButton.tsx | new | 70 | 1.1–1.4 |
| src/features/notes/PinnedSection.tsx | new | 60 | 2.1 |
| app/dev/note-pinning/page.dev.tsx | new | 80 | preview harness |
| src/features/notes/fixtures.ts | new | 50 | preview harness |
| src/server/notes/__tests__/pin.test.ts | new | 90 | 1.x, P2 |
| src/server/notes/__tests__/list.prop.test.ts | new | 40 | P1 |

## Risk & Human-only Check
| Area | Conclusion |
|---|---|
| Schema | new nullable column, backward compatible |
| Auth | endpoints use the existing owner check |
| New dependencies | fast-check (dev only) — approved at G2 |
| Others | not touched |

### 🙋 Human-only steps
- Run migration 0012 on production before deploying.

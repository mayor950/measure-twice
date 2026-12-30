> Status: Approved v1.0 · Route: Feature spec (requirements-first) · Size: M

# Requirements Document

## Introduction
People with many notes lose the few they use every day. Pinning keeps up to 10 chosen notes at the top of the list on every device.

## Sources
- docs/product-rules.md §3 "Note list order"
- User request, 2026-01-05

## Requirements

### Requirement 1: Pin and unpin
**User Story:** As a signed-in user, I want to pin a note, so that it stays at the top of my list.
**Source:** user request

#### Acceptance Criteria
1. WHEN a user selects "Pin" on an unpinned note THEN THE SYSTEM SHALL mark it pinned and show it in the pinned section within 1 s
2. WHEN a user selects "Unpin" on a pinned note THEN THE SYSTEM SHALL return it to the regular list at its updated-at position
3. IF a user already has 10 pinned notes and selects "Pin" THEN THE SYSTEM SHALL keep the note unpinned and show "You can pin up to 10 notes"
4. IF the pin request fails THEN THE SYSTEM SHALL restore the previous state and show a retry message

### Requirement 2: List order
**User Story:** As a user, I want pinned notes first, so that I find them without scrolling.
**Source:** product-rules §3

#### Acceptance Criteria
1. THE SYSTEM SHALL list pinned notes before unpinned notes
2. THE SYSTEM SHALL order notes inside each section by updated-at, newest first
3. WHEN a note is pinned or unpinned THEN THE SYSTEM SHALL NOT change its updated-at

### Requirement 3: Sync
**User Story:** As a user with two devices, I want pins to follow me.
**Source:** user request

#### Acceptance Criteria
1. WHEN a note is pinned on one device THEN THE SYSTEM SHALL show it pinned on the user's other signed-in devices after their next list refresh

## Out of Scope
- Sharing pinned state with collaborators
- Manual ordering inside the pinned section
- Different pin limits per plan

## Non-functional Requirements
- Pin / unpin p95 < 300 ms server time

## Open Questions
| # | Question | Recommended | Why |
|---|---|---|---|
| Q1 | Pin limit | 10 — approved at G1 | keeps the section scannable |

## Version History
| Version | Date | Change | Reason |
|---|---|---|---|
| 0.1 | 2026-01-05 | First draft | |
| 1.0 | 2026-01-05 | Approved at G1 (Q1 = 10) | |

> Status: Approved v1.0 · Based on: requirements v1.0 · design v1.0 · Progress: 7 / 7

# Implementation Plan

- [x] 1. Add `pinned_at` column and migration
  - _Requirements: 1.1, 1.2_
  - _Depends: —_
  - _Verify: check_
- [x] 2. Pin / unpin endpoints with the 10-pin limit
  - [x] 2.1 Endpoints and owner check
  - [x] 2.2 Unit tests for 1.1–1.4 and P2
  - _Requirements: 1.1, 1.2, 1.3, 1.4, 2.3_
  - _Depends: 1_
  - _Verify: check_
- [x] 3. List order pinned-first
  - [x] 3.1 Query change
  - [x]* 3.2 Property-based test for P1
  - _Requirements: 2.1, 2.2, 3.1_
  - _Depends: 1_
  - _Verify: check_
- [x] 4. PinButton and PinnedSection (all six states, both themes, en / zh)
  - _Requirements: 1.1–1.4, 2.1_
  - _Depends: 2, 3_
  - _Verify: check_
- [x] 5. Preview harness `/dev/note-pinning` with fixtures for every Screens & states row
  - _Requirements: all UI criteria_
  - _Depends: 4_
  - _Verify: check_
- [x] 6. Fill test gaps
  - _Verify: check_
- [x] 7. Write back — note in docs/product-rules.md §3

## 🙋 Human-only
- Run migration 0012 on production before deploying.

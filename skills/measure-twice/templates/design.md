> Status: Draft v0.1 · Based on: requirements v1.0

# Design Document

## Overview
<One paragraph.>
**Alternatives considered:** <option — why not>

## Architecture
```mermaid
flowchart LR
  A[Client] --> B[API] --> C[(DB)]
```

## Components and Interfaces
| Method & path | Purpose | Input (validated) | Output | Errors | Idempotent |
|---|---|---|---|---|---|

## Data Models
- New / changed fields:
- Migration: <id> — dev: agent (watcher kind) · production: 🙋
- Existing rows:

## Reuse Candidates
<!-- references/reuse.md · "none needed" with a reason if nothing generic is involved -->
| Need | Candidate | Licence | Last release | Adoption | Size / bundle | Ships to users? | Alternatives | Verdict |
|---|---|---|---|---|---|---|---|---|

## References
<!-- visual flag on, new or redesigned screen · references/inspiration.md · study: ./references.md -->
| Reference | URL | Learn | Avoid | Maps to |
|---|---|---|---|---|
Synthesis: <3–5 decisions the prototype follows> · Image sources: <own / generated / licensed stock + licence>

## Screens & States
<!-- only when the visual flag is on; prototype: ./prototype.html -->
Visual authority: <design system / prototypes from config>
| Screen | States | Prototype link |
|---|---|---|
| <screen> | normal · loading · empty · error · <domain states> | prototype.html#state=normal |
Widths: <from config> · Themes: <…> · Locales: <…>
Preview harness: <route, e.g. /dev/feature-name>

## Error Handling
- …

## Correctness Properties
- P1: For all <inputs>, <invariant>. → property-based test / example tests

## File Plan
| File | New / modify | Est. lines | Serves |
|---|---|---|---|

## Risk & Human-only Check
| Area | Conclusion |
|---|---|
| Schema / migrations | not touched / … |
| Money / credits | not touched / … |
| Auth / permissions | not touched / … |
| Deletion of user data | not touched / … |
| Public API / URLs | not touched / … |
| New dependencies | none / listed in Reuse Candidates, each needs approval |
| Performance budget | … |

### 🙋 Human-only steps
- none / …

## Testing Strategy
- Unit: … · Integration: … · E2E: needed / not needed (why)
- Verification kinds: `check` per task, `e2e` at review

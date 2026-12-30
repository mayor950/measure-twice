# Gates

## Self-check before any gate
Fix these before asking; do not hand them to the user.
- Every criterion is EARS-shaped, observable and testable (references/ears.md).
- No two criteria contradict each other or an authority document.
- Out-of-scope is not empty; non-functional requirements that matter are present.
- Every open item is marked `[NEEDS CONFIRMATION]` with a recommendation.
- Design: every planned file is listed with an estimate; every risk area has a conclusion; the reuse table is filled (or "none needed" with a reason); every candidate marked Adopt has a licence on the allow list; for new screens, the reference study exists and the prototype cites it.
- Tasks: full traceability both ways; human-only steps marked 🙋.

## What the user sees
```
G1 · Requirements ready — note-pinning (Feature · M)
• 4 requirements, 13 acceptance criteria; out of scope: sharing pinned notes, pin limits per plan
• Decided myself (logged): pinned notes sort by updated_at, not pin time
• 2 items resolved with my recommendation (see Open questions)
→ requirements.md
[choice] Max pinned notes per user? ① 10 (recommended — keeps the list scannable) ② unlimited ③ other
[choice] Approve requirements? ① Approve ② Change something
```
Rules:
- At most 5 summary lines. Plain language; no jargon the user did not use.
- At most 3 questions; recommendation first, always an "other" option.
- Link the file; do not paste the whole document into chat.
- If the host has interactive choice cards, use them; otherwise number the options.

## Approval words
"approve", "LGTM", "ok", "go", "可以", "批准", "没问题" and equivalents approve the gate. Anything else is feedback: revise, bump the patch version (v0.1 → v0.2) and present the gate again.

## Status lifecycle (first line of each spec document)
`> Status: Draft v0.1` → `Approved v1.0` → (change request) `Draft v1.1` → `Approved v1.1`.
Spec-level status in the spec root `CHANGELOG.md`: Draft · In progress · In review · Done · Blocked · Abandoned.

## Record every gate in audit.md
| time | gate | document & version | decision | notes |

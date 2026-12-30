# Bugfix spec

Find the root cause, change what must change, and **prove** that what must not change did not.

Files in `<spec root>/<bug-name>/`: `bugfix.md` → `design.md` → `tasks.md`, plus `audit.md` and `review.md`.

## A. bugfix.md (template: templates/bugfix.md)
- **Summary** and where it was reported.
- **Reproduction** — exact steps, environment, data; "not yet reproduced" is allowed, then task 1 reproduces it.
- **Current behaviour** `C-n: WHEN … THEN the system …`
- **Expected behaviour** `E-n: WHEN … THEN THE SYSTEM SHALL …`
- **Unchanged behaviour** `U-n: WHEN … THEN THE SYSTEM SHALL CONTINUE TO …` — neighbouring paths, other roles, locales, data shapes, themes.
- **Constraints**, **Out of scope**, **Open questions**.

**Gate G1 — bug analysis** (size S: may share the design gate).

## B. design.md
- **Root cause** with `file:line` evidence. "Probably" is not a root cause; if unsure, task 1 is an investigation with a written conclusion.
- **Fix approach** and alternatives.
- **Properties to test:** the defect reproduces now; the fix gives E-n; U-n still holds.
- Visual bugs: add the broken state to the preview harness as a fixture (before / after screenshots become evidence).
- File plan, risk & human-only check.

**Gate G2 — design.**

## C. tasks.md
1. A failing test (or fixture for visual bugs) that reproduces C-n — the run must fail for the expected reason; record that.
2. The fix.
3. The test passes; every U-n test passes.
4. Fill test gaps · Write back.

**Gate G3 — tasks.**

# EARS — writing acceptance criteria that can be checked

EARS (Easy Approach to Requirements Syntax) keeps each criterion to one trigger and one observable response.

| Pattern | Template | Use for |
|---|---|---|
| Ubiquitous | THE SYSTEM SHALL <response> | always-true properties |
| Event-driven | WHEN <trigger> THEN THE SYSTEM SHALL <response> | most behaviour |
| State-driven | WHILE <state> THE SYSTEM SHALL <response> | modes, ongoing conditions |
| Unwanted behaviour | IF <unwanted condition> THEN THE SYSTEM SHALL <response> | errors, abuse, limits |
| Optional feature | WHERE <feature is enabled> THE SYSTEM SHALL <response> | flags, plans, settings |
| Complex | WHILE <state>, WHEN <trigger> THEN THE SYSTEM SHALL <response> | combinations — use sparingly |

## A criterion is good when
- the response is **observable** (a screen state, an HTTP status, a stored value, a log line, an email) — not "works well";
- it has **one** trigger and **one** response — split anything with "and" in the response if the parts can fail separately;
- numbers have **units and limits** ("within 2 s at p95", "at most 3 per minute");
- it names **who** when roles matter ("WHEN a signed-out visitor …");
- a reviewer could write a test for it without asking you anything.

## Numbering (Kiro-compatible)
`Requirement 2`, criterion `3` → referenced as **2.3** in tasks (`_Requirements: 2.3_`) and in the review.
Bug analyses use **C-n** (current, defect), **E-n** (expected), **U-n** (unchanged).

## Words to avoid in criteria
fast, easy, intuitive, robust, user-friendly, appropriate, etc., and/or, as needed, if possible.

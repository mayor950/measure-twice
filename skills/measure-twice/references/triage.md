# Triage: route, size and visual flag

## 1. Route
Answer in order; the first "yes" decides.
1. Does the change touch a **risk area**? Database schema or migrations · money, credits, billing, payouts, rankings that pay out · authentication, authorization, roles · deleting or rewriting user data · a public API or a URL others depend on · security controls · a new external or paid service · a new runtime dependency · anything under *Human-only* in the config.
   → **Feature spec** or **Bugfix spec** with full gates. Never Direct or Quick.
2. Is existing behaviour wrong (a defect, a regression, a crash)? → **Bugfix spec**.
3. Is it tiny and contained: copy, styling within existing tokens, a one-file fix, no behaviour contract change, no new dependency? → **Direct**.
4. Is it well understood, or did the user explicitly ask for speed? → **Quick spec**.
5. Otherwise → **Feature spec**.

When unsure, pick the more careful route and say why. If a Direct change turns out to touch question 1 or 2, stop and re-triage.

## 2. Feature spec variant
| Requirements-first (default) | Design-first |
|---|---|
| desired behaviour known; architecture open | architecture, algorithm or hard constraint already fixed; or the user starts from a sketch/screenshot |
| requirements → design → tasks | design (+ prototype) → requirements (derived, EARS) → tasks |

## 3. Size
| Size | Shape | Effect |
|---|---|---|
| S | 1–3 files, one module | Bugfix: analysis and design may share one gate |
| M | one module, several files | normal |
| L | several modules or > ~800 changed lines | split into specs that can ship independently; link them in the spec root `CHANGELOG.md` |

## 4. Visual flag
**On** when users will see a difference: a screen, a component, layout, copy placement, an email, a generated image. Then `visual.md` applies: a reference study for new or redesigned screens (`inspiration.md`), prototype at the design gate, preview harness task, visual checklist, visual review evidence.
Direct changes with the flag on still run the visual checklist and give the human a preview link.
Quick specs with the flag on still produce a prototype; it is shown at the single gate.

## 5. The triage line
`Route: Feature spec (requirements-first) · size M · risk: none · visual: on · 3 gates`

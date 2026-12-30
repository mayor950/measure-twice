# Measure Twice config

## Specs
- root: .kiro/specs
- naming: kebab-case
- language: follow-user

## Authority (highest first)
1. <path> — <what it governs>

## Visual
- authority: <design system doc, tokens file, reference prototypes>
- breakpoints: 375, 1280
- themes: light
- locales: en
- preview-route: /dev/{feature}
- references: <standing references, e.g. "product UI: Linear, Stripe; editorial: The Guardian, Financial Times">
- galleries: Framer template marketplace, Webflow showcase   # where to look for new screens

## Dependencies
- allow: MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, ISC, 0BSD
- deny: GPL, AGPL, SSPL, non-commercial, no licence
- freshness-months: 12
- candidates-file: docs/oss-candidates.md
- budget: <e.g. page JS ≤ 200 kB gzip>

## Verify
- adapter: commands
- kinds:
  - test: <command>
  - check: <command>
- default-kind: check

## Environments
- dev: agent-operable through kinds <…>
- production: human-only

## Checklists
### Code
1. No placeholders or omitted code
2. Types explicit at boundaries; no escape hatches
3. Errors handled; user-facing errors actionable
4. User-facing text from message files
5. Files within the size limit
6. No secrets or environment URLs in code
### Visual
1. Tokens only
2. Effects only where allowed
3. Project icon set only
4. Token scale; matches prototype
5. Accent colour only in allowed places; one primary action per view
6. Motion tokens; reduced motion respected
7. All breakpoints; targets ≥ 44 px; contrast ≥ 4.5:1; all interactive states

## Human-only
- Production database migrations or data changes
- Deployments, publishing, pushing to shared branches
- Real payments, real secrets, deleting real user data

## Cadence
- after-tasks-gate: run-all
- max-fix-rounds: 3

## Commit
- policy: none

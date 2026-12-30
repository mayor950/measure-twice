# Measure Twice config

## Specs
- root: .kiro/specs
- language: en

## Authority (highest first)
1. docs/product-rules.md — product rules
2. .kiro/steering/*.md — stack and structure
3. design/system.html — visual authority

## Visual
- authority: design/system.html, src/styles/tokens.css
- breakpoints: 375, 1280
- themes: light, dark
- locales: en, zh
- preview-route: /dev/{feature}
- references: design/references.md (Things 3 list density, Apple Notes pinned section; avoid: Notion sidebar)

## Dependencies
- allow: MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, ISC
- freshness-months: 12

## Verify
- adapter: request-file
- kinds: test, check, db-reset
- default-kind: check

## Environments
- dev: agent-operable through db-reset (deletes all local notes, keeps the demo user)
- production: human-only

## Human-only
- Production migrations · deployments · deleting user data

## Commit
- policy: per-task

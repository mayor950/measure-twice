# Project config: `.measure-twice/config.md`

Plain Markdown, owned by the humans. The agent reads it and never edits the Checklists or Human-only sections. Every section is optional; defaults are shown.

```markdown
# Measure Twice config

## Specs
- root: .kiro/specs            # default: .kiro/specs if .kiro/ exists, else specs/
- naming: kebab-case           # or: dated (20260105-note-pinning)
- language: follow-user        # or: en, zh-CN, ja, …

## Authority (highest first)
1. docs/decisions.md — product rules; append approved new rules under "Changelog"
2. docs/conventions.md — code rules
3. docs/specs/*.md — per-page specs; write back with a dated "Note" at the end

## Visual
- authority: design/system.html, design/prototypes/*.html, src/styles/tokens.css
- breakpoints: 375, 1280
- themes: light, dark
- locales: en, zh-CN
- preview-route: /dev/{feature}
- references: <standing references, e.g. "product UI: Linear, Stripe; editorial: The Guardian, Financial Times">
- galleries: Framer template marketplace, Webflow showcase   # where to look for new screens
- dev-only: *.dev.tsx files; 404 outside development

## Dependencies
- allow: MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, ISC, 0BSD
- deny: GPL, AGPL, SSPL, non-commercial, no licence
- freshness-months: 12
- candidates-file: docs/oss-candidates.md
- budget: <e.g. page JS ≤ 200 kB gzip>

## Verify
- adapter: commands            # commands | request-file | manual
- kinds:
  - test: npm test
  - check: npm run lint && npm run typecheck && npm test && npm run build
  - e2e: npx playwright test
- default-kind: check
- timeout-minutes: 20

## Environments
- dev: agent-operable through kinds db-setup, db-reset (announce what db-reset deletes)
- production: human-only

## Checklists
### Code
1. No placeholders or omitted code
2. No `any`, `@ts-ignore` or non-null assertions
3. Errors handled; user-facing errors are actionable
4. All user-facing strings in messages/
5. Files ≤ 200 lines
6. No secrets or environment URLs in code
### Visual
1. Colours, spacing, radii only from tokens (ESLint enforces colours)
2. Gradients and glows only where DESIGN.md allows
3. Icons from the project's icon set only, at its stroke width
4. Radii from the token scale (cards, dialogs and buttons as the design system defines them)
5. Accent colour only in its allowed places; one primary button per view
6. Motion from the motion tokens; reduced motion respected
7. 375 and 1280 correct; targets ≥ 44 px; hover only under (hover: hover); contrast ≥ 4.5:1; hover/active/focus/disabled

## Human-only
- Production database migrations or data changes
- Deployments, publishing, pushing to shared branches
- Real payments, real secrets, deleting real user data

## Cadence
- after-tasks-gate: run-all      # or: pause-after-each-task
- max-fix-rounds: 3
- max-tool-calls-per-task: 0     # 0 = no budget

## Commit
- policy: none                   # none | per-task | per-spec
```

With `adapter: request-file`, kinds and their commands live in `.measure-twice/watch.json` (`tools/watcher/`); the agent only needs the kind names. The watcher never runs anything that is not in that file.

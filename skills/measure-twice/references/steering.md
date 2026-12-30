# Steering: the project's standing context

## Where to look (later sources override earlier ones on conflict)
1. Global: `~/.kiro/steering/*.md` (when readable).
2. Repository-wide agent files: `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`.
3. Workspace steering: `.kiro/steering/*.md` and `.measure-twice/steering/*.md`.
4. **Authority documents** listed in `.measure-twice/config.md` — these outrank all steering for product rules.

## Kiro inclusion modes (front matter at the top of a steering file)
| `inclusion:` | Load it when |
|---|---|
| `always` (or no front matter) | every time |
| `fileMatch` + `fileMatchPattern: "<glob>"` | the task touches files matching the glob |
| `manual` | the user references it (`#name`) or the config lists it for this spec |
| `auto` + `description:` | the request matches the description |

Steering is context, not a task list. Keep the instructions it contains; do not copy it into specs — cite it.

## No steering yet?
At the first gate, offer to draft the three foundation files from a repository scan:
- `product.md` — purpose, users, key features, business rules worth knowing;
- `tech.md` — stack, versions, libraries, build/test commands, constraints;
- `structure.md` — layout, naming, import rules, file-size limits.
Write them to `.kiro/steering/` when `.kiro/` exists, else `.measure-twice/steering/`. Mark anything inferred as `[NEEDS CONFIRMATION]`.

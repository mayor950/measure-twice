# Measure Twice and Kiro

Measure Twice re-implements the spec workflow that Kiro documents publicly (kiro.dev/docs/specs and /steering) as a portable skill, and adds the parts that matter most when the person approving the work does not read code. It is not affiliated with Kiro or AWS.

## What carries over
| Kiro capability | In Measure Twice |
|---|---|
| Feature specs: requirements → design → tasks, requirements-first or design-first | Same, `references/feature.md` |
| EARS acceptance criteria | Same, plus a writing checklist (`references/ears.md`) |
| Bugfix specs: current / expected / unchanged behaviour, root cause, regression tests | Same, with "reproduce with a failing test first" as task 1 |
| Quick Spec: questions up front, no gates in between | Same, with one gate on tasks and suggestions visibly marked |
| Task list with status, sub-tasks, optional `*` sub-tasks | Same syntax; files stay readable by Kiro |
| Parallel task execution in dependency waves | Same idea via `_Depends:_`, when the host has sub-agents |
| Correctness properties / property-based tests | A design section; PBTs when the project has a library |
| Steering: product / tech / structure, inclusion modes, AGENTS.md | Read the same files and modes; can draft them for you |

## What Measure Twice adds
| Addition | Why |
|---|---|
| **Loop Engineering** per task: discover → execute → verify (machine + fixed checklist) → fix ≤ 3 → persist | The agent is never its own judge; failures are capped and reported as instructions; context stays clean |
| **Visual layer**: design-system authority, `prototype.html` at the design gate with deep links per state, dev-only preview harness with fixtures | Kiro's design.md is text and diagrams; people approve looks by seeing them, and reviewers need every state on screen |
| **Reference-driven design**: 3–8 references (standing references, competitors, template galleries such as the Framer marketplace, counter-examples) studied before the prototype; learn structure, never copy assets | Agents left alone draw the average website; a written study gives the approver a shared vocabulary |
| **Reuse before build**: open-source candidate table (licence, maintenance, size), licence allow-list in config, every new runtime dependency approved at a gate | Don't rebuild what exists; don't import licence or supply-chain risk by accident |
| **Fresh-judge review** (sub-agent or cold read) and **promote checks to code** | Removes the author's bias; repeated checklist failures become lint rules or tests |
| **Automatic triage** (Direct · Quick · Feature · Bugfix) with risk areas that always force full gates | One entry point; small things stay small, risky things never get rushed |
| **Gate format for non-coders**: ≤ 5 lines, ≤ 3 questions, recommendation first | Approvals people can actually give from a phone |
| **`[NEEDS CONFIRMATION]` with a recommended answer** | Guesses never become requirements silently |
| **Change requests** with document versions during implementation | The spec stays true; deviations are approved, not slipped in |
| **`audit.md`**: gates, decisions between gates, CRs, per-task verification ids | Anyone (or a new session) can see why and resume |
| **Binary review with evidence + scope check** (`review.md`) | Stops "looks good to me"; catches unplanned edits |
| **Verification adapters**: commands · request-file watcher · manual | Works for agents that cannot run a shell |
| **Authority documents** and write-back | Specs sit under your existing decision records instead of competing with them |
| **Human-only list** | Production, money, secrets and deletion are never executed by the agent |
| Runs in any agent that can read a skill or a prompt | No IDE lock-in |

## What Measure Twice does not do
- No IDE panel, no task buttons, no hooks engine. Use your agent's own UI and, if you need event-driven automation, your host's hooks or schedules.
- It cannot make an agent smarter than it is; it makes its work checkable.

## Other open-source options
If you want a CLI that scaffolds slash commands, look at GitHub Spec Kit. If you want long-running autonomous implementation with sub-agent reviewers across many coding agents, look at cc-sdd. Measure Twice aims at a different spot: one skill, few gates, governance, and agents without a shell.

# Reuse before build — search open source first, adopt deliberately

Writing a CSV parser, a Chinese simplified→traditional converter or a retry helper from scratch wastes the user's time and adds bugs. Pulling in a random package adds licence, security and size risk. This step makes the choice explicit.

## 1. When to search
During design, for every capability in the file plan that is **generic** — not specific to this product's rules:
parsing and formats · dates and time zones · i18n and script conversion · charts · rich text · search and fuzzy matching · image processing · PDF / email rendering · auth providers · rate limiting · testing, accessibility and e2e tooling · CI and monitoring.
Also search when the user asks "is there something that already does this?".

Product rules, scoring, pricing and anything in the authority docs are **never** outsourced to a dependency.

## 2. Where to search
The project's package registry (npm, PyPI, crates.io, Maven…), GitHub search and topics, and the docs of the framework already in use (it often has the feature built in — prefer that). Check first whether an existing dependency already covers it.

## 3. Candidate table (in `design.md → Reuse candidates`)
| Need | Candidate | Licence | Last release / commit | Adoption (stars or weekly downloads) | Size / bundle impact | Ships to users? | Alternatives | Verdict |
|---|---|---|---|---|---|---|---|---|

Verdict is one of: **Adopt** · **Adopt later** (record only) · **Learn only** (read its approach, write our own — e.g. a project under an incompatible licence) · **Reject** (why).

Check, and write down where you checked:
- **Licence** against `.measure-twice/config.md → Dependencies → allow` (default MIT, Apache-2.0, BSD-2/3-Clause, ISC, 0BSD; deny GPL, AGPL, SSPL, "non-commercial" and no-licence). For a dual-licensed package, record which licence applies. Unknown licence → Reject.
- **Maintenance:** a release or commit within the config's freshness window (default 12 months), open security advisories, number of maintainers.
- **Weight:** install size and, for front-end code, the effect on the page's JS budget; prefer tree-shakeable and dynamically imported options.
- **Runs where:** dev-only tooling is lower risk than code that ships to users or touches their data.

## 4. Adopting
- A **new runtime dependency is a risk area**: list it at the design gate with its verdict line; the human approves each one. Dev-only tools may be approved as a group.
- Pin the version range the project uses, add it in its own task, and verify the build and size budget in that task.
- "Adopt later" items go to a project-level `docs/oss-candidates.md` so they are not re-researched next time.
- **Learn only** means reading design and behaviour, not copying code. If any code is copied (allowed licences only), keep its licence header and add it to `THIRD_PARTY_NOTICES` (or the project's equivalent).

## 5. In review
- Every new dependency in the lockfile diff appears in the candidate table with an approved verdict; extras are ❌.
- Licence still matches the allow list at the installed version.

# Visual layer — show, don't describe

Text specs are a poor contract for anything people look at: "a compact card with a subtle badge" means something different to everyone. The visual layer gives the approver something to click before any code exists, and gives the reviewer something to look at for every state after.

**Turn it on** when the triage visual flag is on: the change alters anything a user sees (a screen, a component, copy placement, an email, a share image).

## 1. Visual authority (project level, set once)
- The project's **design system** (tokens file + the design-system preview page) and **reference prototypes** (clickable HTML pages of key screens) are the visual authority. For visual values — sizes, radii, spacing, colours, motion, breakpoints — they outrank numbers written in spec text.
- List them in `.measure-twice/config.md → Visual → authority`. Read them by searching for the component or class you need; preview pages can be large.
- **No design system yet?** At the first UI design gate, offer to bootstrap `design/system.html` from `templates/design-system.html`. It ships with **three complete skins** — *Clear* (bright, modern), *Press* (warm editorial, serif headings, no bounce) and *Night* (dark) — that share one set of semantic token names, so a project can start from one of them and swap in its own values. When the project already has CSS / Tailwind / theme config, put those values into the template's `<style id="tokens">` block instead; the tables and contrast checks on the page read that block, so there is one place to edit. It becomes the authority once the user approves it.

### Minimum bar for the design-system page
The page is not done — and the gate does not pass — until **every** item below is on it. Missing items are listed in the gate summary as ❌, not hidden.

| § | Must show | Not enough |
|---|---|---|
| 0 | **What changed**: one row per token or component change — before, after, which section | "Updated colours" |
| 1 | **Colour**: every hue as a 50–900 scale with hex and contrast; a **scale → semantic token** table for every skin/theme; a contrast table for the pairs actually used (body, secondary, on-brand, soft badges, danger, inverse, control border, focus ring) with AA / AAA marks. Body text ≥ 4.5 : 1, controls and focus ≥ 3 : 1 | A row of swatches with no names or ratios |
| 2 | **Type**: size scale with fixed line heights, weights, line-height comparison, Latin + CJK (or the project's scripts) sample, tabular figures | One "Heading / Body" sample |
| 3 | **Radius, shadow, spacing** scales with token names and values | Prose description |
| 4 | **Containers**: card, panel, drawer, dialog — drawer and dialog openable, Esc closes, focus returns | Static pictures |
| 5 | **Motion**: duration and easing tokens, each with a **Play** button; spring/bounce, skeleton shimmer, number roll, enter/exit; a slow-motion switch; `prefers-reduced-motion` (and an on-page switch) degrades everything to instant | A table of milliseconds |
| 6 | **Base components**: buttons primary / secondary / ghost / danger × default / hover / active / focus / disabled / loading; input (default, focus, error, disabled), select, switch, checkbox, radio, tag, badge, alert, toast, tooltip, tabs, segmented control, progress | Default state only |
| 7 | **Product components** with realistic data: list card, data card, **empty state**, **error state** with a working retry | Lorem ipsum |
| 8 | **Page samples**: a list page and a detail page that link to each other, switchable between skins/themes | A screenshot |

Plus, for the whole page: a skin/theme switch and a **side-by-side compare** of two skins; every interactive element keyboard-reachable; no CDN, no web fonts, opens by double-click; no console errors (DOM lookups guarded, `history` / `location` calls in `try/catch`).

## 2. Spec prototype — `<spec>/prototype.html` (shown at the design gate)
A single static HTML file (template: `templates/prototype.html`): no build step, opens by double-click and on a phone, uses the project's token values.
- A toolbar outside the device frame switches the preview parameters: **width** (config breakpoints), **state** and **locale**. Controls that belong to the app itself — theme / skin, language as a user setting — go **inside the mock app** where a user would find them (its settings), not in the toolbar; list them in `<body data-in-app>`.
- The current combination lives in the URL hash (`prototype.html#w=375&theme=dark&loc=zh&state=empty`), so the design doc, the gate summary and the review can link to an exact cell.
- It must show **every row of the Screens & states matrix** in `design.md`:

| Screen | States | Notes |
|---|---|---|
| Note list | normal · loading · empty · error · pin-limit · pin-failed | widths 375 / 1280 · light / dark · en / zh |

States always include **loading · error · empty · normal** for anything that loads data, plus the domain states that change what is shown (limits, cold start, permissions, long text, many items).
- It is the visual contract for this spec, not production code. At the design gate, lead with the prototype link. After approval, visual changes go through a CR like any other spec change.
- Keep it honest: real copy in every configured locale, realistic data lengths (long names, large numbers), the configured breakpoints only.
- Make it look like the product, not a wireframe: tokens from the design system, every button state, real transitions (enter, toggle, toast) — the template and `examples/notes-app` show the level expected.

## 3. Preview harness (scaffold in the codebase)
Prototypes show intent; the harness shows the **real components** in every state without waiting for real data.
- A dev-only route per feature (config `preview-route`, e.g. `/dev/note-pinning`) renders the real components against **fixtures** for every row of the state matrix, with the same width / theme / locale switches.
- It must never ship: **two guards** — excluded from the production build, and a runtime check that returns 404 outside development.
  - Next.js: a dev-only page extension (`pageExtensions` includes `dev.tsx` only when `NODE_ENV !== 'production'`) → `app/dev/note-pinning/page.dev.tsx`.
  - Vite / SPA: register the route only under `import.meta.env.DEV`.
  - Storybook (or Ladle, Histoire) already in the project: use stories instead of a route.
  - Server-rendered or backend states: a dev-only fixture endpoint that creates, and can clean up, the data a state needs (same two guards).
- In `tasks.md`, the harness is its own task right after the first UI task, so every later UI task is verified against it.
- The final review lists the harness URLs per matrix cell.

## 4. Visual checklist (default 7; override in config)
1. **Tokens only** — no literal colours, sizes or arbitrary values in components; values come from the design tokens.
2. **Effects whitelist** — gradients, glows and shadows only where the design system allows them.
3. **Icons** — the project's icon set only, at its stroke/size; no emoji as UI.
4. **Scale** — radius, shadow, spacing and type sizes from the token scale; matches the prototype.
5. **Accent whitelist** — the brand/accent colour only in its allowed places; at most one primary action per view.
6. **Motion** — durations and easing from motion tokens; one-off animations short; `prefers-reduced-motion` respected.
7. **Responsive & accessible** — correct at every configured breakpoint; touch targets ≥ 44 px; hover effects only for hover-capable devices; text contrast ≥ 4.5 : 1; every interactive element has hover, active, focus and disabled states.
Run all 7 for each theme / skin the project has.

## 5. Visual review evidence
- **Host has a browser or screenshot tool:** open each matrix cell on the preview harness, save screenshots to `<spec>/screens/<screen>-<state>-<w>-<theme>-<loc>.png`, and compare them with the matching prototype cell. Differences that are not in an approved CR are ❌.
- **No browser:** list the harness URLs per cell in the review and in the final report as 🙋 "please look" items. The human's eyes are the judge of looks; the agent never marks a visual row ✅ without either a screenshot or the human's confirmation.

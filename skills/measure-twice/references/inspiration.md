# Reference-driven design — look at good work before drawing

Agents left alone draw the average website. A short, written study of a few strong references raises the bar and gives the approver a shared vocabulary ("like <reference A>'s masthead, not like <reference B>'s hero").

**Applies** when the visual flag is on and the change creates a new screen, a new page type, a landing page, or a visual redesign. Skip it for small changes inside an existing screen; reuse the project's existing reference board instead.

## 1. Find references (3–8)
Pick from, in this order:
1. The project's **standing references** in `.measure-twice/config.md → Visual → references` (e.g. "product UI: Linear, Stripe; editorial: The Guardian, Financial Times").
2. **Direct competitors and adjacent products** doing the same job well.
3. **Template galleries and showcases** where many finished pages can be compared side by side — for example the Framer template marketplace (filter by category: SaaS, fintech, AI, magazine, news, dark), Webflow showcase, or public design galleries. Templates are useful precisely because they are complete pages with real hierarchy and rhythm.
4. One or two **counter-examples**: pages that look polished but are wrong for this product (too loud, too dense, wrong tone). Saying what to avoid is as useful as saying what to copy.

Record each one: name, URL, why it was picked (one line). If the host has a browser, take a screenshot of the part you mean; otherwise link it and describe the part precisely.

## 2. Write the study — `<spec>/references.md` (or a project-level `design/references.md`)
For each reference, at most five lines:
- **Learn:** the one or two things worth taking — structure, information hierarchy, density, rhythm of sections, type scale relationships, how data is shown, a specific interaction.
- **Avoid:** anything that would not suit this product.
- **Maps to:** which screen / component in this spec it informs.

End with a **synthesis** of 3–5 bullets: the decisions the prototype will follow ("masthead + section rules like <reference A>; data panel on the right like <reference B>; no full-bleed video hero").

## 3. Rules
- **Learn structure, never copy assets.** No images, illustrations, icons, copy, logos, fonts or component code from a reference. Write this in the study header. Screenshots of references stay internal (not committed to public repos unless their licence allows).
- Record where every image in the prototype comes from (own, generated, or a licensed stock source with its licence) in the study or `design.md`.
- The project's design system still wins over any reference; references inform layout and rhythm, tokens decide values.
- When the user rejects a direction ("too stiff", "I want real photos like X"), add that reference with the user's words to the study and log it in `audit.md` — it becomes a standing reference for the next spec.

## 4. At the design gate
Lead with the prototype link, then one line: "Based on: <3 reference names> · avoided: <counter-example>". Link `references.md`.

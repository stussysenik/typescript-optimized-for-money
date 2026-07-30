# Readings

*Scholar entries: source, mechanism-level takeaway, spec-impact line.*

| Source | Takeaway | Spec impact | Caveat |
|---|---|---|---|
| `~/Desktop/breakdex-flutter` @ `7594bef`, v1.6.1 | A feature-complete product exists, is public, and charges nothing. 34 openspec changes, Next.js web mirror, no price surface in the released build. | Establishes the payer-shaped object the four language ideas lacked. Fixes the wedge as "price the finished thing". | Read 2026-07-30; 7 modified and 4 untracked paths in the working tree, so the tree is not the released state. |
| `breakdex-flutter/openspec/changes/add-web-first-release-and-monetization/proposal.md` | Monetization is already specified: web-first release, invite codes binding entitlement and config cohort, a $4.20–$9.99 offering band, staged web → iOS → Android. Rationale: no store review, instant updates, no 30% cut during validation. | This repo hosts no second launch program. Launch requirements route to this change. | Owner rulings dated 2026-07-08. The owner's 2026-07-30 position (App Store pricing, no Stripe) contradicts the web-first rail and is unreconciled. |
| `breakdex-flutter/openspec/AGENTS.md` | House convention: extend existing changes over new umbrellas; supersession is explicit and archived with a dated header and a named ruling. | `breakdex-app-store-launch` folds into the existing change or is archived under that rule. It cannot stand as a parallel umbrella. | The convention binds work done in that folder, not this one. |
| `breakdex-flutter/web-mirror/src/app/pricing/page.tsx` (untracked) | The only built price surface reads `$10 /month` and opens a placeholder Stripe test link (`buy.stripe.com/test_YOUR_STRIPE_LINK`). | Cannot ship: the link is a placeholder and the price contradicts the ruled band. | Untracked WIP. May be a sketch rather than an intended surface. |
| dinero.js, decimal.js, Stripe integer-cents convention | Correct decimal money arithmetic in TypeScript is a solved, packaged problem. | Removes money-as-a-type as a wedge: the pain is real but already served. | Named from working knowledge, not re-verified against current releases this session. |

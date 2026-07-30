# Thesis — TypeScript Optimized for Money

*Closed 2026-07-30. The question is answered; what remains is execution, and it
executes elsewhere. See "Where the build lives".*

## The question

"TypeScript that makes money." The provocation was a language where `$` is
grammatical — money as a first-class type rather than a `number` with
`toFixed(2)` stapled to it.

## The answer

Money is not missing from TypeScript's grammar. It is missing from the shipping
step.

Four shapes were on the table:

1. A DSL where money is a first-class type
2. A TypeScript library for correct money arithmetic
3. A platform that generates revenue-producing applications
4. The joke as an artifact — a language whose logo is `$`

All four fail the same test: none has a payer today. Shape 2 is also already
served — dinero.js, decimal.js, and Stripe's integer-cents convention cover
correct money arithmetic. Shape 1 costs years before its first dollar.

The git record holds a payer-shaped object that none of the four has: a finished
product with no price on it.

## The wound

`breakdex-flutter` is v1.6.1, feature-complete, public, and free. It has 34
change proposals, a design system, a spaced-repetition engine, and a Next.js web
mirror. It has never charged anyone. The gap between "built" and "paid" is not a
type system — it is a price, a page, and a submission.

That gap is what "optimized for money" names. The optimization target is
time-from-code-to-first-dollar, and the lever on it is the shipping step, not
the language.

## Where the build lives

The monetization program already exists and is partly executed. It is
`breakdex-flutter/openspec/changes/add-web-first-release-and-monetization`:
web-first release, invite-code entitlements, a $4.20–$9.99 offering band,
staged rollout to iOS then Android. Phases 1.0–1.5 have landed.

This repo does not host a second one. Two changes stating one launch will
disagree within a week.

| This repo owns | `breakdex-flutter` owns |
|---|---|
| The thesis and why the language idea lost | The product |
| The decision record for pricing shape | Every implementation spec |
| Nothing executable | The launch program and its ledger |

## Standing contradictions

Recorded, not resolved. Each blocks the launch until the owner rules.

1. **Price shape.** `web-mirror/src/app/pricing/page.tsx` (untracked WIP) reads
   `$10 /month` and opens a Stripe checkout link.
   `add-web-first-release-and-monetization` rules a $4.20–$9.99 band; the
   owner's later position was "label price to appstore, we might not even need
   Stripe". Three prices, two payment rails, one product.
2. **Duplicate umbrella.** `breakdex-flutter/openspec/changes/breakdex-app-store-launch`
   (untracked) restates App Store readiness, data integrity, and monetization
   that `add-web-first-release-and-monetization` already covers. Breakdex's own
   convention is "extend existing changes over new umbrellas".

## Open questions — owner's call, one-way doors

1. One-time price vs subscription. Store pricing vs Stripe.
2. Web-first (no review, instant updates, no 30% cut) vs App-Store-first.
3. Launch date, and whether Product Hunt is the channel.

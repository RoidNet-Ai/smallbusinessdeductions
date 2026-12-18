# smallbusinessdeductions

**Small Business Tax Deductions** - `com.roidnet.smallbusinessdeductions`

Every write-off, the number that caps it, the arithmetic worked out, and the
proof to keep. English and Arabic. Nothing is published: this repo holds the
build, the art and the copy.

## What is in it

- 152 deductions in 23 families (vehicle, home office, equipment, software,
  marketing, professional fees, travel, meals, education, insurance,
  retirement, bank and finance, start-up, contractors, premises, payroll,
  gifts, depreciation, inventory, business taxes, records and admin, shipping,
  and selling online). Each one: what it covers, the rule that limits it, the
  number that caps it, a worked example in dollars, what to keep as proof, and
  the mistake people make.
- 22 guides: how a deduction works, mileage methods, home office methods,
  quarterly estimates, recordkeeping, the audit folder, the first year month by
  month, a whole Schedule C walked line by line, a product business walked line
  by line, self-employment tax and the QBI deduction, records that answer a
  letter, and the January to April order of work. Seven of them are numbered
  procedures: splitting a mixed-use purchase, the exclusive-use test for a
  room, a trip with a weekend inside it, one account for the business, the
  two numbers that stop the underpayment penalty, the receipt habit, and the
  yearly sweep of subscriptions.
- A not-deductible screen: 11 claims that fail, with the alternative.
- 3 calculators: mileage at the published rate (2023 to 2026, both 2026 rates),
  the simplified home office (5 dollars a square foot, capped at 300), and a
  quarterly set-aside estimate (self-employment tax plus income tax at the
  user's rate).
- An expense log with per-family totals, a receipt photo on every entry
  (copied into the app folder on the device only, deleted with the entry),
  and PDF and CSV exports for the accountant.
- A checklist per business type (freelancer, driver, restaurant, online
  shop, trades, services, other) over the same 152 deductions: mark
  "I have this" or "Not for me", saved on the device; marking never
  unlocks a locked write-off.
- The 4 IRS quarterly estimated-payment dates (15 Apr / 15 Jun / 15 Sep /
  15 Jan, moved past weekends and legal holidays), next one first, with an
  optional local reminder 7 days and 1 day before. No account, no payment
  is ever sent by the app.
- Free slice (owner rule): the first 35% of every family, all 22 guides,
  the calculators, the checklist, the quarterly dates and the log. A
  rewarded ad opens one locked write-off for
  good. Pro opens everything and removes ads. Closing the first paywall
  shows the discount offer (pro_yearly_discount / pro_lifetime_discount).

## Look

Its own palette, nothing shared with the other RoidNet apps: ledger pine
(`#12352C`) and chalk paper (`#F3F5F2`) with one persimmon accent (`#E2542A`)
and brass (`#C08A2B`) for money. Fraunces for the few display lines, Almarai
for everything read at arm's length, and Arabic uses Almarai ExtraBold for the
same lines. Every screen and every flow step carries a drawn illustration from
one system: flat cut-paper shapes, no outlines, 33 scenes, drawn in code.

## Structure

    lib/content/       deductions (3 files), caps, family_steps, family_examples_2,
                       guides (3 files, one of them step-by-step procedures), not_deductible, deduction_mistakes, library
    lib/features/      screens
    lib/core/          config, strings (EN/AR), theme, store, ads, billing
    lib/widgets/       art.dart (the illustration system), shared widgets
    lib/tax_engine.dart  mileage, home office, SE tax, quarterly, CSV
    store/art.py       store art composer, counts from every content file
    store/frames/      this app's own screens at 1320x2868
    fastlane/          Play and iOS metadata drafts, screenshots
    test/              content, copy counts, engine and frame tests

## Facts and sources

US figures used in the content: standard business mileage 65.5c (2023), 67c
(2024), 70c (2025), 72.5c (Jan-Jun 2026), 76c (Jul-Dec 2026) from the IRS
standard mileage rates page, with the mid-year rise explained wherever a rate
appears; section 179 2,560,000 with a 4,090,000 phaseout, and the 199A
thresholds of 403,500 (joint) and 201,750, from Rev. Proc. 2025-32; 401(k)
24,500 and the 72,000 defined-contribution cap from Notice 2025-67; HSA 4,400
self-only and 8,750 for family coverage from Rev. Proc. 2025-19; permanent 100% bonus
depreciation for property acquired after 19 January 2025 from Notice 2026-11;
simplified home office 5 dollars per square foot capped at 300;
self-employment tax 15.3% on the 92.35% base. Every screen that shows a figure
carries the "not tax advice, check the current figure" line.

## Build and check

    flutter pub get
    flutter analyze
    flutter test

Store frames and shots are produced on demand:

    SHOTS=1 flutter test test/store_shots_test.dart --update-goldens
    SHOTS=1 flutter test test/screens_golden_test.dart --update-goldens
    python3 store/art.py

Prices (competitor study in docs/competitor-study.md): yearly 29.99,
lifetime 59.99, discount yearly 19.99, discount lifetime 39.99. No price
may appear in a store frame; frames show the offer without a typed price.

## Wiring

- Ads: all five formats are wired (banner above the slim bottom bar,
  interstitial at natural breaks, app-open on return from background,
  native in the list with its own MediaView factory, rewarded opens one
  locked write-off). Real AdMob ids are injected from CI secrets
  (ADMOB_* dart-defines); Google test ids work only in proof builds
  (ADMOB_PROOF=true). Pro removes every format.
- RevenueCat: product ids in `lib/core/iap_config.dart`
  (pro_yearly, pro_lifetime, pro_yearly_discount, pro_lifetime_discount),
  entitlement `pro`, offerings `default` and `discount`. The gate fails
  closed when billing is unavailable.

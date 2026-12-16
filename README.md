# smallbusinessdeductions

**Small Business Tax Deductions** - `com.roidnet.smallbusinessdeductions`

Every write-off, the rule that limits it, and the proof to keep. English and
Arabic. Nothing is published: this repo holds the build, the art and the copy.

## What is in it

- 82 deductions in 17 families (vehicle, home office, equipment, software,
  marketing, professional fees, travel, meals, education, insurance,
  retirement, bank and finance, start-up, contractors, premises, payroll,
  gifts). Each one: what it covers, the rule that limits it, what to keep as
  proof, and two worked examples per family.
- 7 guides: how a deduction works, mileage methods, home office methods,
  quarterly estimates, recordkeeping, the audit folder, and the first year
  month by month.
- A not-deductible screen: 10 claims that fail, with the alternative.
- 3 calculators: mileage at the published rate (2023 to 2026), the simplified
  home office (5 dollars a square foot, capped at 300), and a quarterly
  set-aside estimate (self-employment tax plus income tax at the user's rate).
- An expense log with per-family totals and a CSV export for the accountant.
- Free slice: the vehicle and home-office families, the guides and the log.
  Pro opens the other twelve families and removes ads.

## Structure

    lib/content/       deductions.dart, guides.dart
    lib/features/      screens
    lib/core/          config, strings (EN/AR), theme, store, ads, billing
    lib/tax_engine.dart  mileage, home office, SE tax, quarterly, CSV
    store/art.py       store art composer (approved batch-1 pattern)
    store/frames/      this app's own screens at 1320x2868
    fastlane/          Play metadata and screenshots
    test/              content, engine and frame tests

## Facts and sources

US figures used in the content: standard business mileage 65.5c (2023), 67c
(2024), 70c (2025), 72.5c (Jan-Jun 2026), 76c (Jul-Dec 2026) from the IRS
standard mileage rates page; simplified home office 5 dollars per square foot
capped at 300 square feet from the IRS simplified option page; self-employment
tax 15.3% on the 92.35% base. Every screen that shows a figure carries the
"not tax advice, check the current figure" line.

## Build and check

    flutter pub get
    flutter analyze
    flutter test

Store art comes from this app's own screens:

    STORE_FRAMES=1 FRAME_LANG=en flutter test test/store_frames_test.dart
    STORE_FRAMES=1 FRAME_LANG=ar flutter test test/store_frames_test.dart
    python3 store/art.py

## Not wired yet

- AdMob app and units: `lib/core/ads/ad_config.dart` is empty on purpose.
- RevenueCat: product ids are set in `lib/core/iap_config.dart`, SDK keys empty,
  so the gate fails closed.
- Release signing: the workflow runs analyze and test only.

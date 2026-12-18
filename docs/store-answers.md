# Store answers — smallbusinessdeductions 1.1.0

Prepared answers only. Nothing here was submitted to a store; Muhammad
tests the APK first.

## What changed in 1.1.0 and what it means for privacy

- Receipt photo per log entry: the user picks or takes a photo; the app
  copies it into its own documents folder **on the device only**. It is
  never uploaded, never shared by the app, and is deleted with the entry.
  Camera/photo permission is asked only when the user taps "Add receipt
  photo". iOS usage strings say exactly this (EN + AR).
- Checklist per business type and quarterly due dates: computed and
  stored on the device only (SharedPreferences). No account.
- Optional reminders: local notifications scheduled by the phone itself
  (Android AlarmManager / iOS UNUserNotificationCenter), off by default,
  user can turn them off any time. No push server, no token.
- PDF export: generated on the device and handed to the system share
  sheet only when the user taps Export PDF, same as the CSV export.

**Conclusion: no new data is collected or shared.** The Data Safety and
App Privacy answers prepared for 1.0.1 stay correct as they are:

- Google Play Data Safety: Photos are **not collected** (they never leave
  the device; export is user-initiated through the share sheet). No new
  data type, no new sharing, no new purpose. Financial info the user
  types into the log is likewise on-device only and not collected.
  Existing answers for ads (Device or other IDs, App activity) and
  Purchase history via RevenueCat are unchanged.
- Apple App Privacy: no new collected data type. Receipt photos, the
  checklist and reminders are not collected data. Existing declared
  types (Device ID, Advertising Data, Product Interaction for third-party
  advertising; Purchase for app functionality) are unchanged.
  PrivacyInfo.xcprivacy already matches this; no change needed.
- Permissions: Android adds POST_NOTIFICATIONS only (normal permission,
  asked at runtime when the user turns reminders on). No camera
  permission is declared on Android (the system picker/camera app is
  used). iOS adds NSCameraUsageDescription and
  NSPhotoLibraryUsageDescription with on-device wording.

## Apple App Review notes (prepared text)

Purpose: Small Business Tax Deductions is a reference and light tools app
for US freelancers and one-person businesses filing Schedule C. It lists
152 write-offs in 23 categories, each with what it covers, the cap that
limits it, worked numbers, the proof to keep and the common mistake, plus
guides, three calculators, an expense log, a checklist per business type
and the IRS quarterly estimated-payment dates.

Audience: US small-business owners and freelancers; full English and
Arabic versions. Figures are US federal rules for tax year 2026 and are
labelled as general guidance, not tax advice, in the app and the listing.

Access: no account and no login. The first 35% of every category, all
guides, the calculators, the checklist, the quarterly dates and the
expense log are free. Locked write-offs open with Pro or one rewarded ad
per write-off. Receipt photos the user adds stay on the device only and
are never uploaded; the app does not scan receipts, track mileage by GPS,
link a bank account, or file a tax return. Quarterly reminders are local
notifications, off by default; the app never sends a payment.

Purchases: pro_yearly (auto-renewing yearly subscription, 29.99 USD) and
pro_lifetime (one-time, 59.99 USD) unlock all 152 write-offs and remove
ads. Closing the first paywall shows the same Pro at discount prices
(pro_yearly_discount 19.99 USD, pro_lifetime_discount 39.99 USD); closing
that returns home. Purchases run through RevenueCat; ads through AdMob
with UMP consent and ATT on iOS.

External services: RevenueCat (purchases), Google AdMob (ads). No
backend of our own, no analytics account, no user data leaves the device
except what those two SDKs process as declared in App Privacy.

Regional differences: none in content; prices are shown by the store in
the user's currency. The tax content is US federal and says so.

## Google Play notes

- Category Finance, tags unchanged from the prepared dashboard page.
- No financial-services declaration change: the app gives general
  information and on-device tools; it does not move money, lend, or file.
- Release notes (EN/AR) are in fastlane changelogs, skills emoji pattern,
  Latin digits, no version number.

# Arabic notes

The Arabic in this app is content, not chrome: every deduction has a cap line and
most have a worked example, and all of it lives in `lib/content/*.dart`.

## What was read

175 strings, which is the whole short-string set: the 152 cap lines and the 23
worked examples. Those are the strings a user reads while deciding whether they
can claim something, so they got read one by one against the English.

That is 175 of the 1,331 Arabic strings in `lib/content` - about 13%. The
long-form guide and mistake prose (`deductions.dart`, `deductions_more.dart`,
`deduction_mistakes.dart`, `guides_steps.dart`) was not read.

## Changed

12 strings.

Wrong word (2): `تُجنب وتُخصم` for "set aside and deducted" in the SEP example, in
`deductions.dart` and `family_examples_2.dart`. `تُجنب` is the passive of "to
avoid", so a reader was told the 8,000 is *avoided* and deducted. Now
`تُعزل جانباً وتُخصم`.

Wrong name (10): the app calls the deductible share of a mixed-use cost
`حصة النشاط` in 50 places and `حصة العمل` / `نسبة العمل` / `الجزء التجاري` in
seven, sometimes two screens apart. One object, four names. All now
`حصة النشاط` / `نسبة النشاط`, which is also the form the tax prose uses.
The same pass fixed "business files" (`الملفات التجارية` -> `ملفات النشاط`) and
"business-use portion" (`الأجزاء التجارية` -> `الأجزاء المخصصة للنشاط`): a
business's own files are not "commercial" files in Arabic, and the looser word
reads as goods for sale in an app about deductions.

## Checked and left alone

- The gender of the hypothetical taxpayer moves between masculine and feminine
  across examples (`صانعة شموع` is a woman, most others are default masculine).
  That is a register choice, not a meaning error, and rewriting it is style.
- `Form 1099-NEC`, `SEP`, dollar amounts and percentages are left as they are;
  a translated form name would be worse than the English one.

## For whoever changes these next

Amounts in the examples are worked arithmetic, not decoration. If you change a
rate or a threshold, redo the sum in the same string, or the app teaches a
number that no longer follows from its own rule.

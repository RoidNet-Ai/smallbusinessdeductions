import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/content/deductions.dart';
import 'package:smallbusinessdeductions/content/family_examples_2.dart';
import 'package:smallbusinessdeductions/content/guides.dart';
import 'package:smallbusinessdeductions/content/not_deductible.dart';
import 'package:smallbusinessdeductions/core/strings.dart';

/// Arabic-Indic and extended Arabic-Indic digits: the user's rule is Latin
/// digits in every language, so none of these may appear anywhere.
final _arabicDigits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');

void main() {
  test('the library is complete in both languages', () {
    expect(deductions.length, greaterThanOrEqualTo(82));
    final ids = <String>{};
    final groupIds = deductionGroups.map((g) => g.id).toSet();
    for (final d in deductions) {
      expect(ids.add(d.id), isTrue, reason: 'duplicate ${d.id}');
      expect(groupIds.contains(d.groupId), isTrue, reason: d.id);
      expect(d.nameEn.trim(), isNotEmpty, reason: d.id);
      expect(d.nameAr.trim(), isNotEmpty, reason: d.id);
      expect(d.whatEn.trim().length, greaterThan(20), reason: d.id);
      expect(d.whatAr.trim().length, greaterThan(15), reason: d.id);
      expect(d.ruleEn.trim().length, greaterThan(25), reason: d.id);
      expect(d.ruleAr.trim().length, greaterThan(20), reason: d.id);
      expect(d.proofEn.trim(), isNotEmpty, reason: d.id);
      expect(d.proofAr.trim(), isNotEmpty, reason: d.id);
    }
  });

  test('every family carries a worked example in both languages', () {
    for (final group in deductionGroups) {
      expect(group.exampleEn.trim().length, greaterThan(80), reason: group.id);
      expect(group.exampleAr.trim().length, greaterThan(60), reason: group.id);
      // A worked example is only worked if it carries numbers.
      expect(RegExp(r'[0-9]').hasMatch(group.exampleEn), isTrue,
          reason: group.id);
    }
  });

  test('every family has deductions in it', () {
    for (final group in deductionGroups) {
      final count = deductions.where((d) => d.groupId == group.id).length;
      expect(count, greaterThanOrEqualTo(2), reason: group.id);
    }
  });

  test('the guides are written out in both languages', () {
    expect(guides.length, greaterThanOrEqualTo(7));
    for (final g in guides) {
      expect(g.titleAr.trim(), isNotEmpty, reason: g.id);
      expect(g.leadEn.trim().length, greaterThan(20), reason: g.id);
      expect(g.leadAr.trim().length, greaterThan(20), reason: g.id);
      expect(g.bodyEn.trim().length, greaterThan(600), reason: g.id);
      expect(g.bodyAr.trim().length, greaterThan(400), reason: g.id);
    }
  });

  test('every UI string is written in both languages', () {
    for (final entry in AppStrings.table.entries) {
      expect(entry.value.length, 2, reason: entry.key);
      expect(entry.value[0].trim(), isNotEmpty, reason: entry.key);
      expect(entry.value[1].trim(), isNotEmpty, reason: entry.key);
    }
  });

  test('no Arabic-Indic digits in the strings or the content', () {
    for (final entry in AppStrings.table.entries) {
      for (final value in entry.value) {
        expect(_arabicDigits.hasMatch(value), isFalse, reason: entry.key);
      }
    }
    for (final d in deductions) {
      for (final text in [d.nameAr, d.whatAr, d.ruleAr, d.proofAr]) {
        expect(_arabicDigits.hasMatch(text), isFalse, reason: d.id);
      }
    }
    for (final g in guides) {
      for (final text in [g.titleAr, g.leadAr, g.bodyAr]) {
        expect(_arabicDigits.hasMatch(text), isFalse, reason: g.id);
      }
    }
  });

  test('money keeps Latin digits and two decimals', () {
    expect(money(1234.5), '1,234.50');
    expect(money(0), '0.00');
    expect(_arabicDigits.hasMatch(money(1234.5)), isFalse);
  });

  test('every non-deductible claim has a reason and an alternative', () {
    expect(notDeductible.length, greaterThanOrEqualTo(10));
    final ids = <String>{};
    for (final item in notDeductible) {
      expect(ids.add(item.id), isTrue, reason: 'duplicate ${item.id}');
      expect(item.titleAr.trim(), isNotEmpty, reason: item.id);
      expect(item.whyEn.trim().length, greaterThan(30), reason: item.id);
      expect(item.whyAr.trim().length, greaterThan(25), reason: item.id);
      expect(item.insteadEn.trim().length, greaterThan(20), reason: item.id);
      expect(item.insteadAr.trim().length, greaterThan(15), reason: item.id);
    }
  });

  test('no Arabic text carries Latin words or Arabic-Indic digits', () {
    // Acronyms that stay in Latin on purpose in both languages.
    const allowed = [
      'SEP', 'IRA', 'CSV', 'PDF', 'LLC', 'VAT', 'IRS', 'USD', 'Pro', 'SaaS',
      '409A', 'API', 'USB', 'SIM', 'SMS', 'PIN', '1040-ES', 'ES', 'IRA',
    ];
    final latin = RegExp(r'[A-Za-z]{2,}');
    final arabic = RegExp(r'[\u0600-\u06FF]');
    final offenders = <String>[];
    void check(String where, String text) {
      if (!arabic.hasMatch(text)) return;
      var probe = text;
      for (final token in allowed) {
        probe = probe.replaceAll(token, '');
      }
      if (latin.hasMatch(probe) || _arabicDigits.hasMatch(probe)) {
        offenders.add('$where: $text');
      }
    }

    for (final d in deductions) {
      check(d.id, d.whatAr);
      check(d.id, d.ruleAr);
      check(d.id, d.proofAr);
    }
    for (final g in deductionGroups) {
      check(g.id, g.exampleAr);
    }
    for (final g in guides) {
      check(g.id, g.leadAr);
      check(g.id, g.bodyAr);
    }
    for (final n in notDeductible) {
      check(n.id, n.whyAr);
      check(n.id, n.insteadAr);
    }
    expect(offenders, isEmpty, reason: offenders.join('\n'));
  });

  test('every family carries a second worked example', () {
    for (final g in deductionGroups) {
      final pair = familyExample2[g.id];
      expect(pair, isNotNull, reason: 'missing second example: ${g.id}');
      expect(pair!.length, 2, reason: g.id);
      expect(pair[0].trim().length, greaterThan(120), reason: g.id);
      expect(pair[1].trim().length, greaterThan(90), reason: g.id);
    }
    expect(familyExample2.length, deductionGroups.length);
  });

  test('the second examples are Arabic in Arabic', () {
    final latin = RegExp(r'[A-Za-z]{2,}');
    final arabic = RegExp(r'[\u0600-\u06FF]');
    final offenders = <String>[];
    for (final entry in familyExample2.entries) {
      final text = entry.value[1];
      expect(arabic.hasMatch(text), isTrue, reason: entry.key);
      final probe = text.replaceAll('SEP', '').replaceAll('IRA', '');
      if (latin.hasMatch(probe) || _arabicDigits.hasMatch(probe)) {
        offenders.add('${entry.key}: $text');
      }
    }
    expect(offenders, isEmpty, reason: offenders.join('\n'));
  });
}

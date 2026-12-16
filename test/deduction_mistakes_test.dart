import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/content/deduction_mistakes.dart';
import 'package:smallbusinessdeductions/content/deductions.dart';

void main() {
  test('every mistake names a deduction that exists', () {
    final ids = deductions.map((d) => d.id).toSet();
    expect(deductionMistakes.length, greaterThanOrEqualTo(12));
    for (final entry in deductionMistakes.entries) {
      expect(ids.contains(entry.key), isTrue, reason: entry.key);
      expect(entry.value.length, 2, reason: entry.key);
      expect(entry.value[0].trim().length, greaterThan(40), reason: entry.key);
      expect(entry.value[1].trim().length, greaterThan(30), reason: entry.key);
    }
  });

  test('the Arabic mistakes are Arabic', () {
    final latin = RegExp(r'[A-Za-z]{2,}');
    final arabic = RegExp(r'[\u0600-\u06FF]');
    for (final entry in deductionMistakes.entries) {
      expect(arabic.hasMatch(entry.value[1]), isTrue, reason: entry.key);
      expect(latin.hasMatch(entry.value[1]), isFalse, reason: entry.key);
    }
  });
}

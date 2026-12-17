import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/content/return_examples.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';
import 'package:smallbusinessdeductions/features/return_walkthrough.dart';

final _arabicDigits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');

void main() {
  test('both worked returns are wired to real guides', () {
    for (final example in [photographyReturn, productReturn]) {
      expect(returnExampleFor(example.id), same(example));
      expect(allGuides.any((g) => g.id == example.id), isTrue,
          reason: example.id);
      expect(example.steps.length, greaterThanOrEqualTo(5), reason: example.id);
    }
    expect(returnExampleFor('g-se-qbi'), isNull);
  });

  test('every step reads in both languages, with Latin digits', () {
    for (final example in [photographyReturn, productReturn]) {
      for (final step in example.steps) {
        expect(step.titleEn.trim(), isNotEmpty);
        expect(step.titleAr.trim(), isNotEmpty);
        expect(step.en.trim().length, greaterThan(120), reason: step.titleEn);
        expect(step.ar.trim().length, greaterThan(90), reason: step.titleAr);
        for (final text in [step.en, step.ar, step.titleEn, step.titleAr]) {
          expect(_arabicDigits.hasMatch(text), isFalse, reason: step.titleEn);
        }
      }
    }
  });

  test('the photography return adds up', () {
    expect(94800 - 36497, 58303);
    expect((58303 * 0.9235 * 0.153).round(), 8238);
    final text = photographyReturn.guide.bodyEn;
    for (final figure in ['96,000', '1,200', '94,800', '36,497', '58,303',
        '8,238', '4,800', '750', '6,237']) {
      expect(text.contains(figure), isTrue, reason: figure);
    }
  });

  test('the product return adds up', () {
    expect(6200 + 41000 - 9400, 37800);
    expect(114000 - 37800, 76200);
    expect(76200 - 67854, 8346);
    expect((8346 * 0.9235 * 0.153).round(), 1179);
    final text = productReturn.guide.bodyEn;
    for (final figure in ['118,000', '4,000', '114,000', '37,800', '76,200',
        '67,854', '8,346', '1,179', '2,304']) {
      expect(text.contains(figure), isTrue, reason: figure);
    }
  });

  test('no step claims a final tax bill or a guaranteed deduction', () {
    for (final example in [photographyReturn, productReturn]) {
      final text = '${example.guide.bodyEn} ${example.guide.bodyAr}';
      for (final phrase in ['legally binding', 'guaranteed', 'you owe exactly',
          'lawyer-approved', 'مضمون']) {
        expect(text.toLowerCase().contains(phrase), isFalse, reason: phrase);
      }
    }
  });

  testWidgets('the guide route opens the walkthrough', (tester) async {
    appLocale.value = 'en';
    await tester.pumpWidget(MaterialApp(
      home: GuidePage(guide: photographyReturn.guide),
    ));
    await tester.pump();
    expect(find.byType(ReturnWalkthrough), findsOneWidget);
    expect(find.text(photographyReturn.steps.first.titleEn), findsOneWidget);
  });

  testWidgets('the walkthrough advances and goes back', (tester) async {
    appLocale.value = 'en';
    await tester.pumpWidget(const MaterialApp(
      home: ReturnWalkthrough(example: photographyReturn),
    ));
    await tester.pump();
    expect(find.text(photographyReturn.steps.first.titleEn), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    for (var i = 1; i < photographyReturn.steps.length; i++) {
      await tester.tap(find.text('Next'));
      await tester.pump();
      expect(find.text(photographyReturn.steps[i].titleEn), findsOneWidget);
    }
    expect(find.text('Done'), findsOneWidget);
    await tester.tap(find.text('Back'));
    await tester.pump();
    expect(
      find.text(photographyReturn.steps[photographyReturn.steps.length - 2]
          .titleEn),
      findsOneWidget,
    );
  });
}

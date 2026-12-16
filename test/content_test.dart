import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/content/caps.dart';
import 'package:smallbusinessdeductions/content/deduction_mistakes.dart';
import 'package:smallbusinessdeductions/content/family_examples_2.dart';
import 'package:smallbusinessdeductions/content/family_steps.dart';
import 'package:smallbusinessdeductions/content/guides.dart';
import 'package:smallbusinessdeductions/content/guides_extra.dart';
import 'package:smallbusinessdeductions/content/guides_more.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/content/not_deductible.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/widgets/art.dart';

/// Arabic-Indic and extended Arabic-Indic digits: the user's rule is Latin
/// digits in every language, so none of these may appear anywhere.
final _arabicDigits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');

void main() {
  test('the library is deep enough for a whole return', () {
    expect(allDeductions.length, greaterThanOrEqualTo(150));
    expect(allGroups.length, greaterThanOrEqualTo(23));
  });

  test('every write-off is complete in both languages', () {
    final ids = <String>{};
    final groupIds = allGroups.map((g) => g.id).toSet();
    for (final d in allDeductions) {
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

  test('every write-off carries a cap and a worked number', () {
    for (final d in allDeductions) {
      final cap = caps[d.id];
      expect(cap, isNotNull, reason: 'no cap for ${d.id}');
      expect(cap!.limitEn.trim().length, greaterThan(15), reason: d.id);
      expect(cap.limitAr.trim().length, greaterThan(10), reason: d.id);
      expect(RegExp(r'[0-9]').hasMatch(cap.exampleEn), isTrue,
          reason: 'example without numbers: ${d.id}');
      expect(RegExp(r'[0-9]').hasMatch(cap.exampleAr), isTrue,
          reason: 'example without numbers: ${d.id}');
    }
    expect(caps.length, allDeductions.length);
  });

  test('every family carries two worked examples and four steps', () {
    for (final group in allGroups) {
      expect(group.exampleEn.trim().length, greaterThan(80), reason: group.id);
      expect(group.exampleAr.trim().length, greaterThan(60), reason: group.id);
      expect(RegExp(r'[0-9]').hasMatch(group.exampleEn), isTrue,
          reason: group.id);
      final second = familyExample2[group.id];
      expect(second, isNotNull, reason: 'no second example: ${group.id}');
      expect(second!.length, 2, reason: group.id);
      final steps = familySteps[group.id];
      expect(steps, isNotNull, reason: 'no steps: ${group.id}');
      expect(steps!.en.length, 4, reason: group.id);
      expect(steps.ar.length, 4, reason: group.id);
    }
  });

  test('counted nouns agree, and no bare adversary plural survives', () {
    final ar = AppStrings('ar');
    expect(ar.writeOffs(2), 'خصمان');
    expect(ar.writeOffs(5), '5 خصومات');
    expect(ar.writeOffs(8), '8 خصومات');
    expect(ar.writeOffs(150), '150 خصماً');
    expect(ar.families(23), '23 فئة');
    expect(ar.families(2), 'فئتان');
    final source = File('lib/core/strings.dart').readAsStringSync();
    expect(source.contains('خصوم\''), isFalse, reason: 'bare خصوم plural');
  });

  test('US English spelling across every content file', () {
    const banned = [
      'tyre', 'kerb', 'licence', 'cheque', 'colour', 'centre', 'defence',
      'whilst', 'favour', 'labour', 'neighbour', 'honour', 'behaviour',
      'organis', 'recognis', 'realis', 'apologis', 'prioritis', 'customis',
      'maximis', 'utilis', 'summaris', 'criticis', 'authoris', 'capitalis',
      'standardis', 'specialis', 'subsidis', 'optimis', 'categoris',
      'memoris', 'itemis', 'finalis', 'normalis', 'analyse', 'practise',
      'enrolment', 'instalment', 'judgement', 'grey', 'programme', 'travelling',
      'kilometre', 'metre', 'litre', 'theatre', 'catalogue',
    ];
    final files = [
      ...Directory('lib/content')
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart')),
      File('lib/core/strings.dart'),
      File('store/listing.md'),
    ];
    final found = <String>[];
    for (final f in files) {
      final text = f.readAsStringSync().toLowerCase();
      for (final word in banned) {
        final hit = RegExp('\\b$word').firstMatch(text);
        if (hit != null) found.add('${f.path}: $word');
      }
    }
    expect(found, isEmpty, reason: found.join(', '));
  });

  test('every guide has two pictures, both its own', () {
    final hero = <String, String>{};
    final accent = <String, String>{};
    for (final g in [...guides, ...moreGuides, ...extraGuides]) {
      final h = sceneForGuide(g.id);
      final a = sceneAccentForGuide(g.id);
      expect(h, isNot(Scene.hero), reason: '${g.id} has no scene');
      expect(a, isNot(Scene.hero), reason: '${g.id} has no second scene');
      expect(a, isNot(h), reason: '${g.id} repeats its own hero picture');
      expect(hero.containsKey(h.toString()), isFalse,
          reason: '${g.id} shares a hero with ${hero[h.toString()]}');
      expect(accent.containsKey(a.toString()), isFalse,
          reason: '${g.id} shares a second picture with ${accent[a.toString()]}');
      hero[h.toString()] = g.id;
      accent[a.toString()] = g.id;
    }
  });

  test('every guide has its own art, and no two share a scene', () {
    final scenes = <String, String>{};
    for (final g in [...guides, ...moreGuides, ...extraGuides]) {
      final scene = sceneForGuide(g.id);
      expect(scene, isNot(Scene.hero), reason: '${g.id} has no scene of its own');
      expect(scenes.containsKey(scene.toString()), isFalse,
          reason: '${g.id} shares art with ${scenes[scene.toString()]}');
      scenes[scene.toString()] = g.id;
    }
  });

  test('every id is unique across every content file', () {
    final ids = <String>[];
    for (final d in allDeductions) {
      ids.add(d.id);
    }
    for (final g in [...guides, ...moreGuides, ...extraGuides]) {
      ids.add(g.id);
    }
    for (final group in allGroups) {
      ids.add('group-${group.id}');
    }
    final dupes = <String>{};
    final seen = <String>{};
    for (final id in ids) {
      if (!seen.add(id)) dupes.add(id);
    }
    expect(dupes, isEmpty, reason: dupes.join(', '));
  });

  test('every mistake key is a real write-off, and the wording matches', () {
    final ids = {for (final d in allDeductions) d.id};
    for (final key in deductionMistakes.keys) {
      expect(ids.contains(key), isTrue, reason: key);
    }
    for (final entry in deductionMistakes.entries) {
      expect(entry.value[0].startsWith('The mistake:'), isTrue, reason: entry.key);
      expect(entry.value[0].contains('The fix:'), isTrue, reason: entry.key);
      expect(entry.value[1].startsWith('الخطأ:'), isTrue, reason: entry.key);
      expect(entry.value[1].contains('الصواب:'), isTrue, reason: entry.key);
    }
    expect(deductionMistakes.length, allDeductions.length,
        reason: 'every write-off carries the mistake to avoid');
  });

  test('every write-off has a mistake note, and the guides read well', () {
    for (final d in allDeductions) {
      final mistake = deductionMistakes[d.id];
      if (mistake != null) {
        expect(mistake.length, 2, reason: d.id);
        expect(mistake[0].trim(), isNotEmpty, reason: d.id);
        expect(mistake[1].trim(), isNotEmpty, reason: d.id);
      }
    }
    expect(guides.length, greaterThanOrEqualTo(5));
    expect(moreGuides.length, greaterThanOrEqualTo(2));
    for (final guide in [...guides, ...moreGuides, ...extraGuides]) {
      expect(guide.bodyEn.split('\n').where((p) => p.trim().isNotEmpty).length,
          greaterThan(3),
          reason: guide.id);
      expect(guide.bodyAr.split('\n').where((p) => p.trim().isNotEmpty).length,
          greaterThan(3),
          reason: guide.id);
    }
    expect(notDeductible.length, greaterThanOrEqualTo(10));
  });

  test('no Arabic-Indic digits anywhere in the content', () {
    void check(String text, String where) {
      expect(_arabicDigits.hasMatch(text), isFalse, reason: where);
    }

    for (final d in allDeductions) {
      for (final field in [
        d.nameAr,
        d.whatAr,
        d.ruleAr,
        d.proofAr,
        d.nameEn,
        d.whatEn,
        d.ruleEn,
        d.proofEn,
      ]) {
        check(field, d.id);
      }
      final cap = caps[d.id]!;
      check(cap.limitAr, d.id);
      check(cap.exampleAr, d.id);
      check(cap.exampleEn, d.id);
    }
    for (final g in allGroups) {
      check(g.exampleAr, g.id);
      check(g.exampleEn, g.id);
      for (final step in familySteps[g.id]!.ar) {
        check(step, g.id);
      }
      for (final step in familySteps[g.id]!.en) {
        check(step, g.id);
      }
    }
    for (final guide in [...guides, ...moreGuides, ...extraGuides]) {
      check(guide.bodyAr, guide.id);
      check(guide.bodyEn, guide.id);
    }
  });
}

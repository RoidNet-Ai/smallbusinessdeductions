import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/content/not_deductible.dart';
import 'package:smallbusinessdeductions/core/billing.dart';

/// Every number a person can read has to agree with what the app holds.
void main() {
  // The store sheet prints these numbers and refuses to print its own: the
  // render reads store/counts.json and stops when it disagrees with the content.
  test('writes store/counts.json for the store sheet', () {
    final forSheet = <String, String>{
      'deductions': '${allDeductions.length}',
      'families': '${allGroups.length}',
      'guides': '${allGuides.length}',
      'cannot': '${notDeductible.length}',
    };
    File('store/counts.json')
      ..createSync(recursive: true)
      ..writeAsStringSync(
          '${const JsonEncoder.withIndent('  ').convert(forSheet)}\n');
  });

  final counts = <String, int>{
    'deduction': allDeductions.length,
    'deductions': allDeductions.length,
    'family': allGroups.length,
    'families': allGroups.length,
    'guide': allGuides.length,
    'guides': allGuides.length,
    'claim': notDeductible.length,
    'claims': notDeductible.length,
  };

  final files = <String>[
    'README.md',
    'fastlane/metadata/android/en-US/full_description.txt',
    'fastlane/metadata/android/ar/full_description.txt',
    'fastlane/metadata/android/en-US/short_description.txt',
    'fastlane/metadata/android/ar/short_description.txt',
  ];

  test('typed counts in the copy match the content', () {
    final pattern = RegExp(
        r'(\d+)\s+(deductions?|families|family|guides?|claims?)',
        caseSensitive: false);
    final wrong = <String>[];
    for (final path in files) {
      final file = File(path);
      if (!file.existsSync()) continue;
      for (final match in pattern.allMatches(file.readAsStringSync())) {
        final number = int.parse(match.group(1)!);
        final noun = match.group(2)!.toLowerCase();
        final actual = counts[noun];
        if (actual != null && number != actual) {
          wrong.add('$path: "${match.group(0)}" but the app has $actual');
        }
      }
    }
    expect(wrong, isEmpty, reason: wrong.join('\n'));
  });

  test('the free slice in the copy matches the paywall', () {
    expect(Billing.freeGroups.length, 2);
    final readme = File('README.md').readAsStringSync();
    expect(readme.contains('vehicle and home-office families'), isTrue);
  });

  test('the frame copy carries no typed counts', () {
    final config = File('store/art_config.json').readAsStringSync();
    final typed = RegExp(r'"\s*\d+\s+(deductions?|families|guides?)"')
        .allMatches(config)
        .map((m) => m.group(0))
        .toList();
    expect(typed, isEmpty, reason: typed.join(', '));
  });
}

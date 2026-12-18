import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/business_types.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/pdf_export.dart';
import 'package:smallbusinessdeductions/core/quarterly.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/models.dart';

void main() {
  test('checklist types point only at real deductions, no duplicates', () {
    final ids = allDeductions.map((d) => d.id).toSet();
    expect(ids.length, 152);
    expect(businessTypes.length, 7);
    for (final type in businessTypes) {
      expect(type.deductionIds.length, greaterThanOrEqualTo(10),
          reason: type.id);
      expect(type.deductionIds.toSet().length, type.deductionIds.length,
          reason: '${type.id} has a duplicate');
      for (final id in type.deductionIds) {
        expect(ids.contains(id), isTrue, reason: '${type.id} -> $id');
      }
    }
  });

  test('2026 quarterly dates are the IRS dates, unmoved', () {
    final dates = dueDatesForTaxYear(2026).map((q) => q.due).toList();
    expect(dates, [
      DateTime(2026, 4, 15),
      DateTime(2026, 6, 15),
      DateTime(2026, 9, 15),
      DateTime(2027, 1, 15),
    ]);
  });

  test('weekend and holiday due dates move to the next work day', () {
    // 15 Sep 2029 is a Saturday, so it moves to Monday 17 Sep.
    expect(adjust(DateTime(2029, 9, 15)), DateTime(2029, 9, 17));
    // 15 Apr 2028 is a Saturday and 16 Apr (DC Emancipation Day) is a
    // Sunday observed Monday 17 Apr, so April moves to Tuesday 18 Apr.
    expect(adjust(DateTime(2028, 4, 15)), DateTime(2028, 4, 18));
    // 15 Jan 2029 is Martin Luther King Jr. Day (3rd Monday), so the
    // January payment moves to Tuesday 16 Jan.
    expect(adjust(DateTime(2029, 1, 15)), DateTime(2029, 1, 16));
  });

  test('next due date is dynamic and includes today', () {
    expect(upcomingDueDates(DateTime(2026, 12, 18)).first.due,
        DateTime(2027, 1, 15));
    expect(upcomingDueDates(DateTime(2027, 1, 15)).first.due,
        DateTime(2027, 1, 15));
    expect(upcomingDueDates(DateTime(2027, 1, 16)).first.due,
        DateTime(2027, 4, 15));
  });

  test('expense receipt file name survives JSON round trip', () {
    final expense = Expense(
      id: '1',
      groupId: 'vehicle',
      cents: 4500,
      note: 'fuel',
      date: DateTime(2026, 12, 1),
      receiptFile: '1.jpg',
    );
    final back = Expense.fromJson(
        jsonDecode(jsonEncode(expense.toJson())) as Map<String, dynamic>);
    expect(back.receiptFile, '1.jpg');
    expect(back.copyWith(clearReceipt: true).receiptFile, isNull);
    // Old rows without the field still read.
    final old = Expense.fromJson({
      'id': '2',
      'groupId': 'home',
      'cents': 100,
      'note': '',
      'date': '2026-01-01T00:00:00.000',
    });
    expect(old.receiptFile, isNull);
  });

  test('PDF export is a real PDF with totals and receipt marks', () {
    final pdf = expensesToPdf(
      [
        Expense(
          id: '1',
          groupId: 'vehicle',
          cents: 4500,
          note: 'fuel',
          date: DateTime(2026, 12, 1),
          receiptFile: '1.jpg',
        ),
        Expense(
          id: '2',
          groupId: 'home',
          cents: 12000,
          note: '',
          date: DateTime(2026, 12, 2),
        ),
      ],
      allGroups,
    );
    final text = ascii.decode(pdf);
    expect(text.startsWith('%PDF-1.4'), isTrue);
    expect(text.contains('Total: 165.00'), isTrue);
    expect(text.contains('receipt: yes'), isTrue);
    expect(text.contains('receipt: no'), isTrue);
    expect(text.trimRight().endsWith('%%EOF'), isTrue);
  });

  test('checklist marks and reminder switch persist in the store', () async {
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    await store.setBusinessType('driver');
    await store.setChecklistMark('driver', 'd-mileage', 'have');
    await store.setChecklistMark('driver', 'd-parking', 'dont');
    await store.setRemindersOn(true);
    final reopened = await Store.open();
    expect(reopened.businessType, 'driver');
    expect(reopened.checklistMarks('driver'),
        {'d-mileage': 'have', 'd-parking': 'dont'});
    expect(reopened.remindersOn, isTrue);
    await reopened.setChecklistMark('driver', 'd-mileage', null);
    expect(reopened.checklistMarks('driver'), {'d-parking': 'dont'});
  });
}

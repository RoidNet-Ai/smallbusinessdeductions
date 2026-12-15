import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/content/deductions.dart';
import 'package:smallbusinessdeductions/models.dart';
import 'package:smallbusinessdeductions/tax_engine.dart';

void main() {
  test('mileage is miles times the rate in cents', () {
    expect(mileageDeduction(miles: 1000, centsPerMile: 76), closeTo(760, 0.001));
    expect(mileageDeduction(miles: 0, centsPerMile: 76), 0);
    expect(mileageDeduction(miles: 100, centsPerMile: 0), 0);
  });

  test('the simplified home office caps at 300 square feet', () {
    expect(simplifiedHomeOffice(squareFeet: 120), closeTo(600, 0.001));
    expect(simplifiedHomeOffice(squareFeet: 300), closeTo(1500, 0.001));
    expect(simplifiedHomeOffice(squareFeet: 900), closeTo(1500, 0.001));
    expect(simplifiedHomeOffice(squareFeet: 0), 0);
  });

  test('self-employment tax is 15.3% on the 92.35% base', () {
    // 10,000 profit: 9,235 base; 12.4% SS + 2.9% Medicare = 1,412.96.
    expect(selfEmploymentTax(netProfit: 10000), closeTo(1412.955, 0.01));
    expect(selfEmploymentTax(netProfit: 0), 0);
    // Above the wage base the Social Security half stops.
    final high = selfEmploymentTax(netProfit: 400000);
    expect(high, lessThan(400000 * 0.153));
  });

  test('the quarterly estimate adds self-employment and income tax', () {
    final estimate = quarterlySetAside(netProfit: 10000, incomeTaxRatePercent: 20);
    expect(estimate.selfEmployment, closeTo(1412.955, 0.01));
    expect(estimate.incomeTax, closeTo(2000, 0.01));
    expect(estimate.total, closeTo(3412.955, 0.01));
    final loss = quarterlySetAside(netProfit: -500, incomeTaxRatePercent: 20);
    expect(loss.total, 0);
  });

  test('the CSV has a header, one row per expense and a total', () {
    final expenses = [
      Expense(
        id: 'a',
        groupId: 'vehicle',
        cents: 1250,
        note: 'Parking, client visit',
        date: DateTime(2026, 3, 4),
      ),
      Expense(
        id: 'b',
        groupId: 'software',
        cents: 5000,
        note: '',
        date: DateTime(2026, 3, 5),
      ),
    ];
    final csv = expensesToCsv(expenses, deductionGroups, false);
    final lines = csv.trim().split('\n');
    expect(lines.first, 'date,category,amount,note');
    expect(lines.length, 4);
    expect(lines[1], contains('2026-03-04'));
    expect(lines[1], contains('"Parking, client visit"'));
    expect(lines.last, contains('Total,62.50'));
  });
}

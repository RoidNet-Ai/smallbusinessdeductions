import 'models.dart';

/// Mileage deduction at a published rate, or at a rate the user types in.
double mileageDeduction({required double miles, required double centsPerMile}) {
  if (miles <= 0 || centsPerMile <= 0) return 0;
  return miles * centsPerMile / 100;
}

/// The simplified home office: a flat rate per square foot with a cap. The US
/// figures are $5 and 300 square feet; both are parameters so another
/// country's scheme can be used without touching the maths.
double simplifiedHomeOffice({
  required double squareFeet,
  double ratePerSquareFoot = 5,
  double maxSquareFeet = 300,
}) {
  if (squareFeet <= 0 || ratePerSquareFoot <= 0) return 0;
  final used = squareFeet > maxSquareFeet ? maxSquareFeet : squareFeet;
  return used * ratePerSquareFoot;
}

/// Self-employment tax on net profit: the 92.35% base times 15.3% for Social
/// Security and Medicare. Above the annual wage base the Social Security half
/// stops, which is why the base is a parameter.
double selfEmploymentTax({
  required double netProfit,
  double socialSecurityWageBase = 184500,
}) {
  if (netProfit <= 0) return 0;
  final base = netProfit * 0.9235;
  final capped = base < socialSecurityWageBase ? base : socialSecurityWageBase;
  return capped * 0.124 + base * 0.029;
}

/// What to set aside for one quarter: self-employment tax plus income tax on
/// the profit at the user's own marginal rate. An estimate, and labelled as
/// one everywhere it is shown.
({double selfEmployment, double incomeTax, double total}) quarterlySetAside({
  required double netProfit,
  required double incomeTaxRatePercent,
}) {
  final se = selfEmploymentTax(netProfit: netProfit);
  final rate = (incomeTaxRatePercent.clamp(0, 60)) / 100;
  final income = netProfit > 0 ? netProfit * rate : 0.0;
  return (selfEmployment: se, incomeTax: income, total: se + income);
}

/// The log as CSV, one row per expense, plus a total row.
String expensesToCsv(List<Expense> expenses, List<Group> groups, bool isAr) {
  String name(String id) {
    for (final group in groups) {
      if (group.id == id) return group.name(isAr);
    }
    return id;
  }

  String escape(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  final buffer = StringBuffer('date,category,amount,note\n');
  var total = 0.0;
  for (final expense in expenses) {
    final date =
        '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}-${expense.date.day.toString().padLeft(2, '0')}';
    total += expense.amount;
    buffer.writeln(
      '$date,${escape(name(expense.groupId))},${expense.amount.toStringAsFixed(2)},${escape(expense.note)}',
    );
  }
  buffer.writeln(',Total,${total.toStringAsFixed(2)},');
  return buffer.toString();
}

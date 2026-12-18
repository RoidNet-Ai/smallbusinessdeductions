/// IRS estimated-tax due dates, worked out on the device.
///
/// For one tax year the four payments are due 15 April, 15 June and
/// 15 September of that year, and 15 January of the next year. When a due
/// date falls on a Saturday, Sunday or a legal holiday, the IRS moves it
/// to the next business day; [adjust] applies that rule, including the
/// observed day when a fixed holiday lands on a weekend and DC
/// Emancipation Day (16 April), which can move the April date.
class QuarterlyDue {
  const QuarterlyDue(this.nominal, this.due);

  /// The plain 15th, before any weekend or holiday move.
  final DateTime nominal;

  /// The date that actually applies.
  final DateTime due;

  bool get moved => nominal != due;
}

DateTime _d(int year, int month, int day) => DateTime(year, month, day);

/// The nth [weekday] (Mon=1..Sun=7) of a month, e.g. 3rd Monday of January.
DateTime _nthWeekday(int year, int month, int weekday, int n) {
  var date = _d(year, month, 1);
  while (date.weekday != weekday) {
    date = date.add(const Duration(days: 1));
  }
  return date.add(Duration(days: 7 * (n - 1)));
}

DateTime _lastWeekday(int year, int month, int weekday) {
  var date = DateTime(year, month + 1, 0);
  while (date.weekday != weekday) {
    date = date.subtract(const Duration(days: 1));
  }
  return date;
}

/// A fixed-date holiday and its observed day: Friday before when it falls
/// on Saturday, Monday after when it falls on Sunday.
Set<DateTime> _observed(DateTime holiday) {
  final days = {holiday};
  if (holiday.weekday == DateTime.saturday) {
    days.add(holiday.subtract(const Duration(days: 1)));
  } else if (holiday.weekday == DateTime.sunday) {
    days.add(holiday.add(const Duration(days: 1)));
  }
  return days;
}

/// US federal legal holidays (plus DC Emancipation Day) around [year].
Set<DateTime> legalHolidays(int year) {
  final days = <DateTime>{};
  for (final y in [year - 1, year, year + 1]) {
    days
      ..addAll(_observed(_d(y, 1, 1))) // New Year
      ..add(_nthWeekday(y, 1, DateTime.monday, 3)) // Martin Luther King Jr.
      ..add(_nthWeekday(y, 2, DateTime.monday, 3)) // Washington's Birthday
      ..addAll(_observed(_d(y, 4, 16))) // DC Emancipation Day
      ..add(_lastWeekday(y, 5, DateTime.monday)) // Memorial Day
      ..addAll(_observed(_d(y, 6, 19))) // Juneteenth
      ..addAll(_observed(_d(y, 7, 4))) // Independence Day
      ..add(_nthWeekday(y, 9, DateTime.monday, 1)) // Labor Day
      ..add(_nthWeekday(y, 10, DateTime.monday, 2)) // Columbus Day
      ..addAll(_observed(_d(y, 11, 11))) // Veterans Day
      ..add(_nthWeekday(y, 11, DateTime.thursday, 4)) // Thanksgiving
      ..addAll(_observed(_d(y, 12, 25))); // Christmas
  }
  return days;
}

/// Move [date] forward past weekends and legal holidays.
DateTime adjust(DateTime date) {
  var day = _d(date.year, date.month, date.day);
  final holidays = legalHolidays(day.year);
  while (day.weekday == DateTime.saturday ||
      day.weekday == DateTime.sunday ||
      holidays.contains(day)) {
    day = day.add(const Duration(days: 1));
  }
  return day;
}

/// The four due dates for [taxYear], adjusted.
List<QuarterlyDue> dueDatesForTaxYear(int taxYear) => [
      for (final nominal in [
        _d(taxYear, 4, 15),
        _d(taxYear, 6, 15),
        _d(taxYear, 9, 15),
        _d(taxYear + 1, 1, 15),
      ])
        QuarterlyDue(nominal, adjust(nominal)),
    ];

/// The next [count] due dates on or after [from] (today counts).
List<QuarterlyDue> upcomingDueDates(DateTime from, {int count = 4}) {
  final today = _d(from.year, from.month, from.day);
  final all = <QuarterlyDue>[
    for (var year = today.year - 1; year <= today.year + 2; year++)
      ...dueDatesForTaxYear(year),
  ]..sort((a, b) => a.due.compareTo(b.due));
  return all.where((q) => !q.due.isBefore(today)).take(count).toList();
}

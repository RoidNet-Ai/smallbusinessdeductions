import 'package:clock/clock.dart';
/// One named group of deductions, in both languages.
class Group {
  const Group(
    this.id,
    this.en,
    this.ar, {
    this.exampleEn = '',
    this.exampleAr = '',
  });

  final String id;
  final String en;
  final String ar;

  /// One worked example for the whole family: a real-looking case with the
  /// arithmetic shown, so the reader sees how the entries add up.
  final String exampleEn;
  final String exampleAr;

  String name(bool isAr) => isAr ? ar : en;
  String example(bool isAr) => isAr ? exampleAr : exampleEn;
}

/// A single write-off: what it covers, the rule that limits it, and what to
/// keep so it survives a question from the tax office. Positional fields keep
/// the content file readable: sixty entries of named arguments is a wall.
class Deduction {
  const Deduction(
    this.id,
    this.groupId,
    this.nameEn,
    this.nameAr,
    this.whatEn,
    this.whatAr,
    this.ruleEn,
    this.ruleAr,
    this.proofEn,
    this.proofAr,
  );

  final String id;
  final String groupId;
  final String nameEn;
  final String nameAr;
  final String whatEn;
  final String whatAr;
  final String ruleEn;
  final String ruleAr;
  final String proofEn;
  final String proofAr;

  String name(bool isAr) => isAr ? nameAr : nameEn;
  String what(bool isAr) => isAr ? whatAr : whatEn;
  String rule(bool isAr) => isAr ? ruleAr : ruleEn;
  String proof(bool isAr) => isAr ? proofAr : proofEn;
}

/// A longer read: how a rule works, in order.
class Guide {
  const Guide(
    this.id,
    this.titleEn,
    this.titleAr,
    this.leadEn,
    this.leadAr,
    this.bodyEn,
    this.bodyAr,
  );

  final String id;
  final String titleEn;
  final String titleAr;
  final String leadEn;
  final String leadAr;
  final String bodyEn;
  final String bodyAr;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String lead(bool isAr) => isAr ? leadAr : leadEn;
  String body(bool isAr) => isAr ? bodyAr : bodyEn;
}

/// One logged expense. Cents keep the arithmetic exact.
class Expense {
  const Expense({
    required this.id,
    required this.groupId,
    required this.cents,
    required this.note,
    required this.date,
    this.receiptFile,
  });

  final String id;
  final String groupId;
  final int cents;
  final String note;
  final DateTime date;

  /// File name (not a full path) of the receipt photo kept in the app's
  /// own documents folder on this device. Null when there is no photo.
  /// A bare name survives the container path changing between installs.
  final String? receiptFile;

  double get amount => cents / 100;

  Map<String, dynamic> toJson() => {
        'id': id,
        'groupId': groupId,
        'cents': cents,
        'note': note,
        'date': date.toIso8601String(),
        if (receiptFile != null) 'receiptFile': receiptFile,
      };

  static Expense fromJson(Map<String, dynamic> json) => Expense(
        id: json['id'] as String? ?? '',
        groupId: json['groupId'] as String? ?? 'other',
        cents: (json['cents'] as num?)?.toInt() ?? 0,
        note: json['note'] as String? ?? '',
        date: DateTime.tryParse(json['date'] as String? ?? '') ?? clock.now(),
        receiptFile: json['receiptFile'] as String?,
      );

  Expense copyWith({String? receiptFile, bool clearReceipt = false}) => Expense(
        id: id,
        groupId: groupId,
        cents: cents,
        note: note,
        date: date,
        receiptFile: clearReceipt ? null : (receiptFile ?? this.receiptFile),
      );
}

/// A mileage rate for one period, with the source that published it.
class MileageRate {
  const MileageRate(this.label, this.centsPerMile);
  final String label;
  final double centsPerMile;
}

/// The published rates, newest first. Figures are the US IRS standard
/// business mileage rates; the app says so on the rates screen and the user
/// can type their own, because most countries publish their own figure.
const List<MileageRate> mileageRates = [
  MileageRate('2026 (Jul-Dec)', 76.0),
  MileageRate('2026 (Jan-Jun)', 72.5),
  MileageRate('2025', 70.0),
  MileageRate('2024', 67.0),
  MileageRate('2023', 65.5),
];

/// Something people try to claim that does not hold, and what to do instead.
class NotDeductible {
  const NotDeductible(this.id, this.titleEn, this.titleAr, this.whyEn,
      this.whyAr, this.insteadEn, this.insteadAr);

  final String id;
  final String titleEn;
  final String titleAr;
  final String whyEn;
  final String whyAr;
  final String insteadEn;
  final String insteadAr;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String why(bool isAr) => isAr ? whyAr : whyEn;
  String instead(bool isAr) => isAr ? insteadAr : insteadEn;
}

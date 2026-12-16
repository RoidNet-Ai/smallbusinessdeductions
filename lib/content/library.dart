import '../models.dart';
import 'deductions.dart';
import 'deductions_extra.dart';
import 'deductions_more.dart';

/// The whole library: the original families plus the ones added for a full
/// return, in one list the screens can read without knowing where it lives.
List<Group> get allGroups => [...deductionGroups, ...moreGroups];

List<Deduction> get allDeductions => [
      ...deductions,
      ...depreciationDeductions,
      ...inventoryDeductions,
      ...taxDeductions,
      ...recordDeductions,
      ...shippingDeductions,
      ...digitalDeductions,
      ...extraDeductions,
    ];

Group groupById(String id) => allGroups.firstWhere(
      (g) => g.id == id,
      orElse: () => allGroups.first,
    );

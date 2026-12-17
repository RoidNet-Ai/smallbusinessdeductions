import '../models.dart';
import 'deductions.dart';
import 'deductions_extra.dart';
import 'deductions_more.dart';
import 'guides.dart';
import 'guides_extra.dart';
import 'guides_more.dart';
import 'guides_steps.dart';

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
      ...returnDeductions,
    ];

Group groupById(String id) => allGroups.firstWhere(
      (g) => g.id == id,
      orElse: () => allGroups.first,
    );

/// Every longer read, in the order the screens show them.
List<Guide> get allGuides => [
      ...guides,
      ...moreGuides,
      ...extraGuides,
      ...stepGuides,
    ];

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

/// The free slice (owner rule): the first 35% of every family is open,
/// capped at 100 per family, so every category can be sampled before
/// paying. The guides, calculators and the log are free as well; the rest
/// needs Pro or a rewarded unlock. Fail-closed: this set is computed from
/// the content itself, never from billing state.
Set<String> get freeDeductionIds {
  final byGroup = <String, List<Deduction>>{};
  for (final d in allDeductions) {
    byGroup.putIfAbsent(d.groupId, () => []).add(d);
  }
  final free = <String>{};
  for (final family in byGroup.values) {
    var count = (family.length * 35 / 100).ceil();
    if (count > 100) count = 100;
    if (count < 1) count = 1;
    free.addAll(family.take(count).map((d) => d.id));
  }
  return free;
}

/// Every longer read, in the order the screens show them.
List<Guide> get allGuides => [
      ...guides,
      ...moreGuides,
      ...extraGuides,
      ...stepGuides,
    ];

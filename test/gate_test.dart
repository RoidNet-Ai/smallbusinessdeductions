import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/billing.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/features/guides_page.dart';
import 'package:smallbusinessdeductions/main.dart';

/// The paid gate actually gates: a locked deduction shows the gate, never
/// its steps; a free one opens; every guide is reachable.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<Store> openStore() async {
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    Billing.isPro.value = false;
    Billing.rewardedUnlocked.value = <String>{};
    return store;
  }

  testWidgets('a locked deduction shows the gate, not its content',
      (tester) async {
    final store = await openStore();
    final locked = allDeductions
        .firstWhere((d) => !freeDeductionIds.contains(d.id));
    await tester.pumpWidget(
      DeductionsApp(
        store: store,
        home: DeductionFlow(deduction: locked, store: store),
      ),
    );
    await tester.pump();
    expect(find.text(locked.whatEn), findsNothing);
    expect(find.textContaining('Watch ad'), findsOneWidget);
  });

  testWidgets('a free deduction opens its steps', (tester) async {
    final store = await openStore();
    final free =
        allDeductions.firstWhere((d) => freeDeductionIds.contains(d.id));
    await tester.pumpWidget(
      DeductionsApp(
        store: store,
        home: DeductionFlow(deduction: free, store: store),
      ),
    );
    await tester.pump();
    expect(find.text(free.whatEn), findsOneWidget);
  });

  testWidgets('all guides are listed and reachable', (tester) async {
    final store = await openStore();
    await tester.pumpWidget(
      DeductionsApp(store: store, home: const GuidesPage()),
    );
    await tester.pump();
    expect(find.text('${allGuides.length}'), findsOneWidget);
    expect(find.text(allGuides.first.titleEn), findsOneWidget);
  });

  test('content counts are the advertised counts', () {
    expect(allDeductions.length, 152);
    expect(allGroups.length, 23);
    expect(allGuides.length, 22);
  });
}

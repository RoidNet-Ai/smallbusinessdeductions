import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/features/log_page.dart';

/// The log page has to lay out with an entry in it.
///
/// 1.1.0+4 shipped a log that failed to lay out the moment it held one
/// expense: the theme gives every button a full-width minimum, and the
/// export button sat bare in a Row, which hands a non-flex child unbounded
/// width. A store frame and, worse, a user with one logged expense both hit
/// it. This test builds the page with entries and with a receipt photo, so a
/// button that cannot be laid out in that row fails here first.
class _TestPathProvider extends PathProviderPlatform {
  _TestPathProvider(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;

  @override
  Future<String?> getTemporaryPath() async => root;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  String expense(String id, String group, int cents, String note,
          [String? receipt]) =>
      jsonEncode({
        'id': id,
        'groupId': group,
        'cents': cents,
        'note': note,
        'date': '2026-12-14T09:12:00.000',
        if (receipt != null) 'receiptFile': receipt,
      });

  Future<void> pumpLog(WidgetTester tester, List<String> rows) async {
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'logExplained': true,
      'expenses': rows,
    });
    final store = await Store.open();
    appLocale.value = 'en';
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme('en'),
      home: LogPage(store: store),
    ));
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('an entry lays out and both actions are on screen',
      (tester) async {
    await pumpLog(tester, [
      expense('e1', 'vehicle', 12450, 'Mileage for client visits'),
      expense('e2', 'equipment', 8419, 'Printer ink and paper'),
    ]);
    expect(tester.takeException(), isNull);
    expect(find.text('Mileage for client visits'), findsOneWidget);
    expect(find.text(s['addExpense']), findsOneWidget);
    expect(find.text(s['exportCsv']), findsOneWidget);
    expect(find.text(s['exportPdf']), findsOneWidget);
  });

  testWidgets('an entry with a receipt photo lays out', (tester) async {
    final dir = Directory.systemTemp.createTempSync('sbd_log_test');
    final receipts = Directory('${dir.path}/receipts')..createSync(recursive: true);
    File('test/fixtures/receipt.jpg')
        .copySync('${receipts.path}/e1.jpg');
    PathProviderPlatform.instance = _TestPathProvider(dir.path);
    await tester.runAsync(() async {
      await pumpLog(tester, [
        expense('e1', 'vehicle', 12450, 'Mileage for client visits', 'e1.jpg'),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 400));
    });
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);
    expect(find.byType(Image), findsWidgets);
    expect(find.text(s['receiptView']), findsOneWidget);
    expect(find.text(s['receiptReplace']), findsOneWidget);
    expect(find.text(s['receiptDelete']), findsOneWidget);
  });
}

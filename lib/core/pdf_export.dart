import 'dart:convert';
import 'dart:typed_data';

import '../models.dart';
import 'package:clock/clock.dart';

/// A tidy one-file PDF of the expense log for the accountant, built by
/// hand (no PDF library): totals by category first, then every entry with
/// its date, amount and whether a receipt photo is kept in the app.
///
/// The built-in PDF font covers Latin letters, so category names are the
/// English ones and a note written in Arabic is left to the CSV export,
/// which keeps every letter. Amounts and dates are exact either way.
Uint8List expensesToPdf(List<Expense> expenses, List<Group> groups) {
  String groupName(String id) {
    for (final group in groups) {
      if (group.id == id) return group.en;
    }
    return id;
  }

  String clean(String value) => value
      .replaceAll(RegExp(r'[^\x20-\x7E]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  String moneyText(double value) => value.toStringAsFixed(2);
  String dateText(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  final totals = <String, double>{};
  var total = 0.0;
  for (final expense in expenses) {
    totals[expense.groupId] =
        (totals[expense.groupId] ?? 0) + expense.amount;
    total += expense.amount;
  }
  final sortedTotals = totals.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  final lines = <(String, bool)>[
    ('Small Business Tax Deductions - expense log', true),
    ('Generated ${dateText(clock.now())} - ${expenses.length} entries', false),
    ('', false),
    ('Totals by category', true),
    for (final entry in sortedTotals)
      ('${groupName(entry.key)}: ${moneyText(entry.value)}', false),
    ('Total: ${moneyText(total)}', true),
    ('', false),
    ('Entries (date - category - amount - note - receipt photo)', true),
    for (final expense in expenses)
      (
        '${dateText(expense.date)} - ${groupName(expense.groupId)} - '
            '${moneyText(expense.amount)}'
            '${clean(expense.note).isEmpty ? '' : ' - ${clean(expense.note)}'}'
            ' - receipt: ${expense.receiptFile == null ? 'no' : 'yes'}',
        false,
      ),
    ('', false),
    ('General guidance, not tax advice. Check figures before you file.', false),
  ];

  // Paginate: 44 lines a page at 15pt leading on A4-ish 595x842.
  const perPage = 44;
  final pages = <List<(String, bool)>>[];
  for (var i = 0; i < lines.length; i += perPage) {
    pages.add(lines.sublist(
        i, i + perPage > lines.length ? lines.length : i + perPage));
  }
  if (pages.isEmpty) pages.add(const []);

  String escape(String value) =>
      value.replaceAll('\\', '\\\\').replaceAll('(', '\\(').replaceAll(')', '\\)');

  final objects = <String>[];
  // 1 catalog, 2 pages, 3 font; then per page: page object + content.
  final pageIds = [for (var i = 0; i < pages.length; i++) 4 + i * 2];
  objects.add('<< /Type /Catalog /Pages 2 0 R >>');
  objects.add(
      '<< /Type /Pages /Kids [${pageIds.map((id) => '$id 0 R').join(' ')}] '
      '/Count ${pages.length} >>');
  objects.add('<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>');
  for (var i = 0; i < pages.length; i++) {
    final contentId = pageIds[i] + 1;
    objects.add('<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] '
        '/Contents $contentId 0 R '
        '/Resources << /Font << /F1 3 0 R >> >> >>');
    final stream = StringBuffer('BT 48 790 Td 15 TL\n');
    for (final (line, bold) in pages[i]) {
      final size = bold ? 13 : 11;
      stream.writeln('/F1 $size Tf (${escape(clean(line))}) Tj T*');
    }
    stream.write('ET');
    final body = stream.toString();
    objects.add('<< /Length ${body.length} >>\nstream\n$body\nendstream');
  }

  final out = StringBuffer('%PDF-1.4\n');
  final offsets = <int>[];
  for (var i = 0; i < objects.length; i++) {
    offsets.add(out.length);
    out.write('${i + 1} 0 obj\n${objects[i]}\nendobj\n');
  }
  final xref = out.length;
  out.write('xref\n0 ${objects.length + 1}\n0000000000 65535 f \n');
  for (final offset in offsets) {
    out.write('${offset.toString().padLeft(10, '0')} 00000 n \n');
  }
  out.write('trailer\n<< /Size ${objects.length + 1} /Root 1 0 R >>\n'
      'startxref\n$xref\n%%EOF');
  return Uint8List.fromList(ascii.encode(out.toString()));
}

import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Receipt photos, kept only on this device.
///
/// A picked photo is copied into the app's own documents folder under
/// `receipts/`, so it survives restarts and the original can be deleted
/// from the gallery. Nothing is uploaded anywhere. Deleting the expense
/// deletes its photo file too (the log page calls [delete]).
class ReceiptStore {
  ReceiptStore._();

  static Future<Directory> _dir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/receipts');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  /// Copy [sourcePath] in as the receipt for [expenseId]. Returns the bare
  /// file name to store on the expense.
  static Future<String> save(String expenseId, String sourcePath) async {
    final dir = await _dir();
    final dot = sourcePath.lastIndexOf('.');
    var ext = dot >= 0 ? sourcePath.substring(dot).toLowerCase() : '.jpg';
    if (ext.length > 5 || ext.contains('/')) ext = '.jpg';
    final name = '$expenseId$ext';
    // Remove any older photo for this expense first, whatever its type.
    await deleteFor(expenseId);
    await File(sourcePath).copy('${dir.path}/$name');
    return name;
  }

  /// The file for a stored receipt name, or null when it is gone.
  static Future<File?> fileFor(String? receiptFile) async {
    if (receiptFile == null || receiptFile.isEmpty) return null;
    final dir = await _dir();
    final file = File('${dir.path}/$receiptFile');
    return await file.exists() ? file : null;
  }

  /// Delete every photo file belonging to [expenseId].
  static Future<void> deleteFor(String expenseId) async {
    final dir = await _dir();
    await for (final entry in dir.list()) {
      if (entry is File &&
          entry.uri.pathSegments.last.startsWith('$expenseId.')) {
        try {
          await entry.delete();
        } catch (_) {
          // A file that cannot be deleted must not block deleting the entry.
        }
      }
    }
  }
}

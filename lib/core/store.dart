import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models.dart';

/// Everything the app keeps between launches, on this device only.
class Store {
  Store._(this._prefs);

  final SharedPreferences _prefs;

  static Future<Store> open() async =>
      Store._(await SharedPreferences.getInstance());

  String get locale => _prefs.getString('locale') ?? 'en';
  Future<void> setLocale(String code) => _prefs.setString('locale', code);

  bool get onboardingSeen => _prefs.getBool('onboarding') ?? false;
  Future<void> setOnboardingSeen() => _prefs.setBool('onboarding', true);

  bool get paywallShown => _prefs.getBool('paywall') ?? false;
  Future<void> setPaywallShown() => _prefs.setBool('paywall', true);

  bool get cachedPro => _prefs.getBool('pro') ?? false;
  Future<void> setCachedPro(bool value) => _prefs.setBool('pro', value);

  List<String> get favorites => _prefs.getStringList('favorites') ?? const <String>[];
  Future<void> toggleFavorite(String id) async {
    final list = [...favorites];
    if (!list.remove(id)) list.add(id);
    await _prefs.setStringList('favorites', list);
  }

  bool isFavorite(String id) => favorites.contains(id);

  List<Expense> get expenses {
    final raw = _prefs.getStringList('expenses') ?? const <String>[];
    final out = <Expense>[];
    for (final line in raw) {
      try {
        out.add(Expense.fromJson(jsonDecode(line) as Map<String, dynamic>));
      } catch (_) {
        // A row written by an older build that cannot be read is dropped
        // rather than taking the whole log down with it.
      }
    }
    out.sort((a, b) => b.date.compareTo(a.date));
    return out;
  }

  Future<void> addExpense(Expense expense) async {
    final rows = [...(_prefs.getStringList('expenses') ?? const <String>[])];
    rows.add(jsonEncode(expense.toJson()));
    await _prefs.setStringList('expenses', rows);
  }

  Future<void> removeExpense(String id) async {
    final rows = [...(_prefs.getStringList('expenses') ?? const <String>[])];
    rows.removeWhere((line) {
      try {
        return (jsonDecode(line) as Map<String, dynamic>)['id'] == id;
      } catch (_) {
        return true;
      }
    });
    await _prefs.setStringList('expenses', rows);
  }

  Future<void> clearExpenses() => _prefs.remove('expenses');

  /// Edit one logged expense in place, keeping its id and date.
  Future<void> updateExpense(Expense expense) async {
    final rows = [...(_prefs.getStringList('expenses') ?? const <String>[])];
    for (var i = 0; i < rows.length; i++) {
      try {
        if ((jsonDecode(rows[i]) as Map<String, dynamic>)['id'] ==
            expense.id) {
          rows[i] = jsonEncode(expense.toJson());
        }
      } catch (_) {
        // Unreadable rows are dropped on read; leave them here.
      }
    }
    await _prefs.setStringList('expenses', rows);
  }

  /// Deductions opened one at a time by watching a rewarded ad.
  List<String> get rewardedUnlocked =>
      _prefs.getStringList('rewardedUnlocked') ?? const <String>[];

  Future<void> addRewardedUnlock(String id) async {
    final list = [...rewardedUnlocked];
    if (!list.contains(id)) list.add(id);
    await _prefs.setStringList('rewardedUnlocked', list);
  }

  bool get logExplained => _prefs.getBool('logExplained') ?? false;
  Future<void> setLogExplained() => _prefs.setBool('logExplained', true);

  /// Totals per family, biggest first. Used by the log and by the CSV.
  Map<String, double> get totalsByGroup {
    final totals = <String, double>{};
    for (final expense in expenses) {
      totals[expense.groupId] = (totals[expense.groupId] ?? 0) + expense.amount;
    }
    final entries = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return {for (final e in entries) e.key: e.value};
  }

  double get totalLogged =>
      expenses.fold(0, (sum, expense) => sum + expense.amount);
}

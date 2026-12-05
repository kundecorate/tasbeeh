import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/counter_model.dart';

/// Stores counters as JSON in on-device shared preferences. No network,
/// no account, no cloud backup.
class CounterRepository {
  CounterRepository(this._prefs);

  static const _key = 'tasbeeh_counters_v1';
  final SharedPreferences _prefs;

  List<CounterModel> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return [_defaultCounter()];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => CounterModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [_defaultCounter()];
    }
  }

  Future<void> save(List<CounterModel> counters) =>
      _prefs.setString(_key, jsonEncode(counters.map((c) => c.toJson()).toList()));

  CounterModel _defaultCounter() => CounterModel.create(
        name: 'Subhanallah',
        arabicText: 'سُبْحَانَ اللّٰهِ',
        lapLimit: 33,
        isDefault: true,
      );
}

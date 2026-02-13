import 'package:shared_preferences/shared_preferences.dart';

class AdjustmentStorage {
  static const _key = "prayer_adjustments";

  static Future<void> save(Map<String, int> data) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = data.map((k, v) => MapEntry(k, v.toString()));
    await prefs.setStringList(
      _key,
      encoded.entries.map((e) => "${e.key}:${e.value}").toList(),
    );
  }

  static Future<Map<String, int>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key);

    if (list == null) {
      return {
        "Subuh": 0,
        "Dzuhur": 0,
        "Ashar": 0,
        "Maghrib": 0,
        "Isya": 0,
      };
    }

    final Map<String, int> result = {};
    for (final item in list) {
      final parts = item.split(":");
      if (parts.length == 2) {
        result[parts[0]] = int.tryParse(parts[1]) ?? 0;
      }
    }
    return result;
  }
}

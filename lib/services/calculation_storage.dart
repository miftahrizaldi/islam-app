import 'package:shared_preferences/shared_preferences.dart';

class CalculationStorage {
  static const _methodKey = "calc_method";
  static const _mazhabKey = "calc_mazhab";

  static Future<void> save({
    required String method,
    required String mazhab,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_methodKey, method);
    await prefs.setString(_mazhabKey, mazhab);
  }

  static Future<String> getMethod() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_methodKey) ?? "Kemenag Indonesia";
  }

  static Future<String> getMazhab() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_mazhabKey) ?? "Syafi'i";
  }
}

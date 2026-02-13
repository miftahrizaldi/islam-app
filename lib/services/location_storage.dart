import 'package:shared_preferences/shared_preferences.dart';

class LocationStorage {
  static const _keyUseGps = 'use_gps';
  static const _keyCity = 'selected_city';
  static const _keyCities = 'cities_list';

  static Future<void> save({
    required bool useGps,
    required String selectedCity,
    required List<String> cities,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyUseGps, useGps);
    await prefs.setString(_keyCity, selectedCity);
    await prefs.setStringList(_keyCities, cities);
  }

  static Future<bool> getUseGps() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyUseGps) ?? true;
  }

  static Future<String> getSelectedCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCity) ?? "Indonesia";
  }

  static Future<List<String>> getCities() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyCities) ??
        [
          "Bandung, Indonesia",
          "Jakarta, Indonesia",
          "Surabaya, Indonesia",
          "Yogyakarta, Indonesia",
          "Medan, Indonesia",
        ];
  }
}

import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  static const _keyName = 'user_name';
  static const _keyLocation = 'user_location';

  static Future<void> saveProfile({
    required String name,
    required String location,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyLocation, location);
  }

  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyName) ?? "Nama Pengguna";
  }

  static Future<String> getLocation() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLocation) ?? "Indonesia";
  }
}

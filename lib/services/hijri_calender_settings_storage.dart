import 'package:shared_preferences/shared_preferences.dart';

class HijriCalendarSettingsStorage {
  static const _dateAdjustment = "hijri_date_adjustment";
  static const _showEvents = "hijri_show_events";
  static const _notifications = "hijri_notifications";

  static Future<void> save({
    required int dateAdjustment,
    required bool showIslamicEvents,
    required bool enableNotifications,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_dateAdjustment, dateAdjustment);
    await prefs.setBool(_showEvents, showIslamicEvents);
    await prefs.setBool(_notifications, enableNotifications);
  }

  static Future<Map<String, dynamic>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "dateAdjustment": prefs.getInt(_dateAdjustment) ?? 0,
      "showIslamicEvents": prefs.getBool(_showEvents) ?? true,
      "enableNotifications": prefs.getBool(_notifications) ?? true,
    };
  }
}

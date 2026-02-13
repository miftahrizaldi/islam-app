import 'package:shared_preferences/shared_preferences.dart';

class AudioSettingsStorage {
  static const _qari = "audio_qari";
  static const _autoPlay = "audio_auto_play";
  static const _repeatAyat = "audio_repeat_ayat";
  static const _repeatSurah = "audio_repeat_surah";
  static const _speed = "audio_playback_speed";
  static const _wifiOnly = "audio_wifi_only";

  static Future<void> save({
    required String qari,
    required bool autoPlay,
    required bool repeatAyat,
    required bool repeatSurah,
    required String playbackSpeed,
    required bool wifiOnly,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_qari, qari);
    await prefs.setBool(_autoPlay, autoPlay);
    await prefs.setBool(_repeatAyat, repeatAyat);
    await prefs.setBool(_repeatSurah, repeatSurah);
    await prefs.setString(_speed, playbackSpeed);
    await prefs.setBool(_wifiOnly, wifiOnly);
  }

  static Future<Map<String, dynamic>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "qari": prefs.getString(_qari) ?? "Mishary Rashid",
      "autoPlay": prefs.getBool(_autoPlay) ?? true,
      "repeatAyat": prefs.getBool(_repeatAyat) ?? false,
      "repeatSurah": prefs.getBool(_repeatSurah) ?? false,
      "playbackSpeed": prefs.getString(_speed) ?? "1x",
      "wifiOnly": prefs.getBool(_wifiOnly) ?? true,
    };
  }
}

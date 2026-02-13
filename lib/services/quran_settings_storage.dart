import 'package:shared_preferences/shared_preferences.dart';

class QuranSettingsStorage {
  static const _showArab = "q_show_arab";
  static const _showTranslation = "q_show_translation";
  static const _showLatin = "q_show_latin";
  static const _arabFontSize = "q_arab_font_size";
  static const _translationFontSize = "q_translation_font_size";
  static const _showVerseNumber = "q_show_verse_number";
  static const _highlightLastVerse = "q_highlight_last_verse";

  static Future<void> save({
    required bool showArab,
    required bool showTranslation,
    required bool showLatin,
    required double arabFontSize,
    required double translationFontSize,
    required bool showVerseNumber,
    required bool highlightLastVerse,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_showArab, showArab);
    await prefs.setBool(_showTranslation, showTranslation);
    await prefs.setBool(_showLatin, showLatin);
    await prefs.setDouble(_arabFontSize, arabFontSize);
    await prefs.setDouble(_translationFontSize, translationFontSize);
    await prefs.setBool(_showVerseNumber, showVerseNumber);
    await prefs.setBool(_highlightLastVerse, highlightLastVerse);
  }

  static Future<Map<String, dynamic>> load() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      "showArab": prefs.getBool(_showArab) ?? true,
      "showTranslation": prefs.getBool(_showTranslation) ?? true,
      "showLatin": prefs.getBool(_showLatin) ?? false,
      "arabFontSize": prefs.getDouble(_arabFontSize) ?? 24,
      "translationFontSize":
          prefs.getDouble(_translationFontSize) ?? 16,
      "showVerseNumber":
          prefs.getBool(_showVerseNumber) ?? true,
      "highlightLastVerse":
          prefs.getBool(_highlightLastVerse) ?? true,
    };
  }
}

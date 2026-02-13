import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class ThemeController extends ChangeNotifier {
  static const _keyThemeMode = 'theme_mode';
  static const _keyAccent = 'accent_color';
  static const _keyAnim = 'enable_animation';

  ThemeModeType _themeMode = ThemeModeType.system;
  AccentColorType _accent = AccentColorType.green;
  bool _enableAnimation = true;

  // ================= GETTERS =================
  ThemeModeType get themeMode => _themeMode;
  AccentColorType get accent => _accent;
  bool get enableAnimation => _enableAnimation;

  ThemeMode get flutterThemeMode {
    switch (_themeMode) {
      case ThemeModeType.light:
        return ThemeMode.light;
      case ThemeModeType.dark:
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  ThemeData get lightTheme =>
      AppTheme.buildTheme(brightness: Brightness.light, accent: _accent);

  ThemeData get darkTheme =>
      AppTheme.buildTheme(brightness: Brightness.dark, accent: _accent);

  // ================= INIT =================
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    _themeMode =
        ThemeModeType.values[prefs.getInt(_keyThemeMode) ?? 2];

    _accent =
        AccentColorType.values[prefs.getInt(_keyAccent) ?? 0];

    _enableAnimation = prefs.getBool(_keyAnim) ?? true;

    notifyListeners();
  }

  // ================= SETTERS =================
  Future<void> setThemeMode(ThemeModeType mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyThemeMode, mode.index);
    notifyListeners();
  }

  Future<void> setAccent(AccentColorType accent) async {
    _accent = accent;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyAccent, accent.index);
    notifyListeners();
  }

  Future<void> setAnimation(bool value) async {
    _enableAnimation = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyAnim, value);
    notifyListeners();
  }
}

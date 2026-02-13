import 'package:flutter/material.dart';
import 'app_theme.dart';

class ThemeProvider extends ChangeNotifier {

  ThemeModeType mode = ThemeModeType.system;
  AccentColorType accent = AccentColorType.green;

  ThemeMode get flutterThemeMode {
    switch (mode) {
      case ThemeModeType.light:
        return ThemeMode.light;
      case ThemeModeType.dark:
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  ThemeData get lightTheme =>
      AppTheme.buildTheme(
        brightness: Brightness.light,
        accent: accent,
      );

  ThemeData get darkTheme =>
      AppTheme.buildTheme(
        brightness: Brightness.dark,
        accent: accent,
      );

  void setMode(ThemeModeType value) {
    mode = value;
    notifyListeners();
  }

  void setAccent(AccentColorType value) {
    accent = value;
    notifyListeners();
  }
}
import 'package:flutter/material.dart';
import 'app_colors.dart';

enum ThemeModeType { light, dark, system }
enum AccentColorType { green, blue, gold }

class AppTheme {

  static ThemeData buildTheme({
    required Brightness brightness,
    required AccentColorType accent,
  }) {

    final bool isDark = brightness == Brightness.dark;

    // ================= ACCENT =================
    final Color accentColor = _getAccent(accent, isDark);

    // ================= BACKGROUND =================
    final Color backgroundColor =
        isDark
            ? const Color(0xFF0F0F0F)
            : accentColor.withOpacity(0.08);

    final Color surfaceColor =
        isDark
            ? const Color(0xFF1A1A1A)
            : accentColor.withOpacity(0.12);

    // ================= BASE =================
    final baseTheme =
        isDark ? ThemeData.dark() : ThemeData.light();

    return baseTheme.copyWith(

      // ================= COLORS =================
      primaryColor: accentColor,
      scaffoldBackgroundColor: backgroundColor,

      colorScheme: ColorScheme(
        brightness: brightness,
        primary: accentColor,
        onPrimary: Colors.white,
        secondary: accentColor,
        onSecondary: Colors.white,
        surface: surfaceColor,
        onSurface:
            isDark ? Colors.white : Colors.black,
        error: Colors.red,
        onError: Colors.white,
      ),

      // ================= APPBAR =================
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: accentColor),
        titleTextStyle: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      // ================= CARD =================
      cardTheme: CardThemeData(
        color: surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),

      // ================= BUTTON =================
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      // ================= SWITCH =================
      switchTheme: SwitchThemeData(
        thumbColor:
            WidgetStateProperty.all(accentColor),
        trackColor:
            WidgetStateProperty.all(
              accentColor.withOpacity(0.5),
            ),
      ),

      // ================= RADIO =================
      radioTheme: RadioThemeData(
        fillColor:
            WidgetStateProperty.all(accentColor),
      ),

      // ================= ICON =================
      iconTheme: IconThemeData(
        color: accentColor,
      ),

      // ================= DIVIDER =================
      dividerTheme: DividerThemeData(
        color:
            isDark ? Colors.white24 : Colors.black26,
      ),
    );
  }

  // ================= ACCENT SELECTOR =================
  static Color _getAccent(
    AccentColorType accent,
    bool isDark,
  ) {
    switch (accent) {
      case AccentColorType.blue:
        return isDark
            ? AppColors.blueDark
            : AppColors.blueLight;

      case AccentColorType.gold:
        return isDark
            ? AppColors.goldDark
            : AppColors.goldLight;

      case AccentColorType.green:
      default:
        return isDark
            ? AppColors.greenDark
            : AppColors.greenLight;
    }
  }
}

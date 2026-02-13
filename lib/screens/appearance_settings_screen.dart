import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/theme_controller.dart';
import '../theme/app_theme.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_background.dart';

class AppearanceSettingsScreen extends StatelessWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();

    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final isDark = theme.brightness == Brightness.dark;

    final List<Map<String, Color>> accents = [
      {
        "Green": isDark
            ? AppColors.greenDark
            : AppColors.greenLight
      },
      {
        "Blue": isDark
            ? AppColors.blueDark
            : AppColors.blueLight
      },
      {
        "Gold": isDark
            ? AppColors.goldDark
            : AppColors.goldLight
      },
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Tampilan",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.only(
            top: kToolbarHeight + 12,
          ),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [

              // ================= MODE TEMA =================
              _glassCard(
                title: "Mode Tema",
                child: Column(
                  children: [
                    _themeRadio(
                        context, "Light", ThemeModeType.light),
                    _themeRadio(
                        context, "Dark", ThemeModeType.dark),
                    _themeRadio(
                        context, "System", ThemeModeType.system),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= WARNA AKSEN =================
              _glassCard(
                title: "Warna Aksen",
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: accents.map((item) {
                    final name = item.keys.first;
                    final color = item.values.first;

                    final AccentColorType type =
                        name == "Blue"
                            ? AccentColorType.blue
                            : name == "Gold"
                                ? AccentColorType.gold
                                : AccentColorType.green;

                    final bool selected =
                        themeController.accent == type;

                    return InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () {
                        themeController.setAccent(type);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? accent.withOpacity(0.9)
                              : Colors.transparent,
                          borderRadius:
                              BorderRadius.circular(22),
                          border: Border.all(
                            color: selected
                                ? accent
                                : accent.withOpacity(0.35),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 6,
                              backgroundColor: color,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              name,
                              style: TextStyle(
                                color: selected
                                    ? Colors.black
                                    : textColor,
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),

              // ================= ANIMASI =================
              _glassCard(
                title: "Animasi",
                child: SwitchListTile(
                  value: themeController.enableAnimation,
                  activeThumbColor: accent,
                  title: Text(
                    "Aktifkan Animasi UI",
                    style: TextStyle(color: textColor),
                  ),
                  onChanged: (v) {
                    themeController.setAnimation(v);
                  },
                ),
              ),

              const SizedBox(height: 12),

              // ===== INFO =====
              Text(
                "Perubahan disimpan secara otomatis",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor.withOpacity(0.6),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ================= GLASS CARD =================
  Widget _glassCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  // ================= RADIO =================
  Widget _themeRadio(
    BuildContext context,
    String label,
    ThemeModeType mode,
  ) {
    final accent =
        Theme.of(context).colorScheme.primary;
    final textColor =
        Theme.of(context).colorScheme.onSurface;

    return RadioListTile<ThemeModeType>(
      value: mode,
      groupValue:
          context.watch<ThemeController>().themeMode,
      activeColor: accent,
      title: Text(
        label,
        style: TextStyle(color: textColor),
      ),
      onChanged: (val) {
        context
            .read<ThemeController>()
            .setThemeMode(val!);
      },
    );
  }
}

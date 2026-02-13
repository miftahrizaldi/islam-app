import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../services/quran_settings_storage.dart';

class QuranSettingsScreen extends StatefulWidget {
  const QuranSettingsScreen({super.key});

  @override
  State<QuranSettingsScreen> createState() =>
      _QuranSettingsScreenState();
}

class _QuranSettingsScreenState
    extends State<QuranSettingsScreen> {

  bool showArab = true;
  bool showTranslation = true;
  bool showLatin = false;

  double arabFontSize = 24;
  double translationFontSize = 16;

  bool showVerseNumber = true;
  bool highlightLastVerse = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ================= LOAD =================
  Future<void> _load() async {
    final data = await QuranSettingsStorage.load();
    if (!mounted) return;
    setState(() {
      showArab = data["showArab"];
      showTranslation = data["showTranslation"];
      showLatin = data["showLatin"];
      arabFontSize = data["arabFontSize"];
      translationFontSize = data["translationFontSize"];
      showVerseNumber = data["showVerseNumber"];
      highlightLastVerse = data["highlightLastVerse"];
    });
  }

  // ================= SAVE =================
  Future<void> _save() async {
    await QuranSettingsStorage.save(
      showArab: showArab,
      showTranslation: showTranslation,
      showLatin: showLatin,
      arabFontSize: arabFontSize,
      translationFontSize: translationFontSize,
      showVerseNumber: showVerseNumber,
      highlightLastVerse: highlightLastVerse,
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 260)
        : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.transparent,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Pengaturan Al-Quran",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: Column(
                  children: [
                    _buildSwitch(
                      context,
                      "Tampilkan Arab",
                      showArab,
                      (v) => setState(() => showArab = v),
                    ),
                    _buildSwitch(
                      context,
                      "Tampilkan Terjemahan",
                      showTranslation,
                      (v) =>
                          setState(() => showTranslation = v),
                    ),
                    _buildSwitch(
                      context,
                      "Tampilkan Latin",
                      showLatin,
                      (v) => setState(() => showLatin = v),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Ukuran Font Arab",
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: arabFontSize,
                      min: 16,
                      max: 40,
                      divisions: 12,
                      activeColor: accent,
                      label: arabFontSize.round().toString(),
                      onChanged: (v) {
                        setState(() => arabFontSize = v);
                      },
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Ukuran Font Terjemahan",
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: translationFontSize,
                      min: 12,
                      max: 28,
                      divisions: 8,
                      activeColor: accent,
                      label:
                          translationFontSize.round().toString(),
                      onChanged: (v) {
                        setState(
                            () => translationFontSize = v);
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: Column(
                  children: [
                    _buildSwitch(
                      context,
                      "Nomor Ayat",
                      showVerseNumber,
                      (v) =>
                          setState(() => showVerseNumber = v),
                    ),
                    _buildSwitch(
                      context,
                      "Highlight Ayat Terakhir",
                      highlightLastVerse,
                      (v) => setState(
                          () => highlightLastVerse = v),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // ===== SAVE BUTTON =====
            _animatedBlock(
              duration: animDuration,
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _save,
                  child: const Text("Simpan"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= GLASS CARD =================
  Widget _glassCard(
    BuildContext context, {
    required Widget child,
  }) {
    final accent = Theme.of(context).colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accent.withOpacity(0.25),
        ),
      ),
      child: child,
    );
  }

  // ================= SWITCH =================
  Widget _buildSwitch(
    BuildContext context,
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    final accent = Theme.of(context).colorScheme.primary;
    final textColor =
        Theme.of(context).colorScheme.onSurface;

    return SwitchListTile(
      title: Text(
        title,
        style: TextStyle(color: textColor),
      ),
      value: value,
      activeThumbColor: accent,
      onChanged: onChanged,
    );
  }

  // ================= MICRO ANIMATION =================
  Widget _animatedBlock({
    required Widget child,
    required Duration duration,
  }) {
    if (duration == Duration.zero) return child;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 10),
            child: child,
          ),
        );
      },
    );
  }
}

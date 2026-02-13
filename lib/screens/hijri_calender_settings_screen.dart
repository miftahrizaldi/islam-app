import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../services/hijri_calender_settings_storage.dart';

class HijriCalendarSettingsScreen extends StatefulWidget {
  const HijriCalendarSettingsScreen({super.key});

  @override
  State<HijriCalendarSettingsScreen> createState() =>
      _HijriCalendarSettingsScreenState();
}

class _HijriCalendarSettingsScreenState
    extends State<HijriCalendarSettingsScreen> {

  int dateAdjustment = 0; // -2 sampai +2
  bool showIslamicEvents = true;
  bool enableNotifications = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ================= LOAD =================
  Future<void> _load() async {
    final data = await HijriCalendarSettingsStorage.load();
    if (!mounted) return;
    setState(() {
      dateAdjustment = data["dateAdjustment"];
      showIslamicEvents = data["showIslamicEvents"];
      enableNotifications = data["enableNotifications"];
    });
  }

  // ================= SAVE =================
  Future<void> _save() async {
    await HijriCalendarSettingsStorage.save(
      dateAdjustment: dateAdjustment,
      showIslamicEvents: showIslamicEvents,
      enableNotifications: enableNotifications,
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;

    // ================= ANIMATION SETTING =================
    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 300)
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
          "Kalender Hijriyah",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ===== TITLE =====
            _animatedBlock(
              duration: animDuration,
              child: Text(
                "Penyesuaian Tanggal",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ===== DATE ADJUSTMENT =====
            _animatedBlock(
              duration: animDuration,
              child: Wrap(
                spacing: 10,
                children: [-2, -1, 0, 1, 2].map((value) {
                  final selected = dateAdjustment == value;

                  return ChoiceChip(
                    label: Text(
                      value > 0 ? "+$value" : value.toString(),
                      style: TextStyle(
                        color: selected
                            ? Colors.black
                            : textColor,
                      ),
                    ),
                    selected: selected,
                    selectedColor: accent,
                    backgroundColor: Colors.transparent,
                    side: BorderSide(
                      color: selected
                          ? accent
                          : accent.withOpacity(0.35),
                    ),
                    onSelected: (_) {
                      setState(() {
                        dateAdjustment = value;
                      });
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // ===== SWITCHES =====
            _animatedBlock(
              duration: animDuration,
              child: _buildSwitch(
                context,
                "Tampilkan hari besar Islam",
                showIslamicEvents,
                (v) =>
                    setState(() => showIslamicEvents = v),
              ),
            ),

            _animatedBlock(
              duration: animDuration,
              child: _buildSwitch(
                context,
                "Notifikasi Event Islam",
                enableNotifications,
                (v) =>
                    setState(() => enableNotifications = v),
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

  // ================= SWITCH ITEM =================
  Widget _buildSwitch(
    BuildContext context,
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    final accent =
        Theme.of(context).colorScheme.primary;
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
            offset: Offset(0, (1 - value) * 12),
            child: child,
          ),
        );
      },
    );
  }
}

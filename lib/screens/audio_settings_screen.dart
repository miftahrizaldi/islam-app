import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../services/audio_settings_storage.dart';

class AudioSettingsScreen extends StatefulWidget {
  const AudioSettingsScreen({super.key});

  @override
  State<AudioSettingsScreen> createState() =>
      _AudioSettingsScreenState();
}

class _AudioSettingsScreenState
    extends State<AudioSettingsScreen> {

  String selectedQari = "Mishary Rashid";
  bool autoPlay = true;
  bool repeatAyat = false;
  bool repeatSurah = false;
  String playbackSpeed = "1x";
  bool wifiOnly = true;

  final List<String> qariList = [
    "Mishary Rashid",
    "Abdul Basit",
    "Sudais",
  ];

  final List<String> speedList = [
    "0.5x", "0.75x", "1x", "1.25x", "1.5x"
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ================= LOAD =================
  Future<void> _load() async {
    final data = await AudioSettingsStorage.load();
    if (!mounted) return;
    setState(() {
      selectedQari = data["qari"];
      autoPlay = data["autoPlay"];
      repeatAyat = data["repeatAyat"];
      repeatSurah = data["repeatSurah"];
      playbackSpeed = data["playbackSpeed"];
      wifiOnly = data["wifiOnly"];
    });
  }

  // ================= SAVE =================
  Future<void> _save() async {
    await AudioSettingsStorage.save(
      qari: selectedQari,
      autoPlay: autoPlay,
      repeatAyat: repeatAyat,
      repeatSurah: repeatSurah,
      playbackSpeed: playbackSpeed,
      wifiOnly: wifiOnly,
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
          "Pengaturan Audio",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ===== QARI =====
            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: _groupBubble(
                  context,
                  title: "Pilih Qari",
                  options: qariList,
                  selectedValue: selectedQari,
                  onSelected: (v) =>
                      setState(() => selectedQari = v),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===== PLAYBACK OPTIONS =====
            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: Column(
                  children: [
                    _buildSwitch(
                      context,
                      "Auto-play ayat berikutnya",
                      autoPlay,
                      (v) => setState(() => autoPlay = v),
                    ),
                    _buildSwitch(
                      context,
                      "Ulangi ayat",
                      repeatAyat,
                      (v) => setState(() => repeatAyat = v),
                    ),
                    _buildSwitch(
                      context,
                      "Ulangi surah",
                      repeatSurah,
                      (v) =>
                          setState(() => repeatSurah = v),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===== SPEED =====
            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: _groupBubble(
                  context,
                  title: "Playback Speed",
                  options: speedList,
                  selectedValue: playbackSpeed,
                  onSelected: (v) =>
                      setState(() => playbackSpeed = v),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ===== DOWNLOAD =====
            _animatedBlock(
              duration: animDuration,
              child: _glassCard(
                context,
                child: _buildSwitch(
                  context,
                  "Download via Wi-Fi saja",
                  wifiOnly,
                  (v) => setState(() => wifiOnly = v),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // ===== SAVE =====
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

  // ================= GROUP BUBBLE =================
  Widget _groupBubble(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String selectedValue,
    required Function(String) onSelected,
  }) {

    final accent = Theme.of(context).colorScheme.primary;
    final textColor =
        Theme.of(context).colorScheme.onSurface;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: options.map((opt) {
            final selected = opt == selectedValue;
            return InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => onSelected(opt),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? accent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected
                        ? accent
                        : accent.withOpacity(0.35),
                  ),
                ),
                child: Text(
                  opt,
                  style: TextStyle(
                    color: selected
                        ? Colors.black
                        : textColor,
                    fontSize: 13,
                    fontWeight: selected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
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

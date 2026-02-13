import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../services/adjustment_storage.dart';

class AdjustmentScheduleScreen extends StatefulWidget {
  const AdjustmentScheduleScreen({super.key});

  @override
  State<AdjustmentScheduleScreen> createState() =>
      _AdjustmentScheduleScreenState();
}

class _AdjustmentScheduleScreenState
    extends State<AdjustmentScheduleScreen> {

  Map<String, int> adjustments = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ================= LOAD =================
  Future<void> _load() async {
    final data = await AdjustmentStorage.load();
    if (!mounted) return;
    setState(() => adjustments = Map.from(data));
  }

  // ================= SAVE =================
  Future<void> _save() async {
    await AdjustmentStorage.save(adjustments);
    if (!mounted) return;
    Navigator.pop(context);
  }

  // ================= RESET =================
  void resetAll() {
    setState(() {
      adjustments.updateAll((key, value) => 0);
    });
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 280)
        : Duration.zero;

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
          "Penyesuaian Jadwal",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ===== ADJUSTMENT LIST =====
            ...adjustments.keys.map((name) {
              return _animatedBlock(
                duration: animDuration,
                child: _buildRow(
                  context,
                  name,
                  accent,
                  textColor,
                ),
              );
            }),

            const SizedBox(height: 20),

            // ================= INFO BOX =================
            _animatedBlock(
              duration: animDuration,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: accent.withOpacity(0.25),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Sesuaikan jika jadwal masjid setempat berbeda",
                        style: TextStyle(color: muted),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= BUTTON ROW =================
            _animatedBlock(
              duration: animDuration,
              child: Row(
                children: [

                  // ===== RESET =====
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: accent),
                        minimumSize:
                            const Size(double.infinity, 48),
                      ),
                      onPressed: resetAll,
                      child: const Text("Reset Default"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // ===== SAVE =====
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accent,
                        minimumSize:
                            const Size(double.infinity, 48),
                      ),
                      onPressed: _save,
                      child: const Text("Simpan"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ROW ITEM =================
  Widget _buildRow(
    BuildContext context,
    String name,
    Color accent,
    Color textColor,
  ) {
    final value = adjustments[name] ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: accent.withOpacity(0.25),
        ),
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          IconButton(
            icon: Icon(Icons.remove, color: accent),
            onPressed: () {
              if (value > -60) {
                setState(() {
                  adjustments[name] = value - 1;
                });
              }
            },
          ),

          Text(
            "${value >= 0 ? '+' : ''}$value menit",
            style: TextStyle(color: textColor),
          ),

          IconButton(
            icon: Icon(Icons.add, color: accent),
            onPressed: () {
              if (value < 60) {
                setState(() {
                  adjustments[name] = value + 1;
                });
              }
            },
          ),
        ],
      ),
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

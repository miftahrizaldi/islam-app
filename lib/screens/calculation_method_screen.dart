import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../services/calculation_storage.dart';

class CalculationMethodScreen extends StatefulWidget {
  const CalculationMethodScreen({super.key});

  @override
  State<CalculationMethodScreen> createState() =>
      _CalculationMethodScreenState();
}

class _CalculationMethodScreenState
    extends State<CalculationMethodScreen> {

  String selectedMethod = "Kemenag Indonesia";
  String selectedMazhab = "Syafi'i";

  final List<String> methods = [
    "Kemenag Indonesia",
    "Muslim World League",
    "Umm Al-Qura",
    "ISNA",
    "Egypt Survey",
  ];

  final List<String> mazhabs = [
    "Hanafi",
    "Maliki",
    "Syafi'i",
    "Hanbali",
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  // ================= LOAD DATA =================
  Future<void> _load() async {
    final method = await CalculationStorage.getMethod();
    final mazhab = await CalculationStorage.getMazhab();

    if (!mounted) return;
    setState(() {
      selectedMethod = method;
      selectedMazhab = mazhab;
    });
  }

  // ================= SAVE =================
  Future<void> _save() async {
    await CalculationStorage.save(
      method: selectedMethod,
      mazhab: selectedMazhab,
    );

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;

    // 🔥 animasi global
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
          "Metode Perhitungan",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ===== METODE =====
            _animatedBlock(
              duration: animDuration,
              child: _groupBubble(
                context: context,
                title: "Metode Perhitungan",
                options: methods,
                selectedValue: selectedMethod,
                onSelected: (v) {
                  setState(() => selectedMethod = v);
                },
              ),
            ),

            const SizedBox(height: 20),

            // ===== MAZHAB =====
            _animatedBlock(
              duration: animDuration,
              child: _groupBubble(
                context: context,
                title: "Mazhab",
                options: mazhabs,
                selectedValue: selectedMazhab,
                onSelected: (v) {
                  setState(() => selectedMazhab = v);
                },
              ),
            ),

            const SizedBox(height: 36),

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

  // ================= GROUP BUBBLE =================
  Widget _groupBubble({
    required BuildContext context,
    required String title,
    required List<String> options,
    required String selectedValue,
    required Function(String) onSelected,
  }) {

    final accent =
        Theme.of(context).colorScheme.primary;
    final textColor =
        Theme.of(context).colorScheme.onSurface;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: accent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accent.withOpacity(0.25),
        ),
      ),
      child: Column(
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
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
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
                          : textColor.withOpacity(0.4),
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

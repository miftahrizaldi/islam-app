import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = Theme.of(context).colorScheme.primary;

    // Dark mode: gelapkan accent
    final Color darkAccent =
        Color.lerp(accent, Colors.black, 0.45)!;

    // Light mode: terangkan accent
    final Color lightAccent =
        Color.lerp(accent, Colors.white, 0.25)!;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: brightness == Brightness.dark
              ? [
                  const Color(0xFF040404), // hitam pekat
                  darkAccent,             // accent gelap
                  Color.lerp(darkAccent, accent, 0.6)!,
                ]
              : [
                  const Color.fromARGB(134, 255, 255, 255), // putih tipis
                  lightAccent,             // accent terang
                  accent,                  // accent utama
                ],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

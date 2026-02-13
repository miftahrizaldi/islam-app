import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main_screen.dart';
import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentPage = 0;

  final List<Map<String, dynamic>> pages = [
    {
      "title": "Jadwal Sholat Tepat Waktu",
      "desc":
          "Dapatkan jadwal sholat sesuai lokasi kamu, lengkap dengan alarm adzan yang bisa diatur per waktu sholat.",
      "features": [
        "Jadwal otomatis sesuai lokasi",
        "Alarm adzan & reminder",
        "Countdown sholat berikutnya",
      ],
      "quote": "“Jangan lewatkan waktu sholat”",
      "icon": Icons.access_time,
    },
    {
      "title": "Arah Kiblat Akurat",
      "desc":
          "Temukan arah kiblat dengan kompas digital yang akurat, lengkap dengan indikator derajat dan panduan kalibrasi.",
      "features": [
        "Kompas kiblat real-time",
        "Indikator derajat & arah utara",
        "Kalibrasi mudah",
      ],
      "quote": "“Sholat lebih tenang & tepat arah”",
      "icon": Icons.explore,
    },
    {
      "title": "Al-Quran Lengkap dengan Audio",
      "desc":
          "Baca dan dengarkan Al-Quran kapan saja dengan terjemahan, latin, dan audio murottal pilihan.",
      "features": [
        "Teks Arab, latin & terjemahan",
        "Audio murottal per ayat/surah",
        "Bookmark ayat terakhir",
      ],
      "quote": "“Mulai Ibadah”",
      "icon": Icons.menu_book,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    // 🔥 GLOBAL UI ANIMATION SETTING
    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 350)
        : Duration.zero;

    return Scaffold(
      body: GradientBackground(
        child: Column(
          children: [

            // ================= PAGEVIEW =================
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pages.length,
                onPageChanged: (i) {
                  setState(() => currentPage = i);
                },
                itemBuilder: (context, i) {
                  final page = pages[i];

                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 32),
                    child: _animatedBlock(
                      duration: animDuration,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Icon(
                            page["icon"],
                            size: 120,
                            color: accent,
                          ),

                          const SizedBox(height: 30),

                          Text(
                            page["title"],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            page["desc"],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: muted,
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // ===== FEATURE POINTS =====
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: List.generate(
                              page["features"].length,
                              (index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: accent,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        page["features"][index],
                                        style: TextStyle(
                                          color: textColor,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          Text(
                            page["quote"],
                            style: TextStyle(
                              color: muted,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // ================= DOT INDICATOR =================
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (i) => AnimatedContainer(
                  duration: animDuration,
                  margin: const EdgeInsets.all(4),
                  width: currentPage == i ? 18 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentPage == i
                        ? accent
                        : accent.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // ================= BUTTON =================
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    if (currentPage == pages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MainScreen(),
                        ),
                      );
                    } else {
                      controller.nextPage(
                        duration: animDuration,
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    currentPage == pages.length - 1
                        ? "Mulai"
                        : "Lanjut",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
            offset: Offset(0, (1 - value) * 12),
            child: child,
          ),
        );
      },
    );
  }
}

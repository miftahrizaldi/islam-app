import 'package:flutter/material.dart';
import 'package:islam_app/controllers/location_controller.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import 'doa_screen.dart';
import '../services/daily_ayah_service.dart';
import '../models/daily_ayah_model.dart';
import '../controllers/theme_controller.dart';

class HomeScreen extends StatelessWidget {
  final Function(int)? onChangeTab;

  const HomeScreen({super.key, this.onChangeTab});

  // ===== DUMMY DATA =====
  final String todayDate = "Selasa, 20 Januari 2026";
  final String todayHijri = "5 Rajab 1447 H";

  final Map<String, String> prayerTimes = const {
    "Imsak": "04:25",
    "Subuh": "04:35",
    "Dzuhur": "11:58",
    "Ashar": "15:20",
    "Maghrib": "18:02",
    "Isya": "19:10",
  };

  final List<Map<String, String>> events = const [
    {"title": "Isra Mi'raj", "date": "27 Januari"},
    {"title": "Nisfu Sya'ban", "date": "2 Februari"},
  ];

  @override
  Widget build(BuildContext context) {
    final locationLabel = context.watch<LocationController>().locationShort;
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 350)
        : Duration.zero;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Home",
          style: TextStyle(
            color: textColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [

              // ===== HEADER =====
              _animatedBlock(
                duration: animDuration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      locationLabel,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(todayDate, style: TextStyle(color: muted)),
                    Text(todayHijri, style: TextStyle(color: muted)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ===== PRAYER CARD =====
              _animatedBlock(
                duration: animDuration,
                child: _glassCard(
                  context,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Sholat Berikutnya",
                          style: TextStyle(color: muted)),
                      const SizedBox(height: 4),
                      Text(
                        "Dzuhur - 11:58",
                        style: TextStyle(
                          color: textColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...prayerTimes.entries.map((e) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(e.key,
                                  style: TextStyle(color: textColor)),
                              Text(e.value,
                                  style: TextStyle(color: textColor)),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ===== QUICK MENU =====
              _animatedBlock(
                duration: animDuration,
                child: Row(
                  children: [
                    _MenuButton(
                      icon: Icons.menu_book,
                      label: "Quran",
                      accent: accent,
                      textColor: textColor,
                      onTap: () => onChangeTab?.call(2),
                    ),
                    _MenuButton(
                      icon: Icons.explore,
                      label: "Kiblat",
                      accent: accent,
                      textColor: textColor,
                      onTap: () => onChangeTab?.call(1),
                    ),
                    _MenuButton(
                      icon: Icons.calendar_month,
                      label: "Kalender",
                      accent: accent,
                      textColor: textColor,
                      onTap: () => onChangeTab?.call(3),
                    ),
                    _MenuButton(
                      icon: Icons.favorite,
                      label: "Doa",
                      accent: accent,
                      textColor: textColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DoaScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= DAILY AYAH =================
              _animatedBlock(
                duration: animDuration,
                child: FutureBuilder<DailyAyah>(
                  future: DailyAyahService().getTodayAyah(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return _glassCard(
                        context,
                        child: Text(
                          "Memuat ayat harian...",
                          style: TextStyle(color: muted),
                        ),
                      );
                    }

                    final ayah = snapshot.data!;

                    return _glassCard(
                      context,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ayat Hari Ini",
                            style: TextStyle(
                              color: muted,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "QS. ${ayah.surah} : ${ayah.ayat}",
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ayah.translation,
                            style: TextStyle(
                              color: muted,
                              fontStyle: FontStyle.italic,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // ===== EVENTS =====
              Text(
                "Event Terdekat",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              ...events.map((e) {
                return _animatedBlock(
                  duration: animDuration,
                  child: _glassCard(
                    context,
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            e["title"]!,
                            style: TextStyle(color: textColor),
                          ),
                        ),
                        Text(
                          e["date"]!,
                          style: TextStyle(color: muted),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // ===== GLASS CARD =====
  Widget _glassCard(BuildContext context, {required Widget child}) {
    final accent = Theme.of(context).colorScheme.primary;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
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

  // ===== ANIMATED WRAPPER =====
  Widget _animatedBlock({
    required Widget child,
    required Duration duration,
  }) {
    if (duration == Duration.zero) {
      return child;
    }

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

// ================= MENU BUTTON =================
class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color accent;
  final Color textColor;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.accent,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: accent.withOpacity(0.25),
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: accent),
              const SizedBox(height: 6),
              Text(label, style: TextStyle(color: textColor)),
            ],
          ),
        ),
      ),
    );
  }
}

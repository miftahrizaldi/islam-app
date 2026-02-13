import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'adjustment_schedule_screen.dart';
import 'app_version_screen.dart';
import 'audio_settings_screen.dart';
import 'calculation_method_screen.dart';
import 'hijri_calender_settings_screen.dart';
import 'location_screen.dart';
import 'quran_settings_screen.dart';

import '../widgets/gradient_background.dart';
import '../widgets/settings_item.dart';
import '../widgets/profile_card.dart';

import 'appearance_settings_screen.dart';
import 'privacy_policy_screen.dart';
import 'feedback_screen.dart';

import '../controllers/theme_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  String userName = "Nama Pengguna";

  void _editName() {
    final controller =
        TextEditingController(text: userName);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Ubah Nama"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Masukkan nama",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  userName = controller.text;
                });
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 280)
        : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ================= PROFILE =================
            _animatedBlock(
              duration: animDuration,
              child: ProfileCard(
                name: userName,
                onTap: _editName,
              ),
            ),

            const SizedBox(height: 20),

            // ================= SETTINGS =================
            ...[
              SettingsItem(
                icon: Icons.location_on,
                title: "Lokasi",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const LocationScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.calculate,
                title: "Metode Perhitungan",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CalculationMethodScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.schedule,
                title: "Penyesuaian Jadwal",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AdjustmentScheduleScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.menu_book,
                title: "Pengaturan Quran",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const QuranSettingsScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.headphones,
                title: "Pengaturan Audio",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AudioSettingsScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.calendar_month,
                title: "Kalender Hijriyah",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const HijriCalendarSettingsScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.palette,
                title: "Tampilan",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AppearanceSettingsScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.privacy_tip,
                title: "Privacy Policy",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PrivacyPolicyScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.bug_report,
                title: "Feedback / Laporkan Bug",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const FeedbackScreen(),
                    ),
                  );
                },
              ),
              SettingsItem(
                icon: Icons.info,
                title: "Versi Aplikasi",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AppVersionScreen(),
                    ),
                  );
                },
              ),
            ].map(
              (item) => _animatedBlock(
                duration: animDuration,
                child: item,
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
            offset:
                Offset(0, (1 - value) * 10),
            child: child,
          ),
        );
      },
    );
  }
}

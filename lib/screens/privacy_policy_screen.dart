import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/gradient_background.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final secondaryText =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    return Scaffold(
      backgroundColor: Colors.transparent,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Privacy Policy",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: Column(
          children: [

            // ===== SCROLL AREA =====
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [

                  Text(
                    "Terakhir diperbarui: 20 Januari 2026\n",
                    style: TextStyle(
                      color: secondaryText,
                      fontSize: 12,
                    ),
                  ),

                  Text(
                    "Kami menghargai privasi Anda dan berkomitmen "
                    "untuk melindungi informasi pengguna. "
                    "Ringkasan ini menjelaskan secara singkat "
                    "bagaimana data Anda digunakan dalam aplikasi.\n",
                    style: TextStyle(
                      color: textColor,
                      height: 1.5,
                    ),
                  ),

                  _title(context, "Data yang Dikumpulkan"),
                  _body(
                    context,
                    "Kami dapat mengumpulkan:\n"
                    "• Lokasi (GPS atau kota pilihan)\n"
                    "• Preferensi aplikasi (tampilan, audio, jadwal)\n"
                    "• Data teknis seperti jenis perangkat, versi aplikasi, dan log error\n\n"
                    "Kami tidak mengumpulkan data sensitif dan tidak melakukan pelacakan pengguna.",
                  ),

                  _title(context, "Penggunaan Data"),
                  _body(
                    context,
                    "Data digunakan untuk:\n"
                    "• Menampilkan jadwal sholat dan arah kiblat\n"
                    "• Menyimpan pengaturan pengguna\n"
                    "• Menyediakan fitur Al-Quran dan audio\n"
                    "• Meningkatkan performa dan stabilitas aplikasi\n\n"
                    "Kami tidak menggunakan data untuk iklan.",
                  ),

                  _title(context, "Keamanan Data"),
                  _body(
                    context,
                    "Sebagian besar data disimpan secara lokal di perangkat pengguna.\n"
                    "Kami menerapkan perlindungan yang wajar untuk menjaga keamanan data.",
                  ),

                  _title(context, "Berbagi Data"),
                  _body(
                    context,
                    "Kami tidak menjual atau membagikan data pribadi kepada pihak ketiga, "
                    "kecuali jika diwajibkan oleh hukum.",
                  ),

                  _title(context, "Izin Aplikasi"),
                  _body(
                    context,
                    "Aplikasi dapat meminta izin:\n"
                    "• Lokasi → untuk jadwal sholat & kiblat\n"
                    "• Penyimpanan → untuk audio Al-Quran\n\n"
                    "Izin dapat diubah melalui pengaturan perangkat.",
                  ),

                  _title(context, "Hak Pengguna"),
                  _body(
                    context,
                    "Anda berhak untuk:\n"
                    "• Mengubah pengaturan aplikasi\n"
                    "• Menonaktifkan fitur tertentu\n"
                    "• Menghapus data dengan menghapus aplikasi",
                  ),

                  const SizedBox(height: 16),

                  Text(
                    "Untuk informasi lebih lengkap, silakan baca kebijakan privasi versi lengkap.",
                    style: TextStyle(
                      color: secondaryText,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            // ===== BUTTON =====
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                  ),
                  onPressed: () async {
                    final Uri url = Uri.parse(
                      "https://sites.google.com/view/ibadahku/home?authuser=2",
                    );

                    final success = await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    );

                    if (!success && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Gagal membuka browser"),
                        ),
                      );
                    }
                    // TODO: buka URL privacy policy
                  },
                  child: const Text(
                    "Buka Selengkapnya di Browser",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TITLE =================
  static Widget _title(
    BuildContext context,
    String text,
  ) {
    final textColor =
        Theme.of(context).colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  // ================= BODY =================
  static Widget _body(
    BuildContext context,
    String text,
  ) {
    final secondary =
        Theme.of(context).textTheme.bodySmall?.color ??
            Colors.grey;

    return Text(
      text,
      style: TextStyle(
        color: secondary,
        height: 1.5,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/quran_service.dart';
import '../services/quran_audio_service.dart';
import '../widgets/gradient_background.dart';

class AyahScreen extends StatelessWidget {
  final int surahNumber;
  final String surahName;

  AyahScreen({
    super.key,
    required this.surahNumber,
    required this.surahName,
  });

  final QuranService service = QuranService();
  final QuranAudioService audio = QuranAudioService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Text(
          surahName,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.only(
            top: kToolbarHeight + 12,
          ),
          child: FutureBuilder<List<dynamic>>(
            future: service.getAyahBySurah(surahNumber),
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                );
              }

              if (snapshot.hasError || snapshot.data == null) {
                return const Center(
                  child: Text(
                    "Gagal memuat data",
                    style: TextStyle(color: Colors.white),
                  ),
                );
              }

              final ayahs = snapshot.data!;

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: ayahs.length,
                itemBuilder: (context, index) {
                  final ayah = ayahs[index];
                  final ayahNumber = ayah["nomorAyat"];
                  final audioUrl = ayah["audio"];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        // ===== HEADER AYAT + PLAY =====
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Ayat $ayahNumber",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                audio.isPlayingAyah(
                                        ayahNumber)
                                    ? Icons.pause_circle
                                    : Icons.play_circle,
                                color: Colors.white,
                                size: 30,
                              ),
                              onPressed: audioUrl == null
                                  ? null
                                  : () {
                                      audio.play(
                                        url: audioUrl,
                                        ayahNumber:
                                            ayahNumber,
                                      );
                                    },
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // ===== TEKS ARAB =====
                        Text(
                          ayah["teksArab"] ?? "",
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 22,
                            height: 1.8,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // ===== TERJEMAHAN =====
                        Text(
                          ayah["teksIndonesia"] ?? "",
                          style: const TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

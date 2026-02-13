import 'package:flutter/material.dart';
import '../services/juz_quran.dart';

class JuzAyahScreen extends StatelessWidget {
  final int juzNumber;

  const JuzAyahScreen({
    super.key,
    required this.juzNumber,
  });

  @override
  Widget build(BuildContext context) {
    final service = JuzQuranService();

    return Scaffold(
      appBar: AppBar(
        title: Text("Juz $juzNumber"),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: service.getAyahByJuz(juzNumber),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Juz tidak memuat"),
            );
          }

          final ayahs = snapshot.data!;

          return ListView.builder(
            itemCount: ayahs.length,
            itemBuilder: (context, index) {
              final ayah = ayahs[index];

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // 🔹 TERJEMAHAN INDONESIA
                    Text(
                      ayah["text"],
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // 🔹 INFO SURAH & AYAT
                    Text(
                      "${ayah["surah"]["englishName"]} "
                      "(${ayah["surah"]["name"]}) • "
                      "Ayat ${ayah["numberInSurah"]}",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),

                    const Divider(),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

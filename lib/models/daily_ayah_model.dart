class DailyAyah {
  final String surah;
  final String ayat;        // contoh: "2:286"
  final String translation;

  DailyAyah({
    required this.surah,
    required this.ayat,
    required this.translation,
  });

  factory DailyAyah.fromJson(Map<String, dynamic> json) {
    return DailyAyah(
      surah: json['surah'] as String,
      ayat: json['ayat'] as String,
      translation: json['terjemahan'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        "surah": surah,
        "ayat": ayat,
        "terjemahan": translation,
      };
}

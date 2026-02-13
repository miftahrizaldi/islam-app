import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/daily_ayah_model.dart';

class DailyAyahService {

  static const String _assetPath =
      'assets/data/daily_ayah.json';

  /// Ambil ayat sesuai HARI KE-N dalam setahun (1–365)
  Future<DailyAyah> getTodayAyah() async {
    final String jsonString =
        await rootBundle.loadString(_assetPath);

    final List<dynamic> jsonList =
        json.decode(jsonString);

    final List<DailyAyah> ayahs =
        jsonList.map((e) => DailyAyah.fromJson(e)).toList();

    // ===== HITUNG HARI KE-N =====
    final now = DateTime.now();
    final startOfYear = DateTime(now.year, 1, 1);

    final dayOfYear =
        now.difference(startOfYear).inDays;

    // biar aman walaupun data > / < 365
    final index = dayOfYear % ayahs.length;

    return ayahs[index];
  }
}

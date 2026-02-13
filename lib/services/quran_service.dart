import 'dart:convert';
import 'package:http/http.dart' as http;

class QuranService {

  static const String baseUrl = "https://equran.id/api/v2";

  // ================= DAFTAR SURAT =================
  Future<List<dynamic>> getAllSurah() async {
    final response = await http.get(
      Uri.parse("$baseUrl/surat"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["data"];
    } else {
      throw Exception("Gagal mengambil daftar surat");
    }
  }

  // ================= DETAIL SURAT =================
  Future<List<dynamic>> getAyahBySurah(int nomor) async {
    final response = await http.get(
      Uri.parse("$baseUrl/surat/$nomor"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["data"]["ayat"];
    } else {
      throw Exception("Gagal mengambil ayat");
    }
  }

  // ================= TAFSIR SURAT =================
  Future<List<dynamic>> getTafsirBySurah(int nomor) async {
    final response = await http.get(
      Uri.parse("$baseUrl/tafsir/$nomor"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["data"]["tafsir"];
    } else {
      throw Exception("Gagal mengambil tafsir");
    }
  }
}
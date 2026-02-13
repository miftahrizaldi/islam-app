import 'dart:convert';
import 'package:http/http.dart' as http;

class JuzQuranService {
  static const String baseUrl = "https://api.alquran.cloud/v1";

  Future<List<dynamic>> getAyahByJuz(int juz) async {
    final response = await http.get(
      Uri.parse("$baseUrl/juz/$juz/id.indonesian"),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      // 🔥 INI PATH YANG BENAR
      return jsonData["data"]["ayahs"];
    } else {
      throw Exception("Gagal memuat Juz $juz");
    }
  }
}

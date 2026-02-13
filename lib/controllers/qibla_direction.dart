import 'dart:convert';
import 'package:http/http.dart' as http;

class QiblatDirectionService {
  static const String _baseUrl = "https://api.aladhan.com/v1/qibla";

  static Future<double> getQiblatDirection({
    required double latitude,
    required double longitude,
  }) async {
    final url = Uri.parse("$_baseUrl/$latitude/$longitude");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Gagal mengambil arah kiblat");
    }

    final jsonData = json.decode(response.body);

    return (jsonData["data"]["direction"] as num).toDouble();
  }
}

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class FeedbackService {
  // 🔴 GANTI DENGAN WEBHOOK KAMU
  static const String _webhookUrl =
      "https://discord.com/api/webhooks/1470321131213951124/_Sg8uxtL-8QZeGf5LbYrdN_tbne4uDC6r7_ry6EW7RP2uGC5D_DReUfl2_xvgHi9ucqa";

  static Future<void> sendFeedback({
    required String title,
    required String message,
    File? image,
  }) async {
    final uri = Uri.parse(_webhookUrl);

    final request = http.MultipartRequest("POST", uri);

    // ================= EMBED JSON =================
    final payload = {
      "username": "Islam App Feedback",
      "avatar_url":
          "https://cdn-icons-png.flaticon.com/512/1995/1995574.png",
      "embeds": [
        {
          "title": title,
          "description": message,
          "color": 5763719,
          if (image != null)
            "image": {"url": "attachment://screenshot.png"},
          "footer": {
            "text": "Feedback dari aplikasi Islam App"
          }
        }
      ]
    };

    request.fields["payload_json"] = jsonEncode(payload);

    // ================= IMAGE =================
    if (image != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "file",
          image.path,
          filename: "screenshot.png",
        ),
      );
    }

    // ================= SEND =================
    final response = await request.send();

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final body = await response.stream.bytesToString();
      throw Exception(
          "Discord error ${response.statusCode}: $body");
    }
  }
}

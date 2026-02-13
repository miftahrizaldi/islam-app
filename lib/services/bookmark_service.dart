import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/bookmark_model.dart';

class BookmarkService {
  static const _key = 'bookmarks';

  static Future<List<BookmarkModel>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];

    return (jsonDecode(raw) as List)
        .map((e) => BookmarkModel.fromJson(e))
        .toList();
  }

  static Future<bool> isSaved(String type, int number) async {
    final list = await getAll();
    return list.any(
        (e) => e.type == type && e.number == number);
  }

  static Future<void> toggle(BookmarkModel model) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getAll();

    final index = list.indexWhere(
      (e) => e.type == model.type && e.number == model.number,
    );

    if (index >= 0) {
      list.removeAt(index);
    } else {
      list.add(model);
    }

    prefs.setString(
      _key,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }

  static Future<void> remove(
      String type, int number) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getAll();
    list.removeWhere(
        (e) => e.type == type && e.number == number);
    prefs.setString(
      _key,
      jsonEncode(list.map((e) => e.toJson()).toList()),
    );
  }
}

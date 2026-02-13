import 'package:flutter/material.dart';

import '../models/bookmark_model.dart';
import '../services/bookmark_service.dart';
import '../screens/juz_ayah_screen.dart';
import '../screens/ayah_screen.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  List<BookmarkModel> bookmarks = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    bookmarks = await BookmarkService.getAll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (bookmarks.isEmpty) {
      return const Center(
        child: Text('Belum ada bookmark'),
      );
    }

    return ListView.builder(
      itemCount: bookmarks.length,
      itemBuilder: (context, index) {
        final item = bookmarks[index];

        return ListTile(
          leading: Icon(
            item.type == 'juz'
                ? Icons.book
                : Icons.menu_book,
          ),

          title: Text(
            item.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          subtitle: Text(item.subtitle),

          // ================= TAP → NAVIGASI =================
          onTap: () {
            if (item.type == 'juz') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => JuzAyahScreen(
                    juzNumber: item.number,
                  ),
                ),
              );
            }

            if (item.type == 'surah') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AyahScreen(
                    surahNumber: item.number,
                    surahName: item.title,
                  ),
                ),
              );
            }
          },

          // ================= DELETE =================
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () async {
              await BookmarkService.remove(
                item.type,
                item.number,
              );
              _load();
            },
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../services/quran_service.dart';
import '../controllers/theme_controller.dart';
import '../screens/juz_ayah_screen.dart';
import '../screens/ayah_screen.dart';
import '../screens/bookmark_screen.dart';
import '../services/bookmark_service.dart';
import '../models/bookmark_model.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = QuranService();
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 320)
        : Duration.zero;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: Text("Al-Quran",
              style: TextStyle(color: textColor)),
          bottom: TabBar(
            indicatorColor: accent,
            labelColor: textColor,
            unselectedLabelColor: muted,
            tabs: const [
              Tab(text: "JUZ'"),
              Tab(text: "SURAH"),
              Tab(text: "BOOKMARK"),
            ],
          ),
        ),
        body: GradientBackground(
          child: Padding(
            padding: const EdgeInsets.only(
                top: kToolbarHeight + 2),
            child: TabBarView(
              children: [

                // ================= JUZ =================
                ListView.builder(
                  itemCount: 30,
                  itemBuilder: (context, index) {
                    final juz = index + 1;

                    return FutureBuilder<bool>(
                      future:
                          BookmarkService.isSaved('juz', juz),
                      builder: (context, snap) {
                        final saved = snap.data ?? false;

                        return _animated(
                          animDuration,
                          _tile(
                            context,
                            title: "Juz $juz",
                            subtitle:
                                "Kumpulan ayat dalam Juz $juz",
                            trailing: IconButton(
                              icon: Icon(
                                saved
                                    ? Icons.bookmark
                                    : Icons.bookmark_border,
                                color: accent,
                              ),
                              onPressed: () async {
                                await BookmarkService.toggle(
                                  BookmarkModel(
                                    type: 'juz',
                                    number: juz,
                                    title: "Juz $juz",
                                    subtitle:
                                        "Kumpulan ayat dalam Juz $juz",
                                  ),
                                );
                                (context as Element)
                                    .markNeedsBuild();
                              },
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      JuzAyahScreen(
                                          juzNumber: juz),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),

                // ================= SURAH =================
                FutureBuilder<List<dynamic>>(
                  future: service.getAllSurah(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(
                        child: CircularProgressIndicator(
                            color: accent),
                      );
                    }

                    final surahs = snapshot.data!;

                    return ListView.builder(
                      itemCount: surahs.length,
                      itemBuilder: (context, index) {
                        final s = surahs[index];

                        return FutureBuilder<bool>(
                          future: BookmarkService.isSaved(
                              'surah', s['nomor']),
                          builder: (context, snap) {
                            final saved = snap.data ?? false;

                            return _animated(
                              animDuration,
                              _tile(
                                context,
                                title: s['namaLatin'],
                                subtitle:
                                    "${s['nama']} • ${s['jumlahAyat']} Ayat",
                                trailing: IconButton(
                                  icon: Icon(
                                    saved
                                        ? Icons.bookmark
                                        : Icons.bookmark_border,
                                    color: accent,
                                  ),
                                  onPressed: () async {
                                    await BookmarkService.toggle(
                                      BookmarkModel(
                                        type: 'surah',
                                        number: s['nomor'],
                                        title: s['namaLatin'],
                                        subtitle:
                                            "${s['nama']} • ${s['jumlahAyat']} Ayat",
                                      ),
                                    );
                                    (context as Element)
                                        .markNeedsBuild();
                                  },
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AyahScreen(
                                        surahNumber: s['nomor'],
                                        surahName:
                                            s['namaLatin'],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),

                // ================= BOOKMARK =================
                const BookmarkScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _tile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    final accent = Theme.of(context).colorScheme.primary;

    return ListTile(
      leading: Icon(Icons.menu_book, color: accent),
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: trailing,
      onTap: onTap,
    );
  }

  static Widget _animated(
      Duration duration, Widget child) {
    if (duration == Duration.zero) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      builder: (_, v, __) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, (1 - v) * 12),
          child: child,
        ),
      ),
    );
  }
}

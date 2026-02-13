import 'package:flutter/material.dart';
import '../widgets/gradient_background.dart';
import 'doa_detail_screen.dart';

class DoaScreen extends StatelessWidget {
  const DoaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,

        // ================= APPBAR =================
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          iconTheme: const IconThemeData(color: Colors.white),
          centerTitle: true,
          title: const Text(
            "Doa",
            style: TextStyle(color: Colors.white),
          ),
          bottom: const TabBar(
            indicatorColor: Colors.greenAccent,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(text: "SEMUA DOA"),
              Tab(text: "KATEGORI"),
              Tab(text: "BOOKMARK"),
            ],
          ),
        ),

        // ================= BODY =================
        body: GradientBackground(
          child: Padding(
            padding: const EdgeInsets.only(
              top: kToolbarHeight + 48,
            ),
            child: TabBarView(
              children: [

                // ===== TAB SEMUA DOA =====
                Column(
                  children: [
                    _searchBar(),
                    Expanded(child: _doaList(context)),
                  ],
                ),

                // ===== TAB KATEGORI =====
                _kategoriGrid(),

                // ===== TAB BOOKMARK =====
                _bookmarkList(context),

              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= SEARCH =================
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: "Cari doa...",
          hintStyle: const TextStyle(color: Colors.white60),
          prefixIcon: const Icon(Icons.search, color: Colors.white),
          filled: true,
          fillColor: Colors.white.withOpacity(0.12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ================= LIST DOA =================
  Widget _doaList(BuildContext context) {
    final List<String> doa = [
      "Doa Sebelum Makan",
      "Doa Sesudah Makan",
      "Doa Keluar Rumah",
      "Doa Masuk Rumah",
      "Doa Sebelum Tidur",
      "Doa Bangun Tidur",
    ];

    return ListView.builder(
      itemCount: doa.length,
      itemBuilder: (context, i) {
        return _doaTile(context, doa[i]);
      },
    );
  }

  // ================= BOOKMARK =================
  Widget _bookmarkList(BuildContext context) {
    return ListView(
      children: [
        _doaTile(context, "Doa Sebelum Tidur"),
        _doaTile(context, "Doa Keluar Rumah"),
      ],
    );
  }

  // ================= TILE =================
  Widget _doaTile(BuildContext context, String title) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DoaDetailScreen(title: title),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.white.withOpacity(0.25),
          ),
        ),
        child: Row(
          children: [
            const Icon(Icons.favorite_border,
                color: Colors.greenAccent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.chevron_right,
                color: Colors.white70),
          ],
        ),
      ),
    );
  }

  // ================= KATEGORI GRID =================
  Widget _kategoriGrid() {
    final List<String> kategori = [
      "Harian",
      "Ibadah",
      "Pagi & Petang",
      "Rezeki",
      "Perlindungan",
      "Kesehatan",
      "Perjalanan",
      "Taubat",
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.2,
      ),
      itemCount: kategori.length,
      itemBuilder: (context, i) {
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withOpacity(0.25),
            ),
          ),
          child: Text(
            kategori[i],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }
}
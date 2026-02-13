import 'package:flutter/material.dart';
import '../widgets/gradient_background.dart';

class DoaDetailScreen extends StatelessWidget {
  final String title;

  const DoaDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ),

      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
              20, kToolbarHeight + 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const Text(
                "اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  height: 1.8,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Allahumma barik lana fima razaqtana",
                style: TextStyle(
                  color: Colors.white70,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Ya Allah, berkahilah kami dalam rezeki yang Engkau berikan.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.volume_up,
                        color: Colors.white),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.copy,
                        color: Colors.white),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.bookmark_border,
                        color: Colors.white),
                  ),

                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
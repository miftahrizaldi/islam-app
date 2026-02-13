import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'qiblat_screen.dart';
import 'quran_screen.dart';
import 'calendar_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      HomeScreen(
        onChangeTab: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
      const QiblatScreen(),
      const QuranScreen(),
      const CalendarScreen(),
      const SettingsScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Warna navbar solid
    final navColor = isDark
        ? accent.withOpacity(0.35)   // gelap
        : accent.withOpacity(0.90);  // terang

    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: navColor,
        elevation: 0,
        currentIndex: selectedIndex,
        onTap: (i) {
          setState(() {
            selectedIndex = i;
          });
        },
        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: "Qiblat",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Kalender",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

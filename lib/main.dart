import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/theme_controller.dart';
import 'controllers/location_controller.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ================= CONTROLLERS =================
  final themeController = ThemeController();
  await themeController.loadSettings();

  final locationController = LocationController();
  await locationController.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeController),
        ChangeNotifierProvider.value(value: locationController),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: themeController.lightTheme,
      darkTheme: themeController.darkTheme,
      themeMode: themeController.flutterThemeMode,

      home: const SplashScreen(),
    );
  }
}

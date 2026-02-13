import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';

import '../widgets/gradient_background.dart';
import '../controllers/location_controller.dart';
import '../controllers/theme_controller.dart';

class QiblatScreen extends StatefulWidget {
  const QiblatScreen({super.key});

  @override
  State<QiblatScreen> createState() => _QiblatScreenState();
}

class _QiblatScreenState extends State<QiblatScreen> {
  bool loading = true;
  String errorMessage = "";
  bool _hasVibrated = false;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _initLocation() async {
    try {
      final locationController =
          context.read<LocationController>();

      if (!locationController.gpsActive) {
        throw Exception(
          "Aktifkan GPS untuk menggunakan kompas kiblat",
        );
      }

      await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (!mounted) return;
      setState(() => loading = false);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
        errorMessage =
            e.toString().replaceAll("Exception: ", "");
      });
    }
  }

  Future<void> _initQiblah() async {
  try {
    final permission = await FlutterQiblah.requestPermissions();
    if (permission != LocationPermission.always &&
        permission != LocationPermission.whileInUse) {
      throw Exception("Izin lokasi ditolak");
    }

    await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    if (!mounted) return;
    setState(() => loading = false);
  } catch (e) {
    if (!mounted) return;
    setState(() {
      loading = false;
      errorMessage = e.toString().replaceAll("Exception: ", "");
    });
  }
}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    final locationName =
        context.watch<LocationController>().locationMedium;

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 300)
        : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Kiblat",
          style: TextStyle(
            color: textColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // 🔥 CEK SENSOR DENGAN NULL-SAFE
      body: FutureBuilder<bool?>(
        future:
            FlutterQiblah.androidDeviceSensorSupport(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.data != true) {
            return Center(
              child: Text(
                "Sensor kompas tidak tersedia",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),
            );
          }

          return GradientBackground(
            child: SafeArea(
              child: loading
                  ? const Center(
                      child:
                          CircularProgressIndicator(),
                    )
                  : errorMessage.isNotEmpty
                      ? _buildError(
                          errorMessage,
                          accent,
                          textColor,
                        )
                      : _buildCompass(
                          animDuration,
                          accent,
                          textColor,
                          muted,
                          locationName,
                        ),
            ),
          );
        },
      ),
    );
  }

  // ================= KOMPAS REALTIME =================
Widget _buildCompass(
  Duration animDuration,
  Color accent,
  Color textColor,
  Color muted,
  String locationName,
) {
  return StreamBuilder<QiblahDirection>(
    stream: FlutterQiblah.qiblahStream,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      }

      if (!snapshot.hasData) {
        return const Center(child: CircularProgressIndicator());
      }

      final qiblah = snapshot.data!.qiblah;
      final direction = snapshot.data!.direction;

      // 🔥 HITUNG OFFSET REALTIME
      double offset = qiblah - direction;
      if (offset > 180) offset -= 360;
      if (offset < -180) offset += 360;

      final absOffset = offset.abs();
      const tolerance = 2.0;
      final isCorrect = absOffset <= tolerance;

      // 📳 GETAR SEKALI SAAT TEPAT
      if (isCorrect && !_hasVibrated) {
        Vibration.hasVibrator().then((v) {
          if (v ?? false) {
            Vibration.vibrate(duration: 200);
          }
        });
        _hasVibrated = true;
      }

      if (!isCorrect) {
        _hasVibrated = false;
      }

      return Column(
        children: [
          const SizedBox(height: 20),

          Text(
            "Kompas Kiblat",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 24),

          // 🧭 PANAH MUTER REALTIME
          Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isCorrect ? Colors.green : accent,
                width: 2,
              ),
            ),
            child: Center(
              child: Transform.rotate(
                angle: offset * pi / 180,
                child: Icon(
                  Icons.navigation,
                  size: 150,
                  color: isCorrect ? Colors.green : accent,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 📐 DERAJAT SELISIH
          Text(
            isCorrect ? "0°" : "${absOffset.toStringAsFixed(1)}°",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 8),

          // ✅ STATUS
          Text(
            isCorrect
                ? "Arah Kiblat Tepat"
                : "Arah Kiblat Tidak Tepat",
            style: TextStyle(
              color: isCorrect ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on, color: muted, size: 18),
              const SizedBox(width: 6),
              Text(locationName, style: TextStyle(color: muted)),
            ],
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Arah kiblat dihitung berdasarkan posisi geografis menuju Ka'bah di Makkah.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: muted,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      );
    },
  );
}

  // ================= ERROR =================
  Widget _buildError(
    String message,
    Color accent,
    Color textColor,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(Icons.location_off,
                color: accent, size: 48),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ANIMASI =================
  Widget _animatedBlock({
    required Widget child,
    required Duration duration,
  }) {
    if (duration == Duration.zero) return child;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 10),
            child: child,
          ),
        );
      },
    );
  }
}
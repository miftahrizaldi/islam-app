import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/gradient_background.dart';
import '../controllers/theme_controller.dart';
import '../controllers/location_controller.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool isLoadingGps = false;

  final TextEditingController cityController =
      TextEditingController();

  // ================= TOGGLE GPS =================
  Future<void> _toggleGps(bool value) async {
    final controller =
        context.read<LocationController>();

    if (!value) {
      await controller.setUseGps(false);
      return;
    }

    setState(() => isLoadingGps = true);

    try {
      await controller.requestGpsAndUpdateLocation();
    } catch (e) {
      await controller.setUseGps(false);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceAll("Exception: ", ""),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isLoadingGps = false);
      }
    }
  }

  // ================= SEARCH LOCATION =================
  Future<void> _searchLocation(String query) async {
    final controller =
        context.read<LocationController>();

    if (query.trim().isEmpty) return;

    try {
      await controller.searchLocationByName(query);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text(e.toString().replaceAll("Exception: ", "")),
        ),
      );
    }

    cityController.clear();
  }

  // ================= CONFIRM DELETE =================
  Future<void> _confirmDelete(String city) async {
    final controller =
        context.read<LocationController>();

    if (controller.gpsActive ||
        city == controller.locationFull) {
      return;
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Hapus Lokasi"),
          content: Text(
            "Yakin ingin menghapus lokasi:\n\n$city ?",
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, false),
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, true),
              child: const Text(
                "Hapus",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (result == true) {
      await controller.deleteLocation(city);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final muted =
        theme.textTheme.bodySmall?.color ?? Colors.grey;

    final locationController =
        context.watch<LocationController>();

    final enableAnim =
        context.watch<ThemeController>().enableAnimation;

    final animDuration = enableAnim
        ? const Duration(milliseconds: 280)
        : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.transparent,

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: accent),
        title: Text(
          "Lokasi",
          style: TextStyle(color: textColor),
        ),
      ),

      // ================= BODY =================
      body: GradientBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // ===== GPS SWITCH =====
            _animatedBlock(
              duration: animDuration,
              child: SwitchListTile(
                title: Text(
                  "Gunakan Lokasi Otomatis (GPS)",
                  style: TextStyle(color: textColor),
                ),
                value: locationController.gpsActive,
                activeThumbColor: accent,
                onChanged:
                    isLoadingGps ? null : _toggleGps,
              ),
            ),

            if (isLoadingGps)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),

            const SizedBox(height: 12),

            // ===== SEARCH BAR =====
            _animatedBlock(
              duration: animDuration,
              child: TextField(
                controller: cityController,
                enabled: !locationController.gpsActive,
                style: TextStyle(color: textColor),
                decoration: InputDecoration(
                  hintText: "Cari lokasi (kota / daerah)",
                  hintStyle: TextStyle(color: muted),
                  prefixIcon:
                      Icon(Icons.search, color: accent),
                  filled: true,
                  fillColor:
                      accent.withOpacity(0.08),
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: _searchLocation,
              ),
            ),

            const SizedBox(height: 20),

            // ===== LOCATION LIST =====
            ...locationController.cities.map((city) {
              final isSelected =
                  city == locationController.locationFull;

              return _animatedBlock(
                duration: animDuration,
                child: ListTile(
                  title: Text(
                    city,
                    style: TextStyle(
                      color: isSelected
                          ? accent
                          : textColor,
                    ),
                  ),
                  leading: isSelected
                      ? Icon(Icons.check, color: accent)
                      : null,

                  onTap: () {
                    if (!locationController.gpsActive) {
                      locationController
                          .setManualLocation(city);
                    }
                  },

                  // 🔥 HAPUS DENGAN TEKAN LAMA
                  onLongPress: () =>
                      _confirmDelete(city),
                ),
              );
            }),

            const SizedBox(height: 24),

            // ===== INFO =====
            _animatedBlock(
              duration: animDuration,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: accent.withOpacity(0.25),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Tekan & tahan lokasi untuk menghapus (hanya lokasi manual)",
                        style: TextStyle(color: muted),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= ANIMATION =================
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

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationController extends ChangeNotifier {
  // ================= STATE =================
  bool useGps = false;

  /// Disimpan FULL: Kecamatan, Kota, ID
  String _locationFull = "Medan, ID";

  List<String> cities = [
    "Bandung, ID",
    "Jakarta, ID",
    "Surabaya, ID",
    "Yogyakarta, ID",
    "Medan, ID",
  ];

  // ================= GETTER UNTUK UI =================

  /// SETTINGS → Kecamatan, Kota, ID
  String get locationFull => _locationFull;

  /// HOME & KALENDER → Kecamatan
  String get locationShort {
    final parts = _locationFull.split(",");
    return parts.isNotEmpty ? parts[0].trim() : _locationFull;
  }

  /// QIBLAT → Kecamatan, Kota
  String get locationMedium {
    final parts = _locationFull.split(",");
    if (parts.length >= 2) {
      return "${parts[0].trim()}, ${parts[1].trim()}";
    }
    return _locationFull;
  }

  bool get gpsActive => useGps;

  // ================= LOAD SAVED SETTINGS =================
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    useGps = prefs.getBool('useGps') ?? false;
    _locationFull =
        prefs.getString('locationFull') ?? _locationFull;

    cities = prefs.getStringList('cities') ?? cities;

    notifyListeners();
  }

  // ================= DELETE LOCATION =================
  Future<void> deleteLocation(String location) async {
    // ❌ Jangan hapus lokasi aktif
    if (location == _locationFull) {
      throw Exception("Tidak bisa menghapus lokasi yang sedang digunakan");
    }

    cities.remove(location);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('cities', cities);

    notifyListeners();
  }

  // ================= SEARCH LOCATION BY NAME =================
  Future<void> searchLocationByName(String query) async {
    if (query.trim().isEmpty) {
      throw Exception("Nama lokasi tidak boleh kosong");
    }

    // 1️⃣ Cari koordinat dari nama lokasi
    final locations = await locationFromAddress(query);

    if (locations.isEmpty) {
      throw Exception("Lokasi tidak ditemukan");
    }

    final loc = locations.first;

    // 2️⃣ Reverse geocoding → label konsisten
    final fullLabel = await _reverseGeocode(
      loc.latitude,
      loc.longitude,
    );

    // 3️⃣ Update state (manual, bukan GPS)
    useGps = false;
    _locationFull = fullLabel;

    // 4️⃣ Simpan
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('useGps', false);
    await prefs.setString('locationFull', fullLabel);

    if (!cities.contains(fullLabel)) {
      cities.insert(0, fullLabel);
      await prefs.setStringList('cities', cities);
    }

    notifyListeners();
  }

  // ================= SET MANUAL LOCATION =================
  Future<void> setManualLocation(String location) async {
    useGps = false;
    _locationFull = location;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('useGps', false);
    await prefs.setString('locationFull', location);

    if (!cities.contains(location)) {
      cities.add(location);
      await prefs.setStringList('cities', cities);
    }

    notifyListeners();
  }

  // ================= SET GPS STATE =================
  Future<void> setUseGps(bool value) async {
    useGps = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('useGps', value);

    notifyListeners();
  }

  // ================= GPS + UPDATE LOCATION =================
  Future<Position> requestGpsAndUpdateLocation() async {
    final serviceEnabled =
        await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Layanan lokasi tidak aktif");
    }

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw Exception("Izin lokasi ditolak");
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final locationLabel = await _reverseGeocode(
      position.latitude,
      position.longitude,
    );

    _locationFull = locationLabel;
    useGps = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('useGps', true);
    await prefs.setString('locationFull', locationLabel);

    if (!cities.contains(locationLabel)) {
      cities.insert(0, locationLabel);
      await prefs.setStringList('cities', cities);
    }

    notifyListeners();
    return position;
  }

  // ================= REVERSE GEOCODING =================
  Future<String> _reverseGeocode(double lat, double lon) async {
    final placemarks =
        await placemarkFromCoordinates(lat, lon);

    final p = placemarks.first;

    // Kecamatan / Area kecil
    final district =
        p.subLocality ??
        p.subAdministrativeArea ??
        p.locality;

    // Kota
    final city =
        p.locality ??
        p.administrativeArea;

    // Negara disingkat (ID, US, dll)
    final countryCode = p.isoCountryCode ?? "ID";

    if (district != null && city != null) {
      return "$district, $city, $countryCode";
    }

    if (city != null) {
      return "$city, $countryCode";
    }

    return "Lokasi Anda, $countryCode";
  }
}

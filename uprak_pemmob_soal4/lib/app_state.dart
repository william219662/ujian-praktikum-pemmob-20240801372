import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'constants.dart';
import 'models/event_registration.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

class Coordinates {
  final double lat;
  final double lng;
  final bool isFallback;
  const Coordinates(this.lat, this.lng, this.isFallback);
}

class AppState extends ChangeNotifier {
  final ApiService _api = ApiService();
  final StorageService _storage = StorageService();

  List<EventRegistration> events = [];
  bool isLoading = false;
  String? error;
  ThemeMode themeMode = ThemeMode.light;

  bool get isDark => themeMode == ThemeMode.dark;
  int get registeredCount => countRegistered(events);
  List<EventRegistration> get registeredEvents =>
      events.where((e) => e.isRegistered).toList();

  void toggleTheme() {
    themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  /// Muat data lokal dulu; jika kosong ambil 5 data awal dari API lalu simpan.
  Future<void> init() async {
    isLoading = true;
    error = null;
    notifyListeners();

    events = await _storage.load();
    if (events.isEmpty) {
      try {
        events = await _api.fetchInitialEvents();
        await _storage.save(events);
      } catch (e) {
        error = 'Gagal memuat data kegiatan. Periksa koneksi internet.';
      }
    }
    isLoading = false;
    notifyListeners();
  }

  Future<Coordinates> getCoordinates() async {
    const fallback = Coordinates(kFallbackLat, kFallbackLng, true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return fallback;
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        return fallback;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
      return Coordinates(pos.latitude, pos.longitude, false);
    } catch (_) {
      return fallback;
    }
  }

  Future<void> _persist() => _storage.save(events);

  void _replace(EventRegistration updated) {
    events = events.map((e) => e.id == updated.id ? updated : e).toList();
  }

  /// Daftar kegiatan. Mengembalikan pesan untuk SnackBar.
  Future<String> register(int id, String name, {Coordinates? coords}) async {
    final c = coords ?? await getCoordinates();
    final current = events.firstWhere((e) => e.id == id);
    final updated = current.copyWith(
      studentName: name,
      isRegistered: true,
      latitude: c.lat,
      longitude: c.lng,
    );

    String msg = 'Berhasil mendaftar ke "${current.eventName}"';
    try {
      await _api.postRegistration(updated);
    } catch (_) {
      msg = 'Terdaftar (tersimpan lokal), tapi gagal sinkron ke server';
    }
    if (c.isFallback) msg += '\n(Memakai koordinat kampus sebagai lokasi)';

    _replace(updated);
    await _persist();
    notifyListeners();
    return msg;
  }

  /// Batalkan pendaftaran (status kembali false)
  Future<String> cancelRegistration(int id) async {
    final current = events.firstWhere((e) => e.id == id);
    _replace(current.copyWith(
      studentName: '',
      isRegistered: false,
      latitude: 0,
      longitude: 0,
    ));
    await _persist();
    notifyListeners();
    return 'Pendaftaran dibatalkan';
  }

  /// Hapus item (HTTP DELETE berdasarkan ID) lalu hapus dari data lokal
  Future<String> deleteEvent(int id) async {
    String msg = 'Kegiatan dihapus';
    try {
      await _api.deleteEvent(id);
    } catch (_) {
      msg = 'Dihapus lokal, tapi gagal menghubungi server';
    }
    events = events.where((e) => e.id != id).toList();
    await _persist();
    notifyListeners();
    return msg;
  }
}

final AppState appState = AppState();

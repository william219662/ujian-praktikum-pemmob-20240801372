import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants.dart';
import '../models/event_registration.dart';

class ApiService {
  static const String _base = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 15);

  /// GET 5 kegiatan awal. title -> eventName, body -> description
  Future<List<EventRegistration>> fetchInitialEvents() async {
    final res =
        await http.get(Uri.parse('$_base/posts?_limit=5')).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('GET gagal (${res.statusCode})');
    }
    final list = jsonDecode(res.body) as List;
    return list
        .map((e) => EventRegistration.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// POST pendaftaran. NIM dicantumkan pada judul (eventName).
  Future<void> postRegistration(EventRegistration e) async {
    final res = await http
        .post(
          Uri.parse('$_base/posts'),
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode({
            'studentName': e.studentName,
            'eventName': '${e.eventName} - $kNim',
            'description': e.description,
            'latitude': e.latitude,
            'longitude': e.longitude,
            'userId': 1,
          }),
        )
        .timeout(_timeout);
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception('POST gagal (${res.statusCode})');
    }
  }

  /// DELETE berdasarkan ID item
  Future<void> deleteEvent(int id) async {
    final res =
        await http.delete(Uri.parse('$_base/posts/$id')).timeout(_timeout);
    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception('DELETE gagal (${res.statusCode})');
    }
  }
}

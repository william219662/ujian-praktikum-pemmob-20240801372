import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pemmob_soal4/models/event_registration.dart';

void main() {
  test('EventRegistration.fromJson dari format API (title/body)', () {
    final json = {
      'userId': 1,
      'id': 3,
      'title': 'Seminar Teknologi',
      'body': 'Diskusi perkembangan teknologi',
    };
    final e = EventRegistration.fromJson(json);

    expect(e.id, 3);
    expect(e.eventName, 'Seminar Teknologi');
    expect(e.description, 'Diskusi perkembangan teknologi');
    expect(e.isRegistered, false);
    expect(e.studentName, '');
    expect(e.latitude, 0.0);
    expect(e.longitude, 0.0);
  });

  test('EventRegistration.fromJson dari format lokal & toJson round-trip', () {
    final json = {
      'id': 2,
      'studentName': 'William',
      'eventName': 'Workshop Flutter',
      'description': 'Belajar Flutter',
      'isRegistered': true,
      'latitude': -6.1754,
      'longitude': 106.8272,
    };
    final e = EventRegistration.fromJson(json);
    expect(e.isRegistered, true);
    expect(e.latitude, -6.1754);
    expect(e.toJson(), json);
  });
}

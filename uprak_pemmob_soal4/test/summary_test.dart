import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pemmob_soal4/models/event_registration.dart';

void main() {
  List<EventRegistration> sample() => List.generate(
        5,
        (i) => EventRegistration(
          id: i + 1,
          studentName: '',
          eventName: 'Kegiatan ${i + 1}',
          description: 'Deskripsi',
          isRegistered: false,
          latitude: 0,
          longitude: 0,
        ),
      );

  test('Jumlah kegiatan terdaftar setelah daftar dan batal daftar', () {
    var events = sample();
    expect(countRegistered(events), 0);

    // daftar kegiatan 1 dan 3
    events = events
        .map((e) => (e.id == 1 || e.id == 3)
            ? e.copyWith(studentName: 'William', isRegistered: true)
            : e)
        .toList();
    expect(countRegistered(events), 2);

    // batal daftar kegiatan 1
    events = events
        .map((e) => e.id == 1 ? e.copyWith(isRegistered: false) : e)
        .toList();
    expect(countRegistered(events), 1);
  });
}

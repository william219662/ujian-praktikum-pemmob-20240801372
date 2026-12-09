import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pemmob_soal4/app_state.dart';
import 'package:uprak_pemmob_soal4/constants.dart';
import 'package:uprak_pemmob_soal4/models/event_registration.dart';
import 'package:uprak_pemmob_soal4/screens/detail_screen.dart';

void main() {
  setUp(() {
    appState.events = [
      const EventRegistration(
        id: 1,
        studentName: '',
        eventName: 'Seminar Teknologi',
        description: 'Diskusi perkembangan teknologi',
        isRegistered: false,
        latitude: 0,
        longitude: 0,
      ),
    ];
  });

  testWidgets('AppBar memuat NIM', (tester) async {
    await tester.pumpWidget(
        const MaterialApp(home: DetailScreen(eventId: 1)));
    expect(find.text('Detail Kegiatan - $kNim'), findsOneWidget);
  });

  testWidgets('Validasi: nama mahasiswa tidak boleh kosong', (tester) async {
    await tester.pumpWidget(
        const MaterialApp(home: DetailScreen(eventId: 1)));

    final btn = find.text('Daftar');
    await tester.ensureVisible(btn);
    await tester.tap(btn);
    await tester.pump();

    expect(find.text('Nama mahasiswa tidak boleh kosong'), findsOneWidget);
  });
}

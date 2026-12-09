import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/app_bar.dart';

/// Halaman 4: Ringkasan Kegiatan Diikuti
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Ringkasan Kegiatan', automaticallyImplyLeading: false),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          if (appState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = appState.registeredEvents;
          if (list.isEmpty) {
            return const Center(
                child: Text('Belum ada kegiatan yang diikuti.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: list.length,
            itemBuilder: (context, i) {
              final e = list[i];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.eventName,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 6),
                      Text('Nama: ${e.studentName}'),
                      Text(
                          'Lokasi pendaftaran: ${e.latitude.toStringAsFixed(5)}, ${e.longitude.toStringAsFixed(5)}'),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.cancel, color: Colors.red),
                          label: const Text('Batalkan Pendaftaran'),
                          onPressed: () async {
                            final msg =
                                await appState.cancelRegistration(e.id);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(msg)));
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

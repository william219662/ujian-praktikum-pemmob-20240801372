import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/app_bar.dart';
import 'detail_screen.dart';

/// Halaman 2: Daftar Kegiatan (GridView 2 kolom)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Kegiatan Kampus', automaticallyImplyLeading: false),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          if (appState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (appState.events.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(appState.error ?? 'Belum ada kegiatan.',
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: appState.init,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Muat Ulang'),
                    ),
                  ],
                ),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 200,
            ),
            itemCount: appState.events.length,
            itemBuilder: (context, i) {
              final e = appState.events[i];
              return Card(
                clipBehavior: Clip.antiAlias,
                elevation: 3,
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => DetailScreen(eventId: e.id)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              e.isRegistered
                                  ? Icons.check_circle
                                  : Icons.event,
                              color: e.isRegistered
                                  ? Colors.green
                                  : Colors.indigo,
                            ),
                            const Spacer(),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              tooltip: 'Hapus',
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () async {
                                final msg = await appState.deleteEvent(e.id);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(content: Text(msg)));
                                }
                              },
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            e.eventName,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Chip(
                          label: Text(
                            e.isRegistered ? 'Terdaftar' : 'Belum Daftar',
                            style: const TextStyle(fontSize: 11),
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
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

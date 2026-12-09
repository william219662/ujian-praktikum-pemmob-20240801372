import 'package:flutter/material.dart';
import '../app_state.dart';
import '../constants.dart';
import '../widgets/app_bar.dart';

/// Halaman 5: Profil & Pengaturan
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Profil', automaticallyImplyLeading: false),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, size: 48, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.badge),
                    title: Text('Nama'),
                    subtitle: Text(kNama),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.numbers),
                    title: Text('NIM'),
                    subtitle: Text(kNim),
                  ),
                ],
              ),
            ),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.event_available),
                    title: const Text('Kegiatan yang diikuti'),
                    trailing: Text('${appState.registeredCount}',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: const Icon(Icons.grid_view),
                    title: const Text('Total kegiatan'),
                    trailing: Text('${appState.events.length}',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            Card(
              child: SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Mode Gelap'),
                value: appState.isDark,
                onChanged: (_) => appState.toggleTheme(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

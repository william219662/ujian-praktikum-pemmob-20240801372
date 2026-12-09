import 'package:flutter/material.dart';
import '../app_state.dart';
import '../widgets/app_bar.dart';

/// Halaman 3: Detail Kegiatan & Form Pendaftaran
class DetailScreen extends StatefulWidget {
  final int eventId;
  const DetailScreen({super.key, required this.eventId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  Coordinates? _coords;
  bool _busy = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _getLocation() async {
    setState(() => _busy = true);
    final c = await appState.getCoordinates();
    if (!mounted) return;
    setState(() {
      _coords = c;
      _busy = false;
    });
    _snack(c.isFallback
        ? 'Izin/GPS tidak tersedia, memakai koordinat kampus'
        : 'Lokasi berhasil diambil');
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    final msg = await appState.register(
      widget.eventId,
      _nameCtrl.text.trim(),
      coords: _coords,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _snack(msg);
  }

  Future<void> _cancel() async {
    setState(() => _busy = true);
    final msg = await appState.cancelRegistration(widget.eventId);
    if (!mounted) return;
    setState(() => _busy = false);
    _snack(msg);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar('Detail Kegiatan'),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final matches =
              appState.events.where((e) => e.id == widget.eventId).toList();
          if (matches.isEmpty) {
            return const Center(child: Text('Kegiatan tidak ditemukan'));
          }
          final e = matches.first;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.eventName,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Text(e.description),
                const Divider(height: 32),
                if (e.isRegistered) ...[
                  Card(
                    color: Colors.green.withOpacity(0.15),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Status: Terdaftar',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text('Nama: ${e.studentName}'),
                          Text(
                              'Lokasi: ${e.latitude.toStringAsFixed(5)}, ${e.longitude.toStringAsFixed(5)}'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _cancel,
                    icon: const Icon(Icons.cancel),
                    label: const Text('Batalkan Pendaftaran'),
                  ),
                ] else
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Form Pendaftaran',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _nameCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Nama Mahasiswa',
                            hintText: 'Masukkan nama mahasiswa',
                            prefixIcon: Icon(Icons.person),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Nama mahasiswa tidak boleh kosong'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: _busy ? null : _getLocation,
                          icon: const Icon(Icons.my_location),
                          label: const Text('Ambil Koordinat Lokasi'),
                        ),
                        if (_coords != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              'Koordinat: ${_coords!.lat.toStringAsFixed(5)}, ${_coords!.lng.toStringAsFixed(5)}'
                              '${_coords!.isFallback ? ' (fallback kampus)' : ''}',
                            ),
                          ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _busy ? null : _register,
                            child: _busy
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2, color: Colors.white),
                                  )
                                : const Text('Daftar'),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import 'aspirasi_form_screen.dart';
import 'aspirasi_detail_screen.dart';

class AspirasiScreen extends StatefulWidget {
  const AspirasiScreen({super.key});
  @override
  State<AspirasiScreen> createState() => _AspirasiScreenState();
}

class _AspirasiScreenState extends State<AspirasiScreen> {
  List<Aspirasi> _list = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final v = await api.aspirasiSaya();
      if (mounted) setState(() { _list = v; _memuat = false; });
    } catch (_) {
      if (mounted) setState(() => _memuat = false);
    }
  }

  Color _warnaStatus(String s) => switch (s) {
        'selesai' => Colors.green,
        'menunggu' => Colors.orange,
        _ => const Color(0xFF1D4ED8),
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aspirasi Saya'), backgroundColor: const Color(0xFF1D4ED8), foregroundColor: Colors.white),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final terkirim = await Navigator.of(context).push<bool>(
            MaterialPageRoute(builder: (_) => const AspirasiFormScreen()));
          if (terkirim == true) _muat();
        },
        icon: const Icon(Icons.add),
        label: const Text('Kirim Aspirasi'),
      ),
      body: RefreshIndicator(
        onRefresh: _muat,
        child: _memuat
            ? const Center(child: CircularProgressIndicator())
            : _list.isEmpty
                ? const Center(child: Padding(padding: EdgeInsets.all(24), child: Text('Belum ada aspirasi. Tekan tombol "Kirim Aspirasi" untuk menyampaikan saran, keluhan, atau laporan ke Pak RT.', textAlign: TextAlign.center)))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _list.length,
                    itemBuilder: (_, i) {
                      final a = _list[i];
                      return Card(
                        child: ListTile(
                          title: Text(a.judul, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text('${a.kategori[0].toUpperCase()}${a.kategori.substring(1)} — ${DateFormat('d MMM y', 'id_ID').format(a.dibuat)}'),
                          trailing: Chip(
                            label: Text(a.label, style: const TextStyle(fontSize: 11, color: Colors.white)),
                            backgroundColor: _warnaStatus(a.status),
                            visualDensity: VisualDensity.compact,
                          ),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => AspirasiDetailScreen(id: a.id))),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

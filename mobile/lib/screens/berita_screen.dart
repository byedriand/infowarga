import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class BeritaScreen extends StatefulWidget {
  const BeritaScreen({super.key});
  @override
  State<BeritaScreen> createState() => _BeritaScreenState();
}

class _BeritaScreenState extends State<BeritaScreen> {
  List<Berita> _list = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final v = await api.berita();
      if (mounted) setState(() { _list = v; _memuat = false; });
    } catch (_) {
      if (mounted) setState(() => _memuat = false);
    }
  }

  IconData _ikon(String kategori) => switch (kategori) {
        'duka' => Icons.favorite,
        'keamanan' => Icons.shield,
        'darurat' => Icons.warning_amber,
        'fasilitas' => Icons.build,
        _ => Icons.info,
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Berita Penting'), backgroundColor: const Color(0xFF1D4ED8), foregroundColor: Colors.white),
      body: RefreshIndicator(
        onRefresh: _muat,
        child: _memuat
            ? const Center(child: CircularProgressIndicator())
            : _list.isEmpty
                ? const Center(child: Text('Belum ada berita penting yang terverifikasi.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _list.length,
                    itemBuilder: (_, i) {
                      final b = _list[i];
                      return Card(
                        child: ListTile(
                          leading: Icon(_ikon(b.kategori), color: const Color(0xFFD97706)),
                          title: Text(b.judul, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text('${b.kategori.toUpperCase()} — ${DateFormat('d MMM y HH:mm', 'id_ID').format(b.tanggalLaporan)}\n${b.deskripsi}',
                              maxLines: 3, overflow: TextOverflow.ellipsis),
                          isThreeLine: true,
                          onTap: () => showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(b.judul),
                              content: SingleChildScrollView(child: Text(b.deskripsi)),
                              actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

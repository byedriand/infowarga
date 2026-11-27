import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class AspirasiDetailScreen extends StatefulWidget {
  final int id;
  const AspirasiDetailScreen({super.key, required this.id});
  @override
  State<AspirasiDetailScreen> createState() => _AspirasiDetailScreenState();
}

class _AspirasiDetailScreenState extends State<AspirasiDetailScreen> {
  Aspirasi? _a;
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    api.detailAspirasi(widget.id).then((v) {
      if (mounted) setState(() { _a = v; _memuat = false; });
    }).catchError((_) {
      if (mounted) setState(() => _memuat = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final a = _a;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Aspirasi'), backgroundColor: const Color(0xFF1D4ED8), foregroundColor: Colors.white),
      body: _memuat
          ? const Center(child: CircularProgressIndicator())
          : a == null
              ? const Center(child: Text('Aspirasi tidak ditemukan.'))
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Chip(
                      label: Text('Status: ${a.label}', style: const TextStyle(color: Colors.white)),
                      backgroundColor: const Color(0xFF1D4ED8),
                    ),
                    const SizedBox(height: 12),
                    Text(a.judul, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('${a.kategori[0].toUpperCase()}${a.kategori.substring(1)} — ${DateFormat('d MMM y HH:mm', 'id_ID').format(a.dibuat)}',
                        style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 12),
                    Text(a.isi),
                    const SizedBox(height: 24),
                    const Text('Riwayat Status', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    ...Aspirasi.labelStatus.entries.map((e) {
                      final idxAlur = Aspirasi.labelStatus.keys.toList().indexOf(e.key);
                      final idxKini = Aspirasi.labelStatus.keys.toList().indexOf(a.status);
                      final tercapai = idxAlur <= idxKini;
                      final riwayat = a.riwayat.where((r) => r.status == e.key).toList();
                      return ListTile(
                        leading: Icon(
                          tercapai ? Icons.check_circle : Icons.circle_outlined,
                          color: tercapai ? Colors.green : Colors.black26,
                        ),
                        title: Text(e.value, style: TextStyle(fontWeight: tercapai ? FontWeight.w700 : FontWeight.normal)),
                        subtitle: riwayat.isEmpty
                            ? null
                            : Text([
                                DateFormat('d MMM y HH:mm', 'id_ID').format(riwayat.last.waktu),
                                if (riwayat.last.catatan != null) riwayat.last.catatan!,
                              ].join(' — ')),
                      );
                    }),
                  ],
                ),
    );
  }
}

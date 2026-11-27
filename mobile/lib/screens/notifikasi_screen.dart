import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});
  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  List<NotifikasiItem> _list = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final v = await api.notifikasi();
      if (mounted) setState(() { _list = v; _memuat = false; });
    } catch (_) {
      if (mounted) setState(() => _memuat = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi'), backgroundColor: const Color(0xFF1D4ED8), foregroundColor: Colors.white),
      body: RefreshIndicator(
        onRefresh: _muat,
        child: _memuat
            ? const Center(child: CircularProgressIndicator())
            : _list.isEmpty
                ? const Center(child: Text('Belum ada notifikasi.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _list.length,
                    itemBuilder: (_, i) {
                      final n = _list[i];
                      return Card(
                        color: n.sudahDibaca ? null : const Color(0xFFEFF6FF),
                        child: ListTile(
                          leading: Icon(
                            n.jenis == 'berita_penting' ? Icons.newspaper : (n.jenis == 'status_aspirasi' ? Icons.forum : Icons.campaign),
                            color: const Color(0xFF1D4ED8),
                          ),
                          title: Text(n.judul, style: TextStyle(fontWeight: n.sudahDibaca ? FontWeight.w600 : FontWeight.w800)),
                          subtitle: Text('${n.pesan}\n${DateFormat('d MMM y HH:mm', 'id_ID').format(n.waktu)}', maxLines: 3, overflow: TextOverflow.ellipsis),
                          isThreeLine: true,
                          onTap: () async {
                            if (!n.sudahDibaca) {
                              await api.bacaNotifikasi(n.idPenerima);
                              _muat();
                            }
                          },
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

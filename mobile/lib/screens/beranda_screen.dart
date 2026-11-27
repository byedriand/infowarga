import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});
  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  Pengguna? _saya;
  List<Pengumuman> _pengumuman = [];
  List<Berita> _berita = [];
  bool _memuat = true;
  String? _galat;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() { _memuat = true; _galat = null; });
    try {
      final saya = await api.profil();
      final p = await api.pengumuman();
      final b = await api.berita();
      if (!mounted) return;
      setState(() { _saya = saya; _pengumuman = p; _berita = b; _memuat = false; });
    } catch (e) {
      if (mounted) setState(() { _galat = 'Gagal memuat data. Tarik ke bawah untuk mencoba lagi.'; _memuat = false; });
    }
  }

  String _tgl(DateTime t) => DateFormat('d MMM y', 'id_ID').format(t);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Info Warga', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFF1D4ED8),
        foregroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: _muat,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFF1D4ED8), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Halo, ${_saya?.nama ?? 'Warga'}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(_saya?.rt?.label ?? 'Lingkungan RT kamu', style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            if (_memuat) const Padding(padding: EdgeInsets.all(32), child: Center(child: CircularProgressIndicator())),
            if (_galat != null) Padding(padding: const EdgeInsets.all(16), child: Text(_galat!, style: const TextStyle(color: Colors.red))),
            const SizedBox(height: 20),
            const Text('Pengumuman Terbaru', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            if (!_memuat && _pengumuman.isEmpty) const Text('Belum ada pengumuman.', style: TextStyle(color: Colors.black54)),
            ..._pengumuman.take(5).map((p) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.campaign, color: Color(0xFF1D4ED8)),
                    title: Text(p.judul, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${_tgl(p.tanggalTerbit)} — ${p.penerbit}\n${p.isi}', maxLines: 2, overflow: TextOverflow.ellipsis),
                    isThreeLine: true,
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(p.judul),
                        content: SingleChildScrollView(child: Text(p.isi)),
                        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))],
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 20),
            const Text('Berita Penting', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            if (!_memuat && _berita.isEmpty) const Text('Belum ada berita penting.', style: TextStyle(color: Colors.black54)),
            ..._berita.take(3).map((b) => Card(
                  color: const Color(0xFFFFFBEB),
                  child: ListTile(
                    leading: const Icon(Icons.newspaper, color: Color(0xFFD97706)),
                    title: Text(b.judul, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${b.kategori.toUpperCase()} — ${_tgl(b.tanggalLaporan)}', maxLines: 1),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

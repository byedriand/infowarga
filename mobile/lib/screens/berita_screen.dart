import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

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

  String _tgl(DateTime t) => DateFormat('d MMM y • HH:mm', 'id_ID').format(t);

  void _buka(Berita b) {
    tampilLembarDetail(
      context,
      atas: PilKategori(teks: b.kategori, warna: warnaKategoriBerita(b.kategori)),
      judul: b.judul,
      meta: '${_tgl(b.tanggalLaporan)} • Terverifikasi Pak RT',
      isi: b.deskripsi,
      gambarUrl: b.gambarUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Berita Penting', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kTinta)),
              SizedBox(height: 2),
              Text('Duka, keamanan, darurat & fasilitas — hanya yang terverifikasi Pak RT.', style: TextStyle(color: kAbu, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _muat,
            child: _memuat
                ? const Center(child: CircularProgressIndicator())
                : _list.isEmpty
                    ? ListView(
                        children: const [
                          SizedBox(height: 120),
                          Center(child: Text('Belum ada berita penting yang terverifikasi.', style: TextStyle(color: kAbu))),
                        ],
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                        itemCount: _list.length,
                        itemBuilder: (_, i) {
                          final b = _list[i];
                          final warna = warnaKategoriBerita(b.kategori);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Material(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(18),
                                onTap: () => _buka(b),
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: kartuPutih(radius: 18),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(color: warna.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(13)),
                                        child: Icon(ikonKategoriBerita(b.kategori), color: warna, size: 20),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            PilKategori(teks: b.kategori, warna: warna),
                                            const SizedBox(height: 6),
                                            Text(b.judul, style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta)),
                                            const SizedBox(height: 2),
                                            Text(_tgl(b.tanggalLaporan), style: const TextStyle(color: kAbu, fontSize: 12)),
                                            const SizedBox(height: 3),
                                            Text(b.deskripsi, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.35)),
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBD5E1), size: 20),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ),
      ],
    );
  }
}

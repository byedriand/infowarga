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
      meta: '${_tgl(b.tanggalLaporan)} • oleh ${b.labelPelapor} • Terverifikasi Pak RT',
      isi: b.deskripsi,
      gambarUrl: b.lampiranGambar ? b.gambarUrl : null,
      dokumenUrl: b.lampiranGambar ? null : b.gambarUrl,
      dokumenNama: b.namaLampiran,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Muncul(
            child: KepalaLayar(
              ikon: Icons.newspaper_rounded,
              gradien: gradOranye,
              judul: 'Berita Penting',
              sub: 'Duka, keamanan, darurat & fasilitas — hanya yang terverifikasi Pak RT.',
              chip: !_memuat && _list.isNotEmpty ? '${_list.length} berita' : null,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _muat,
            child: _memuat
                ? const KerangkaDaftar()
                : _list.isEmpty
                    ? const KeadaanKosong(
                        gelap: true,
                        ikon: Icons.newspaper_rounded,
                        gradien: gradOranye,
                        judul: 'Belum Ada Berita Penting',
                        pesan: 'Berita duka, keamanan, darurat, dan fasilitas yang sudah terverifikasi Pak RT akan tampil di sini.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                        itemCount: _list.length,
                        itemBuilder: (_, i) {
                          final b = _list[i];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Muncul(
                              tundaMs: (i * 60).clamp(0, 360),
                              child: _KartuBerita(b: b, tgl: _tgl(b.tanggalLaporan), onTekan: () => _buka(b)),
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

class _KartuBerita extends StatelessWidget {
  final Berita b;
  final String tgl;
  final VoidCallback onTekan;
  const _KartuBerita({required this.b, required this.tgl, required this.onTekan});

  Widget _bannerGradien(Color warna) {
    return Container(
      height: 88,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [warna, warna.withValues(alpha: 0.62)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -26,
            right: -14,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.12)),
            ),
          ),
          Positioned(
            bottom: -34,
            left: 54,
            child: Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.08)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(14)),
                  child: Icon(ikonKategoriBerita(b.kategori), color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BERITA ${b.kategori.toUpperCase()}',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.1),
                      ),
                      const SizedBox(height: 2),
                      const Text('Terverifikasi Pak RT', style: TextStyle(color: Colors.white70, fontSize: 11.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final warna = warnaKategoriBerita(b.kategori);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTekan,
        child: Container(
          decoration: kartuPutih(radius: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (b.gambarUrl != null && b.lampiranGambar)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: Image.network(
                        b.gambarUrl!,
                        width: double.infinity,
                        height: 150,
                        cacheWidth: 800,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => Container(
                          height: 150,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [warna, warna.withValues(alpha: 0.62)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                        child: Text(
                          b.kategori.toUpperCase(),
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: warna),
                        ),
                      ),
                    ),
                  ],
                )
              else
                _bannerGradien(warna),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.judul, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: kTinta)),
                    const SizedBox(height: 4),
                    if (b.gambarUrl != null && !b.lampiranGambar)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            const Icon(Icons.description_rounded, size: 13.5, color: kBiru),
                            const SizedBox(width: 5),
                            Expanded(child: Text(b.namaLampiran ?? 'Lampiran dokumen', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: kBiru, fontSize: 12, fontWeight: FontWeight.w600))),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        const Icon(Icons.schedule_rounded, size: 13, color: kAbu),
                        const SizedBox(width: 4),
                        Text(tgl, style: const TextStyle(color: kAbu, fontSize: 12)),
                        const SizedBox(width: 8),
                        const Icon(Icons.verified_rounded, size: 14, color: Color(0xFF059669)),
                        const SizedBox(width: 3),
                        const Text('Terverifikasi', style: TextStyle(color: Color(0xFF059669), fontSize: 11.5, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(b.deskripsi, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.4)),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        Text('Baca Selengkapnya', style: TextStyle(color: warna, fontWeight: FontWeight.w800, fontSize: 12.5)),
                        const SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, size: 14, color: warna),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

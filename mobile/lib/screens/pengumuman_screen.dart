import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

class PengumumanScreen extends StatefulWidget {
  const PengumumanScreen({super.key});
  @override
  State<PengumumanScreen> createState() => _PengumumanScreenState();
}

class _PengumumanScreenState extends State<PengumumanScreen> {
  List<Pengumuman> _list = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final v = await api.pengumuman();
      if (mounted) setState(() { _list = v; _memuat = false; });
    } catch (_) {
      if (mounted) setState(() => _memuat = false);
    }
  }

  String _tgl(DateTime t) => DateFormat('d MMM y', 'id_ID').format(t);

  void _buka(Pengumuman p) {
    tampilLembarDetail(
      context,
      atas: const PilKategori(teks: 'Pengumuman', warna: kBiru),
      judul: p.judul,
      meta: '${_tgl(p.tanggalTerbit)} • oleh ${p.labelPenerbit}',
      isi: p.isi,
      gambarUrl: p.lampiranGambar ? p.gambarUrl : null,
      dokumenUrl: p.lampiranGambar ? null : p.gambarUrl,
      dokumenNama: p.namaLampiran,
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
              ikon: Icons.campaign_rounded,
              gradien: gradBiru,
              judul: 'Pengumuman',
              sub: 'Info resmi dari pengurus RT untuk warga.',
              chip: !_memuat && _list.isNotEmpty ? '${_list.length} terbit' : null,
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
                        ikon: Icons.campaign_rounded,
                        gradien: gradBiru,
                        judul: 'Belum Ada Pengumuman',
                        pesan: 'Pengumuman resmi dari pengurus RT akan tampil di sini. Tarik ke bawah untuk menyegarkan.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                        itemCount: _list.length,
                        itemBuilder: (_, i) {
                          final p = _list[i];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Muncul(
                              tundaMs: (i * 60).clamp(0, 360),
                              child: _KartuPengumuman(p: p, tgl: _tgl(p.tanggalTerbit), onTekan: () => _buka(p)),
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

/// Kartu pengumuman dengan banner atas: foto lampiran bila ada,
/// atau banner gradien berikon besar bila belum ada foto.
class _KartuPengumuman extends StatelessWidget {
  final Pengumuman p;
  final String tgl;
  final VoidCallback onTekan;
  const _KartuPengumuman({required this.p, required this.tgl, required this.onTekan});

  Widget _bannerGradien() {
    return Container(
      height: 88,
      decoration: const BoxDecoration(
        gradient: gradBiru,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -26,
            right: -14,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
            ),
          ),
          Positioned(
            bottom: -34,
            left: 54,
            child: Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.07)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.campaign_rounded, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('PENGUMUMAN RESMI', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                      SizedBox(height: 2),
                      Text('Dari pengurus RT untuk seluruh warga', style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 11.5)),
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
              if (p.gambarUrl != null && p.lampiranGambar)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: Image.network(
                        p.gambarUrl!,
                        width: double.infinity,
                        height: 150,
                        cacheWidth: 800,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => Container(
                          height: 150,
                          decoration: const BoxDecoration(
                            gradient: gradBiru,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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
                        child: const Text(
                          'PENGUMUMAN',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: kBiru),
                        ),
                      ),
                    ),
                  ],
                )
              else
                _bannerGradien(),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.judul, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: kTinta)),
                    const SizedBox(height: 4),
                    if (p.gambarUrl != null && !p.lampiranGambar)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            const Icon(Icons.description_rounded, size: 13.5, color: kBiru),
                            const SizedBox(width: 5),
                            Expanded(child: Text(p.namaLampiran ?? 'Lampiran dokumen', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: kBiru, fontSize: 12, fontWeight: FontWeight.w600))),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        const Icon(Icons.schedule_rounded, size: 13, color: kAbu),
                        const SizedBox(width: 4),
                        Text(tgl, style: const TextStyle(color: kAbu, fontSize: 12)),
                        const SizedBox(width: 6),
                        const Text('•', style: TextStyle(color: kAbu, fontSize: 12)),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text('oleh ${p.labelPenerbit}',
                              style: const TextStyle(color: kAbu, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(p.isi, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.4)),
                    const SizedBox(height: 9),
                    const Row(
                      children: [
                        Text('Baca Selengkapnya', style: TextStyle(color: kBiru, fontWeight: FontWeight.w800, fontSize: 12.5)),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, size: 14, color: kBiru),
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

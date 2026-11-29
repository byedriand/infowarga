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
      meta: '${_tgl(p.tanggalTerbit)} • oleh ${p.penerbit}',
      isi: p.isi,
      gambarUrl: p.gambarUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pengumuman', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kTinta)),
                    SizedBox(height: 2),
                    Text('Info resmi dari pengurus RT untuk warga.', style: TextStyle(color: kAbu, fontSize: 13)),
                  ],
                ),
              ),
              if (!_memuat && _list.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(999)),
                  child: Text('${_list.length} terbit', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: kBiru)),
                ),
            ],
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
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Muncul(
                              tundaMs: (i * 60).clamp(0, 360),
                              child: Material(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(18),
                                  onTap: () => _buka(p),
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: kartuPutih(radius: 18),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (p.gambarUrl != null)
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(13),
                                            child: Image.network(
                                              p.gambarUrl!,
                                              width: 52,
                                              height: 52,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stack) =>
                                                  const UbinIkon(ikon: Icons.campaign_rounded, gradien: gradBiru, ukuran: 52, ikonUkuran: 22),
                                            ),
                                          )
                                        else
                                          const UbinIkon(ikon: Icons.campaign_rounded, gradien: gradBiru, ukuran: 52, ikonUkuran: 22),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(p.judul, style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta)),
                                              const SizedBox(height: 2),
                                              Text('${_tgl(p.tanggalTerbit)} — ${p.penerbit}', style: const TextStyle(color: kAbu, fontSize: 12)),
                                              const SizedBox(height: 3),
                                              Text(p.isi, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.35)),
                                            ],
                                          ),
                                        ),
                                        const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBD5E1), size: 20),
                                      ],
                                    ),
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

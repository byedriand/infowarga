import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'aspirasi_detail_screen.dart';

class BerandaScreen extends StatefulWidget {
  final ValueChanged<int> keTab;
  const BerandaScreen({super.key, required this.keTab});
  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  Pengguna? _saya;
  List<Pengumuman> _pengumuman = [];
  List<Berita> _berita = [];
  List<Aspirasi> _aspirasi = [];
  int _belumDibaca = 0;
  bool _memuat = true;
  String? _galat;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<T?> _aman<T>(Future<T> f) async {
    try {
      return await f;
    } catch (_) {
      return null;
    }
  }

  Future<void> _muat() async {
    setState(() {
      _memuat = true;
      _galat = null;
    });
    final saya = await _aman(api.profil());
    final p = await _aman(api.pengumuman());
    final b = await _aman(api.berita());
    final a = await _aman(api.aspirasiSaya());
    final n = await _aman(api.notifikasiBelumDibaca());
    if (!mounted) return;
    setState(() {
      _saya = saya;
      if (p != null) _pengumuman = p;
      if (b != null) _berita = b;
      if (a != null) _aspirasi = a;
      if (n != null) _belumDibaca = n;
      _memuat = false;
      if (saya == null && p == null) _galat = 'Gagal memuat data. Tarik ke bawah untuk mencoba lagi.';
    });
  }

  String _tgl(DateTime t) => DateFormat('d MMM y', 'id_ID').format(t);

  String _sapaan() {
    final jam = DateTime.now().hour;
    if (jam < 11) return 'Selamat pagi';
    if (jam < 15) return 'Selamat siang';
    if (jam < 19) return 'Selamat sore';
    return 'Selamat malam';
  }

  void _bukaBerita(Berita b) {
    tampilLembarDetail(
      context,
      atas: PilKategori(teks: b.kategori, warna: warnaKategoriBerita(b.kategori)),
      judul: b.judul,
      meta: '${_tgl(b.tanggalLaporan)} • oleh ${b.labelPelapor} • Terverifikasi Pak RT',
      isi: b.deskripsi,
      gambarUrl: b.gambarUrl,
    );
  }

  void _bukaPengumuman(Pengumuman p) {
    tampilLembarDetail(
      context,
      atas: const PilKategori(teks: 'Pengumuman', warna: kBiru),
      judul: p.judul,
      meta: '${_tgl(p.tanggalTerbit)} • oleh ${p.labelPenerbit}',
      isi: p.isi,
      gambarUrl: p.gambarUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    final rt = _saya?.rt;
    final beritaUtama = _berita.isNotEmpty ? _berita.first : null;
    return RefreshIndicator(
      onRefresh: _muat,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 2, 16, 26),
        children: [
          Muncul(
            child: Container(
              decoration: BoxDecoration(
                gradient: gradBiru,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(color: kBiru.withValues(alpha: 0.38), blurRadius: 22, offset: const Offset(0, 10)),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -38,
                    right: -22,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
                    ),
                  ),
                  Positioned(
                    bottom: -52,
                    left: -18,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.07)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(19, 18, 19, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _sapaan(),
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _saya?.nama ?? 'Warga',
                          style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.location_on_rounded, size: 13, color: Colors.white),
                              const SizedBox(width: 4),
                              Text(
                                rt == null ? 'Warga' : 'Warga • RT ${rt.nomorRt} / RW ${rt.nomorRw} — ${rt.namaWilayah}',
                                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _StatKaca(angka: '${_pengumuman.length}', label: 'Pengumuman'),
                            const SizedBox(width: 9),
                            _StatKaca(angka: '${_berita.length}', label: 'Berita Penting'),
                            const SizedBox(width: 9),
                            _StatKaca(angka: '${_aspirasi.length}', label: 'Aspirasi Saya'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_galat != null)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12)),
                child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13)),
              ),
            ),
          if (_memuat) ...[
            const SizedBox(height: 20),
            const BlokKerangka(tinggi: 120, radius: 22),
            const SizedBox(height: 14),
            const Row(
              children: [
                Expanded(child: BlokKerangka(tinggi: 104, radius: 20)),
                SizedBox(width: 12),
                Expanded(child: BlokKerangka(tinggi: 104, radius: 20)),
              ],
            ),
          ],
          if (beritaUtama != null) ...[
            const SizedBox(height: 18),
            Muncul(
              tundaMs: 90,
              child: _KartuBeritaPenting(berita: beritaUtama, onTekan: () => _bukaBerita(beritaUtama)),
            ),
          ],
          const SizedBox(height: 18),
          Muncul(
            tundaMs: 140,
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.28,
              children: [
                _KartuMenu(
                  ikon: Icons.campaign_rounded,
                  gradien: gradBiru,
                  judul: 'Pengumuman',
                  sub: '${_pengumuman.length} info terbit',
                  onTekan: () => widget.keTab(1),
                ),
                _KartuMenu(
                  ikon: Icons.newspaper_rounded,
                  gradien: gradOranye,
                  judul: 'Berita Penting',
                  sub: '${_berita.length} berita terverifikasi',
                  onTekan: () => widget.keTab(2),
                ),
                _KartuMenu(
                  ikon: Icons.forum_rounded,
                  gradien: gradHijau,
                  judul: 'Aspirasi Saya',
                  sub: '${_aspirasi.length} terkirim',
                  onTekan: () => widget.keTab(3),
                ),
                _KartuMenu(
                  ikon: Icons.notifications_rounded,
                  gradien: gradMerahMuda,
                  judul: 'Notifikasi',
                  sub: _belumDibaca > 0 ? '$_belumDibaca belum dibaca' : 'Tidak ada yang baru',
                  onTekan: () => widget.keTab(4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          JudulSeksi(teks: 'Pengumuman Terbaru', aksiLabel: 'Lihat Semua', onAksi: () => widget.keTab(1)),
          const SizedBox(height: 10),
          if (!_memuat && _pengumuman.isEmpty)
            const Text('Belum ada pengumuman dari pengurus RT.', style: TextStyle(color: kAbu)),
          ..._pengumuman.take(3).toList().asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Muncul(
                  tundaMs: 180 + e.key * 70,
                  child: _BarisPengumuman(p: e.value, tgl: _tgl(e.value.tanggalTerbit), onTekan: () => _bukaPengumuman(e.value)),
                ),
              )),
          if (_aspirasi.isNotEmpty) ...[
            const SizedBox(height: 12),
            JudulSeksi(teks: 'Aspirasi Terakhir', aksiLabel: 'Semua', onAksi: () => widget.keTab(3)),
            const SizedBox(height: 10),
            ..._aspirasi.take(2).toList().asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Muncul(
                    tundaMs: 200 + e.key * 70,
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => AspirasiDetailScreen(id: e.value.id)),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: kartuPutih(radius: 18),
                          child: Row(
                            children: [
                              const UbinIkon(ikon: Icons.forum_rounded, gradien: gradHijau, ukuran: 40, ikonUkuran: 19),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(e.value.judul,
                                        style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 3),
                                    Text(_tgl(e.value.dibuat), style: const TextStyle(color: kAbu, fontSize: 12)),
                                  ],
                                ),
                              ),
                              PilStatus(status: e.value.status, label: e.value.label),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )),
          ],
        ],
      ),
    );
  }
}

class _StatKaca extends StatelessWidget {
  final String angka;
  final String label;
  const _StatKaca({required this.angka, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(angka, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 10.5), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _KartuBeritaPenting extends StatelessWidget {
  final Berita berita;
  final VoidCallback onTekan;
  const _KartuBeritaPenting({required this.berita, required this.onTekan});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTekan,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: gradMerah,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(color: const Color(0xFFDC2626).withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 8)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Apung(
                    jarak: 2,
                    durasiMs: 1800,
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFDC2626), size: 18),
                    ),
                  ),
                  const SizedBox(width: 9),
                  const Text('Berita Penting Baru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(999)),
                    child: const Text('DARURAT', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                berita.judul,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14.5),
              ),
              const SizedBox(height: 3),
              Text(
                berita.deskripsi,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 13),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Baca Sekarang', style: TextStyle(color: Color(0xFFB91C1C), fontWeight: FontWeight.w800, fontSize: 12.5)),
                    SizedBox(width: 5),
                    Icon(Icons.arrow_forward_rounded, size: 15, color: Color(0xFFB91C1C)),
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

class _KartuMenu extends StatelessWidget {
  final IconData ikon;
  final Gradient gradien;
  final String judul;
  final String sub;
  final VoidCallback onTekan;
  const _KartuMenu({required this.ikon, required this.gradien, required this.judul, required this.sub, required this.onTekan});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTekan,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: kartuPutih(radius: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UbinIkon(ikon: ikon, gradien: gradien, ukuran: 46, ikonUkuran: 22),
              const SizedBox(height: 10),
              Text(judul, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5, color: kTinta)),
              const SizedBox(height: 1),
              Text(sub, style: const TextStyle(color: kAbu, fontSize: 11.5), maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}

class _BarisPengumuman extends StatelessWidget {
  final Pengumuman p;
  final String tgl;
  final VoidCallback onTekan;
  const _BarisPengumuman({required this.p, required this.tgl, required this.onTekan});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTekan,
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
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) => const UbinIkon(ikon: Icons.campaign_rounded, gradien: gradBiru, ukuran: 64, ikonUkuran: 26),
                  ),
                )
              else
                const UbinIkon(ikon: Icons.campaign_rounded, gradien: gradBiru, ukuran: 64, ikonUkuran: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.judul, style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta)),
                    const SizedBox(height: 2),
                    Text('$tgl — ${p.labelPenerbit}', style: const TextStyle(color: kAbu, fontSize: 12)),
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
    );
  }
}

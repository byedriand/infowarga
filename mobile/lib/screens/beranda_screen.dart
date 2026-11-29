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
    if (jam < 11) return 'Selamat pagi,';
    if (jam < 15) return 'Selamat siang,';
    if (jam < 19) return 'Selamat sore,';
    return 'Selamat malam,';
  }

  void _bukaBerita(Berita b) {
    tampilLembarDetail(
      context,
      atas: PilKategori(teks: b.kategori, warna: warnaKategoriBerita(b.kategori)),
      judul: b.judul,
      meta: '${_tgl(b.tanggalLaporan)} • Berita terverifikasi Pak RT',
      isi: b.deskripsi,
      gambarUrl: b.gambarUrl,
    );
  }

  void _bukaPengumuman(Pengumuman p) {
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
    final rt = _saya?.rt;
    final beritaUtama = _berita.isNotEmpty ? _berita.first : null;
    return RefreshIndicator(
      onRefresh: _muat,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(_sapaan(), style: const TextStyle(color: kAbu, fontSize: 13.5)),
          const SizedBox(height: 2),
          Text(_saya?.nama ?? 'Warga', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: kTinta)),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(999)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on_rounded, size: 13, color: kBiru),
                  const SizedBox(width: 4),
                  Text(
                    rt == null ? 'Warga' : 'Warga • RT ${rt.nomorRt} / RW ${rt.nomorRw}',
                    style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: kBiru),
                  ),
                ],
              ),
            ),
          ),
          if (_galat != null)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Text(_galat!, style: const TextStyle(color: Colors.red, fontSize: 13)),
            ),
          if (_memuat) const Padding(padding: EdgeInsets.only(top: 36), child: Center(child: CircularProgressIndicator())),
          if (beritaUtama != null) ...[
            const SizedBox(height: 18),
            _KartuBeritaPenting(berita: beritaUtama, onTekan: () => _bukaBerita(beritaUtama)),
          ],
          const SizedBox(height: 18),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.32,
            children: [
              _KartuMenu(
                ikon: Icons.campaign_rounded,
                warna: kBiru,
                judul: 'Pengumuman',
                sub: '${_pengumuman.length} info terbit',
                onTekan: () => widget.keTab(1),
              ),
              _KartuMenu(
                ikon: Icons.newspaper_rounded,
                warna: const Color(0xFFD97706),
                judul: 'Berita Penting',
                sub: '${_berita.length} berita terverifikasi',
                onTekan: () => widget.keTab(2),
              ),
              _KartuMenu(
                ikon: Icons.forum_rounded,
                warna: const Color(0xFF059669),
                judul: 'Aspirasi Saya',
                sub: '${_aspirasi.length} terkirim',
                onTekan: () => widget.keTab(3),
              ),
              _KartuMenu(
                ikon: Icons.notifications_rounded,
                warna: const Color(0xFFE11D48),
                judul: 'Notifikasi',
                sub: _belumDibaca > 0 ? '$_belumDibaca belum dibaca' : 'Tidak ada yang baru',
                onTekan: () => widget.keTab(4),
              ),
            ],
          ),
          const SizedBox(height: 22),
          JudulSeksi(teks: 'Pengumuman Terbaru', aksiLabel: 'Lihat Semua', onAksi: () => widget.keTab(1)),
          const SizedBox(height: 10),
          if (!_memuat && _pengumuman.isEmpty)
            const Text('Belum ada pengumuman dari pengurus RT.', style: TextStyle(color: kAbu)),
          ..._pengumuman.take(3).map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _BarisPengumuman(p: p, tgl: _tgl(p.tanggalTerbit), onTekan: () => _bukaPengumuman(p)),
              )),
          if (_aspirasi.isNotEmpty) ...[
            const SizedBox(height: 12),
            JudulSeksi(teks: 'Aspirasi Terakhir', aksiLabel: 'Semua', onAksi: () => widget.keTab(3)),
            const SizedBox(height: 10),
            ..._aspirasi.take(2).map((a) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => AspirasiDetailScreen(id: a.id)),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: kartuPutih(radius: 18),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(a.judul, style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta), maxLines: 1, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 3),
                                  Text(_tgl(a.dibuat), style: const TextStyle(color: kAbu, fontSize: 12)),
                                ],
                              ),
                            ),
                            PilStatus(status: a.status, label: a.label),
                          ],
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
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFDC2626), size: 18),
                  ),
                  const SizedBox(width: 9),
                  const Text('Berita Penting Baru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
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
  final Color warna;
  final String judul;
  final String sub;
  final VoidCallback onTekan;
  const _KartuMenu({required this.ikon, required this.warna, required this.judul, required this.sub, required this.onTekan});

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
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(color: warna.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(13)),
                child: Icon(ikon, color: warna, size: 21),
              ),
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
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(13)),
                child: const Icon(Icons.campaign_rounded, color: kBiru, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.judul, style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta)),
                    const SizedBox(height: 2),
                    Text('$tgl — ${p.penerbit}', style: const TextStyle(color: kAbu, fontSize: 12)),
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

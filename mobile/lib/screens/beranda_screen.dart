import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;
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

class _BerandaScreenState extends State<BerandaScreen> with SingleTickerProviderStateMixin {
  Pengguna? _saya;
  List<Pengumuman> _pengumuman = [];
  List<Berita> _berita = [];
  List<Aspirasi> _aspirasi = [];
  int _belumDibaca = 0;
  bool _memuat = true;
  String? _galat;

  // Napas hero: gradien bergeser pelan + lingkaran hias melayang.
  late final AnimationController _anim = AnimationController(vsync: this, duration: const Duration(seconds: 11))..repeat(reverse: true);

  @override
  void initState() {
    super.initState();
    _muat();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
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
      gambarUrl: b.lampiranGambar ? b.gambarUrl : null,
      dokumenUrl: b.lampiranGambar ? null : b.gambarUrl,
      dokumenNama: b.namaLampiran,
    );
  }

  void _bukaPengumuman(Pengumuman p) {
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
    final rt = _saya?.rt;
    return RefreshIndicator(
      onRefresh: _muat,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 2, 16, 26),
        children: [
          Muncul(
            child: AnimatedBuilder(
              animation: _anim,
              builder: (context, _) {
                final t = _anim.value;
                final ayun = math.sin(t * math.pi);
                final ayun2 = math.cos(t * math.pi);
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradBiru.colors,
                      begin: Alignment(-1 + 0.5 * t, -1 + 0.3 * t),
                      end: Alignment(1 - 0.3 * t, 1 - 0.5 * t),
                    ),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
                    boxShadow: [
                      BoxShadow(color: kBiru.withValues(alpha: 0.38), blurRadius: 22, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: -38 + 12 * ayun,
                        right: -22 + 9 * ayun2,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
                        ),
                      ),
                      Positioned(
                        bottom: -52 + 13 * ayun2,
                        left: -18 + 10 * ayun,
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
                                _StatKaca(angka: _pengumuman.length, label: 'Pengumuman'),
                                const SizedBox(width: 9),
                                _StatKaca(angka: _berita.length, label: 'Berita Penting'),
                                const SizedBox(width: 9),
                                _StatKaca(angka: _aspirasi.length, label: 'Aspirasi Saya'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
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
          if (_berita.isNotEmpty || _pengumuman.isNotEmpty) ...[
            const SizedBox(height: 18),
            Muncul(
              tundaMs: 90,
              child: _CarouselSorotan(
                berita: _berita,
                pengumuman: _pengumuman,
                onBerita: _bukaBerita,
                onPengumuman: () => widget.keTab(1),
              ),
            ),
          ],
          const SizedBox(height: 18),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.24,
            children: [
              Muncul(
                tundaMs: 140,
                child: _KartuMenu(
                  ikon: Icons.campaign_rounded,
                  cahaya: const Color(0xFF38BDF8),
                  indeks: 0,
                  judul: 'Pengumuman',
                  sub: '${_pengumuman.length} info terbit',
                  onTekan: () => widget.keTab(1),
                ),
              ),
              Muncul(
                tundaMs: 200,
                child: _KartuMenu(
                  ikon: Icons.newspaper_rounded,
                  cahaya: const Color(0xFF60A5FA),
                  indeks: 1,
                  judul: 'Berita Penting',
                  sub: '${_berita.length} berita terverifikasi',
                  onTekan: () => widget.keTab(2),
                ),
              ),
              Muncul(
                tundaMs: 260,
                child: _KartuMenu(
                  ikon: Icons.forum_rounded,
                  cahaya: const Color(0xFF818CF8),
                  indeks: 2,
                  judul: 'Aspirasi Saya',
                  sub: '${_aspirasi.length} terkirim',
                  onTekan: () => widget.keTab(3),
                ),
              ),
              Muncul(
                tundaMs: 320,
                child: _KartuMenu(
                  ikon: Icons.notifications_rounded,
                  cahaya: const Color(0xFF22D3EE),
                  indeks: 3,
                  lencana: _belumDibaca,
                  judul: 'Notifikasi',
                  sub: _belumDibaca > 0 ? '$_belumDibaca belum dibaca' : 'Tidak ada yang baru',
                  onTekan: () => widget.keTab(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          JudulSeksi(teks: 'Pengumuman Terbaru', aksiLabel: 'Lihat Semua', onAksi: () => widget.keTab(1), terang: true),
          const SizedBox(height: 10),
          if (!_memuat && _pengumuman.isEmpty)
            Text('Belum ada pengumuman dari pengurus RT.', style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
          ..._pengumuman.take(3).toList().asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Muncul(
                  tundaMs: 180 + e.key * 70,
                  child: _BarisPengumuman(p: e.value, tgl: _tgl(e.value.tanggalTerbit), onTekan: () => _bukaPengumuman(e.value)),
                ),
              )),
          if (_aspirasi.isNotEmpty) ...[
            const SizedBox(height: 12),
            JudulSeksi(teks: 'Aspirasi Terakhir', aksiLabel: 'Semua', onAksi: () => widget.keTab(3), terang: true),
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
                              const UbinIkon(ikon: Icons.forum_rounded, gradien: gradBiru, ukuran: 40, ikonUkuran: 19),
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
  final int angka;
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
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: angka),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOut,
              builder: (context, nilai, _) => Text('$nilai', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
            ),
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 10.5), maxLines: 1, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

/// Pil DARURAT yang berdenyut pelan agar tertangkap mata.
class _PilDenyut extends StatefulWidget {
  const _PilDenyut();
  @override
  State<_PilDenyut> createState() => _PilDenyutState();
}

class _PilDenyutState extends State<_PilDenyut> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1150))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1.0, end: 1.13).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(999)),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.circle, size: 6, color: Colors.white),
            SizedBox(width: 5),
            Text('DARURAT', style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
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

  Widget _kepala() {
    return Row(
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
        const _PilDenyut(),
      ],
    );
  }

  Widget _tombolBaca() {
    return Container(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    // Bila berita punya foto: foto jadi latar penuh kartu, teks di atas
    // lapisan gelap -- pola kartu berita aplikasi sungguhan.
    if (berita.gambarUrl != null && berita.lampiranGambar) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: const Color(0xFFDC2626).withValues(alpha: 0.35), blurRadius: 18, offset: const Offset(0, 9)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            height: 214,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  berita.gambarUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(decoration: const BoxDecoration(gradient: gradMerah)),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, const Color(0xFF450A0A).withValues(alpha: 0.92)],
                      stops: const [0.30, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _kepala(),
                      const Spacer(),
                      Text(
                        berita.judul,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16.5),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        berita.deskripsi,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 13, height: 1.4),
                      ),
                      const SizedBox(height: 11),
                      _tombolBaca(),
                    ],
                  ),
                ),
                Material(
                  color: Colors.transparent,
                  child: InkWell(onTap: onTekan),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Material(
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTekan,
        child: Container(
          height: 214,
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
              _kepala(),
              const Spacer(),
              Text(
                berita.judul,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16.5),
              ),
              const SizedBox(height: 3),
              Text(
                berita.deskripsi,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 13),
              _tombolBaca(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Satu slide pada carousel sorotan Beranda: berita penting atau
/// pengumuman terbaru, digabung urut dari yang paling baru.
class _SlideSorotan {
  final Berita? berita;
  final Pengumuman? pengumuman;
  final DateTime tanggal;
  _SlideSorotan.berita(Berita b) : berita = b, pengumuman = null, tanggal = b.tanggalLaporan;
  _SlideSorotan.pengumuman(Pengumuman p) : berita = null, pengumuman = p, tanggal = p.tanggalTerbit;
  bool get isBerita => berita != null;
}

/// Carousel sorotan di Beranda: berita dan pengumuman terbaru dalam
/// bingkai kaca bercahaya — bisa digeser dengan panah maupun usap,
/// berjalan otomatis tiap 5 detik, ada titik indikator di bawahnya.
class _CarouselSorotan extends StatefulWidget {
  final List<Berita> berita;
  final List<Pengumuman> pengumuman;
  final void Function(Berita) onBerita;
  final VoidCallback onPengumuman;
  const _CarouselSorotan({required this.berita, required this.pengumuman, required this.onBerita, required this.onPengumuman});

  @override
  State<_CarouselSorotan> createState() => _CarouselSorotanState();
}

class _CarouselSorotanState extends State<_CarouselSorotan> {
  final PageController _pc = PageController();
  Timer? _timer;
  int _idx = 0;

  List<_SlideSorotan> get _slides {
    final semua = <_SlideSorotan>[
      ...widget.berita.take(3).map(_SlideSorotan.berita),
      ...widget.pengumuman.take(2).map(_SlideSorotan.pengumuman),
    ]..sort((a, b) => b.tanggal.compareTo(a.tanggal));
    return semua.take(5).toList();
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      final total = _slides.length;
      if (total < 2 || !_pc.hasClients || !mounted) return;
      _pc.animateToPage((_idx + 1) % total, duration: const Duration(milliseconds: 550), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pc.dispose();
    super.dispose();
  }

  void _geser(int arah) {
    final total = _slides.length;
    if (total < 2) return;
    _pc.animateToPage((_idx + arah) % total, duration: const Duration(milliseconds: 450), curve: Curves.easeOut);
  }

  Widget _panah(bool kiri) {
    return Positioned(
      left: kiri ? 10 : null,
      right: kiri ? null : 10,
      top: 0,
      bottom: 0,
      child: Center(
        child: GestureDetector(
          onTap: () => _geser(kiri ? -1 : 1),
          child: Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.20),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.40)),
              boxShadow: [BoxShadow(color: const Color(0xFF172554).withValues(alpha: 0.30), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Icon(kiri ? Icons.chevron_left_rounded : Icons.chevron_right_rounded, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slides = _slides;
    if (slides.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        SizedBox(
          height: 220,
          child: Stack(
            children: [
              PageView.builder(
                controller: _pc,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _idx = i),
                itemBuilder: (context, i) {
                  final s = slides[i];
                  final kartu = s.isBerita
                      ? _KartuBeritaPenting(berita: s.berita!, onTekan: () => widget.onBerita(s.berita!))
                      : _KartuPengumumanSorotan(pengumuman: s.pengumuman!, onTekan: widget.onPengumuman);
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: (s.isBerita ? const Color(0xFFF87171) : const Color(0xFF38BDF8)).withValues(alpha: 0.30),
                          blurRadius: 22,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(2.5),
                    child: kartu,
                  );
                },
              ),
              if (slides.length > 1) _panah(true),
              if (slides.length > 1) _panah(false),
            ],
          ),
        ),
        if (slides.length > 1) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 0; i < slides.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _idx ? 18 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: i == _idx ? Colors.white : Colors.white.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Kartu slide pengumuman terbaru pada carousel sorotan — bahasa
/// visualnya sama dengan kartu berita penting, versi biru.
class _KartuPengumumanSorotan extends StatelessWidget {
  final Pengumuman pengumuman;
  final VoidCallback onTekan;
  const _KartuPengumumanSorotan({required this.pengumuman, required this.onTekan});

  Widget _kepala() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: const Icon(Icons.campaign_rounded, color: kBiru, size: 18),
        ),
        const SizedBox(width: 9),
        const Text('Pengumuman Terbaru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
          ),
          child: const Text('TERBARU', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
        ),
      ],
    );
  }

  Widget _tombolLihat() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Lihat Pengumuman', style: TextStyle(color: kBiruGelap, fontWeight: FontWeight.w800, fontSize: 12.5)),
          SizedBox(width: 5),
          Icon(Icons.arrow_forward_rounded, size: 15, color: kBiruGelap),
        ],
      ),
    );
  }

  Widget _isi() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _kepala(),
        const Spacer(),
        Text(pengumuman.judul, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16.5), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 3),
        Text(pengumuman.isi, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 13, height: 1.4)),
        const SizedBox(height: 11),
        _tombolLihat(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (pengumuman.gambarUrl != null && pengumuman.lampiranGambar) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: const Color(0xFF2563EB).withValues(alpha: 0.35), blurRadius: 18, offset: const Offset(0, 9))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            height: 214,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  pengumuman.gambarUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(decoration: const BoxDecoration(gradient: gradBiru)),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, const Color(0xFF172554).withValues(alpha: 0.92)],
                      stops: const [0.30, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Padding(padding: const EdgeInsets.all(17), child: _isi()),
                Material(color: Colors.transparent, child: InkWell(onTap: onTekan)),
              ],
            ),
          ),
        ),
      );
    }
    return Material(
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTekan,
        child: Container(
          height: 214,
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            gradient: gradBiru,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: const Color(0xFF2563EB).withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 8))],
          ),
          child: Stack(
            children: [
              Positioned(right: -14, bottom: -18, child: Icon(Icons.campaign_rounded, size: 110, color: Colors.white.withValues(alpha: 0.08))),
              _isi(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ubin menu beranda — satu bahasa visual profesional: kaca biru gelap
/// selaras dock & latar, dibedakan hanya oleh rona cahaya sejuk
/// (langit/biru/nila/sian), bukan warna pelangi. Dilengkapi sapuan
/// kilau berkala, denyut cahaya ikon, garis cahaya tepi kaca, dan
/// umpan balik tekan yang halus.
class _KartuMenu extends StatefulWidget {
  final IconData ikon;
  final Color cahaya;
  final int indeks;
  final String judul;
  final String sub;
  final int lencana;
  final VoidCallback onTekan;
  const _KartuMenu({
    required this.ikon,
    required this.cahaya,
    required this.indeks,
    required this.judul,
    required this.sub,
    this.lencana = 0,
    required this.onTekan,
  });

  @override
  State<_KartuMenu> createState() => _KartuMenuState();
}

class _KartuMenuState extends State<_KartuMenu> with SingleTickerProviderStateMixin {
  late final AnimationController _anim =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 5200))..repeat();
  bool _ditekan = false;

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) {
        final fase = (_anim.value + widget.indeks * 0.23) % 1.0;
        // Sapuan kilau hanya di 20% pertama siklus, sisanya diam.
        final kilau = fase < 0.20 ? fase / 0.20 : -1.0;
        // Denyut cahaya ikon: gelombang sinus pelan sepanjang siklus.
        final denyut = 0.5 + 0.5 * math.sin(fase * 2 * math.pi);
        return AnimatedScale(
          scale: _ditekan ? 0.965 : 1.0,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOutCubic,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: widget.cahaya.withValues(alpha: _ditekan ? 0.34 : 0.16 + 0.08 * denyut),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: const Color(0xFF0B1B33).withValues(alpha: 0.35),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: BackdropFilter(
                filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: _ditekan ? 0.24 : 0.18),
                        Colors.white.withValues(alpha: 0.06),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: Colors.white.withValues(alpha: _ditekan ? 0.55 : 0.30)),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: widget.onTekan,
                      onTapDown: (_) => setState(() => _ditekan = true),
                      onTapUp: (_) => setState(() => _ditekan = false),
                      onTapCancel: () => setState(() => _ditekan = false),
                      splashColor: Colors.white.withValues(alpha: 0.10),
                      highlightColor: Colors.white.withValues(alpha: 0.05),
                      child: Stack(
                        children: [
                          // Cahaya lembut dari sudut ikon.
                          Positioned(
                            top: -34,
                            left: -34,
                            child: Container(
                              width: 110,
                              height: 110,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    widget.cahaya.withValues(alpha: 0.30 + 0.14 * denyut),
                                    widget.cahaya.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Ikon air tanda besar yang sangat samar.
                          Positioned(
                            top: -20,
                            right: -12,
                            child: Icon(widget.ikon, size: 88, color: Colors.white.withValues(alpha: 0.07)),
                          ),
                          // Garis cahaya tepi atas kaca.
                          Positioned(
                            top: 0,
                            left: 18,
                            right: 18,
                            child: Container(
                              height: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.white.withValues(alpha: 0),
                                    Colors.white.withValues(alpha: 0.55),
                                    Colors.white.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Sapuan kilau diagonal berkala.
                          if (kilau >= 0)
                            Positioned.fill(
                              child: LayoutBuilder(
                                builder: (context, batas) {
                                  final x = -batas.maxWidth * 0.7 + kilau * batas.maxWidth * 2.0;
                                  return Transform.translate(
                                    offset: Offset(x, 0),
                                    child: Transform.rotate(
                                      angle: -0.42,
                                      child: Container(
                                        width: batas.maxWidth * 0.45,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white.withValues(alpha: 0),
                                              Colors.white.withValues(alpha: 0.13),
                                              Colors.white.withValues(alpha: 0),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.white.withValues(alpha: 0.26),
                                            Colors.white.withValues(alpha: 0.10),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(color: Colors.white.withValues(alpha: 0.38)),
                                        boxShadow: [
                                          BoxShadow(
                                            color: widget.cahaya.withValues(alpha: 0.35 + 0.20 * denyut),
                                            blurRadius: 16,
                                            offset: const Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      child: Icon(widget.ikon, color: Colors.white, size: 24),
                                    ),
                                    if (widget.lencana > 0)
                                      Positioned(
                                        top: -5,
                                        right: -5,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFE11D48),
                                            borderRadius: BorderRadius.circular(999),
                                            border: Border.all(color: Colors.white, width: 1.5),
                                          ),
                                          child: Text(
                                            '${widget.lencana}',
                                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 11),
                                Text(
                                  widget.judul,
                                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Colors.white, letterSpacing: 0.2),
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  widget.sub,
                                  style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 11.5),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            right: 12,
                            bottom: 12,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: _ditekan ? 0.34 : 0.16),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.32)),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, size: 14, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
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
              if (p.gambarUrl != null && p.lampiranGambar)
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

import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../tema.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// Halaman sambutan (landing mobile) bergaya onboarding premium:
/// latar gradien bergerak + partikel naik, visual tiap slide di tengah
/// layar dengan efek paralaks & kemiringan 3D saat digeser, cincin
/// denyut di belakang logo, chip kaca melayang, judul berganti dengan
/// animasi di zona bawah, dan tombol utama berkilau.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _latar;
  final PageController _geser = PageController();
  int _halaman = 0;

  @override
  void initState() {
    super.initState();
    _latar = AnimationController(vsync: this, duration: const Duration(seconds: 8))..value = 0.3;
  }

  @override
  void dispose() {
    _latar.dispose();
    _geser.dispose();
    super.dispose();
  }

  void _keLogin() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  void _keDaftar() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterScreen()));
  }

  void _aksiUtama() {
    if (_halaman < 2) {
      _geser.nextPage(duration: const Duration(milliseconds: 420), curve: Curves.easeOutCubic);
    } else {
      _keLogin();
    }
  }

  Widget _teksSlide(int i) {
    const gayaJudul = TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, height: 1.16, letterSpacing: -0.4);
    const gayaAksen = TextStyle(color: Color(0xFF7DD3FC), fontSize: 30, fontWeight: FontWeight.w800, height: 1.16, letterSpacing: -0.4);
    final isi = switch (i) {
      0 => (
          TextSpan(children: [
            TextSpan(text: 'Inspirasi, Aspirasi,\n', style: gayaJudul),
            TextSpan(text: 'Harmoni.', style: gayaAksen),
          ]),
          'Satu aplikasi untuk informasi resmi lingkungan RT kamu — pengumuman, berita penting, dan aspirasi warga dalam satu genggaman.'
        ),
      1 => (
          TextSpan(children: [
            TextSpan(text: 'Info RT ', style: gayaJudul),
            TextSpan(text: 'Tanpa Tertimbun Chat', style: gayaAksen),
          ]),
          'Pengumuman terpusat dan berita penting ber-notifikasi — duka, keamanan, darurat, fasilitas.'
        ),
      _ => (
          TextSpan(children: [
            TextSpan(text: 'Aspirasi Terpantau\n', style: gayaJudul),
            TextSpan(text: 'Sampai Selesai', style: gayaAksen),
          ]),
          'Kirim aspirasi dari HP, lalu pantau statusnya tahap demi tahap — tanpa perlu bertanya-tanya.'
        ),
    };
    const label = ['APLIKASI RESMI LINGKUNGAN RT', 'PENGUMUMAN & BERITA PENTING', 'ASPIRASI WARGA TERPANTAU'];
    const fitur = [
      [(Icons.campaign_rounded, 'Pengumuman resmi'), (Icons.newspaper_rounded, 'Berita terverifikasi'), (Icons.forum_rounded, 'Aspirasi terpantau')],
      [(Icons.notifications_active_rounded, 'Notifikasi penting'), (Icons.verified_rounded, 'Terverifikasi Pak RT'), (Icons.category_rounded, 'Kategori jelas')],
      [(Icons.timeline_rounded, '6 tahap status'), (Icons.lock_rounded, 'Privat — hanya Pak RT'), (Icons.photo_camera_rounded, 'Bukti foto & dokumen')],
    ];
    return Column(
      key: ValueKey(i),
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
          ),
          child: Text(label[i],
              style: const TextStyle(color: Color(0xFFBAE6FD), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.6)),
        ),
        const SizedBox(height: 14),
        Text.rich(isi.$1, textAlign: TextAlign.center),
        const SizedBox(height: 10),
        Text(
          isi.$2,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 13.5, height: 1.55),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final f in fitur[i])
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(f.$1, size: 14, color: const Color(0xFF7DD3FC)),
                    const SizedBox(width: 6),
                    Text(f.$2, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final halamanAkhir = _halaman == 2;
    return Scaffold(
      backgroundColor: kBiruGelap,
      body: Stack(
        children: [
          // Latar gradien bergerak + lingkaran cahaya bergeser
          AnimatedBuilder(
            animation: _latar,
            builder: (context, _) {
              final t = Curves.easeInOut.transform(_latar.value);
              return Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: const [Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF38BDF8)],
                          stops: const [0, 0.42, 0.75, 1],
                          begin: Alignment(-1 + 0.35 * t, -1),
                          end: Alignment(1, 1 - 0.35 * t),
                        ),
                      ),
                    ),
                  ),
                  Positioned(top: -70 + 26 * t, right: -50 + 18 * t, child: const _Lingkaran(ukuran: 210, alfa: 0.10)),
                  Positioned(top: 250 - 20 * t, left: -80 + 14 * t, child: const _Lingkaran(ukuran: 170, alfa: 0.07)),
                  Positioned(bottom: -60 + 16 * t, right: -30 - 12 * t, child: const _Lingkaran(ukuran: 190, alfa: 0.08)),
                ],
              );
            },
          ),
          const Positioned.fill(child: _PartikelLatar()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(11),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.22), blurRadius: 12, offset: const Offset(0, 5))],
                        ),
                        padding: const EdgeInsets.all(5),
                        child: Image.asset('assets/logo.png', fit: BoxFit.contain),
                      ),
                      const SizedBox(width: 11),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Info Warga', style: TextStyle(color: Colors.white, fontSize: 16.5, fontWeight: FontWeight.w800, letterSpacing: -0.2)),
                          Text('RT 005 / RW 012 · Jl. Pluto Utara', style: TextStyle(color: Color(0xFFBAE6FD), fontSize: 11, fontWeight: FontWeight.w600)),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.verified_rounded, size: 13, color: Color(0xFF7DD3FC)),
                            SizedBox(width: 5),
                            Text('Resmi RT', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _geser,
                    onPageChanged: (i) => setState(() => _halaman = i),
                    children: [
                      _Paralaks(indeks: 0, kontrol: _geser, child: const _VisualSambutan()),
                      _Paralaks(indeks: 1, kontrol: _geser, child: const _VisualInfo()),
                      _Paralaks(indeks: 2, kontrol: _geser, child: const _VisualAspirasi()),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 380),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (anak, anim) => FadeTransition(
                          opacity: anim,
                          child: SlideTransition(
                            position: Tween<Offset>(begin: const Offset(0, 0.16), end: Offset.zero).animate(anim),
                            child: anak,
                          ),
                        ),
                        child: _teksSlide(_halaman),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: List.generate(3, (i) {
                          final aktif = i <= _halaman;
                          return Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 340),
                              curve: Curves.easeOut,
                              margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                              height: 4,
                              decoration: BoxDecoration(
                                color: aktif ? Colors.white : Colors.white.withValues(alpha: 0.28),
                                borderRadius: BorderRadius.circular(99),
                                boxShadow: aktif
                                    ? [BoxShadow(color: Colors.white.withValues(alpha: 0.4), blurRadius: 6)]
                                    : null,
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 18),
                      _TombolBerkilau(
                        label: halamanAkhir ? 'Masuk sebagai Warga' : 'Lanjut',
                        onTekan: _aksiUtama,
                      ),
                      if (halamanAkhir) ...[
                        const SizedBox(height: 11),
                        OutlinedButton(
                          onPressed: _keDaftar,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(color: Colors.white.withValues(alpha: 0.55), width: 1.4),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('Daftar Akun Baru', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(height: 13),
                      ] else
                        Center(
                          child: TextButton(
                            onPressed: _keLogin,
                            child: Text('Lewati', style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontWeight: FontWeight.w700, fontSize: 13.5)),
                          ),
                        ),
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
}

/// Pembungkus paralaks: visual bergeser lebih lambat, sedikit miring
/// 3D, mengecil, dan memudar mengikuti gerakan geser halaman.
class _Paralaks extends StatelessWidget {
  final int indeks;
  final PageController kontrol;
  final Widget child;
  const _Paralaks({required this.indeks, required this.kontrol, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: kontrol,
      builder: (context, anak) {
        var delta = 0.0;
        if (kontrol.hasClients && kontrol.position.haveDimensions) {
          delta = ((kontrol.page ?? indeks.toDouble()) - indeks).clamp(-1, 1).toDouble();
        }
        final m = Matrix4.identity()
          ..setEntry(3, 2, 0.0011)
          ..rotateY(delta * -0.22);
        return Opacity(
          opacity: 1 - delta.abs() * 0.3,
          child: Transform(
            alignment: Alignment.center,
            transform: m,
            child: Transform.translate(
              offset: Offset(delta * -34, 0),
              child: Transform.scale(scale: 1 - delta.abs() * 0.055, child: anak),
            ),
          ),
        );
      },
      child: child,
    );
  }
}

/// Partikel cahaya kecil yang naik perlahan tanpa henti di latar.
class _PartikelLatar extends StatefulWidget {
  const _PartikelLatar();

  @override
  State<_PartikelLatar> createState() => _PartikelLatarState();
}

class _PartikelLatarState extends State<_PartikelLatar> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  // (posisi x 0..1, ukuran, kecepatan, fase awal)
  static const _partikel = <(double, double, double, double)>[
    (0.08, 5, 0.55, 0.05),
    (0.18, 3.5, 0.8, 0.45),
    (0.3, 6, 0.42, 0.7),
    (0.42, 3, 0.95, 0.2),
    (0.52, 4.5, 0.62, 0.85),
    (0.63, 3.2, 0.88, 0.35),
    (0.72, 5.5, 0.5, 0.6),
    (0.83, 3.6, 0.78, 0.1),
    (0.92, 4.6, 0.58, 0.52),
    (0.25, 2.8, 1.0, 0.9),
    (0.58, 2.6, 1.05, 0.28),
    (0.88, 2.8, 0.98, 0.78),
  ];

  @override
  void initState() {
    super.initState();
    _pengendali = AnimationController(vsync: this, duration: const Duration(seconds: 16))..value = 0.4;
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, batas) {
        return AnimatedBuilder(
          animation: _pengendali,
          builder: (context, _) {
            final t = _pengendali.value;
            return Stack(
              children: _partikel.map((p) {
                final frac = (t * p.$3 + p.$4) % 1.0;
                final y = batas.maxHeight * (1 - frac) - 10;
                final x = batas.maxWidth * p.$1 + math.sin((frac * 2 * math.pi) + p.$4 * 9) * 7;
                final alfa = 0.20 * math.sin(frac * math.pi);
                return Positioned(
                  left: x,
                  top: y,
                  child: Container(
                    width: p.$2,
                    height: p.$2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: alfa.clamp(0, 0.2)),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }
}

/// Tombol utama putih dengan sapuan kilau cahaya berkala + panah berdenyut.
class _TombolBerkilau extends StatefulWidget {
  final String label;
  final VoidCallback onTekan;
  const _TombolBerkilau({required this.label, required this.onTekan});

  @override
  State<_TombolBerkilau> createState() => _TombolBerkilauState();
}

class _TombolBerkilauState extends State<_TombolBerkilau> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  @override
  void initState() {
    super.initState();
    _pengendali = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000))..value = 0.25;
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: 18, offset: const Offset(0, 8)),
          BoxShadow(color: const Color(0xFF7DD3FC).withValues(alpha: 0.35), blurRadius: 22, spreadRadius: 1),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: widget.onTekan,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: kBiru)),
                      const SizedBox(width: 8),
                      AnimatedBuilder(
                        animation: _pengendali,
                        builder: (context, _) {
                          final geser = math.sin(_pengendali.value * 2 * math.pi) * 2.2;
                          return Transform.translate(
                            offset: Offset(geser, 0),
                            child: const Icon(Icons.arrow_forward_rounded, size: 19, color: kBiru),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _pengendali,
                    builder: (context, _) {
                      final t = _pengendali.value;
                      return Align(
                        alignment: Alignment(-2.6 + 5.2 * t, 0),
                        child: Transform.rotate(
                          angle: 0.35,
                          child: Container(
                            width: 46,
                            height: 90,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withValues(alpha: 0),
                                  const Color(0xFFBAE6FD).withValues(alpha: 0.55),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Cincin denyut (radar) yang mengembang & memudar di belakang logo.
class _CincinDenyut extends StatefulWidget {
  const _CincinDenyut();

  @override
  State<_CincinDenyut> createState() => _CincinDenyutState();
}

class _CincinDenyutState extends State<_CincinDenyut> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  @override
  void initState() {
    super.initState();
    _pengendali = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))..value = 0.25;
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  Widget _cincin(double t) {
    return Transform.scale(
      scale: 1 + 0.42 * t,
      child: Container(
        width: 168,
        height: 168,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.32 * (1 - t)), width: 1.6),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pengendali,
      builder: (context, _) {
        final t1 = _pengendali.value;
        final t2 = (t1 + 0.5) % 1.0;
        return Stack(
          alignment: Alignment.center,
          children: [_cincin(t1), _cincin(t2)],
        );
      },
    );
  }
}

/// Chip kaca melayang berisi ikon + label singkat.
class _ChipKaca extends StatelessWidget {
  final IconData ikon;
  final Color warnaIkon;
  final String label;
  final int durasiMs;
  const _ChipKaca({required this.ikon, required this.warnaIkon, required this.label, this.durasiMs = 3000});

  @override
  Widget build(BuildContext context) {
    return Apung(
      jarak: 4,
      durasiMs: durasiMs,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 16, offset: const Offset(0, 7)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 15, color: warnaIkon),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: kTinta)),
          ],
        ),
      ),
    );
  }
}

/// Visual slide 1: logo besar bercincin denyut + chip fitur melayang.
class _VisualSambutan extends StatelessWidget {
  const _VisualSambutan();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 300,
            height: 264,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(width: 216, height: 216, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.06))),
                Container(width: 172, height: 172, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.07))),
                const _CincinDenyut(),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(color: const Color(0xFF7DD3FC).withValues(alpha: 0.5), blurRadius: 30, spreadRadius: 3),
                    ],
                  ),
                  child: const Apung(jarak: 5, durasiMs: 3200, child: LogoBadge(ukuran: 106, diAtasGelap: true)),
                ),
                const Positioned(
                  top: 6,
                  right: 0,
                  child: _ChipKaca(ikon: Icons.campaign_rounded, warnaIkon: kBiru, label: 'Pengumuman Resmi', durasiMs: 2700),
                ),
                const Positioned(
                  bottom: 16,
                  left: -6,
                  child: _ChipKaca(ikon: Icons.shield_rounded, warnaIkon: Color(0xFF059669), label: 'Berita Terverifikasi', durasiMs: 3300),
                ),
                const Positioned(
                  bottom: -2,
                  right: 6,
                  child: _ChipKaca(ikon: Icons.forum_rounded, warnaIkon: Color(0xFFD97706), label: 'Aspirasi Terpantau', durasiMs: 3000),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(color: Color(0xFF34D399), shape: BoxShape.circle),
                  child: const SizedBox.shrink(),
                ),
                const SizedBox(width: 7),
                const Text('Aplikasi resmi lingkungan RT 005 / RW 012', style: TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Visual slide 2: mockup HP pengumuman & berita + chip melayang.
class _VisualInfo extends StatelessWidget {
  const _VisualInfo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 30,
            left: 16,
            right: 16,
            child: Container(
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF38BDF8).withValues(alpha: 0.16),
              ),
            ),
          ),
          const _Telepon(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _MiniKepala(),
                SizedBox(height: 12),
                _MiniKartu(
                  ikon: Icons.campaign_rounded,
                  warna: kBiru,
                  label: 'PENGUMUMAN',
                  judul: 'Kerja Bakti Minggu Ini',
                  isi: 'Seluruh warga diharapkan membawa peralatan masing-masing.',
                ),
                SizedBox(height: 10),
                _MiniKartu(
                  ikon: Icons.warning_amber_rounded,
                  warna: Color(0xFFDC2626),
                  label: 'BERITA PENTING — DARURAT',
                  judul: 'Perbaikan Pipa Air — Selasa Pagi',
                  isi: 'Terdampak blok A–C, siapkan tampungan air secukupnya.',
                ),
              ],
            ),
          ),
          const Positioned(
            top: 64,
            right: -16,
            child: _ChipKaca(ikon: Icons.notifications_active_rounded, warnaIkon: Color(0xFFDC2626), label: 'Berita penting baru', durasiMs: 2800),
          ),
          const Positioned(
            bottom: 26,
            left: -16,
            child: _ChipKaca(ikon: Icons.verified_rounded, warnaIkon: Color(0xFF059669), label: 'Terverifikasi Pak RT', durasiMs: 3400),
          ),
        ],
      ),
    );
  }
}

/// Visual slide 3: mockup HP perjalanan status aspirasi + chip melayang.
class _VisualAspirasi extends StatelessWidget {
  const _VisualAspirasi();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 30,
            left: 16,
            right: 16,
            child: Container(
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF818CF8).withValues(alpha: 0.16),
              ),
            ),
          ),
          const _Telepon(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ASPIRASI SAYA', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.8, color: kAbu)),
                          SizedBox(height: 2),
                          Text('Lampu jalan gang 3 mati', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: kTinta)),
                        ],
                      ),
                    ),
                    PilStatus(status: 'sedang_ditindaklanjuti', label: 'Ditindaklanjuti'),
                  ],
                ),
                SizedBox(height: 14),
                _TahapMini(label: 'Menunggu', aktif: true),
                _TahapMini(label: 'Divalidasi', aktif: true),
                _TahapMini(label: 'Diterima', aktif: true),
                _TahapMini(label: 'Dapat Ditangani RT', aktif: true),
                _TahapMini(label: 'Sedang Ditindaklanjuti', aktif: true),
                _TahapMini(label: 'Selesai', aktif: false, terakhir: true),
              ],
            ),
          ),
          const Positioned(
            bottom: 54,
            left: -16,
            child: _ChipKaca(ikon: Icons.check_circle_rounded, warnaIkon: Color(0xFF16A34A), label: 'Status diperbarui Pak RT', durasiMs: 3000),
          ),
          const Positioned(
            top: 40,
            right: -14,
            child: _ChipKaca(ikon: Icons.lock_rounded, warnaIkon: kBiru, label: 'Privat — hanya Pak RT', durasiMs: 3600),
          ),
        ],
      ),
    );
  }
}

/// Bingkai HP mini untuk mockup di slide onboarding.
class _Telepon extends StatelessWidget {
  final Widget child;
  const _Telepon({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 236,
      decoration: BoxDecoration(
        color: const Color(0xFF0B1B33),
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.35), blurRadius: 28, offset: const Offset(0, 14)),
        ],
      ),
      padding: const EdgeInsets.all(9),
      child: Container(
        decoration: BoxDecoration(color: kLatar, borderRadius: BorderRadius.circular(26)),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 54, height: 5, decoration: BoxDecoration(color: const Color(0xFF0B1B33), borderRadius: BorderRadius.circular(99))),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

/// Kepala mini di dalam mockup HP slide info.
class _MiniKepala extends StatelessWidget {
  const _MiniKepala();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(gradient: gradBiru, borderRadius: BorderRadius.circular(16)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SELAMAT PAGI,', style: TextStyle(color: Colors.white70, fontSize: 8.5, fontWeight: FontWeight.w700, letterSpacing: 0.7)),
          SizedBox(height: 2),
          Text('Warga RT 005', style: TextStyle(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

/// Kartu mini (pengumuman / berita) di dalam mockup HP.
class _MiniKartu extends StatelessWidget {
  final IconData ikon;
  final Color warna;
  final String label;
  final String judul;
  final String isi;
  const _MiniKartu({required this.ikon, required this.warna, required this.label, required this.judul, required this.isi});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: kartuPutih(radius: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, size: 13, color: warna),
              const SizedBox(width: 5),
              Expanded(
                child: Text(label, style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: warna)),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(judul, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: kTinta, height: 1.3)),
          const SizedBox(height: 3),
          Text(isi, style: const TextStyle(fontSize: 10.5, color: kAbu, height: 1.4)),
        ],
      ),
    );
  }
}

/// Satu tahap mini pada linimasa aspirasi di mockup HP.
class _TahapMini extends StatelessWidget {
  final String label;
  final bool aktif;
  final bool terakhir;
  const _TahapMini({required this.label, required this.aktif, this.terakhir = false});

  @override
  Widget build(BuildContext context) {
    final warna = aktif ? kBiru : const Color(0xFFCBD5E1);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 17,
              height: 17,
              decoration: BoxDecoration(
                color: aktif ? kBiru : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: warna, width: 2),
              ),
              child: aktif ? const Icon(Icons.check_rounded, size: 10, color: Colors.white) : null,
            ),
            if (!terakhir) Container(width: 2, height: 13, color: warna),
          ],
        ),
        const SizedBox(width: 9),
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: aktif ? FontWeight.w700 : FontWeight.w500,
              color: aktif ? kTinta : kAbu,
            ),
          ),
        ),
      ],
    );
  }
}

/// Lingkaran dekorasi lembut di atas gradien.
class _Lingkaran extends StatelessWidget {
  final double ukuran;
  final double alfa;
  const _Lingkaran({required this.ukuran, required this.alfa});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: alfa)),
    );
  }
}

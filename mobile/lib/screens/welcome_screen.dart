import 'package:flutter/material.dart';
import '../tema.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// Halaman sambutan bergaya onboarding aplikasi mobile modern:
/// 3 slide yang bisa digeser (PageView) + indikator titik memanjang,
/// latar gradien bergerak, logo melayang, dan mockup HP berisi contoh
/// pengumuman, berita penting, dan perjalanan status aspirasi.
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
    _latar = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat(reverse: true);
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
                          colors: const [Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF38BDF8)],
                          begin: Alignment(-1 + 0.35 * t, -1),
                          end: Alignment(1, 1 - 0.35 * t),
                        ),
                      ),
                    ),
                  ),
                  Positioned(top: -70 + 26 * t, right: -50 + 18 * t, child: const _Lingkaran(ukuran: 210, alfa: 0.10)),
                  Positioned(top: 230 - 20 * t, left: -80 + 14 * t, child: const _Lingkaran(ukuran: 170, alfa: 0.07)),
                  Positioned(bottom: -60 + 16 * t, right: -30 - 12 * t, child: const _Lingkaran(ukuran: 190, alfa: 0.08)),
                ],
              );
            },
          ),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: _geser,
                    onPageChanged: (i) => setState(() => _halaman = i),
                    children: const [
                      _SlideSambutan(),
                      _SlideInfo(),
                      _SlideAspirasi(),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 6, 24, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (i) {
                          final aktif = i == _halaman;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 320),
                            curve: Curves.easeOut,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: aktif ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: aktif ? Colors.white : Colors.white.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 18),
                      FilledButton(
                        onPressed: _aksiUtama,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: kBiru,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 6,
                          shadowColor: Colors.black.withValues(alpha: 0.3),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(halamanAkhir ? 'Masuk sebagai Warga' : 'Lanjut', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded, size: 19),
                          ],
                        ),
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.admin_panel_settings_rounded, size: 14, color: Colors.white.withValues(alpha: 0.6)),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                'Akun pengurus (Pak RT & Sekretaris) masuk lewat dashboard web.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 11.5),
                              ),
                            ),
                          ],
                        ),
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

/// Slide 1: sambutan + logo besar melayang dengan cincin cahaya.
class _SlideSambutan extends StatelessWidget {
  const _SlideSambutan();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 8),
      child: Column(
        children: [
          const SizedBox(height: 18),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(width: 196, height: 196, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.06))),
              Container(width: 158, height: 158, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.07))),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFF7DD3FC).withValues(alpha: 0.5), blurRadius: 30, spreadRadius: 3),
                  ],
                ),
                child: const Apung(jarak: 5, durasiMs: 3200, child: LogoBadge(ukuran: 104, diAtasGelap: true)),
              ),
            ],
          ),
          const SizedBox(height: 28),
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
                Container(width: 7, height: 7, decoration: const BoxDecoration(color: Color(0xFF34D399), shape: BoxShape.circle)),
                const SizedBox(width: 7),
                const Text('Aplikasi resmi lingkungan RT 005 / RW 012', style: TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Inspirasi, Aspirasi,\nHarmoni.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 31, fontWeight: FontWeight.w800, height: 1.18),
          ),
          const SizedBox(height: 11),
          Text(
            'Satu aplikasi untuk informasi resmi lingkungan RT kamu — pengumuman, berita penting, dan aspirasi warga dalam satu genggaman.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 13.5, height: 1.55),
          ),
        ],
      ),
    );
  }
}

/// Slide 2: mockup HP berisi pengumuman & berita penting + chip notifikasi melayang.
class _SlideInfo extends StatelessWidget {
  const _SlideInfo();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 8),
      child: Column(
        children: [
          const Text(
            'Info RT Tanpa Tertimbun Chat',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.25),
          ),
          const SizedBox(height: 8),
          Text(
            'Pengumuman terpusat dan berita penting ber-notifikasi — duka, keamanan, darurat, fasilitas.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 22),
          Stack(
            clipBehavior: Clip.none,
            children: [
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
              Positioned(
                top: 64,
                right: -14,
                child: Apung(
                  jarak: 4,
                  durasiMs: 2800,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 16, offset: const Offset(0, 7)),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.notifications_active_rounded, size: 15, color: Color(0xFFDC2626)),
                        SizedBox(width: 6),
                        Text('Berita penting baru', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: kTinta)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Slide 3: mockup HP berisi perjalanan status aspirasi 6 tahap.
class _SlideAspirasi extends StatelessWidget {
  const _SlideAspirasi();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 8),
      child: Column(
        children: [
          const Text(
            'Aspirasi Terpantau\nSampai Selesai',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800, height: 1.25),
          ),
          const SizedBox(height: 8),
          Text(
            'Kirim aspirasi dari HP, lalu pantau statusnya tahap demi tahap — tanpa perlu bertanya-tanya.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 22),
          Stack(
            clipBehavior: Clip.none,
            children: [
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
              Positioned(
                bottom: 54,
                left: -14,
                child: Apung(
                  jarak: 4,
                  durasiMs: 3000,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 16, offset: const Offset(0, 7)),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_rounded, size: 15, color: Color(0xFF16A34A)),
                        SizedBox(width: 6),
                        Text('Status diperbarui Pak RT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: kTinta)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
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
      width: 228,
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

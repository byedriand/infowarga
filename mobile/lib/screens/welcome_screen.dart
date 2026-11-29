import 'package:flutter/material.dart';
import '../tema.dart';
import 'login_screen.dart';
import 'register_screen.dart';

/// Halaman sambutan (landing khusus mobile): pintu masuk aplikasi warga.
/// Latar gradiennya bergerak perlahan, logo & kartu contoh melayang —
/// dari sini warga memilih Masuk atau Daftar; pengurus tetap lewat web.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _latar;

  @override
  void initState() {
    super.initState();
    _latar = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _latar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBiruGelap,
      body: Stack(
        children: [
          // Latar gradien bergerak + lingkaran cahaya yang bergeser perlahan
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
                  Positioned(top: 210 - 20 * t, left: -80 + 14 * t, child: const _Lingkaran(ukuran: 170, alfa: 0.07)),
                  Positioned(bottom: -60 + 16 * t, right: -30 - 12 * t, child: const _Lingkaran(ukuran: 190, alfa: 0.08)),
                ],
              );
            },
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Muncul(
                    urutan: 0,
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(17),
                            boxShadow: [
                              BoxShadow(color: const Color(0xFF7DD3FC).withValues(alpha: 0.45), blurRadius: 24, spreadRadius: 2),
                            ],
                          ),
                          child: const Apung(jarak: 3, durasiMs: 3000, child: LogoBadge(ukuran: 54, diAtasGelap: true)),
                        ),
                        const SizedBox(width: 13),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Info Warga', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
                            Text('RT 005 / RW 012', style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  _Muncul(
                    urutan: 1,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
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
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Muncul(
                    urutan: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Inspirasi, Aspirasi,\nHarmoni.',
                          style: TextStyle(color: Colors.white, fontSize: 31, fontWeight: FontWeight.w800, height: 1.18),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Satu aplikasi untuk informasi resmi lingkungan RT: pengumuman tidak lagi tertimbun chat, berita penting sampai ke semua warga, dan aspirasi bisa dipantau statusnya sampai selesai.',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 13.5, height: 1.55),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  _Muncul(
                    urutan: 3,
                    child: const Apung(jarak: 5, durasiMs: 3600, child: _KartuAspirasiContoh()),
                  ),
                  const SizedBox(height: 14),
                  _Muncul(
                    urutan: 4,
                    child: const Column(
                      children: [
                        _Fitur(
                          ikon: Icons.campaign_rounded,
                          judul: 'Pengumuman Terpusat',
                          deskripsi: 'Info resmi RT rapi di satu tempat, tidak tertimbun chat grup.',
                        ),
                        SizedBox(height: 10),
                        _Fitur(
                          ikon: Icons.notifications_active_rounded,
                          judul: 'Berita Penting + Notifikasi',
                          deskripsi: 'Duka, keamanan, darurat, fasilitas — langsung sampai ke HP warga.',
                        ),
                        SizedBox(height: 10),
                        _Fitur(
                          ikon: Icons.fact_check_rounded,
                          judul: 'Aspirasi Terlacak',
                          deskripsi: '6 tahap status yang jelas, dari Menunggu sampai Selesai.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  _Muncul(
                    urutan: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FilledButton(
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const LoginScreen())),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: kBiru,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 6,
                            shadowColor: Colors.black.withValues(alpha: 0.3),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Masuk sebagai Warga', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward_rounded, size: 19),
                            ],
                          ),
                        ),
                        const SizedBox(height: 11),
                        OutlinedButton(
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const RegisterScreen())),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(color: Colors.white.withValues(alpha: 0.55), width: 1.4),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('Daftar Akun Baru', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(height: 16),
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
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

/// Contoh kartu aspirasi (meniru bahasa visual mockup di landing web).
class _KartuAspirasiContoh extends StatelessWidget {
  const _KartuAspirasiContoh();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 22, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(color: kBiru.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.forum_rounded, size: 18, color: kBiru),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ASPIRASI SAYA', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, letterSpacing: 0.8, color: kAbu)),
                    SizedBox(height: 1),
                    Text('Lampu jalan gang 3 mati', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: kTinta)),
                  ],
                ),
              ),
              const PilStatus(status: 'sedang_ditindaklanjuti', label: 'Ditindaklanjuti'),
            ],
          ),
          const SizedBox(height: 13),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: Container(
              height: 7,
              color: kGaris,
              child: const FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 5 / 6,
                child: DecoratedBox(decoration: BoxDecoration(gradient: gradBiru)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              Text('Tahap 5 dari 6', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: kBiru)),
              Spacer(),
              Text('Terpantau sampai selesai', style: TextStyle(fontSize: 11.5, color: kAbu)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Baris fitur kaca di atas gradien.
class _Fitur extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String deskripsi;
  const _Fitur({required this.ikon, required this.judul, required this.deskripsi});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white.withValues(alpha: 0.28), Colors.white.withValues(alpha: 0.10)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(ikon, size: 21, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(deskripsi, style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 12, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Animasi masuk bertahap: geser naik + memudar, berurutan per [urutan].
class _Muncul extends StatefulWidget {
  final int urutan;
  final Widget child;
  const _Muncul({required this.urutan, required this.child});

  @override
  State<_Muncul> createState() => _MunculState();
}

class _MunculState extends State<_Muncul> {
  bool _tampil = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 90 * widget.urutan), () {
      if (mounted) setState(() => _tampil = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSlide(
      offset: _tampil ? Offset.zero : const Offset(0, 0.10),
      duration: const Duration(milliseconds: 480),
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: _tampil ? 1 : 0,
        duration: const Duration(milliseconds: 480),
        child: widget.child,
      ),
    );
  }
}

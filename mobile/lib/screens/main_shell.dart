import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'beranda_screen.dart';
import 'pengumuman_screen.dart';
import 'berita_screen.dart';
import 'aspirasi_screen.dart';
import 'notifikasi_screen.dart';
import 'profil_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  int _belumDibaca = 0;
  Pengguna? _saya;

  @override
  void initState() {
    super.initState();
    _muatBadge();
    _muatSaya();
  }

  void _muatSaya() {
    api.profil().then((v) {
      if (mounted) setState(() => _saya = v);
    }).catchError((_) {});
  }

  Future<void> _muatBadge() async {
    try {
      final n = await api.notifikasiBelumDibaca();
      if (mounted) setState(() => _belumDibaca = n);
    } catch (_) {}
  }

  Widget _avatarKepala() {
    return Container(
      width: 34,
      height: 34,
      decoration: const BoxDecoration(gradient: gradBiru, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        inisialNama(_saya?.nama ?? 'Warga'),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
      ),
    );
  }

  void _keTab(int i) {
    setState(() => _index = i);
    if (i == 0 || i == 4) _muatBadge();
  }

  @override
  Widget build(BuildContext context) {
    final halaman = [
      BerandaScreen(keTab: _keTab),
      const PengumumanScreen(),
      const BeritaScreen(),
      const AspirasiScreen(),
      NotifikasiScreen(keTab: _keTab),
      ProfilScreen(onBerubah: _muatSaya),
    ];
    final rt = _saya?.rt;
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          const Positioned.fill(child: _LatarApp()),
          SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Row(
                children: [
                  const LogoBadge(ukuran: 44, diAtasGelap: true),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Info Warga', style: TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: Colors.white)),
                        Text(
                          rt == null ? 'Aplikasi Warga' : 'Aplikasi Warga • RT ${rt.nomorRt} / RW ${rt.nomorRw}',
                          style: TextStyle(fontSize: 11.5, color: Colors.white.withValues(alpha: 0.75)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  _TombolKepala(
                    onTekan: () => _keTab(4),
                    child: Badge(
                      isLabelVisible: _belumDibaca > 0,
                      label: Text('$_belumDibaca'),
                      child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 22),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () => _keTab(5),
                    child: Container(
                      padding: const EdgeInsets.all(2.2),
                      decoration: BoxDecoration(
                        gradient: gradBiru,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withValues(alpha: 0.45), width: 1.2),
                        boxShadow: [BoxShadow(color: const Color(0xFF38BDF8).withValues(alpha: 0.45), blurRadius: 12, offset: const Offset(0, 4))],
                      ),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: _saya?.fotoUrl != null
                            ? ClipOval(
                                child: Image.network(
                                  _saya!.fotoUrl!,
                                  width: 34,
                                  height: 34,
                                  cacheWidth: 102,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stack) => _avatarKepala(),
                                ),
                              )
                            : _avatarKepala(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 94),
                // TickerMode: animasi tab yang tidak terlihat berhenti,
                // jadi hanya layar aktif yang memakai tenaga per frame.
                child: IndexedStack(
                  index: _index,
                  children: [
                    for (var i = 0; i < halaman.length; i++)
                      TickerMode(enabled: _index == i, child: halaman[i]),
                  ],
                ),
              ),
            ),
          ],
        ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(color: const Color(0xFF0B1B33).withValues(alpha: 0.35), blurRadius: 24, offset: const Offset(0, 10)),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: BackdropFilter(
                filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.38)),
                  ),
                  child: Row(
              children: [
                _ItemNav(ikon: Icons.home_rounded, label: 'Beranda', aktif: _index == 0, onTekan: () => _keTab(0)),
                _ItemNav(ikon: Icons.campaign_rounded, label: 'Info', aktif: _index == 1, onTekan: () => _keTab(1)),
                _ItemNav(ikon: Icons.newspaper_rounded, label: 'Berita', aktif: _index == 2, onTekan: () => _keTab(2)),
                _ItemNav(ikon: Icons.forum_rounded, label: 'Aspirasi', aktif: _index == 3, onTekan: () => _keTab(3)),
                _ItemNav(
                  ikon: Icons.notifications_rounded,
                  label: 'Notif',
                  aktif: _index == 4,
                  lencana: _belumDibaca,
                  onTekan: () => _keTab(4),
                ),
                _ItemNav(ikon: Icons.person_rounded, label: 'Profil', aktif: _index == 5, onTekan: () => _keTab(5)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemNav extends StatelessWidget {
  final IconData ikon;
  final String label;
  final bool aktif;
  final int lencana;
  final VoidCallback onTekan;
  const _ItemNav({required this.ikon, required this.label, required this.aktif, required this.onTekan, this.lencana = 0});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTekan,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                decoration: BoxDecoration(
                  color: aktif ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: aktif
                      ? [BoxShadow(color: Colors.white.withValues(alpha: 0.45), blurRadius: 12, offset: const Offset(0, 4))]
                      : null,
                ),
                child: Badge(
                  isLabelVisible: lencana > 0,
                  label: Text('$lencana'),
                  child: Icon(ikon, size: 21, color: aktif ? kBiruGelap : Colors.white.withValues(alpha: 0.88)),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: aktif ? FontWeight.w800 : FontWeight.w500,
                  color: aktif ? Colors.white : Colors.white.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TombolKepala extends StatelessWidget {
  final Widget child;
  final VoidCallback onTekan;
  const _TombolKepala({required this.child, required this.onTekan});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
        boxShadow: [
          BoxShadow(color: const Color(0xFF0B1B33).withValues(alpha: 0.18), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTekan,
          child: Padding(padding: const EdgeInsets.all(10), child: child),
        ),
      ),
    );
  }
}

/// Latar biru hidup untuk seluruh cangkang aplikasi: gradasi biru
/// bergeser pelan dengan lingkaran cahaya melayang — menggantikan latar
/// putih polos, selaras nuansa biru web pengurus.
class _LatarApp extends StatefulWidget {
  const _LatarApp();
  @override
  State<_LatarApp> createState() => _LatarAppState();
}

class _LatarAppState extends State<_LatarApp> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 12))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        // Kisi statis: dibangun sekali, tidak ikut digambar ulang tiap frame.
        child: const Positioned.fill(child: CustomPaint(painter: _KisiPainter())),
        builder: (context, kisi) {
          final t = Curves.easeInOut.transform(_c.value);
          return Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: const [Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF1E3A8A)],
                      stops: const [0, 0.45, 0.78, 1],
                      begin: Alignment(-1 + 0.35 * t, -1),
                      end: Alignment(1, 1 - 0.35 * t),
                    ),
                  ),
                ),
              ),
              kisi!,
            Positioned(top: -60 + 22 * t, right: -40 + 14 * t, child: const _Gelembung(ukuran: 200, warna: Color(0x4D38BDF8))),
            Positioned(top: 240 - 18 * t, left: -70 + 12 * t, child: const _Gelembung(ukuran: 150, warna: Color(0x14FFFFFF))),
            Positioned(bottom: -50 + 16 * t, right: 30 - 10 * t, child: const _Gelembung(ukuran: 150, warna: Color(0x3860A5FA))),
              Positioned(bottom: 190 + 14 * t, left: -50 + 10 * t, child: const _Gelembung(ukuran: 90, warna: Color(0x297DD3FC))),
            ],
          );
        },
      ),
    );
  }
}

/// Lingkaran cahaya lembut di atas gradasi latar.
class _Gelembung extends StatelessWidget {
  final double ukuran;
  final Color warna;
  const _Gelembung({required this.ukuran, required this.warna});

  @override
  Widget build(BuildContext context) {
    return Container(width: ukuran, height: ukuran, decoration: BoxDecoration(shape: BoxShape.circle, color: warna));
  }
}

/// Pola kisi halus di atas gradasi latar — tekstur yang sama dengan
/// sidebar web pengurus (garis putih sangat tipis).
class _KisiPainter extends CustomPainter {
  const _KisiPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cat = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    const jarak = 44.0;
    for (double x = 0; x <= size.width; x += jarak) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), cat);
    }
    for (double y = 0; y <= size.height; y += jarak) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), cat);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

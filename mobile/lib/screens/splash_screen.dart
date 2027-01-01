import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'main_shell.dart';
import 'welcome_screen.dart';

// Layar pembuka premium: cahaya biru berlapis, logo kaca, garis progres.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1900), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => api.sudahLogin ? const MainShell() : const WelcomeScreen(),
      ));
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B1B4D), Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF1D4ED8)],
            stops: [0, 0.35, 0.7, 1],
          ),
        ),
        child: Stack(
          children: [
            // Cahaya lembut berlapis
            Positioned(
              top: -120, right: -80,
              child: _cahaya(320, const Color(0xFF38BDF8).withValues(alpha: 0.35)),
            ),
            Positioned(
              bottom: -140, left: -90,
              child: _cahaya(340, const Color(0xFF6366F1).withValues(alpha: 0.32)),
            ),
            Positioned(
              top: 180, left: -60,
              child: _cahaya(200, const Color(0xFF0EA5E9).withValues(alpha: 0.22)),
            ),
            Positioned.fill(child: CustomPaint(painter: _GridPainter())),
            Center(
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  final t = Curves.easeOutCubic.transform(_c.value);
                  final logo = Curves.elasticOut.transform(math.min(1, _c.value * 1.4));
                  return Opacity(
                    opacity: t,
                    child: Transform.translate(
                      offset: Offset(0, 18 * (1 - t)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.scale(
                            scale: 0.7 + 0.3 * logo,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.2),
                                gradient: RadialGradient(colors: [
                                  const Color(0xFF38BDF8).withValues(alpha: 0.28),
                                  Colors.transparent,
                                ]),
                              ),
                              child: Container(
                              width: 118,
                              height: 118,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Color(0xFFFFFFFF), Color(0xFFDBEAFE)],
                                ),
                                borderRadius: BorderRadius.circular(34),
                                border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 1.4),
                                boxShadow: [
                                  BoxShadow(color: const Color(0xFF38BDF8).withValues(alpha: 0.45), blurRadius: 44, offset: const Offset(0, 16)),
                                  BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 24, offset: const Offset(0, 10)),
                                ],
                              ),
                              padding: const EdgeInsets.all(14),
                              child: Image.asset('assets/logo.png'),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          const Text('Info Warga',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 38,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.6)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
                            ),
                            child: const Text('INSPIRASI · ASPIRASI · HARMONI',
                                style: TextStyle(
                                    color: Color(0xFFBFDBFE),
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 2.2)),
                          ),
                          const SizedBox(height: 44),
                          Container(
                            width: 150,
                            height: 5,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: t,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                        colors: [Color(0xFF38BDF8), Color(0xFFFFFFFF)]),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _chipFitur(Icons.campaign_rounded, 'Pengumuman'),
                              const SizedBox(width: 10),
                              _chipFitur(Icons.newspaper_rounded, 'Berita'),
                              const SizedBox(width: 10),
                              _chipFitur(Icons.forum_rounded, 'Aspirasi'),
                            ],
                          ),
                          const SizedBox(height: 18),
                          const Text('Aplikasi resmi lingkungan RT 02 / RW 14',
                              style: TextStyle(
                                  color: Color(0xFF93C5FD),
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chipFitur(IconData ikon, String label) => Container(
        width: 106,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF38BDF8), Color(0xFF1D4ED8)],
                ),
              ),
              child: Icon(ikon, color: Colors.white, size: 19),
            ),
            const SizedBox(height: 8),
            Text(label,
                style: const TextStyle(
                    color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
          ],
        ),
      );

  Widget _cahaya(double ukuran, Color warna) => Container(
        width: ukuran,
        height: ukuran,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [warna, warna.withValues(alpha: 0)]),
        ),
      );
}


class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cat = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..strokeWidth = 1;
    const langkah = 44.0;
    for (double x = 0; x < size.width; x += langkah) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), cat);
    }
    for (double y = 0; y < size.height; y += langkah) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), cat);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

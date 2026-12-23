import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'main_shell.dart';
import 'register_screen.dart';

/// Layar masuk warga: latar gradien hidup (sama seperti onboarding),
/// logo bercincin denyut, kartu form putih melayang dengan animasi
/// masuk bertingkat, dan tautan daftar di atas latar.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _memuat = false;
  bool _sembunyi = true;
  String? _galat;

  Future<void> _masuk() async {
    setState(() {
      _memuat = true;
      _galat = null;
    });
    try {
      final saya = await api.login(_email.text.trim(), _password.text);
      if (!mounted) return;
      await tampilPerayaan(
        context,
        judul: 'Selamat Datang!',
        pesan: 'Halo, ${saya.nama} — kamu berhasil masuk.\nMenyiapkan beranda kamu...',
        ikon: Icons.check_rounded,
        gradien: gradBiru,
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server. Periksa alamat API di config.dart.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  Future<void> _lupaSandi() async {
    final email = _email.text.trim();
    if (email.isEmpty) {
      setState(() => _galat = 'Isi email Gmail kamu dulu, lalu ketuk Lupa kata sandi.');
      return;
    }
    setState(() { _memuat = true; _galat = null; });
    try {
      final pesan = await api.lupaSandi(email);
      if (!mounted) return;
      await tampilPerayaan(context,
          judul: 'Periksa Gmail Kamu',
          pesan: pesan,
          ikon: Icons.mark_email_read_rounded,
          gradien: gradBiru);
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server. Pastikan server menyala.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  Future<void> _kirimUlang() async {
    final email = _email.text.trim();
    if (email.isEmpty) {
      setState(() => _galat = 'Isi email Gmail kamu dulu, lalu ketuk Kirim ulang verifikasi.');
      return;
    }
    setState(() { _memuat = true; _galat = null; });
    try {
      final pesan = await api.kirimUlangVerifikasi(email);
      if (!mounted) return;
      await tampilPerayaan(context,
          judul: 'Periksa Gmail Kamu',
          pesan: pesan,
          ikon: Icons.mark_email_read_rounded,
          gradien: gradBiru);
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server. Pastikan server menyala.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBiruGelap,
      body: Stack(
        children: [
          const Positioned.fill(child: _LatarHidup()),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (Navigator.canPop(context))
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                          style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Muncul(
                    child: Center(
                      child: SizedBox(
                        width: 190,
                        height: 150,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(width: 148, height: 148, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.06))),
                            const _CincinDenyut(),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                boxShadow: [
                                  BoxShadow(color: const Color(0xFF7DD3FC).withValues(alpha: 0.5), blurRadius: 26, spreadRadius: 2),
                                ],
                              ),
                              child: const Apung(jarak: 4, durasiMs: 3200, child: LogoBadge(ukuran: 78, diAtasGelap: true)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Muncul(
                    tundaMs: 60,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
                        ),
                        child: const Text('APLIKASI RESMI LINGKUNGAN RT',
                            style: TextStyle(color: Color(0xFFBAE6FD), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.6)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Muncul(
                    tundaMs: 90,
                    child: Text(
                      'Masuk sebagai Warga',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.4),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Muncul(
                    tundaMs: 160,
                    child: Text(
                      'Gunakan Gmail aktif & kata sandi yang terdaftar di RT kamu.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.82), fontSize: 13.5, height: 1.45),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Muncul(
                    tundaMs: 240,
                    geser: 22,
                    child: Container(
                      decoration: kartuKaca(radius: 28, sorot: true),
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            height: 4,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF2563EB), Color(0xFF818CF8)]),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text('Gmail Aktif',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: Colors.white.withValues(alpha: 0.92))),
                          const SizedBox(height: 7),
                          TextField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                            decoration: dekorasiKaca('Email', Icons.mail_rounded),
                          ),
                          const SizedBox(height: 16),
                          Text('Kata Sandi',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: Colors.white.withValues(alpha: 0.92))),
                          const SizedBox(height: 7),
                          TextField(
                            controller: _password,
                            obscureText: _sembunyi,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                            decoration: dekorasiKaca(
                              'Kata Sandi',
                              Icons.lock_rounded,
                              akhir: IconButton(
                                icon: Icon(
                                  _sembunyi ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                                  size: 20,
                                  color: Colors.white.withValues(alpha: 0.75),
                                ),
                                onPressed: () => setState(() => _sembunyi = !_sembunyi),
                              ),
                            ),
                          ),
                          if (_galat != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 14),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDC2626).withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFF87171).withValues(alpha: 0.55)),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.error_rounded, size: 17, color: Color(0xFFFCA5A5)),
                                    const SizedBox(width: 8),
                                    Expanded(child: Text(_galat!, style: const TextStyle(color: Color(0xFFFECACA), fontSize: 13, height: 1.4))),
                                  ],
                                ),
                              ),
                            ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: _memuat ? null : _lupaSandi,
                              style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6)),
                              child: Text('Lupa kata sandi?',
                                  style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontWeight: FontWeight.w700, fontSize: 13)),
                            ),
                          ),
                          TombolGradien(label: 'Masuk', ikon: Icons.login_rounded, memuat: _memuat, onTekan: _memuat ? null : _masuk),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Muncul(
                    tundaMs: 300,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _ChipPercaya(ikon: Icons.forum_rounded, label: 'Aspirasi terpantau'),
                        _ChipPercaya(ikon: Icons.verified_rounded, label: 'Info resmi RT'),
                        _ChipPercaya(ikon: Icons.lock_rounded, label: 'Data aman'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: TextButton(
                      onPressed: _memuat ? null : _kirimUlang,
                      child: Text('Belum menerima email verifikasi? Kirim ulang',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.w600, fontSize: 12.5)),
                    ),
                  ),
                  Muncul(
                    tundaMs: 330,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Belum punya akun?', style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13.5)),
                        TextButton(
                          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterScreen())),
                          child: const Text(
                            'Daftar sebagai warga',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13.5, decoration: TextDecoration.underline, decorationColor: Colors.white70),
                          ),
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

/// Chip kecil penanda kepercayaan di bawah form masuk.
class _ChipPercaya extends StatelessWidget {
  final IconData ikon;
  final String label;
  const _ChipPercaya({required this.ikon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 13, color: const Color(0xFF7DD3FC)),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.92), fontSize: 11, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// Latar gradien + lingkaran cahaya (diam, selaras onboarding).
class _LatarHidup extends StatefulWidget {
  const _LatarHidup();

  @override
  State<_LatarHidup> createState() => _LatarHidupState();
}

class _LatarHidupState extends State<_LatarHidup> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  @override
  void initState() {
    super.initState();
    _pengendali = AnimationController(vsync: this, duration: const Duration(seconds: 8))..value = 0.3;
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pengendali,
      builder: (context, _) {
        final t = Curves.easeInOut.transform(_pengendali.value);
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
            Positioned(top: -70 + 24 * t, right: -50 + 16 * t, child: const _Lingkaran(ukuran: 200, alfa: 0.10)),
            Positioned(top: 300 - 18 * t, left: -80 + 12 * t, child: const _Lingkaran(ukuran: 160, alfa: 0.07)),
            Positioned(bottom: -60 + 14 * t, right: -30 - 10 * t, child: const _Lingkaran(ukuran: 180, alfa: 0.08)),
          ],
        );
      },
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
        width: 118,
        height: 118,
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

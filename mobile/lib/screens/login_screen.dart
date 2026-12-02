import 'package:flutter/foundation.dart';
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
                  const Muncul(
                    tundaMs: 90,
                    child: Text(
                      'Masuk sebagai Warga',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Muncul(
                    tundaMs: 160,
                    child: Text(
                      'Gunakan email & kata sandi yang terdaftar di RT kamu.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.82), fontSize: 13.5, height: 1.45),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Muncul(
                    tundaMs: 240,
                    geser: 22,
                    child: Container(
                      decoration: kartuPutih(radius: 28),
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.mail_rounded, size: 20),
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: _password,
                            obscureText: _sembunyi,
                            decoration: InputDecoration(
                              labelText: 'Kata Sandi',
                              prefixIcon: const Icon(Icons.lock_rounded, size: 20),
                              suffixIcon: IconButton(
                                icon: Icon(_sembunyi ? Icons.visibility_rounded : Icons.visibility_off_rounded, size: 20),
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
                                  color: const Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: const Color(0xFFFECACA)),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.error_rounded, size: 17, color: Color(0xFFB91C1C)),
                                    const SizedBox(width: 8),
                                    Expanded(child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13, height: 1.4))),
                                  ],
                                ),
                              ),
                            ),
                          const SizedBox(height: 22),
                          TombolGradien(label: 'Masuk', ikon: Icons.login_rounded, memuat: _memuat, onTekan: _memuat ? null : _masuk),
                          if (kDebugMode) ...[
                            const SizedBox(height: 14),
                            InkWell(
                              onTap: () {
                                _email.text = 'warga@infowarga.test';
                                _password.text = 'password';
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                decoration: BoxDecoration(
                                  color: kLatar,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: kGaris),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.bolt_rounded, size: 15, color: kBiru),
                                    SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        'Akun demo: warga@infowarga.test — ketuk untuk isi otomatis',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: kBiru),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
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

/// Latar gradien bergerak + lingkaran cahaya bergeser (selaras onboarding).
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
    _pengendali = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat(reverse: true);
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
    _pengendali = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))..repeat();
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

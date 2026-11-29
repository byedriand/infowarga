import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'main_shell.dart';
import 'register_screen.dart';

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
    setState(() { _memuat = true; _galat = null; });
    try {
      await api.login(_email.text.trim(), _password.text);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainShell()));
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: gradBiru,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(34)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -46,
                    right: -34,
                    child: Container(
                      width: 170,
                      height: 170,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.09)),
                    ),
                  ),
                  Positioned(
                    bottom: -30,
                    left: -20,
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.06)),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(22, MediaQuery.of(context).padding.top + 14, 22, 56),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (Navigator.canPop(context))
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                            style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                          ),
                        const SizedBox(height: 10),
                        const Apung(jarak: 3.5, durasiMs: 3000, child: LogoBadge(ukuran: 58, diAtasGelap: true)),
                        const SizedBox(height: 15),
                        const Text('Masuk sebagai Warga', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(
                          'Gunakan email & kata sandi yang terdaftar di RT kamu.',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.82), fontSize: 13.5, height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -30),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      decoration: kartuPutih(radius: 26),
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
                                decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12)),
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
                    const SizedBox(height: 8),
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const RegisterScreen())),
                        child: const Text('Belum punya akun? Daftar sebagai warga', style: TextStyle(fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.admin_panel_settings_rounded, size: 14, color: Color(0xFF94A3B8)),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            'Akun pengurus (Pak RT & Sekretaris) masuk lewat dashboard web.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11.5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

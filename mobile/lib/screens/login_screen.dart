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
              padding: EdgeInsets.fromLTRB(26, MediaQuery.of(context).padding.top + 34, 26, 34),
              decoration: const BoxDecoration(
                gradient: gradBiru,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(34)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LogoBadge(ukuran: 58, diAtasGelap: true),
                  const SizedBox(height: 16),
                  const Text('Info Warga', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 3),
                  Text('Inspirasi, Aspirasi, Harmoni.', style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14.5)),
                  const SizedBox(height: 10),
                  Text(
                    'Pengumuman, berita penting, dan aspirasi warga RT/RW dalam satu genggaman.',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13, height: 1.45),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Masuk sebagai Warga', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: kTinta)),
                  const SizedBox(height: 4),
                  const Text('Gunakan email & kata sandi yang terdaftar di RT kamu.', style: TextStyle(color: kAbu, fontSize: 13)),
                  const SizedBox(height: 20),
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
                        child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13)),
                      ),
                    ),
                  const SizedBox(height: 22),
                  TombolGradien(label: 'Masuk', memuat: _memuat, onTekan: _memuat ? null : _masuk),
                  const SizedBox(height: 10),
                  Center(
                    child: TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const RegisterScreen())),
                      child: const Text('Belum punya akun? Daftar sebagai warga', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.admin_panel_settings_rounded, size: 14, color: Color(0xFF94A3B8)),
                      SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Akun pengurus (Pak RT & Sekretaris) masuk lewat dashboard web.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11.5),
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
    );
  }
}

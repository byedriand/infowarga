import 'package:flutter/material.dart';
import '../services/api_service.dart';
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              const Text('Info Warga', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFF1D4ED8))),
              const Text('Inspirasi, Aspirasi, Harmoni.', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 32),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Kata Sandi', border: OutlineInputBorder()),
              ),
              if (_galat != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(_galat!, style: const TextStyle(color: Colors.red)),
                ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _memuat ? null : _masuk,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: _memuat
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Text('Masuk'),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const RegisterScreen())),
                  child: const Text('Belum punya akun? Daftar sebagai warga'),
                ),
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text('Akun pengurus (Pak RT & Sekretaris) masuk lewat dashboard web.',
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

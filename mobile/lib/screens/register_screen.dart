import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nama = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _rumah = TextEditingController();
  final _hp = TextEditingController();
  List<Rt> _daftarRt = [];
  Rt? _rtPilihan;
  bool _memuat = false;
  String? _galat;

  @override
  void initState() {
    super.initState();
    api.daftarRt().then((v) {
      if (mounted) setState(() { _daftarRt = v; if (v.isNotEmpty) _rtPilihan = v.first; });
    }).catchError((_) {});
  }

  Future<void> _daftar() async {
    if (_rtPilihan == null) {
      setState(() => _galat = 'Pilih RT/RW tempat tinggal dulu.');
      return;
    }
    setState(() { _memuat = true; _galat = null; });
    try {
      await api.register(
        idRt: _rtPilihan!.id,
        nama: _nama.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        nomorRumah: _rumah.text.trim().isEmpty ? null : _rumah.text.trim(),
        nomorHp: _hp.text.trim().isEmpty ? null : _hp.text.trim(),
      );
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainShell()), (_) => false);
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Warga')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<Rt>(
              value: _rtPilihan,
              decoration: const InputDecoration(labelText: 'RT / RW tempat tinggal', border: OutlineInputBorder()),
              items: _daftarRt.map((rt) => DropdownMenuItem(value: rt, child: Text(rt.label))).toList(),
              onChanged: (v) => setState(() => _rtPilihan = v),
            ),
            const SizedBox(height: 16),
            TextField(controller: _nama, decoration: const InputDecoration(labelText: 'Nama lengkap', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _password, obscureText: true, decoration: const InputDecoration(labelText: 'Kata sandi (min. 8 karakter)', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _rumah, decoration: const InputDecoration(labelText: 'Alamat / nomor rumah (mis. Blok F15 No. 23)', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _hp, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Nomor HP (opsional)', border: OutlineInputBorder())),
            if (_galat != null)
              Padding(padding: const EdgeInsets.only(top: 12), child: Text(_galat!, style: const TextStyle(color: Colors.red))),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _memuat ? null : _daftar,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: _memuat ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Daftar & Masuk'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

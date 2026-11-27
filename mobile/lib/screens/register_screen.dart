import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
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

  Widget _label(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 7, top: 14),
        child: Text(teks, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: kTinta)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar sebagai Warga', style: TextStyle(fontWeight: FontWeight.w700, color: kTinta)),
        backgroundColor: kLatar,
        foregroundColor: kTinta,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Registrasi berbasis alamat RT/RW — datamu terhubung ke lingkungan tempat tinggalmu.', style: TextStyle(color: kAbu, fontSize: 13, height: 1.45)),
            _label('RT / RW Tempat Tinggal'),
            DropdownButtonFormField<Rt>(
              value: _rtPilihan,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.location_on_rounded, size: 20)),
              items: _daftarRt.map((rt) => DropdownMenuItem(value: rt, child: Text(rt.label))).toList(),
              onChanged: (v) => setState(() => _rtPilihan = v),
            ),
            _label('Nama Lengkap'),
            TextField(controller: _nama, decoration: const InputDecoration(hintText: 'Nama sesuai KTP', prefixIcon: Icon(Icons.person_rounded, size: 20))),
            _label('Email'),
            TextField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'nama@email.com', prefixIcon: Icon(Icons.mail_rounded, size: 20))),
            _label('Kata Sandi'),
            TextField(controller: _password, obscureText: true, decoration: const InputDecoration(hintText: 'Minimal 8 karakter', prefixIcon: Icon(Icons.lock_rounded, size: 20))),
            _label('Alamat / Nomor Rumah'),
            TextField(controller: _rumah, decoration: const InputDecoration(hintText: 'Mis. Blok F15 No. 23', prefixIcon: Icon(Icons.house_rounded, size: 20))),
            _label('Nomor HP (opsional)'),
            TextField(controller: _hp, keyboardType: TextInputType.phone, decoration: const InputDecoration(hintText: '08xxxxxxxxxx', prefixIcon: Icon(Icons.phone_rounded, size: 20))),
            if (_galat != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12)),
                  child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13)),
                ),
              ),
            const SizedBox(height: 24),
            TombolGradien(label: 'Daftar & Masuk', memuat: _memuat, onTekan: _memuat ? null : _daftar),
          ],
        ),
      ),
    );
  }
}

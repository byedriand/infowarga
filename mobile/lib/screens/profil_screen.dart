import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});
  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  Pengguna? _saya;

  @override
  void initState() {
    super.initState();
    api.profil().then((v) { if (mounted) setState(() => _saya = v); }).catchError((_) {});
  }

  Future<void> _keluar() async {
    await api.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final s = _saya;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil'), backgroundColor: const Color(0xFF1D4ED8), foregroundColor: Colors.white),
      body: s == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const CircleAvatar(radius: 36, backgroundColor: Color(0xFF1D4ED8), child: Icon(Icons.person, size: 40, color: Colors.white)),
                const SizedBox(height: 12),
                Center(child: Text(s.nama, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800))),
                Center(child: Text(s.email, style: const TextStyle(color: Colors.black54))),
                const SizedBox(height: 24),
                _baris('Peran', 'Warga'),
                _baris('Wilayah', s.rt?.label ?? '-'),
                _baris('Nomor Rumah', s.nomorRumah ?? '-'),
                _baris('Nomor HP', s.nomorHp ?? '-'),
                const SizedBox(height: 32),
                OutlinedButton.icon(
                  onPressed: _keluar,
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text('Keluar', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
    );
  }

  Widget _baris(String label, String nilai) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 110, child: Text(label, style: const TextStyle(color: Colors.black54))),
            Expanded(child: Text(nilai, style: const TextStyle(fontWeight: FontWeight.w600))),
          ],
        ),
      );
}

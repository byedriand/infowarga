import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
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
    final yakin = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Kamu perlu masuk lagi untuk melihat pengumuman dan aspirasimu.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Keluar', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (yakin != true) return;
    await api.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final s = _saya;
    if (s == null) return const Center(child: CircularProgressIndicator());
    final rt = s.rt;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: gradBiru,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: kBiru.withValues(alpha: 0.35), blurRadius: 18, offset: const Offset(0, 8))],
          ),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle, border: Border.all(color: Colors.white54, width: 1.5)),
                alignment: Alignment.center,
                child: Text(inisialNama(s.nama), style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 12),
              Text(s.nama, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(s.email, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(999)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on_rounded, size: 13, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      rt == null ? 'Warga' : 'Warga • RT ${rt.nomorRt} / RW ${rt.nomorRw} — ${rt.namaWilayah}',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: kartuPutih(radius: 20),
          child: Column(
            children: [
              _baris(Icons.badge_rounded, 'Peran', 'Warga'),
              const Divider(height: 1, color: kGaris),
              _baris(Icons.home_work_rounded, 'Wilayah', rt?.label ?? '-'),
              const Divider(height: 1, color: kGaris),
              _baris(Icons.house_rounded, 'Nomor Rumah', s.nomorRumah ?? '-'),
              const Divider(height: 1, color: kGaris),
              _baris(Icons.phone_rounded, 'Nomor HP', s.nomorHp ?? '-'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Material(
          color: const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: _keluar,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_rounded, color: Color(0xFFDC2626), size: 19),
                  SizedBox(width: 8),
                  Text('Keluar dari Akun', style: TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.w700, fontSize: 14.5)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Center(
          child: Text('Info Warga • Kelompok 1 — Startup Digital', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 11.5)),
        ),
      ],
    );
  }

  Widget _baris(IconData ikon, String label, String nilai) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10)),
              child: Icon(ikon, size: 17, color: kBiru),
            ),
            const SizedBox(width: 12),
            SizedBox(width: 96, child: Text(label, style: const TextStyle(color: kAbu, fontSize: 13))),
            Expanded(child: Text(nilai, style: const TextStyle(fontWeight: FontWeight.w600, color: kTinta, fontSize: 13.5))),
          ],
        ),
      );
}

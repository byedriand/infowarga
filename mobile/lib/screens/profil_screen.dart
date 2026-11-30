import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'edit_profil_screen.dart';
import 'login_screen.dart';

class ProfilScreen extends StatefulWidget {
  final VoidCallback? onBerubah;
  final ValueChanged<int>? keTab;
  const ProfilScreen({super.key, this.onBerubah, this.keTab});
  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  Pengguna? _saya;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  void _muat() {
    api.profil().then((v) {
      if (mounted) setState(() => _saya = v);
    }).catchError((_) {});
  }

  Future<void> _ubahProfil() async {
    final s = _saya;
    if (s == null) return;
    final berubah = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => EditProfilScreen(awal: s)),
    );
    if (berubah == true) {
      _muat();
      widget.onBerubah?.call();
    }
  }

  Future<void> _keluar() async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
    if (s == null) {
      return const Padding(
        padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
        child: Column(
          children: [
            BlokKerangka(tinggi: 190, radius: 24),
            SizedBox(height: 16),
            BlokKerangka(tinggi: 210, radius: 20),
          ],
        ),
      );
    }
    final rt = s.rt;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        Muncul(
          child: Container(
            decoration: BoxDecoration(
              gradient: gradBiru,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: kBiru.withValues(alpha: 0.35), blurRadius: 18, offset: const Offset(0, 8))],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -44,
                  right: -24,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
                  ),
                ),
                Positioned(
                  bottom: -56,
                  left: -20,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.07)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 2),
                        ),
                        child: s.fotoUrl != null
                            ? ClipOval(
                                child: Image.network(
                                  s.fotoUrl!,
                                  width: 68,
                                  height: 68,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stack) => _avatarInisial(s),
                                ),
                              )
                            : _avatarInisial(s),
                      ),
                      const SizedBox(height: 12),
                      Text(s.nama, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(s.email, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13)),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                        ),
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
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Muncul(
          tundaMs: 90,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: kartuPutih(radius: 20),
            child: Column(
              children: [
                _baris(Icons.badge_rounded, gradBiru, 'Peran', 'Warga'),
                const Divider(height: 1, color: kGaris),
                _baris(Icons.home_work_rounded, gradLangit, 'Wilayah', rt?.label ?? '-'),
                const Divider(height: 1, color: kGaris),
                _baris(Icons.house_rounded, gradOranye, 'Nomor Rumah', s.nomorRumah ?? '-'),
                const Divider(height: 1, color: kGaris),
                _baris(Icons.phone_rounded, gradHijau, 'Nomor HP', s.nomorHp ?? '-'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (widget.keTab != null)
          Muncul(
            tundaMs: 115,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: kartuPutih(radius: 20),
              child: Column(
                children: [
                  _menu(Icons.campaign_rounded, gradBiru, 'Pengumuman RT', () => widget.keTab!(1)),
                  const Divider(height: 1, color: kGaris),
                  _menu(Icons.newspaper_rounded, gradOranye, 'Berita Penting', () => widget.keTab!(2)),
                  const Divider(height: 1, color: kGaris),
                  _menu(Icons.forum_rounded, gradHijau, 'Aspirasi Saya', () => widget.keTab!(3)),
                  const Divider(height: 1, color: kGaris),
                  _menu(Icons.notifications_rounded, gradUngu, 'Notifikasi', () => widget.keTab!(4)),
                ],
              ),
            ),
          ),
        if (widget.keTab != null) const SizedBox(height: 14),
        Muncul(
          tundaMs: 130,
          child: Material(
            color: kBiru,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: _ubahProfil,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.edit_rounded, color: Colors.white, size: 19),
                    SizedBox(width: 8),
                    Text('Ubah Profil', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14.5)),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Muncul(
          tundaMs: 160,
          child: Material(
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
        ),
      ],
    );
  }

  Widget _avatarInisial(Pengguna s) => Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text(inisialNama(s.nama), style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
      );

  Widget _baris(IconData ikon, Gradient gradien, String label, String nilai) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            UbinIkon(ikon: ikon, gradien: gradien, ukuran: 38, ikonUkuran: 18),
            const SizedBox(width: 12),
            SizedBox(width: 92, child: Text(label, style: const TextStyle(color: kAbu, fontSize: 13))),
            Expanded(child: Text(nilai, style: const TextStyle(fontWeight: FontWeight.w600, color: kTinta, fontSize: 13.5))),
          ],
        ),
      );

  Widget _menu(IconData ikon, Gradient gradien, String label, VoidCallback onTekan) => InkWell(
        onTap: onTekan,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            children: [
              UbinIkon(ikon: ikon, gradien: gradien, ukuran: 38, ikonUkuran: 18),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: kTinta, fontSize: 13.5))),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBD5E1), size: 20),
            ],
          ),
        ),
      );
}

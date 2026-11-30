import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'beranda_screen.dart';
import 'pengumuman_screen.dart';
import 'berita_screen.dart';
import 'aspirasi_screen.dart';
import 'notifikasi_screen.dart';
import 'profil_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  int _belumDibaca = 0;
  Pengguna? _saya;

  @override
  void initState() {
    super.initState();
    _muatBadge();
    _muatSaya();
  }

  void _muatSaya() {
    api.profil().then((v) {
      if (mounted) setState(() => _saya = v);
    }).catchError((_) {});
  }

  Future<void> _muatBadge() async {
    try {
      final n = await api.notifikasiBelumDibaca();
      if (mounted) setState(() => _belumDibaca = n);
    } catch (_) {}
  }

  Widget _avatarKepala() {
    return Container(
      width: 34,
      height: 34,
      decoration: const BoxDecoration(gradient: gradBiru, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        inisialNama(_saya?.nama ?? 'Warga'),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
      ),
    );
  }

  void _keTab(int i) {
    setState(() => _index = i);
    if (i == 0 || i == 4) _muatBadge();
  }

  @override
  Widget build(BuildContext context) {
    final halaman = [
      BerandaScreen(keTab: _keTab),
      const PengumumanScreen(),
      const BeritaScreen(),
      const AspirasiScreen(),
      NotifikasiScreen(keTab: _keTab),
      ProfilScreen(onBerubah: _muatSaya, keTab: _keTab),
    ];
    final rt = _saya?.rt;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Row(
                children: [
                  const LogoBadge(ukuran: 44),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Info Warga', style: TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: kTinta)),
                        Text(
                          rt == null ? 'Aplikasi Warga' : 'Aplikasi Warga • RT ${rt.nomorRt} / RW ${rt.nomorRw}',
                          style: const TextStyle(fontSize: 11.5, color: kAbu),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  _TombolKepala(
                    onTekan: () => _keTab(4),
                    child: Badge(
                      isLabelVisible: _belumDibaca > 0,
                      label: Text('$_belumDibaca'),
                      child: const Icon(Icons.notifications_rounded, color: kTinta, size: 22),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () => _keTab(5),
                    child: Container(
                      padding: const EdgeInsets.all(2.2),
                      decoration: const BoxDecoration(gradient: gradBiru, shape: BoxShape.circle),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: _saya?.fotoUrl != null
                            ? ClipOval(
                                child: Image.network(
                                  _saya!.fotoUrl!,
                                  width: 34,
                                  height: 34,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stack) => _avatarKepala(),
                                ),
                              )
                            : _avatarKepala(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: IndexedStack(index: _index, children: halaman)),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(color: const Color(0xFF0B1B33).withValues(alpha: 0.13), blurRadius: 24, offset: const Offset(0, 10)),
              ],
            ),
            child: Row(
              children: [
                _ItemNav(ikon: Icons.home_rounded, label: 'Beranda', aktif: _index == 0, onTekan: () => _keTab(0)),
                _ItemNav(ikon: Icons.campaign_rounded, label: 'Info', aktif: _index == 1, onTekan: () => _keTab(1)),
                _ItemNav(ikon: Icons.newspaper_rounded, label: 'Berita', aktif: _index == 2, onTekan: () => _keTab(2)),
                _ItemNav(ikon: Icons.forum_rounded, label: 'Aspirasi', aktif: _index == 3, onTekan: () => _keTab(3)),
                _ItemNav(
                  ikon: Icons.notifications_rounded,
                  label: 'Notif',
                  aktif: _index == 4,
                  lencana: _belumDibaca,
                  onTekan: () => _keTab(4),
                ),
                _ItemNav(ikon: Icons.person_rounded, label: 'Profil', aktif: _index == 5, onTekan: () => _keTab(5)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemNav extends StatelessWidget {
  final IconData ikon;
  final String label;
  final bool aktif;
  final int lencana;
  final VoidCallback onTekan;
  const _ItemNav({required this.ikon, required this.label, required this.aktif, required this.onTekan, this.lencana = 0});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTekan,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                decoration: BoxDecoration(
                  gradient: aktif ? gradBiru : null,
                  color: aktif ? null : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: aktif
                      ? [BoxShadow(color: kBiru.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4))]
                      : null,
                ),
                child: Badge(
                  isLabelVisible: lencana > 0,
                  label: Text('$lencana'),
                  child: Icon(ikon, size: 21, color: aktif ? Colors.white : const Color(0xFF94A3B8)),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: aktif ? FontWeight.w800 : FontWeight.w500,
                  color: aktif ? kBiru : const Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TombolKepala extends StatelessWidget {
  final Widget child;
  final VoidCallback onTekan;
  const _TombolKepala({required this.child, required this.onTekan});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: const Color(0xFF0B1B33).withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTekan,
          child: Padding(padding: const EdgeInsets.all(10), child: child),
        ),
      ),
    );
  }
}

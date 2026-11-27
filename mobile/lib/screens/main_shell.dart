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
      const NotifikasiScreen(),
      const ProfilScreen(),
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
                  const LogoBadge(ukuran: 42),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Info Warga', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kTinta)),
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
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(gradient: gradBiru, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Text(
                        inisialNama(_saya?.nama ?? 'Warga'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14),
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
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _keTab,
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Beranda'),
          const NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign_rounded), label: 'Pengumuman'),
          const NavigationDestination(icon: Icon(Icons.newspaper_outlined), selectedIcon: Icon(Icons.newspaper_rounded), label: 'Berita'),
          const NavigationDestination(icon: Icon(Icons.forum_outlined), selectedIcon: Icon(Icons.forum_rounded), label: 'Aspirasi'),
          NavigationDestination(
            icon: Badge(isLabelVisible: _belumDibaca > 0, label: Text('$_belumDibaca'), child: const Icon(Icons.notifications_outlined)),
            selectedIcon: Badge(isLabelVisible: _belumDibaca > 0, label: Text('$_belumDibaca'), child: const Icon(Icons.notifications_rounded)),
            label: 'Notifikasi',
          ),
          const NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profil'),
        ],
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
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 1,
      shadowColor: Colors.black12,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTekan,
        child: Padding(padding: const EdgeInsets.all(9), child: child),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'beranda_screen.dart';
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

  @override
  void initState() {
    super.initState();
    _muatBadge();
  }

  Future<void> _muatBadge() async {
    try {
      final n = await api.notifikasiBelumDibaca();
      if (mounted) setState(() => _belumDibaca = n);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final halaman = [
      const BerandaScreen(),
      const BeritaScreen(),
      const AspirasiScreen(),
      const NotifikasiScreen(),
      const ProfilScreen(),
    ];
    return Scaffold(
      body: halaman[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          setState(() => _index = i);
          if (i == 0 || i == 3) _muatBadge();
        },
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          const NavigationDestination(icon: Icon(Icons.newspaper_outlined), selectedIcon: Icon(Icons.newspaper), label: 'Berita'),
          const NavigationDestination(icon: Icon(Icons.forum_outlined), selectedIcon: Icon(Icons.forum), label: 'Aspirasi'),
          NavigationDestination(
            icon: Badge(isLabelVisible: _belumDibaca > 0, label: Text('$_belumDibaca'), child: const Icon(Icons.notifications_outlined)),
            selectedIcon: Badge(isLabelVisible: _belumDibaca > 0, label: Text('$_belumDibaca'), child: const Icon(Icons.notifications)),
            label: 'Notifikasi',
          ),
          const NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

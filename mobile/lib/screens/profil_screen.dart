import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'edit_profil_screen.dart';
import 'login_screen.dart';

class ProfilScreen extends StatefulWidget {
  final VoidCallback? onBerubah;
  const ProfilScreen({super.key, this.onBerubah});
  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> with SingleTickerProviderStateMixin {
  Pengguna? _saya;
  bool _tekanUbah = false;
  bool _tekanKeluar = false;

  // Satu pengendali untuk sapuan kilau & denyut cahaya seluruh layar.
  late final AnimationController _anim =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 5200))..repeat();

  @override
  void initState() {
    super.initState();
    _muat();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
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
    final yakin = await konfirmasiAksi(
      context,
      judul: 'Keluar dari akun?',
      pesan: 'Kamu perlu masuk lagi untuk melihat pengumuman dan aspirasimu.',
      teksSetuju: 'Keluar',
      bahaya: true,
      ikon: Icons.logout_rounded,
    );
    if (!yakin || !mounted) return;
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
            BlokKerangka(tinggi: 210, radius: 24),
            SizedBox(height: 16),
            BlokKerangka(tinggi: 240, radius: 20),
          ],
        ),
      );
    }
    final rt = s.rt;
    // ListView statis: hanya cahaya kepala & kilau tombol yang beranimasi
    // (AnimatedBuilder kecil di dalam masing-masing), bukan seluruh layar.
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        Muncul(child: _kartuKepala(s, rt)),
            const SizedBox(height: 16),
        Muncul(
          tundaMs: 90,
          child: _kartuKaca(
                radius: 20,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Column(
                    children: [
                      _baris(Icons.badge_rounded, const Color(0xFF38BDF8), 'Peran', 'Warga'),
                      _garis(),
                      _baris(Icons.home_work_rounded, const Color(0xFF60A5FA), 'Wilayah', rt?.label ?? '-'),
                      _garis(),
                      _baris(Icons.house_rounded, const Color(0xFF818CF8), 'Nomor Rumah', s.nomorRumah ?? '-'),
                      _garis(),
                      _baris(Icons.phone_rounded, const Color(0xFF22D3EE), 'Nomor HP', s.nomorHp ?? '-'),
                    ],
                  ),
                ),
              ),
            ),
        const SizedBox(height: 14),
        Muncul(tundaMs: 130, child: _tombolUbah()),
        const SizedBox(height: 12),
        Muncul(tundaMs: 160, child: _tombolKeluar()),
      ],
    );
  }

  /// Kartu kaca biru gelap — bahasa visual yang sama dengan ubin menu
  /// beranda & dock: blur latar, gradien kaca, tepi bercahaya.
  Widget _kartuKaca({required double radius, required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.14),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: const Color(0xFF0B1B33).withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        // Tanpa BackdropFilter: latar di belakangnya gradasi lembut,
        // semburat kaca ini memberi rupa yang sama tanpa biaya blur.
        child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.20),
                  Colors.white.withValues(alpha: 0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 18,
                  right: 18,
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0),
                          Colors.white.withValues(alpha: 0.55),
                          Colors.white.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
                child,
              ],
            ),
        ),
      ),
    );
  }

  Widget _kartuKepala(Pengguna s, Rt? rt) {
    return _kartuKaca(
      radius: 24,
      child: AnimatedBuilder(
        animation: _anim,
        // Isi kepala statis: dibangun sekali, bukan tiap frame.
        child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF7DD3FC), Color(0xFF2563EB), Color(0xFF818CF8)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF38BDF8).withValues(alpha: 0.55),
                          blurRadius: 22,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF172554)),
                      child: s.fotoUrl != null
                          ? ClipOval(
                              child: Image.network(
                                s.fotoUrl!,
                                width: 72,
                                height: 72,
                                cacheWidth: 216,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stack) => _avatarInisial(s),
                              ),
                            )
                          : _avatarInisial(s),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    s.nama,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: 0.2),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    s.email,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 13),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.location_on_rounded, size: 13, color: Color(0xFF7DD3FC)),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            rt == null ? 'Warga' : 'Warga • RT ${rt.nomorRt} / RW ${rt.nomorRw} — ${rt.namaWilayah}',
                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ),
        builder: (context, isi) {
          final fase = _anim.value;
          final kilau = fase < 0.20 ? fase / 0.20 : -1.0;
          final denyut = 0.5 + 0.5 * math.sin(fase * 2 * math.pi);
          return Stack(
            children: [
              // Cahaya lembut di belakang avatar (berdenyut).
              Positioned(
                top: -60,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 190,
                    height: 190,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF38BDF8).withValues(alpha: 0.32 + 0.12 * denyut),
                          const Color(0xFF38BDF8).withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              isi!,
              if (kilau >= 0) _sapuanKilau(kilau),
            ],
          );
        },
      ),
    );
  }

  Widget _sapuanKilau(double kilau) {
    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, batas) {
          final x = -batas.maxWidth * 0.7 + kilau * batas.maxWidth * 2.0;
          return Transform.translate(
            offset: Offset(x, 0),
            child: Transform.rotate(
              angle: -0.42,
              child: Container(
                width: batas.maxWidth * 0.40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0),
                      Colors.white.withValues(alpha: 0.12),
                      Colors.white.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _tombolUbah() {
    return AnimatedScale(
      scale: _tekanUbah ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E3A8A), Color(0xFF2563EB), Color(0xFF38BDF8)],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
          boxShadow: [
            BoxShadow(color: const Color(0xFF2563EB).withValues(alpha: 0.45), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _ubahProfil,
              onTapDown: (_) => setState(() => _tekanUbah = true),
              onTapUp: (_) => setState(() => _tekanUbah = false),
              onTapCancel: () => setState(() => _tekanUbah = false),
              splashColor: Colors.white.withValues(alpha: 0.12),
              highlightColor: Colors.white.withValues(alpha: 0.05),
              child: Stack(
                children: [
                  AnimatedBuilder(
                    animation: _anim,
                    builder: (context, _) {
                      final fase = _anim.value;
                      return fase < 0.20 ? _sapuanKilau(fase / 0.20) : const SizedBox.shrink();
                    },
                  ),
                  const Padding(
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tombolKeluar() {
    return AnimatedScale(
      scale: _tekanKeluar ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFF87171).withValues(alpha: 0.45)),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: _keluar,
            onTapDown: (_) => setState(() => _tekanKeluar = true),
            onTapUp: (_) => setState(() => _tekanKeluar = false),
            onTapCancel: () => setState(() => _tekanKeluar = false),
            splashColor: const Color(0xFFF87171).withValues(alpha: 0.12),
            highlightColor: const Color(0xFFF87171).withValues(alpha: 0.05),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_rounded, color: Color(0xFFFCA5A5), size: 19),
                  SizedBox(width: 8),
                  Text('Keluar dari Akun', style: TextStyle(color: Color(0xFFFCA5A5), fontWeight: FontWeight.w700, fontSize: 14.5)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _garis() => Divider(height: 1, indent: 52, color: Colors.white.withValues(alpha: 0.10));

  Widget _avatarInisial(Pengguna s) => Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text(inisialNama(s.nama), style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800)),
      );

  Widget _baris(IconData ikon, Color cahaya, String label, String nilai) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: 0.24),
                    Colors.white.withValues(alpha: 0.09),
                  ],
                ),
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: Colors.white.withValues(alpha: 0.32)),
                boxShadow: [
                  BoxShadow(
                    color: cahaya.withValues(alpha: 0.38),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(ikon, color: Colors.white, size: 19),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label.toUpperCase(),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.55),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    nilai,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

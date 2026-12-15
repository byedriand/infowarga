import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

/// Layar ubah profil warga: foto profil (pilih dari galeri / hapus),
/// nama, nomor rumah, dan nomor HP. Email bersifat tetap.
/// Bahasa visual selaras profil & beranda: kaca biru gelap profesional.
class EditProfilScreen extends StatefulWidget {
  final Pengguna awal;
  const EditProfilScreen({super.key, required this.awal});

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> with SingleTickerProviderStateMixin {
  late final TextEditingController _nama;
  late final TextEditingController _rumah;
  late final TextEditingController _hp;
  late final TextEditingController _emailTampil;
  Uint8List? _fotoBaru;
  bool _hapusFoto = false;
  bool _memuat = false;
  bool _tekanSimpan = false;
  String? _galat;

  late final AnimationController _anim =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 5200))..repeat();

  @override
  void initState() {
    super.initState();
    _nama = TextEditingController(text: widget.awal.nama);
    _rumah = TextEditingController(text: widget.awal.nomorRumah ?? '');
    _hp = TextEditingController(text: widget.awal.nomorHp ?? '');
    _emailTampil = TextEditingController(text: widget.awal.email);
  }

  @override
  void dispose() {
    _anim.dispose();
    _nama.dispose();
    _rumah.dispose();
    _hp.dispose();
    _emailTampil.dispose();
    super.dispose();
  }

  Future<void> _pilihFoto() async {
    final berkas = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 85, maxWidth: 1024);
    if (berkas == null) return;
    final bytes = await berkas.readAsBytes();
    if (!mounted) return;
    setState(() {
      _fotoBaru = bytes;
      _hapusFoto = false;
    });
  }

  Future<void> _simpan() async {
    if (_nama.text.trim().length < 3) {
      setState(() => _galat = 'Nama lengkap minimal 3 huruf.');
      return;
    }
    setState(() {
      _memuat = true;
      _galat = null;
    });
    try {
      await api.perbaruiProfil(
        nama: _nama.text.trim(),
        nomorRumah: _rumah.text.trim().isEmpty ? null : _rumah.text.trim(),
        nomorHp: _hp.text.trim().isEmpty ? null : _hp.text.trim(),
        fotoBytes: _fotoBaru,
        hapusFoto: _hapusFoto,
      );
      if (!mounted) return;
      await tampilSukses(context, judul: 'Profil Diperbarui!', pesan: 'Perubahan profilmu sudah tersimpan.');
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server. Pastikan server menyala.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  Widget _avatar() {
    const ukuran = 96.0;
    if (_fotoBaru != null) {
      return ClipOval(child: Image.memory(_fotoBaru!, width: ukuran, height: ukuran, fit: BoxFit.cover));
    }
    if (!_hapusFoto && widget.awal.fotoUrl != null) {
      return ClipOval(
        child: Image.network(
          widget.awal.fotoUrl!,
          width: ukuran,
          height: ukuran,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stack) => _avatarInisial(ukuran),
        ),
      );
    }
    return _avatarInisial(ukuran);
  }

  Widget _avatarInisial(double ukuran) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(inisialNama(_nama.text.isEmpty ? widget.awal.nama : _nama.text),
          style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
    );
  }

  Widget _label(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 7, top: 16),
        child: Text(
          teks.toUpperCase(),
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.55),
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
      );

  InputDecoration _dekorasi({String? hint, required IconData ikon, bool aktif = true, bool terkunci = false}) {
    OutlineInputBorder garis(Color warna, [double lebar = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: warna, width: lebar),
        );
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.40), fontSize: 14),
      prefixIcon: Icon(ikon, size: 20, color: const Color(0xFF7DD3FC)),
      suffixIcon: terkunci ? Icon(Icons.lock_rounded, size: 16, color: Colors.white.withValues(alpha: 0.40)) : null,
      filled: true,
      fillColor: Colors.white.withValues(alpha: aktif ? 0.10 : 0.05),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      border: garis(Colors.white.withValues(alpha: 0.25)),
      enabledBorder: garis(Colors.white.withValues(alpha: 0.25)),
      focusedBorder: garis(const Color(0xFF38BDF8).withValues(alpha: 0.85), 1.4),
      disabledBorder: garis(Colors.white.withValues(alpha: 0.16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final adaFoto = _fotoBaru != null || (!_hapusFoto && widget.awal.fotoUrl != null);
    return Scaffold(
      backgroundColor: const Color(0xFF172554),
      body: Stack(
        children: [
          // Latar biru pekat selaras cangkang utama.
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF1E3A8A)],
                  stops: [0, 0.45, 0.78, 1],
                ),
              ),
            ),
          ),
          Positioned(
            top: -70,
            right: -50,
            child: Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF38BDF8).withValues(alpha: 0.28),
                    const Color(0xFF38BDF8).withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -90,
            left: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF818CF8).withValues(alpha: 0.20),
                    const Color(0xFF818CF8).withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _anim,
            builder: (context, _) {
              final fase = _anim.value;
              final kilau = fase < 0.20 ? fase / 0.20 : -1.0;
              final denyut = 0.5 + 0.5 * math.sin(fase * 2 * math.pi);
              return Column(
                children: [
                  SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(14, 8, 20, 0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Material(
                                color: Colors.white.withValues(alpha: 0.12),
                                shape: CircleBorder(
                                  side: BorderSide(color: Colors.white.withValues(alpha: 0.28)),
                                ),
                                child: InkWell(
                                  customBorder: const CircleBorder(),
                                  onTap: () => Navigator.of(context).pop(),
                                  child: const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Ubah Profil',
                                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: 0.2)),
                                    Text('Foto dan data diri warga',
                                        style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 12)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Muncul(
                            child: Stack(
                              clipBehavior: Clip.none,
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
                                        color: const Color(0xFF38BDF8).withValues(alpha: 0.45 + 0.20 * denyut),
                                        blurRadius: 24,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF172554)),
                                    child: _avatar(),
                                  ),
                                ),
                                Positioned(
                                  right: -2,
                                  bottom: -2,
                                  child: Material(
                                    color: Colors.transparent,
                                    shape: const CircleBorder(),
                                    child: InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: _pilihFoto,
                                      child: Container(
                                        padding: const EdgeInsets.all(9),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: const LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [Color(0xFF38BDF8), Color(0xFF2563EB)],
                                          ),
                                          border: Border.all(color: const Color(0xFF172554), width: 2),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFF38BDF8).withValues(alpha: 0.50),
                                              blurRadius: 14,
                                              offset: const Offset(0, 5),
                                            ),
                                          ],
                                        ),
                                        child: const Icon(Icons.camera_alt_rounded, size: 18, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: _pilihFoto,
                            child: const Text('Ganti Foto Profil',
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                          ),
                          if (adaFoto)
                            TextButton(
                              onPressed: () => setState(() {
                                _fotoBaru = null;
                                _hapusFoto = true;
                              }),
                              child: Text('Hapus Foto',
                                  style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.70),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12.5)),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                      child: Muncul(
                        tundaMs: 90,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(18, 2, 18, 20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.white.withValues(alpha: 0.16),
                                Colors.white.withValues(alpha: 0.06),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0B1B33).withValues(alpha: 0.35),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _label('Nama Lengkap'),
                              TextField(
                                controller: _nama,
                                textCapitalization: TextCapitalization.words,
                                cursorColor: const Color(0xFF38BDF8),
                                style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w600),
                                decoration: _dekorasi(hint: 'Nama sesuai KTP', ikon: Icons.person_rounded),
                              ),
                              _label('Email (tidak dapat diubah)'),
                              TextField(
                                controller: _emailTampil,
                                enabled: false,
                                style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.55),
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600),
                                decoration: _dekorasi(ikon: Icons.mail_rounded, aktif: false, terkunci: true),
                              ),
                              _label('Nomor Rumah'),
                              TextField(
                                controller: _rumah,
                                cursorColor: const Color(0xFF38BDF8),
                                style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w600),
                                decoration: _dekorasi(hint: 'Mis. Blok F15 No. 23', ikon: Icons.house_rounded),
                              ),
                              _label('Nomor HP'),
                              TextField(
                                controller: _hp,
                                keyboardType: TextInputType.phone,
                                cursorColor: const Color(0xFF38BDF8),
                                style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w600),
                                decoration: _dekorasi(hint: '08xxxxxxxxxx', ikon: Icons.phone_rounded),
                              ),
                              if (_galat != null)
                                Container(
                                  margin: const EdgeInsets.only(top: 16),
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF87171).withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: const Color(0xFFF87171).withValues(alpha: 0.45)),
                                  ),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Icon(Icons.error_rounded, size: 18, color: Color(0xFFFCA5A5)),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(_galat!,
                                            style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 13, height: 1.4)),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                    child: SafeArea(
                      top: false,
                      child: Muncul(
                        tundaMs: 140,
                        child: AnimatedScale(
                          scale: _tekanSimpan ? 0.97 : 1.0,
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
                                BoxShadow(
                                    color: const Color(0xFF2563EB).withValues(alpha: 0.45),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8)),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: _memuat ? null : _simpan,
                                  onTapDown: (_) => setState(() => _tekanSimpan = true),
                                  onTapUp: (_) => setState(() => _tekanSimpan = false),
                                  onTapCancel: () => setState(() => _tekanSimpan = false),
                                  splashColor: Colors.white.withValues(alpha: 0.12),
                                  highlightColor: Colors.white.withValues(alpha: 0.05),
                                  child: Stack(
                                    children: [
                                      if (kilau >= 0)
                                        Positioned.fill(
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
                                        ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            if (_memuat)
                                              const SizedBox(
                                                width: 18,
                                                height: 18,
                                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.2),
                                              )
                                            else
                                              const Icon(Icons.save_rounded, color: Colors.white, size: 19),
                                            const SizedBox(width: 8),
                                            Text(
                                              _memuat ? 'Menyimpan...' : 'Simpan Perubahan',
                                              style: const TextStyle(
                                                  color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14.5),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

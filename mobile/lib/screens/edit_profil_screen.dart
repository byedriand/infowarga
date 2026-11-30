import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

/// Layar ubah profil warga: foto profil (pilih dari galeri / hapus),
/// nama, nomor rumah, dan nomor HP. Email bersifat tetap.
class EditProfilScreen extends StatefulWidget {
  final Pengguna awal;
  const EditProfilScreen({super.key, required this.awal});

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> {
  late final TextEditingController _nama;
  late final TextEditingController _rumah;
  late final TextEditingController _hp;
  late final TextEditingController _emailTampil;
  Uint8List? _fotoBaru;
  bool _hapusFoto = false;
  bool _memuat = false;
  String? _galat;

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
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(inisialNama(_nama.text.isEmpty ? widget.awal.nama : _nama.text),
          style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
    );
  }

  Widget _label(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 7, top: 16),
        child: Text(teks, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: kTinta)),
      );

  @override
  Widget build(BuildContext context) {
    final adaFoto = _fotoBaru != null || (!_hapusFoto && widget.awal.fotoUrl != null);
    return Scaffold(
      backgroundColor: kLatar,
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: gradBiru,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 20, 22),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                          style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                        ),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Ubah Profil', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                              Text('Foto dan data diri warga', style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Muncul(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(3.5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 2),
                            ),
                            child: _avatar(),
                          ),
                          Positioned(
                            right: -2,
                            bottom: -2,
                            child: Material(
                              color: Colors.white,
                              shape: const CircleBorder(),
                              elevation: 4,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: _pilihFoto,
                                child: const Padding(
                                  padding: EdgeInsets.all(9),
                                  child: Icon(Icons.camera_alt_rounded, size: 18, color: kBiru),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: _pilihFoto,
                      child: const Text('Ganti Foto Profil', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                    ),
                    if (adaFoto)
                      TextButton(
                        onPressed: () => setState(() {
                          _fotoBaru = null;
                          _hapusFoto = true;
                        }),
                        child: Text('Hapus Foto', style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontWeight: FontWeight.w600, fontSize: 12.5)),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _label('Nama Lengkap'),
                  TextField(
                    controller: _nama,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(hintText: 'Nama sesuai KTP', prefixIcon: Icon(Icons.person_rounded, size: 20)),
                  ),
                  _label('Email (tidak dapat diubah)'),
                  TextField(
                    controller: _emailTampil,
                    enabled: false,
                    decoration: const InputDecoration(prefixIcon: Icon(Icons.mail_rounded, size: 20)),
                  ),
                  _label('Nomor Rumah'),
                  TextField(
                    controller: _rumah,
                    decoration: const InputDecoration(hintText: 'Mis. Blok F15 No. 23', prefixIcon: Icon(Icons.house_rounded, size: 20)),
                  ),
                  _label('Nomor HP'),
                  TextField(
                    controller: _hp,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(hintText: '08xxxxxxxxxx', prefixIcon: Icon(Icons.phone_rounded, size: 20)),
                  ),
                  if (_galat != null)
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFFECACA)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.error_rounded, size: 18, color: Color(0xFFDC2626)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13, height: 1.4))),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, -6))],
            ),
            child: SafeArea(
              top: false,
              child: TombolGradien(label: 'Simpan Perubahan', ikon: Icons.save_rounded, memuat: _memuat, onTekan: _memuat ? null : _simpan),
            ),
          ),
        ],
      ),
    );
  }
}

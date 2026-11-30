import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';
import '../tema.dart';

class AspirasiFormScreen extends StatefulWidget {
  const AspirasiFormScreen({super.key});
  @override
  State<AspirasiFormScreen> createState() => _AspirasiFormScreenState();
}

class _AspirasiFormScreenState extends State<AspirasiFormScreen> {
  String _kategori = 'saran';
  final _judul = TextEditingController();
  final _isi = TextEditingController();
  bool _memuat = false;
  String? _galat;
  Uint8List? _fotoBytes;

  Future<void> _pilihFoto() async {
    final berkas = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 85, maxWidth: 1024);
    if (berkas == null) return;
    final bytes = await berkas.readAsBytes();
    if (!mounted) return;
    setState(() => _fotoBytes = bytes);
  }

  @override
  void initState() {
    super.initState();
    _isi.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _judul.dispose();
    _isi.dispose();
    super.dispose();
  }

  Future<void> _kirim() async {
    if (_judul.text.trim().isEmpty || _isi.text.trim().isEmpty) {
      setState(() => _galat = 'Judul dan isi aspirasi wajib diisi.');
      return;
    }
    final yakin = await konfirmasiAksi(
      context,
      judul: 'Kirim aspirasi ini?',
      pesan: 'Aspirasi akan terkirim ke Pak RT. Isinya hanya dapat dilihat oleh kamu dan Pak RT.',
      teksSetuju: 'Ya, Kirim',
      ikon: Icons.send_rounded,
    );
    if (!yakin || !mounted) return;
    setState(() { _memuat = true; _galat = null; });
    try {
      await api.kirimAspirasi(_kategori, _judul.text.trim(), _isi.text.trim(), fotoBytes: _fotoBytes);
      if (!mounted) return;
      await tampilSukses(context, judul: 'Aspirasi Terkirim!', pesan: 'Pak RT akan menindaklanjuti aspirasimu. Pantau perjalanannya di tab Aspirasi.');
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  Widget _label(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 8, top: 18),
        child: Text(teks, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: kTinta)),
      );

  Widget _pilihanKategori(String nilai, String label, IconData ikon, Gradient gradien) {
    final aktif = _kategori == nilai;
    final warna = gradien.colors.first;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _kategori = nilai),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: aktif ? warna.withValues(alpha: 0.08) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: aktif ? warna : kGaris, width: aktif ? 1.8 : 1.2),
            boxShadow: aktif
                ? [BoxShadow(color: warna.withValues(alpha: 0.22), blurRadius: 12, offset: const Offset(0, 5))]
                : null,
          ),
          child: Column(
            children: [
              UbinIkon(ikon: ikon, gradien: gradien, ukuran: 40, ikonUkuran: 19),
              const SizedBox(height: 7),
              Text(label, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5, color: aktif ? warna : kAbu)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: gradBiru,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -40,
                  right: -26,
                  child: Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.09)),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 18, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                              style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                            ),
                            const SizedBox(width: 4),
                            const Text('Buat Aspirasi Baru', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            'Sampaikan saran, keluhan, atau laporanmu langsung ke Pak RT.',
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(14)),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lock_rounded, size: 17, color: kBiru),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Isi aspirasi hanya dapat dilihat oleh Pak RT. Sekretaris RT dan warga lain tidak bisa mengaksesnya.',
                            style: TextStyle(fontSize: 12.5, color: kBiruGelap, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _label('Kategori Aspirasi'),
                  Row(
                    children: [
                      _pilihanKategori('saran', 'Saran', Icons.lightbulb_rounded, gradBiru),
                      const SizedBox(width: 10),
                      _pilihanKategori('keluhan', 'Keluhan', Icons.sentiment_dissatisfied_rounded, gradMerahMuda),
                      const SizedBox(width: 10),
                      _pilihanKategori('laporan', 'Laporan', Icons.campaign_rounded, gradOranye),
                    ],
                  ),
                  _label('Judul Aspirasi'),
                  TextField(
                    controller: _judul,
                    decoration: const InputDecoration(
                      hintText: 'Contoh: Perbaikan Lampu Jalan Gang 3',
                      prefixIcon: Icon(Icons.title_rounded, size: 20),
                    ),
                  ),
                  _label('Detail / Isi Aspirasi'),
                  TextField(
                    controller: _isi,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      hintText: 'Jelaskan secara singkat detail masalah atau usulan anda...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text('${_isi.text.length} karakter', style: const TextStyle(color: kAbu, fontSize: 11.5)),
                    ),
                  ),
                  _label('Foto Lampiran (opsional)'),
                  if (_fotoBytes == null)
                    InkWell(
                      onTap: _pilihFoto,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: kGaris),
                        ),
                        child: const Column(
                          children: [
                            Icon(Icons.add_photo_alternate_rounded, size: 30, color: kBiru),
                            SizedBox(height: 7),
                            Text('Tambah Foto', style: TextStyle(fontWeight: FontWeight.w700, color: kTinta, fontSize: 13.5)),
                            SizedBox(height: 2),
                            Text('Foto lokasi / kejadian membantu Pak RT memahami laporanmu', style: TextStyle(color: kAbu, fontSize: 11.5)),
                          ],
                        ),
                      ),
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.memory(_fotoBytes!, width: double.infinity, height: 170, fit: BoxFit.cover),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            TextButton.icon(
                              onPressed: _pilihFoto,
                              icon: const Icon(Icons.refresh_rounded, size: 17),
                              label: const Text('Ganti Foto'),
                            ),
                            TextButton.icon(
                              onPressed: () => setState(() => _fotoBytes = null),
                              icon: const Icon(Icons.delete_outline_rounded, size: 17, color: Color(0xFFDC2626)),
                              label: const Text('Hapus', style: TextStyle(color: Color(0xFFDC2626))),
                            ),
                          ],
                        ),
                      ],
                    ),
                  if (_galat != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        padding: const EdgeInsets.all(12),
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
                    ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: _memuat ? null : () => Navigator.of(context).pop(false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          side: const BorderSide(color: kGaris),
                        ),
                        child: const Text('Batal', style: TextStyle(fontWeight: FontWeight.w700, color: kAbu)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TombolGradien(
                          label: 'Kirim Aspirasi',
                          ikon: Icons.send_rounded,
                          memuat: _memuat,
                          onTekan: _memuat ? null : _kirim,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

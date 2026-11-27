import 'package:flutter/material.dart';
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

  Future<void> _kirim() async {
    setState(() { _memuat = true; _galat = null; });
    try {
      await api.kirimAspirasi(_kategori, _judul.text.trim(), _isi.text.trim());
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
        padding: const EdgeInsets.only(bottom: 7),
        child: Text(teks, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: kTinta)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Aspirasi Baru', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: kBiru,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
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
            const SizedBox(height: 20),
            _label('Kategori Aspirasi'),
            DropdownButtonFormField<String>(
              value: _kategori,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.category_rounded, size: 20)),
              items: const [
                DropdownMenuItem(value: 'saran', child: Text('Saran')),
                DropdownMenuItem(value: 'keluhan', child: Text('Keluhan')),
                DropdownMenuItem(value: 'laporan', child: Text('Laporan')),
              ],
              onChanged: (v) => setState(() => _kategori = v ?? 'saran'),
            ),
            const SizedBox(height: 16),
            _label('Judul Aspirasi'),
            TextField(
              controller: _judul,
              decoration: const InputDecoration(
                hintText: 'Contoh: Perbaikan Lampu Jalan Gang 3',
                prefixIcon: Icon(Icons.title_rounded, size: 20),
              ),
            ),
            const SizedBox(height: 16),
            _label('Detail / Isi Aspirasi'),
            TextField(
              controller: _isi,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: 'Jelaskan secara singkat detail masalah atau usulan anda...',
                alignLabelWithHint: true,
              ),
            ),
            if (_galat != null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12)),
                  child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13)),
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
    );
  }
}

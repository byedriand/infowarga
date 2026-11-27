import 'package:flutter/material.dart';
import '../services/api_service.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kirim Aspirasi'), backgroundColor: const Color(0xFF1D4ED8), foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Isi aspirasi hanya dapat dilihat oleh Pak RT.', style: TextStyle(color: Colors.black54, fontSize: 13)),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _kategori,
              decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'saran', child: Text('Saran')),
                DropdownMenuItem(value: 'keluhan', child: Text('Keluhan')),
                DropdownMenuItem(value: 'laporan', child: Text('Laporan')),
              ],
              onChanged: (v) => setState(() => _kategori = v ?? 'saran'),
            ),
            const SizedBox(height: 16),
            TextField(controller: _judul, decoration: const InputDecoration(labelText: 'Judul aspirasi', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _isi, maxLines: 6, decoration: const InputDecoration(labelText: 'Isi aspirasi', border: OutlineInputBorder(), alignLabelWithHint: true)),
            if (_galat != null)
              Padding(padding: const EdgeInsets.only(top: 12), child: Text(_galat!, style: const TextStyle(color: Colors.red))),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _memuat ? null : _kirim,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: _memuat ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Kirim ke Pak RT'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

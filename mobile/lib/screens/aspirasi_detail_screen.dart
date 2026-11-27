import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

class AspirasiDetailScreen extends StatefulWidget {
  final int id;
  const AspirasiDetailScreen({super.key, required this.id});
  @override
  State<AspirasiDetailScreen> createState() => _AspirasiDetailScreenState();
}

class _AspirasiDetailScreenState extends State<AspirasiDetailScreen> {
  Aspirasi? _a;
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    api.detailAspirasi(widget.id).then((v) {
      if (mounted) setState(() { _a = v; _memuat = false; });
    }).catchError((_) {
      if (mounted) setState(() => _memuat = false);
    });
  }

  String _tgl(DateTime t) => DateFormat('d MMM y • HH:mm', 'id_ID').format(t);

  @override
  Widget build(BuildContext context) {
    final a = _a;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aspirasi', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: kBiru,
        foregroundColor: Colors.white,
      ),
      body: _memuat
          ? const Center(child: CircularProgressIndicator())
          : a == null
              ? const Center(child: Text('Aspirasi tidak ditemukan.'))
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(17),
                      decoration: kartuPutih(radius: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              PilKategori(teks: a.kategori, warna: warnaKategoriAspirasi(a.kategori)),
                              const Spacer(),
                              PilStatus(status: a.status, label: a.label),
                            ],
                          ),
                          const SizedBox(height: 11),
                          Text(a.judul, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: kTinta)),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              const Icon(Icons.schedule_rounded, size: 14, color: kAbu),
                              const SizedBox(width: 4),
                              Text('Dikirim ${_tgl(a.dibuat)}', style: const TextStyle(color: kAbu, fontSize: 12.5)),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(a.isi, style: const TextStyle(fontSize: 14.5, height: 1.55, color: Color(0xFF1E293B))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text('Status Laporan Anda', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: kTinta)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.fromLTRB(17, 17, 17, 7),
                      decoration: kartuPutih(radius: 20),
                      child: Column(
                        children: _bangunLinimasa(a),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(14)),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.lock_rounded, size: 16, color: kBiru),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Isi aspirasi ini hanya dapat dilihat oleh kamu dan Pak RT.',
                              style: TextStyle(fontSize: 12.5, color: kBiruGelap),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }

  List<Widget> _bangunLinimasa(Aspirasi a) {
    final kunci = Aspirasi.labelStatus.keys.toList();
    final idxKini = kunci.indexOf(a.status);
    final hasil = <Widget>[];
    for (var i = 0; i < kunci.length; i++) {
      final status = kunci[i];
      final selesaiSemua = a.status == 'selesai';
      final tercapai = i < idxKini || (selesaiSemua && i == idxKini);
      final saatIni = i == idxKini && !selesaiSemua;
      final riwayat = a.riwayat.where((r) => r.status == status).toList();
      final r = riwayat.isEmpty ? null : riwayat.last;
      hasil.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: tercapai
                        ? const Color(0xFF16A34A)
                        : saatIni
                            ? const Color(0xFFF59E0B)
                            : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: tercapai
                          ? const Color(0xFF16A34A)
                          : saatIni
                              ? const Color(0xFFF59E0B)
                              : const Color(0xFFCBD5E1),
                      width: 2,
                    ),
                    boxShadow: saatIni
                        ? [BoxShadow(color: const Color(0xFFF59E0B).withValues(alpha: 0.35), blurRadius: 0, spreadRadius: 4)]
                        : null,
                  ),
                  child: Icon(
                    tercapai ? Icons.check_rounded : saatIni ? Icons.hourglass_top_rounded : Icons.circle,
                    size: tercapai || saatIni ? 15 : 8,
                    color: tercapai || saatIni ? Colors.white : const Color(0xFFCBD5E1),
                  ),
                ),
                if (i < kunci.length - 1)
                  Container(
                    width: 2,
                    height: 30,
                    margin: const EdgeInsets.symmetric(vertical: 3),
                    color: i < idxKini ? const Color(0xFF16A34A) : kGaris,
                  ),
              ],
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: i < kunci.length - 1 ? 14 : 10, top: 3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Aspirasi.labelStatus[status]!,
                      style: TextStyle(
                        fontWeight: tercapai || saatIni ? FontWeight.w800 : FontWeight.w500,
                        color: tercapai || saatIni ? kTinta : kAbu,
                        fontSize: 14.5,
                      ),
                    ),
                    if (saatIni)
                      const Text('Status saat ini', style: TextStyle(color: Color(0xFFD97706), fontSize: 12, fontWeight: FontWeight.w700)),
                    if (r != null)
                      Text(
                        [_tgl(r.waktu), if (r.catatan != null && r.catatan!.isNotEmpty) r.catatan!].join(' — '),
                        style: const TextStyle(color: kAbu, fontSize: 12),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
    return hasil;
  }
}

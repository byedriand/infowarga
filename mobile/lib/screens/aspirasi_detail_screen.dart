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
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                              style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                            ),
                            const SizedBox(width: 4),
                            const Text('Detail Aspirasi', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                          ],
                        ),
                        if (a != null) ...[
                          const SizedBox(height: 14),
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                                      child: Text(
                                        a.kategori.toUpperCase(),
                                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: warnaKategoriAspirasi(a.kategori)),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.18),
                                        borderRadius: BorderRadius.circular(999),
                                        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                                      ),
                                      child: Text(a.label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(a.judul, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, height: 1.25)),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(Icons.schedule_rounded, size: 14, color: Colors.white.withValues(alpha: 0.8)),
                                    const SizedBox(width: 4),
                                    Text('Dikirim ${_tgl(a.dibuat)}', style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12.5)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _memuat
                ? const Padding(
                    padding: EdgeInsets.fromLTRB(16, 18, 16, 0),
                    child: Column(
                      children: [
                        BlokKerangka(tinggi: 110, radius: 20),
                        SizedBox(height: 14),
                        BlokKerangka(tinggi: 240, radius: 20),
                      ],
                    ),
                  )
                : a == null
                    ? const Center(child: Text('Aspirasi tidak ditemukan.'))
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                        children: [
                          Muncul(
                            child: Container(
                              padding: const EdgeInsets.all(17),
                              decoration: kartuPutih(radius: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      UbinIkon(ikon: Icons.description_rounded, gradien: gradLangit, ukuran: 36, ikonUkuran: 18),
                                      SizedBox(width: 10),
                                      Text('Isi Aspirasi', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: kTinta)),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(a.isi, style: const TextStyle(fontSize: 14.5, height: 1.55, color: Color(0xFF1E293B))),
                                  if (a.gambarUrl != null && a.lampiranGambar) ...[
                                    const SizedBox(height: 13),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: Image.network(
                                        a.gambarUrl!,
                                        width: double.infinity,
                                        height: 180,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stack) => const SizedBox.shrink(),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    const Text('Foto lampiranmu', style: TextStyle(color: kAbu, fontSize: 11.5)),
                                  ],
                                  if (a.gambarUrl != null && !a.lampiranGambar) ...[
                                    const SizedBox(height: 13),
                                    ChipLampiran(url: a.gambarUrl!, nama: a.namaLampiran ?? 'Lampiran dokumen', keterangan: 'Lampiranmu — ketuk untuk membuka'),
                                  ],
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Text('Status Laporan Anda', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: kTinta)),
                          const SizedBox(height: 4),
                          const Text('Pantau perjalanan aspirasimu dari diterima sampai selesai.',
                              style: TextStyle(color: kAbu, fontSize: 12.5)),
                          const SizedBox(height: 10),
                          Muncul(
                            tundaMs: 110,
                            child: Container(
                              padding: const EdgeInsets.fromLTRB(17, 17, 17, 7),
                              decoration: kartuPutih(radius: 20),
                              child: Column(
                                children: _bangunLinimasa(a),
                              ),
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
                    gradient: tercapai ? gradHijau : null,
                    color: tercapai
                        ? null
                        : saatIni
                            ? const Color(0xFFF59E0B)
                            : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: tercapai
                          ? const Color(0xFF059669)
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
                    decoration: BoxDecoration(
                      gradient: i < idxKini ? gradHijau : null,
                      color: i < idxKini ? null : kGaris,
                      borderRadius: BorderRadius.circular(99),
                    ),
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
                    if (r?.gambarUrl != null && r!.lampiranGambar) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          r!.gambarUrl!,
                          width: double.infinity,
                          height: 140,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stack) => const SizedBox.shrink(),
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text('Foto bukti dari Pak RT', style: TextStyle(color: kAbu, fontSize: 11)),
                    ],
                    if (r?.gambarUrl != null && !r!.lampiranGambar) ...[
                      const SizedBox(height: 8),
                      ChipLampiran(url: r!.gambarUrl!, nama: r!.namaLampiran ?? 'Lampiran bukti', keterangan: 'Lampiran bukti dari Pak RT — ketuk untuk membuka'),
                    ],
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

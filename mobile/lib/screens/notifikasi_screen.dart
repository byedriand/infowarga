import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});
  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  List<NotifikasiItem> _list = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final v = await api.notifikasi();
      if (mounted) setState(() { _list = v; _memuat = false; });
    } catch (_) {
      if (mounted) setState(() => _memuat = false);
    }
  }

  (IconData, Color) _gaya(String jenis) => switch (jenis) {
        'berita_penting' => (Icons.newspaper_rounded, const Color(0xFFD97706)),
        'status_aspirasi' => (Icons.forum_rounded, const Color(0xFF059669)),
        'pengumuman' => (Icons.campaign_rounded, kBiru),
        _ => (Icons.notifications_rounded, kBiru),
      };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notifikasi', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kTinta)),
              SizedBox(height: 2),
              Text('Pengumuman baru, berita penting & perubahan status aspirasimu.', style: TextStyle(color: kAbu, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _muat,
            child: _memuat
                ? const Center(child: CircularProgressIndicator())
                : _list.isEmpty
                    ? ListView(
                        children: const [
                          SizedBox(height: 120),
                          Center(child: Text('Belum ada notifikasi.', style: TextStyle(color: kAbu))),
                        ],
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                        itemCount: _list.length,
                        itemBuilder: (_, i) {
                          final n = _list[i];
                          final (ikon, warna) = _gaya(n.jenis);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Material(
                              color: n.sudahDibaca ? Colors.white : const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(18),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(18),
                                onTap: () async {
                                  if (!n.sudahDibaca) {
                                    await api.bacaNotifikasi(n.idPenerima);
                                    _muat();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: kartuPutih(radius: 18),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(color: warna.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(13)),
                                        child: Icon(ikon, color: warna, size: 20),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              n.judul,
                                              style: TextStyle(fontWeight: n.sudahDibaca ? FontWeight.w600 : FontWeight.w800, color: kTinta),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(n.pesan, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.35)),
                                            const SizedBox(height: 3),
                                            Text(DateFormat('d MMM y • HH:mm', 'id_ID').format(n.waktu), style: const TextStyle(color: kAbu, fontSize: 11.5)),
                                          ],
                                        ),
                                      ),
                                      if (!n.sudahDibaca)
                                        Container(
                                          margin: const EdgeInsets.only(top: 5),
                                          width: 9,
                                          height: 9,
                                          decoration: const BoxDecoration(color: kBiru, shape: BoxShape.circle),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ),
      ],
    );
  }
}

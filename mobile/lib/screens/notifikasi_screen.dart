import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';

class NotifikasiScreen extends StatefulWidget {
  final ValueChanged<int> keTab;
  const NotifikasiScreen({super.key, required this.keTab});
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

  int get _belumDibaca => _list.where((n) => !n.sudahDibaca).length;

  Future<void> _tandaiSemua() async {
    await api.bacaSemuaNotifikasi();
    _muat();
  }

  Future<void> _hapusSatu(NotifikasiItem n) async {
    setState(() => _list.removeWhere((e) => e.idPenerima == n.idPenerima));
    try {
      await api.hapusNotifikasi(n.idPenerima);
    } catch (_) {
      _muat();
    }
  }

  Future<void> _bersihkan() async {
    final yakin = await konfirmasiAksi(
      context,
      judul: 'Bersihkan semua notifikasi?',
      pesan: 'Seluruh notifikasi di daftar ini akan dihapus. Pengumuman, berita, dan aspirasimu sendiri tidak ikut terhapus.',
      teksSetuju: 'Ya, Bersihkan',
      bahaya: true,
      ikon: Icons.delete_sweep_rounded,
    );
    if (!yakin || !mounted) return;
    await api.hapusSemuaNotifikasi();
    if (mounted) setState(() => _list = []);
  }

  (IconData, Gradient) _gaya(String jenis) => switch (jenis) {
        'berita_penting' => (Icons.newspaper_rounded, gradBerita),
        'status_aspirasi' => (Icons.forum_rounded, gradAspirasi),
        'pengumuman' => (Icons.campaign_rounded, gradBiru),
        _ => (Icons.notifications_rounded, gradNotifikasi),
      };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Muncul(
            child: KepalaLayar(
              ikon: Icons.notifications_rounded,
              gradien: gradNotifikasi,
              judul: 'Notifikasi',
              sub: 'Pengumuman baru, berita penting & perubahan status aspirasimu.',
              chip: !_memuat && _belumDibaca > 0 ? '$_belumDibaca baru' : null,
            ),
          ),
        ),
        if (!_memuat && _list.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 8, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (_belumDibaca > 0)
                  TextButton.icon(
                    onPressed: _tandaiSemua,
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    icon: const Icon(Icons.done_all_rounded, size: 16),
                    label: const Text('Tandai Semua Dibaca', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
                  ),
                TextButton.icon(
                  onPressed: _bersihkan,
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFFFCA5A5)),
                  icon: const Icon(Icons.delete_sweep_rounded, size: 16),
                  label: const Text('Bersihkan', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _muat,
            child: _memuat
                ? const KerangkaDaftar()
                : _list.isEmpty
                    ? const KeadaanKosong(
                        gelap: true,
                        ikon: Icons.notifications_rounded,
                        gradien: gradNotifikasi,
                        judul: 'Belum Ada Notifikasi',
                        pesan: 'Notifikasi pengumuman baru, berita penting, dan perubahan status aspirasimu akan muncul di sini.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                        itemCount: _list.length,
                        itemBuilder: (_, i) {
                          final n = _list[i];
                          final (ikon, gradien) = _gaya(n.jenis);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Dismissible(
                              key: ValueKey(n.idPenerima),
                              direction: DismissDirection.endToStart,
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 18),
                                decoration: BoxDecoration(color: const Color(0xFFDC2626), borderRadius: BorderRadius.circular(18)),
                                child: const Icon(Icons.delete_rounded, color: Colors.white),
                              ),
                              onDismissed: (_) => _hapusSatu(n),
                              child: Muncul(
                              tundaMs: (i * 60).clamp(0, 360),
                              child: Material(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(18),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(18),
                                  onTap: () async {
                                    if (!n.sudahDibaca) {
                                      await api.bacaNotifikasi(n.idPenerima);
                                      _muat();
                                    }
                                    final tujuan = switch (n.jenis) {
                                      'pengumuman' => 1,
                                      'berita_penting' => 2,
                                      'status_aspirasi' => 3,
                                      _ => null,
                                    };
                                    if (tujuan != null) widget.keTab(tujuan);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(14),
                                    decoration: kartuKaca(radius: 18, sorot: !n.sudahDibaca),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        UbinIkon(ikon: ikon, gradien: gradien, ukuran: 46, ikonUkuran: 21),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                n.judul,
                                                style: TextStyle(
                                                  fontWeight: n.sudahDibaca ? FontWeight.w600 : FontWeight.w800,
                                                  color: Colors.white.withValues(alpha: n.sudahDibaca ? 0.88 : 1),
                                                  fontSize: 14,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                n.pesan,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 13, height: 1.35),
                                              ),
                                              const SizedBox(height: 5),
                                              Row(
                                                children: [
                                                  const Icon(Icons.schedule_rounded, size: 12.5, color: Color(0xFF7DD3FC)),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    DateFormat('d MMM y • HH:mm', 'id_ID').format(n.waktu),
                                                    style: TextStyle(color: Colors.white.withValues(alpha: 0.60), fontSize: 11.5),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (!n.sudahDibaca)
                                          Container(
                                            margin: const EdgeInsets.only(top: 5),
                                            width: 9,
                                            height: 9,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFF4D4D),
                                              shape: BoxShape.circle,
                                              boxShadow: [
                                                BoxShadow(color: const Color(0xFFFF4D4D).withValues(alpha: 0.60), blurRadius: 8),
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
                          );
                        },
                      ),
          ),
        ),
      ],
    );
  }
}

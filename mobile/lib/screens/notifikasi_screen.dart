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
    final yakin = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Bersihkan semua notifikasi?'),
        content: const Text('Seluruh notifikasi di daftar ini akan dihapus. Pengumuman, berita, dan aspirasimu sendiri tidak ikut terhapus.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Bersihkan', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (yakin != true) return;
    await api.hapusSemuaNotifikasi();
    if (mounted) setState(() => _list = []);
  }

  (IconData, Gradient) _gaya(String jenis) => switch (jenis) {
        'berita_penting' => (Icons.newspaper_rounded, gradOranye),
        'status_aspirasi' => (Icons.forum_rounded, gradHijau),
        'pengumuman' => (Icons.campaign_rounded, gradBiru),
        _ => (Icons.notifications_rounded, gradUngu),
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
              gradien: gradUngu,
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
                    icon: const Icon(Icons.done_all_rounded, size: 16),
                    label: const Text('Tandai Semua Dibaca', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
                  ),
                TextButton.icon(
                  onPressed: _bersihkan,
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFFDC2626)),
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
                        ikon: Icons.notifications_rounded,
                        gradien: gradUngu,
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
                                color: n.sudahDibaca ? Colors.white : const Color(0xFFEFF6FF),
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
                                    decoration: kartuPutih(radius: 18),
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
                                                style: TextStyle(fontWeight: n.sudahDibaca ? FontWeight.w600 : FontWeight.w800, color: kTinta),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(n.pesan, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.35)),
                                              const SizedBox(height: 4),
                                              Row(
                                                children: [
                                                  const Icon(Icons.schedule_rounded, size: 12.5, color: kAbu),
                                                  const SizedBox(width: 4),
                                                  Text(DateFormat('d MMM y • HH:mm', 'id_ID').format(n.waktu), style: const TextStyle(color: kAbu, fontSize: 11.5)),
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
                                            decoration: const BoxDecoration(color: kBiru, shape: BoxShape.circle),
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

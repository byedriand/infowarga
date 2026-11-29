import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'aspirasi_form_screen.dart';
import 'aspirasi_detail_screen.dart';

class AspirasiScreen extends StatefulWidget {
  const AspirasiScreen({super.key});
  @override
  State<AspirasiScreen> createState() => _AspirasiScreenState();
}

class _AspirasiScreenState extends State<AspirasiScreen> {
  List<Aspirasi> _list = [];
  bool _memuat = true;
  String _filter = 'semua';

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final v = await api.aspirasiSaya();
      if (mounted) setState(() { _list = v; _memuat = false; });
    } catch (_) {
      if (mounted) setState(() => _memuat = false);
    }
  }

  List<Aspirasi> get _tampil => switch (_filter) {
        'berlangsung' => _list.where((a) => a.status != 'selesai').toList(),
        'selesai' => _list.where((a) => a.status == 'selesai').toList(),
        _ => _list,
      };

  int get _nBerlangsung => _list.where((a) => a.status != 'selesai').length;
  int get _nSelesai => _list.where((a) => a.status == 'selesai').length;

  Future<void> _baru() async {
    final terkirim = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const AspirasiFormScreen()));
    if (terkirim == true) _muat();
  }

  @override
  Widget build(BuildContext context) {
    final tampil = _tampil;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Aspirasi Warga', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kTinta)),
                    SizedBox(height: 2),
                    Text('Sampaikan masukan & aduan RT/RW ke Pak RT.', style: TextStyle(color: kAbu, fontSize: 13)),
                  ],
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: gradBiru,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [BoxShadow(color: kBiru.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: FilledButton.icon(
                  onPressed: _baru,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 17),
                  label: const Text('Aspirasi Baru', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _KartuRingkasan(
                  ikon: Icons.hourglass_top_rounded,
                  gradien: gradOranye,
                  angka: '$_nBerlangsung',
                  label: 'Sedang Diproses',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _KartuRingkasan(
                  ikon: Icons.check_circle_rounded,
                  gradien: gradHijau,
                  angka: '$_nSelesai',
                  label: 'Sudah Selesai',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _ChipFilter(label: 'Semua (${_list.length})', aktif: _filter == 'semua', onTekan: () => setState(() => _filter = 'semua')),
              const SizedBox(width: 8),
              _ChipFilter(label: 'Diproses ($_nBerlangsung)', aktif: _filter == 'berlangsung', onTekan: () => setState(() => _filter = 'berlangsung')),
              const SizedBox(width: 8),
              _ChipFilter(label: 'Selesai ($_nSelesai)', aktif: _filter == 'selesai', onTekan: () => setState(() => _filter = 'selesai')),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _muat,
            child: _memuat
                ? const KerangkaDaftar()
                : tampil.isEmpty
                    ? KeadaanKosong(
                        ikon: Icons.forum_rounded,
                        gradien: gradHijau,
                        judul: 'Belum Ada Aspirasi',
                        pesan: 'Sampaikan saran, keluhan, atau laporanmu ke Pak RT — statusnya bisa kamu pantau tahap demi tahap di sini.',
                        aksiLabel: 'Buat Aspirasi',
                        onAksi: _baru,
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                        itemCount: tampil.length,
                        itemBuilder: (_, i) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Muncul(
                            tundaMs: (i * 60).clamp(0, 360),
                            child: _KartuAspirasi(a: tampil[i]),
                          ),
                        ),
                      ),
          ),
        ),
      ],
    );
  }
}

class _KartuRingkasan extends StatelessWidget {
  final IconData ikon;
  final Gradient gradien;
  final String angka;
  final String label;
  const _KartuRingkasan({required this.ikon, required this.gradien, required this.angka, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: kartuPutih(radius: 16),
      child: Row(
        children: [
          UbinIkon(ikon: ikon, gradien: gradien, ukuran: 38, ikonUkuran: 18),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(angka, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kTinta)),
              Text(label, style: const TextStyle(fontSize: 11, color: kAbu), maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChipFilter extends StatelessWidget {
  final String label;
  final bool aktif;
  final VoidCallback onTekan;
  const _ChipFilter({required this.label, required this.aktif, required this.onTekan});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: aktif ? kBiru : Colors.white,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTekan,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: aktif ? kBiru : kGaris),
            boxShadow: aktif
                ? [BoxShadow(color: kBiru.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 3))]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: aktif ? Colors.white : kAbu),
          ),
        ),
      ),
    );
  }
}

class _KartuAspirasi extends StatelessWidget {
  final Aspirasi a;
  const _KartuAspirasi({required this.a});

  @override
  Widget build(BuildContext context) {
    final kunci = Aspirasi.labelStatus.keys.toList();
    final tahap = kunci.indexOf(a.status) + 1;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => AspirasiDetailScreen(id: a.id)),
        ),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: kartuPutih(radius: 18),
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
              const SizedBox(height: 9),
              Text(a.judul, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: kTinta)),
              const SizedBox(height: 3),
              Text(a.isi, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), fontSize: 13, height: 1.35)),
              const SizedBox(height: 12),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: tahap / kunci.length),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                builder: (context, nilai, _) => ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: nilai,
                    minHeight: 6,
                    backgroundColor: kGaris,
                    color: PilStatus.warna(a.status),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.schedule_rounded, size: 14, color: kAbu),
                  const SizedBox(width: 4),
                  Text(DateFormat('d MMM y', 'id_ID').format(a.dibuat), style: const TextStyle(color: kAbu, fontSize: 12)),
                  const Spacer(),
                  Text('Tahap $tahap dari ${kunci.length}', style: const TextStyle(color: kAbu, fontSize: 12, fontWeight: FontWeight.w600)),
                  const Icon(Icons.chevron_right_rounded, color: Color(0xFFCBD5E1), size: 18),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

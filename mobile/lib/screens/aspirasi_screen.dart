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
  bool _modeArsip = false;
  bool _terverifikasi = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    setState(() => _memuat = true);
    try {
      final profil = await api.profil();
      if (mounted) setState(() => _terverifikasi = profil.terverifikasi);
    } catch (_) {}
    try {
      final v = await api.aspirasiSaya(arsip: _modeArsip);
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

  // Beralih antara daftar utama dan lemari arsip pribadi warga.
  void _alihMode(bool arsip) {
    if (_modeArsip == arsip) return;
    setState(() { _modeArsip = arsip; _filter = 'semua'; });
    _muat();
  }

  Future<void> _baru() async {
    if (!_terverifikasi) {
      await konfirmasiAksi(context,
          judul: 'Menunggu Verifikasi Pak RT',
          pesan: 'Akunmu sudah aktif, tapi pendaftaranmu belum diverifikasi Pak RT. Aspirasi bisa dikirim setelah Pak RT memverifikasi datamu di Data Warga.',
          teksSetuju: 'Mengerti', ikon: Icons.verified_user_rounded);
      return;
    }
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
          child: Muncul(
            child: KepalaLayar(
              ikon: Icons.forum_rounded,
              gradien: gradAspirasi,
              judul: 'Aspirasi Warga',
              sub: 'Sampaikan masukan & aduan RT/RW ke Pak RT.',
              kanan: FilledButton.icon(
                onPressed: _baru,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF4338CA),
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                ),
                icon: const Icon(Icons.add_rounded, size: 17),
                label: const Text('Baru', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        if (!_modeArsip)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _KartuRingkasan(
                    ikon: Icons.hourglass_top_rounded,
                    gradien: gradNotifikasi,
                    angka: '$_nBerlangsung',
                    label: 'Sedang Diproses',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _KartuRingkasan(
                    ikon: Icons.check_circle_rounded,
                    gradien: gradAspirasi,
                    angka: '$_nSelesai',
                    label: 'Sudah Selesai',
                  ),
                ),
              ],
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFDBEAFE)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.archive_rounded, size: 17, color: kBiru),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Ini arsip pribadimu. Aspirasi di sini hanya tersembunyi dari daftarmu — catatan resminya tetap tersimpan di Pak RT.',
                      style: TextStyle(color: Color(0xFF1E40AF), fontSize: 12, height: 1.4, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _ChipFilter(label: 'Semua${_modeArsip ? '' : ' (${_list.length})'}', aktif: !_modeArsip && _filter == 'semua', onTekan: () { _alihMode(false); setState(() => _filter = 'semua'); }),
                const SizedBox(width: 8),
                _ChipFilter(label: 'Diproses ($_nBerlangsung)', aktif: !_modeArsip && _filter == 'berlangsung', onTekan: () { _alihMode(false); setState(() => _filter = 'berlangsung'); }),
                const SizedBox(width: 8),
                _ChipFilter(label: 'Selesai ($_nSelesai)', aktif: !_modeArsip && _filter == 'selesai', onTekan: () { _alihMode(false); setState(() => _filter = 'selesai'); }),
                const SizedBox(width: 8),
                _ChipFilter(label: 'Arsip', aktif: _modeArsip, onTekan: () => _alihMode(true)),
              ],
            ),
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
                        gelap: true,
                        ikon: _modeArsip ? Icons.archive_rounded : Icons.forum_rounded,
                        gradien: gradAspirasi,
                        judul: _modeArsip ? 'Arsip Masih Kosong' : 'Belum Ada Aspirasi',
                        pesan: _modeArsip
                            ? 'Aspirasi yang sudah selesai bisa kamu arsipkan dari halaman detailnya agar daftarmu tetap rapi.'
                            : 'Sampaikan saran, keluhan, atau laporanmu ke Pak RT — statusnya bisa kamu pantau tahap demi tahap di sini.',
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
                            child: _KartuAspirasi(a: tampil[i], onSelesai: _muat),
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
      color: aktif ? Colors.white : Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTekan,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: aktif ? Colors.white : Colors.white.withValues(alpha: 0.25)),
            boxShadow: aktif
                ? [
                    BoxShadow(color: Colors.white.withValues(alpha: 0.35), blurRadius: 12, offset: const Offset(0, 4)),
                    BoxShadow(color: const Color(0xFF172554).withValues(alpha: 0.25), blurRadius: 10, offset: const Offset(0, 4)),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: aktif ? kBiruGelap : Colors.white.withValues(alpha: 0.88)),
          ),
        ),
      ),
    );
  }
}

class _KartuAspirasi extends StatelessWidget {
  final Aspirasi a;
  final VoidCallback? onSelesai;
  const _KartuAspirasi({required this.a, this.onSelesai});

  @override
  Widget build(BuildContext context) {
    final kunci = Aspirasi.labelStatus.keys.toList();
    final tahap = kunci.indexOf(a.status) + 1;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () async {
          final berubah = await Navigator.of(context).push<bool>(
            MaterialPageRoute(builder: (_) => AspirasiDetailScreen(id: a.id)),
          );
          if (berubah == true) onSelesai?.call();
        },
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

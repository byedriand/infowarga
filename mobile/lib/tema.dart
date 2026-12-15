import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// Palet & gaya bersama Info Warga (selaras landing page web).
const kBiru = Color(0xFF1D4ED8);
const kBiruGelap = Color(0xFF1E3A8A);
const kLangit = Color(0xFF38BDF8);
const kLatar = Color(0xFFF5F7FC);
const kTinta = Color(0xFF0B1B33);
const kAbu = Color(0xFF64748B);
const kGaris = Color(0xFFE6ECF5);

const gradBiru = LinearGradient(
  colors: [Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF38BDF8)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

/// Gradasi kepala tab — satu keluarga biru profesional, dibedakan
/// rona cahayanya saja (selaras ubin menu beranda).
const gradBerita = LinearGradient(
  colors: [Color(0xFF1D4ED8), Color(0xFF2563EB), Color(0xFF6366F1)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradAspirasi = LinearGradient(
  colors: [Color(0xFF3730A3), Color(0xFF4F46E5), Color(0xFF818CF8)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradNotifikasi = LinearGradient(
  colors: [Color(0xFF155E75), Color(0xFF0891B2), Color(0xFF22D3EE)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradMerah = LinearGradient(
  colors: [Color(0xFFB91C1C), Color(0xFFDC2626), Color(0xFFF97316)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

/// Kartu kaca gelap di atas latar biru pekat (daftar notifikasi):
/// gradasi putih tembus cahaya, tepi terang, bayangan navy.
BoxDecoration kartuKaca({double radius = 18, bool sorot = false}) => BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: sorot ? 0.20 : 0.14),
          Colors.white.withValues(alpha: 0.07),
        ],
      ),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: Colors.white.withValues(alpha: sorot ? 0.42 : 0.22)),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF0B1B33).withValues(alpha: 0.26),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );

BoxDecoration kartuPutih({double radius = 20}) => BoxDecoration(
      color: const Color(0xFFF7FAFF),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: Colors.white.withValues(alpha: 0.65)),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF0B1B33).withValues(alpha: 0.17),
          blurRadius: 13,
          offset: const Offset(0, 7),
        ),
        BoxShadow(
          color: const Color(0xFF7DD3FC).withValues(alpha: 0.08),
          blurRadius: 18,
          offset: const Offset(0, 10),
        ),
      ],
    );

/// Logo resmi Info Warga (berkas aset), tampil sebagai ubin ikon aplikasi.
class LogoBadge extends StatelessWidget {
  final double ukuran;
  final bool diAtasGelap;
  const LogoBadge({super.key, this.ukuran = 44, this.diAtasGelap = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ukuran * 0.28),
        border: diAtasGelap ? Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ukuran * 0.28),
        child: Image.asset('assets/logo.png', fit: BoxFit.cover),
      ),
    );
  }
}

/// Pembungkus animasi melayang halus (naik-turun) untuk elemen hero.
class Apung extends StatefulWidget {
  final Widget child;
  final double jarak;
  final int durasiMs;
  const Apung({super.key, required this.child, this.jarak = 4, this.durasiMs = 2600});

  @override
  State<Apung> createState() => _ApungState();
}

class _ApungState extends State<Apung> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  @override
  void initState() {
    super.initState();
    // Diam: tanpa animasi otomatis, logo duduk tenang di tengah.
    _pengendali = AnimationController(vsync: this, duration: Duration(milliseconds: widget.durasiMs))..value = 0.5;
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pengendali,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_pengendali.value);
        return Transform.translate(offset: Offset(0, -widget.jarak + 2 * widget.jarak * t), child: child);
      },
      child: widget.child,
    );
  }
}

/// Pil status aspirasi: titik + label berwarna lembut.
class PilStatus extends StatelessWidget {
  final String status;
  final String label;
  const PilStatus({super.key, required this.status, required this.label});

  static Color warna(String s) => switch (s) {
        'menunggu' => const Color(0xFFD97706),
        'divalidasi' => const Color(0xFF0284C7),
        'diterima' => const Color(0xFF2563EB),
        'dapat_ditangani_rt' => const Color(0xFF4F46E5),
        'sedang_ditindaklanjuti' => const Color(0xFFEA580C),
        'selesai' => const Color(0xFF16A34A),
        _ => kAbu,
      };

  @override
  Widget build(BuildContext context) {
    final c = warna(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 6, height: 6, decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: c)),
        ],
      ),
    );
  }
}

/// Pil kategori kecil (aspirasi / berita).
class PilKategori extends StatelessWidget {
  final String teks;
  final Color warna;
  const PilKategori({super.key, required this.teks, required this.warna});

  @override
  Widget build(BuildContext context) {
    // DARURAT tampil solid merah menyala (bukan kaca/tint) agar
    // langsung tertangkap mata; kategori lain tint lembut.
    final darurat = teks.toLowerCase() == 'darurat';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        gradient: darurat ? gradMerah : null,
        color: darurat ? null : warna.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        boxShadow: darurat
            ? [BoxShadow(color: const Color(0xFFDC2626).withValues(alpha: 0.45), blurRadius: 10, offset: const Offset(0, 4))]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (darurat) ...[
            const Icon(Icons.warning_amber_rounded, size: 11, color: Colors.white),
            const SizedBox(width: 4),
          ],
          Text(
            teks.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
              color: darurat ? Colors.white : warna,
            ),
          ),
        ],
      ),
    );
  }
}

Color warnaKategoriAspirasi(String k) => switch (k) {
      'keluhan' => const Color(0xFFDC2626),
      'laporan' => const Color(0xFF4F46E5),
      _ => const Color(0xFF2563EB),
    };

IconData ikonKategoriBerita(String k) => switch (k) {
      'duka' => Icons.favorite_rounded,
      'keamanan' => Icons.shield_rounded,
      'darurat' => Icons.warning_amber_rounded,
      'fasilitas' => Icons.construction_rounded,
      _ => Icons.info_rounded,
    };

Color warnaKategoriBerita(String k) => switch (k) {
      'duka' => const Color(0xFF475569),
      'keamanan' => const Color(0xFF2563EB),
      'darurat' => const Color(0xFFDC2626),
      'fasilitas' => const Color(0xFF0891B2),
      _ => kAbu,
    };

/// Judul seksi dengan aksi opsional di kanan.
class JudulSeksi extends StatelessWidget {
  final String teks;
  final String? aksiLabel;
  final VoidCallback? onAksi;
  final bool terang;
  const JudulSeksi({super.key, required this.teks, this.aksiLabel, this.onAksi, this.terang = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(teks, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: terang ? Colors.white : kTinta))),
        if (aksiLabel != null)
          TextButton(
            onPressed: onAksi,
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8), minimumSize: const Size(0, 32)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(aksiLabel!, style: TextStyle(fontWeight: FontWeight.w700, color: terang ? Colors.white : kBiru)),
                Icon(Icons.chevron_right, size: 16, color: terang ? Colors.white : kBiru),
              ],
            ),
          ),
      ],
    );
  }
}

/// Lembar detail bawah (pengumuman / berita) bergaya premium.
void tampilLembarDetail(
  BuildContext context, {
  required Widget atas,
  required String judul,
  required String meta,
  required String isi,
  String? gambarUrl,
  String? dokumenUrl,
  String? dokumenNama,
}) {
  // Isi dipecah per paragraf agar teks panjang tidak jadi tembok
  // tulisan: paragraf pertama jadi pembuka (lead), sisanya berjarak.
  final paragraf = isi
      .split(RegExp(r'\n\s*\n|\n'))
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.84,
      maxChildSize: 0.96,
      snap: true,
      snapSizes: const [0.84, 0.96],
      builder: (context, scroll) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF2563EB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -40,
                right: -30,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
                ),
              ),
              Positioned(
                bottom: 24,
                left: -50,
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0x2960A5FA)),
                ),
              ),
              ListView(
                controller: scroll,
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 34),
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 5,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.55), borderRadius: BorderRadius.circular(99)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Foto hero dengan label kategori menempel di atasnya.
                  if (gambarUrl != null)
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.45), width: 1.5),
                            boxShadow: [BoxShadow(color: const Color(0xFF38BDF8).withValues(alpha: 0.30), blurRadius: 18, offset: const Offset(0, 10))],
                          ),
                          padding: const EdgeInsets.all(2.5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(19),
                            child: Image.network(
                              gambarUrl,
                              width: double.infinity,
                              height: 216,
                              cacheWidth: 800,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, progres) => progres == null
                                  ? child
                                  : Container(
                                      height: 216,
                                      color: Colors.white.withValues(alpha: 0.12),
                                      child: const Center(child: CircularProgressIndicator(color: Colors.white)),
                                    ),
                              errorBuilder: (context, error, stack) => const SizedBox.shrink(),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 14,
                          bottom: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(999),
                              boxShadow: [BoxShadow(color: const Color(0xFF172554).withValues(alpha: 0.30), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: atas,
                          ),
                        ),
                      ],
                    )
                  else
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [BoxShadow(color: const Color(0xFF172554).withValues(alpha: 0.25), blurRadius: 10, offset: const Offset(0, 4))],
                        ),
                        child: atas,
                      ),
                    ),
                  const SizedBox(height: 18),
                  Text(
                    judul,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white, height: 1.28, letterSpacing: 0.1),
                  ),
                  const SizedBox(height: 12),
                  _pilMeta(Icons.schedule_rounded, meta),
                  const SizedBox(height: 18),
                  Container(height: 1, color: Colors.white.withValues(alpha: 0.18)),
                  const SizedBox(height: 18),
                  // Kartu isi: tipografi baca lega, paragraf berjarak,
                  // paragraf pertama lebih tegas sebagai pembuka.
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
                    decoration: kartuPutih(radius: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < paragraf.length; i++) ...[
                          if (i > 0) const SizedBox(height: 14),
                          Text(
                            paragraf[i],
                            style: i == 0
                                ? const TextStyle(fontSize: 16, height: 1.68, fontWeight: FontWeight.w600, color: Color(0xFF0F172A))
                                : const TextStyle(fontSize: 15, height: 1.74, color: Color(0xFF334155)),
                          ),
                        ],
                        if (dokumenUrl != null) ...[
                          const SizedBox(height: 18),
                          const Divider(height: 1, color: kGaris),
                          const SizedBox(height: 14),
                          ChipLampiran(url: dokumenUrl!, nama: dokumenNama ?? 'Lampiran dokumen'),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              // Tombol tutup kaca di pojok kanan atas.
              Positioned(
                top: 14,
                right: 16,
                child: Material(
                  color: Colors.white.withValues(alpha: 0.16),
                  shape: CircleBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.32))),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.of(context).pop(),
                    child: const Padding(
                      padding: EdgeInsets.all(7),
                      child: Icon(Icons.close_rounded, size: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Pil meta kaca kecil di lembar baca (tanggal, estimasi baca).
Widget _pilMeta(IconData ikon, String teks) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.26)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 13, color: const Color(0xFF7DD3FC)),
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 272),
            child: Text(
              teks,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.92), fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );


/// Chip lampiran dokumen (PDF/Word/Excel/ZIP): ketuk untuk membuka di aplikasi luar.
class ChipLampiran extends StatelessWidget {
  final String url;
  final String nama;
  final String keterangan;
  const ChipLampiran({super.key, required this.url, required this.nama, this.keterangan = 'Ketuk untuk membuka / mengunduh'});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF8FAFC),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: kGaris)),
          child: Row(
            children: [
              const UbinIkon(ikon: Icons.description_rounded, gradien: gradBiru, ukuran: 38, ikonUkuran: 19),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nama, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, color: kTinta, fontSize: 13.5)),
                    Text(keterangan, style: const TextStyle(color: kAbu, fontSize: 11.5)),
                  ],
                ),
              ),
              const Icon(Icons.open_in_new_rounded, size: 17, color: kBiru),
            ],
          ),
        ),
      ),
    );
  }
}


/// Buka foto (lampiran / bukti) dalam penampil layar penuh yang bisa
/// dicubit untuk memperbesar — dipanggil saat foto diketuk.
void bukaFotoLayarPenuh(BuildContext context, String url) {
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => _PenampilFoto(url: url)));
}

class _PenampilFoto extends StatelessWidget {
  final String url;
  const _PenampilFoto({required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent, foregroundColor: Colors.white, elevation: 0),
      body: Center(
        child: InteractiveViewer(
          minScale: 0.8,
          maxScale: 4,
          child: Image.network(
            url,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => const Text('Foto tidak dapat dimuat.', style: TextStyle(color: Colors.white70)),
          ),
        ),
      ),
    );
  }
}

/// Kepala layar gradien untuk tab-tab utama (selaras hero Beranda):
/// ubin ikon kaca, judul putih, subjudul, dan chip/aksi kaca di kanan,
/// dengan ikon air besar tembus pandang di latar.
class KepalaLayar extends StatelessWidget {
  final IconData ikon;
  final Gradient gradien;
  final String judul;
  final String sub;
  final String? chip;
  final Widget? kanan;
  const KepalaLayar({super.key, required this.ikon, required this.gradien, required this.judul, required this.sub, this.chip, this.kanan});

  @override
  Widget build(BuildContext context) {
    final bayang = (gradien as LinearGradient).colors[1];
    return Container(
      decoration: BoxDecoration(
        gradient: gradien,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
        boxShadow: [BoxShadow(color: bayang.withValues(alpha: 0.28), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -16,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
            ),
          ),
          Positioned(
            right: 6,
            bottom: -38,
            child: Icon(ikon, size: 104, color: Colors.white.withValues(alpha: 0.10)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 12, offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Icon(ikon, color: bayang, size: 25),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(judul, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(sub, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                if (kanan != null) ...[
                  const SizedBox(width: 10),
                  kanan!,
                ] else if (chip != null) ...[
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                    ),
                    child: Text(chip!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: Colors.white)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Dialog konfirmasi beranimasi (masuk memantul pelan) untuk aksi
/// penting warga: mengirim, menghapus, keluar. Mengembalikan true
/// bila warga menyetujui.
Future<bool> konfirmasiAksi(
  BuildContext context, {
  required String judul,
  required String pesan,
  String teksSetuju = 'Ya, Lanjutkan',
  bool bahaya = false,
  IconData ikon = Icons.help_rounded,
}) async {
  final hasil = await showDialog<bool>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (_) => _DialogKonfirmasi(judul: judul, pesan: pesan, teksSetuju: teksSetuju, bahaya: bahaya, ikon: ikon),
  );
  return hasil ?? false;
}

class _DialogKonfirmasi extends StatefulWidget {
  final String judul, pesan, teksSetuju;
  final bool bahaya;
  final IconData ikon;
  const _DialogKonfirmasi({required this.judul, required this.pesan, required this.teksSetuju, required this.bahaya, required this.ikon});
  @override
  State<_DialogKonfirmasi> createState() => _DialogKonfirmasiState();
}

class _DialogKonfirmasiState extends State<_DialogKonfirmasi> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 450))..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final warna = widget.bahaya ? const Color(0xFFDC2626) : kBiru;
    return FadeTransition(
      opacity: _c,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.82, end: 1.0).animate(CurvedAnimation(parent: _c, curve: Curves.elasticOut)),
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 26, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    gradient: widget.bahaya ? gradMerah : gradBiru,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: warna.withValues(alpha: 0.35), blurRadius: 14, offset: const Offset(0, 6))],
                  ),
                  child: Icon(widget.ikon, color: Colors.white, size: 27),
                ),
                const SizedBox(height: 16),
                Text(widget.judul, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: kTinta)),
                const SizedBox(height: 7),
                Text(widget.pesan, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13.5, height: 1.45, color: kAbu)),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          side: const BorderSide(color: kGaris),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Batal', style: TextStyle(fontWeight: FontWeight.w700, color: kAbu)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        style: FilledButton.styleFrom(
                          backgroundColor: warna,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(widget.teksSetuju, style: const TextStyle(fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Popup sukses beranimasi: lingkaran hijau memantul masuk dengan
/// centang, lalu menutup sendiri. Await untuk menunggu sampai tertutup.
Future<void> tampilSukses(BuildContext context, {required String judul, required String pesan}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    builder: (_) => _PopupSukses(judul: judul, pesan: pesan),
  );
}

class _PopupSukses extends StatefulWidget {
  final String judul, pesan;
  const _PopupSukses({required this.judul, required this.pesan});
  @override
  State<_PopupSukses> createState() => _PopupSuksesState();
}

class _PopupSuksesState extends State<_PopupSukses> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 600))..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: CurvedAnimation(parent: _c, curve: Curves.elasticOut),
              child: Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  gradient: gradHijau,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0xFF059669).withValues(alpha: 0.4), blurRadius: 16, offset: const Offset(0, 7))],
                ),
                child: const Icon(Icons.check_rounded, color: Colors.white, size: 36),
              ),
            ),
            const SizedBox(height: 16),
            FadeTransition(
              opacity: CurvedAnimation(parent: _c, curve: const Interval(0.35, 1.0)),
              child: Column(
                children: [
                  Text(widget.judul, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: kTinta)),
                  const SizedBox(height: 7),
                  Text(widget.pesan, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13.5, height: 1.45, color: kAbu)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tombol gradien lebar penuh.
class TombolGradien extends StatelessWidget {
  final String label;
  final VoidCallback? onTekan;
  final bool memuat;
  final IconData? ikon;
  const TombolGradien({super.key, required this.label, required this.onTekan, this.memuat = false, this.ikon});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: gradBiru,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: kBiru.withValues(alpha: 0.35), blurRadius: 14, offset: const Offset(0, 6)),
        ],
      ),
      child: FilledButton(
        onPressed: onTekan,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: memuat
            ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (ikon != null) ...[Icon(ikon, size: 19), const SizedBox(width: 8)],
                  Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ],
              ),
      ),
    );
  }
}

const gradHijau = LinearGradient(
  colors: [Color(0xFF047857), Color(0xFF059669), Color(0xFF34D399)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradOranye = LinearGradient(
  colors: [Color(0xFFB45309), Color(0xFFD97706), Color(0xFFFBBF24)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradUngu = LinearGradient(
  colors: [Color(0xFF4338CA), Color(0xFF6366F1), Color(0xFFA5B4FC)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradMerahMuda = LinearGradient(
  colors: [Color(0xFFBE123C), Color(0xFFE11D48), Color(0xFFFB7185)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const gradLangit = LinearGradient(
  colors: [Color(0xFF0369A1), Color(0xFF0284C7), Color(0xFF38BDF8)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

/// Animasi masuk berjenjang: elemen memudar sambil naik perlahan.
class Muncul extends StatefulWidget {
  final Widget child;
  final int tundaMs;
  final double geser;
  const Muncul({super.key, required this.child, this.tundaMs = 0, this.geser = 16});

  @override
  State<Muncul> createState() => _MunculState();
}

class _MunculState extends State<Muncul> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  @override
  void initState() {
    super.initState();
    _pengendali = AnimationController(vsync: this, duration: const Duration(milliseconds: 480));
    if (widget.tundaMs == 0) {
      _pengendali.forward();
    } else {
      Future.delayed(Duration(milliseconds: widget.tundaMs), () {
        if (mounted) _pengendali.forward();
      });
    }
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pengendali,
      builder: (context, child) {
        final t = Curves.easeOutCubic.transform(_pengendali.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, widget.geser * (1 - t)), child: child),
        );
      },
      child: widget.child,
    );
  }
}

/// Blok kerangka berdenyut untuk keadaan memuat (skeleton).
class BlokKerangka extends StatefulWidget {
  final double? lebar;
  final double tinggi;
  final double radius;
  const BlokKerangka({super.key, this.lebar, required this.tinggi, this.radius = 10});

  @override
  State<BlokKerangka> createState() => _BlokKerangkaState();
}

class _BlokKerangkaState extends State<BlokKerangka> with SingleTickerProviderStateMixin {
  late final AnimationController _pengendali;

  @override
  void initState() {
    super.initState();
    _pengendali = AnimationController(vsync: this, duration: const Duration(milliseconds: 850))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pengendali,
      builder: (context, _) {
        final t = 0.45 + 0.55 * _pengendali.value;
        return Container(
          width: widget.lebar,
          height: widget.tinggi,
          decoration: BoxDecoration(
            color: const Color(0xFFE2E8F0).withValues(alpha: t),
            borderRadius: BorderRadius.circular(widget.radius),
          ),
        );
      },
    );
  }
}

/// Kerangka daftar: beberapa kartu tiruan selama data dimuat.
class KerangkaDaftar extends StatelessWidget {
  final int jumlah;
  const KerangkaDaftar({super.key, this.jumlah = 4});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
      itemCount: jumlah,
      itemBuilder: (_, i) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: kartuPutih(radius: 18),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlokKerangka(lebar: 44, tinggi: 44, radius: 13),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BlokKerangka(lebar: 170, tinggi: 13),
                  SizedBox(height: 8),
                  BlokKerangka(tinggi: 11),
                  SizedBox(height: 6),
                  BlokKerangka(lebar: 210, tinggi: 11),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ubin ikon bergradien dengan bayangan berwarna.
class UbinIkon extends StatelessWidget {
  final IconData ikon;
  final Gradient gradien;
  final double ukuran;
  final double ikonUkuran;
  const UbinIkon({super.key, required this.ikon, required this.gradien, this.ukuran = 44, this.ikonUkuran = 21});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        gradient: gradien,
        borderRadius: BorderRadius.circular(ukuran * 0.3),
        boxShadow: [
          BoxShadow(color: gradien.colors.last.withValues(alpha: 0.45), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Icon(ikon, color: Colors.white, size: ikonUkuran),
    );
  }
}

/// Keadaan kosong yang ramah: ikon besar, judul, penjelasan, aksi opsional.
class KeadaanKosong extends StatelessWidget {
  final IconData ikon;
  final Gradient gradien;
  final String judul;
  final String pesan;
  final String? aksiLabel;
  final VoidCallback? onAksi;
  final bool gelap;
  const KeadaanKosong({
    super.key,
    required this.ikon,
    required this.gradien,
    required this.judul,
    required this.pesan,
    this.aksiLabel,
    this.onAksi,
    this.gelap = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 84),
        Center(
          child: Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              gradient: gradien,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: gradien.colors.last.withValues(alpha: 0.4), blurRadius: 24, offset: const Offset(0, 10)),
              ],
            ),
            child: Icon(ikon, color: Colors.white, size: 42),
          ),
        ),
        const SizedBox(height: 20),
        Text(judul, textAlign: TextAlign.center, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: gelap ? Colors.white : kTinta)),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(pesan, textAlign: TextAlign.center, style: TextStyle(color: gelap ? Colors.white.withValues(alpha: 0.78) : kAbu, fontSize: 13.5, height: 1.5)),
        ),
        if (aksiLabel != null && onAksi != null) ...[
          const SizedBox(height: 20),
          Center(
            child: SizedBox(
              width: 220,
              child: TombolGradien(label: aksiLabel!, onTekan: onAksi),
            ),
          ),
        ],
      ],
    );
  }
}

/// Perayaan layar penuh setelah momen besar berhasil (masuk / daftar):
/// latar navy memudar masuk, medali gradien memantul dengan cincin radar
/// dan percikan cahaya, teks naik berjenjang, bilah kemajuan terisi,
/// lalu menutup sendiri. Await untuk menunggu sampai perayaan selesai.
Future<void> tampilPerayaan(
  BuildContext context, {
  required String judul,
  required String pesan,
  IconData ikon = Icons.check_rounded,
  Gradient gradien = gradBiru,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'Perayaan',
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (_, __, ___) => _LayarPerayaan(judul: judul, pesan: pesan, ikon: ikon, gradien: gradien),
    transitionBuilder: (_, animasi, __, anak) => FadeTransition(opacity: animasi, child: anak),
  );
}

class _LayarPerayaan extends StatefulWidget {
  final String judul, pesan;
  final IconData ikon;
  final Gradient gradien;
  const _LayarPerayaan({required this.judul, required this.pesan, required this.ikon, required this.gradien});
  @override
  State<_LayarPerayaan> createState() => _LayarPerayaanState();
}

class _LayarPerayaanState extends State<_LayarPerayaan> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2300))..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2350), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xF2172554), Color(0xF21E40AF), Color(0xF22563EB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 190,
                  height: 190,
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (context, _) {
                      final t = _c.value;
                      final cincinT = (t * 1.4).clamp(0.0, 1.0);
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          for (final fase in [0.0, 0.35])
                            Transform.scale(
                              scale: 1 + 0.85 * ((cincinT + fase) % 1.0),
                              child: Container(
                                width: 108,
                                height: 108,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.35 * (1 - ((cincinT + fase) % 1.0))), width: 1.6),
                                ),
                              ),
                            ),
                          ...List.generate(8, (i) {
                            final sudut = i * math.pi / 4;
                            final jarak = 74 * Curves.easeOut.transform((t * 1.6).clamp(0.0, 1.0));
                            final alfa = (1 - (t * 1.3).clamp(0.0, 1.0)) * 0.9;
                            return Transform.translate(
                              offset: Offset(math.cos(sudut) * jarak, math.sin(sudut) * jarak),
                              child: Container(
                                width: i.isEven ? 7 : 5,
                                height: i.isEven ? 7 : 5,
                                decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF7DD3FC).withValues(alpha: alfa)),
                              ),
                            );
                          }),
                          ScaleTransition(
                            scale: CurvedAnimation(parent: _c, curve: Curves.elasticOut),
                            child: Container(
                              width: 104,
                              height: 104,
                              decoration: BoxDecoration(
                                gradient: widget.gradien,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.5), width: 1.5),
                                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.35), blurRadius: 30, offset: const Offset(0, 14))],
                              ),
                              child: Icon(widget.ikon, color: Colors.white, size: 50),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                FadeTransition(
                  opacity: CurvedAnimation(parent: _c, curve: const Interval(0.25, 0.6, curve: Curves.easeOut)),
                  child: SlideTransition(
                    position: Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(CurvedAnimation(parent: _c, curve: const Interval(0.25, 0.6, curve: Curves.easeOutCubic))),
                    child: Column(
                      children: [
                        Text(widget.judul, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Text(widget.pesan, textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13.5, height: 1.55)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: SizedBox(
                    width: 150,
                    height: 4,
                    child: AnimatedBuilder(
                      animation: _c,
                      builder: (context, _) => LinearProgressIndicator(
                        value: _c.value,
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String inisialNama(String nama) {
  final bagian = nama.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
  if (bagian.isEmpty) return '?';
  if (bagian.length == 1) return bagian.first[0].toUpperCase();
  return (bagian[0][0] + bagian[1][0]).toUpperCase();
}


/// Dekorasi kolom isian kaca di atas kartu gelap (login & daftar).
InputDecoration dekorasiKaca(String label, IconData ikon, {String? petunjuk, Widget? akhir}) {
  final tepi = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.28)),
  );
  return InputDecoration(
    labelText: petunjuk == null ? label : null,
    hintText: petunjuk,
    hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.45), fontWeight: FontWeight.w500),
    labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontWeight: FontWeight.w600),
    floatingLabelStyle: const TextStyle(color: Color(0xFF7DD3FC), fontWeight: FontWeight.w700),
    prefixIcon: Icon(ikon, size: 20, color: const Color(0xFF7DD3FC)),
    suffixIcon: akhir,
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.10),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: tepi,
    enabledBorder: tepi,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF38BDF8), width: 1.6),
    ),
  );
}

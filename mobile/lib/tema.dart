import 'package:flutter/material.dart';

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

const gradMerah = LinearGradient(
  colors: [Color(0xFFB91C1C), Color(0xFFDC2626), Color(0xFFF97316)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

BoxDecoration kartuPutih({double radius = 20}) => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF0B1B33).withValues(alpha: 0.06),
          blurRadius: 16,
          offset: const Offset(0, 6),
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
    _pengendali = AnimationController(vsync: this, duration: Duration(milliseconds: widget.durasiMs))..repeat(reverse: true);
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: warna.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999)),
      child: Text(
        teks.toUpperCase(),
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.6, color: warna),
      ),
    );
  }
}

Color warnaKategoriAspirasi(String k) => switch (k) {
      'keluhan' => const Color(0xFFDC2626),
      'laporan' => const Color(0xFFD97706),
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
      'fasilitas' => const Color(0xFFD97706),
      _ => kAbu,
    };

/// Judul seksi dengan aksi opsional di kanan.
class JudulSeksi extends StatelessWidget {
  final String teks;
  final String? aksiLabel;
  final VoidCallback? onAksi;
  const JudulSeksi({super.key, required this.teks, this.aksiLabel, this.onAksi});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(teks, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: kTinta))),
        if (aksiLabel != null)
          TextButton(
            onPressed: onAksi,
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8), minimumSize: const Size(0, 32)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(aksiLabel!, style: const TextStyle(fontWeight: FontWeight.w700, color: kBiru)),
                const Icon(Icons.chevron_right, size: 16, color: kBiru),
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
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.55,
      maxChildSize: 0.9,
      builder: (context, scroll) => ListView(
        controller: scroll,
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
        children: [
          Center(
            child: Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(color: kGaris, borderRadius: BorderRadius.circular(99)),
            ),
          ),
          const SizedBox(height: 18),
          atas,
          const SizedBox(height: 12),
          Text(judul, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: kTinta)),
          const SizedBox(height: 6),
          Text(meta, style: const TextStyle(color: kAbu, fontSize: 13)),
          if (gambarUrl != null) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(
                gambarUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progres) => progres == null
                    ? child
                    : Container(
                        height: 180,
                        color: kLatar,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                errorBuilder: (context, error, stack) => const SizedBox.shrink(),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(isi, style: const TextStyle(fontSize: 15, height: 1.55, color: Color(0xFF1E293B))),
        ],
      ),
    ),
  );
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

String inisialNama(String nama) {
  final bagian = nama.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
  if (bagian.isEmpty) return '?';
  if (bagian.length == 1) return bagian.first[0].toUpperCase();
  return (bagian[0][0] + bagian[1][0]).toUpperCase();
}

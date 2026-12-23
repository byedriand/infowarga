import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../tema.dart';

/// Layar pemulihan akun: lupa kata sandi & kirim ulang verifikasi.
/// Halaman khusus (bukan popup) dengan bahasa visual yang sama
/// seperti layar masuk: latar biru, kartu kaca, langkah jelas.
class PemulihanScreen extends StatefulWidget {
  final bool modeLupaSandi;
  final String emailAwal;
  const PemulihanScreen({super.key, required this.modeLupaSandi, this.emailAwal = ''});
  @override
  State<PemulihanScreen> createState() => _PemulihanScreenState();
}

class _PemulihanScreenState extends State<PemulihanScreen> {
  late final _email = TextEditingController(text: widget.emailAwal);
  bool _memuat = false;
  bool _terkirim = false;
  String? _galat;
  String? _pesanSukses;

  String get _judul => widget.modeLupaSandi ? 'Lupa Kata Sandi' : 'Kirim Ulang Verifikasi';
  String get _sub => widget.modeLupaSandi
      ? 'Masukkan Gmail aktif yang terdaftar. Kami kirim tautan untuk membuat kata sandi baru.'
      : 'Masukkan Gmail aktif yang kamu daftarkan. Kami kirim ulang tautan aktivasi akun.';
  String get _labelTombol => widget.modeLupaSandi ? 'Kirim Tautan Reset' : 'Kirim Ulang Email Verifikasi';

  Future<void> _kirim() async {
    final email = _email.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _galat = 'Masukkan alamat Gmail aktif kamu dengan benar.');
      return;
    }
    setState(() { _memuat = true; _galat = null; });
    try {
      final pesan = widget.modeLupaSandi
          ? await api.lupaSandi(email)
          : await api.kirimUlangVerifikasi(email);
      if (!mounted) return;
      setState(() { _terkirim = true; _pesanSukses = pesan; });
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server. Pastikan server menyala.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBiruGelap,
      body: Stack(
        children: [
          const Positioned.fill(child: _LatarPemulihan()),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                        style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                      ),
                      const SizedBox(width: 12),
                      const Text('Info Warga', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
                        ),
                        child: const Text('RT 005 / RW 012',
                            style: TextStyle(color: Color(0xFFBAE6FD), fontSize: 10.5, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 46),
                  Muncul(
                    child: Center(
                      child: Container(
                        width: 104, height: 104,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: gradBiru,
                          boxShadow: [BoxShadow(color: const Color(0xFF38BDF8).withValues(alpha: 0.45), blurRadius: 30, spreadRadius: 2)],
                          border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.5),
                        ),
                        child: Icon(
                          _terkirim ? Icons.mark_email_read_rounded : (widget.modeLupaSandi ? Icons.lock_reset_rounded : Icons.verified_user_rounded),
                          color: Colors.white, size: 50),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Muncul(
                    tundaMs: 60,
                    child: Text(_terkirim ? 'Periksa Gmail Kamu' : _judul,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.w800, letterSpacing: -0.4)),
                  ),
                  const SizedBox(height: 8),
                  Muncul(
                    tundaMs: 120,
                    child: Text(
                      _terkirim
                          ? (_pesanSukses ?? 'Tautan sudah kami kirim. Buka Gmail kamu dan klik tautannya.')
                          : _sub,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.82), fontSize: 14, height: 1.55, fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Muncul(
                    tundaMs: 180,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
                        boxShadow: [BoxShadow(color: const Color(0xFF0B1E4B).withValues(alpha: 0.35), blurRadius: 28, offset: const Offset(0, 14))],
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 4,
                            margin: const EdgeInsets.fromLTRB(26, 0, 26, 0),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF2563EB), Color(0xFF38BDF8)]),
                              borderRadius: BorderRadius.vertical(bottom: Radius.circular(4)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                            child: _terkirim ? _isiSukses() : _isiFormulir(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Muncul(
                    tundaMs: 240,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _langkah('1', 'Isi Gmail'),
                        _garis(),
                        _langkah('2', 'Klik tautan'),
                        _garis(),
                        _langkah('3', widget.modeLupaSandi ? 'Sandi baru' : 'Akun aktif'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 34),
                  Muncul(
                    tundaMs: 300,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8, runSpacing: 8,
                      children: [
                        _chipKepercayaan(Icons.shield_rounded, 'Data aman'),
                        _chipKepercayaan(Icons.mark_email_read_rounded, 'Email resmi RT'),
                        _chipKepercayaan(Icons.lock_rounded, 'Tautan sekali pakai'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text('Inspirasi, Aspirasi, Harmoni.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.4)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _isiFormulir() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Gmail Aktif', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autocorrect: false,
          style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
          decoration: dekorasiKaca('nama@gmail.com', Icons.alternate_email_rounded),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.info_outline_rounded, size: 15, color: Colors.white.withValues(alpha: 0.7)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                widget.modeLupaSandi
                    ? 'Tautan reset berlaku 60 menit dan hanya bisa dipakai satu kali.'
                    : 'Tautan aktivasi berlaku 24 jam. Cek juga folder Spam.',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        if (_galat != null) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF7F1D1D).withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFCA5A5).withValues(alpha: 0.5)),
            ),
            child: Text(_galat!, style: const TextStyle(color: Color(0xFFFECACA), fontSize: 13, fontWeight: FontWeight.w600, height: 1.45)),
          ),
        ],
        const SizedBox(height: 18),
        SizedBox(
          height: 54,
          child: FilledButton(
            onPressed: _memuat ? null : _kirim,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
            ),
            child: _memuat
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.6))
                : Text(_labelTombol, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
          ),
        ),
      ],
    );
  }

  Widget _isiSukses() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
          ),
          child: Row(
            children: [
              const Icon(Icons.alternate_email_rounded, color: Color(0xFF7DD3FC), size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(_email.text.trim(),
                  style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w700))),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          widget.modeLupaSandi
              ? 'Klik tautan di email dari Info Warga, buat kata sandi baru, lalu masuk kembali lewat aplikasi ini.'
              : 'Klik tautan aktivasi di email dari Info Warga, lalu masuk kembali lewat aplikasi ini.',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.82), fontSize: 13.5, height: 1.55, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 54,
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
            ),
            child: const Text('Kembali ke Halaman Masuk', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: _memuat ? null : _kirim,
          child: Text('Belum menerima email? Kirim lagi',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13.5, fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }

  Widget _langkah(String nomor, String label) {
    return Column(
      children: [
        Container(
          width: 30, height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.16),
            border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
          ),
          child: Center(child: Text(nomor, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800))),
        ),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 11.5, fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _chipKepercayaan(IconData ikon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 14, color: const Color(0xFF7DD3FC)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _garis() => Container(
        width: 44, height: 1.5,
        margin: const EdgeInsets.only(bottom: 22, left: 8, right: 8),
        color: Colors.white.withValues(alpha: 0.3),
      );
}

class _LatarPemulihan extends StatelessWidget {
  const _LatarPemulihan();
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF1E3A8A)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: -70, right: -50, child: _gelembung(210, 0.10)),
          Positioned(bottom: 90, left: -80, child: _gelembung(240, 0.08)),
          Positioned(bottom: -60, right: 30, child: _gelembung(160, 0.07)),
        ],
      ),
    );
  }

  Widget _gelembung(double ukuran, double alpha) => Container(
        width: ukuran, height: ukuran,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: alpha)),
      );
}

import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _latar;
  final _halaman = PageController();
  final _nama = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _konfirmasi = TextEditingController();
  final _rumah = TextEditingController();
  final _hp = TextEditingController();
  List<Rt> _daftarRt = [];
  Rt? _rtPilihan;
  int _langkah = 0;
  bool _memuat = false;
  bool _lihatSandi = false;
  bool _sukses = false;
  String? _galat;

  static const _judulLangkah = ['Data Diri', 'Alamat Tinggal', 'Keamanan Akun'];
  static const _ikonLangkah = [Icons.person_rounded, Icons.home_rounded, Icons.shield_rounded];

  @override
  void initState() {
    super.initState();
    _latar = AnimationController(vsync: this, duration: const Duration(seconds: 8))..repeat(reverse: true);
    _password.addListener(() => setState(() {}));
    api.daftarRt().then((v) {
      if (mounted) {
        setState(() {
          _daftarRt = v;
          if (v.isNotEmpty) _rtPilihan = v.first;
        });
      }
    }).catchError((_) {});
  }

  @override
  void dispose() {
    _latar.dispose();
    _halaman.dispose();
    _nama.dispose();
    _email.dispose();
    _password.dispose();
    _konfirmasi.dispose();
    _rumah.dispose();
    _hp.dispose();
    super.dispose();
  }

  int get _skorSandi {
    final s = _password.text;
    var skor = 0;
    if (s.length >= 8) skor++;
    if (s.length >= 12) skor++;
    if (RegExp(r'[0-9]').hasMatch(s)) skor++;
    if (RegExp(r'[A-Z]').hasMatch(s)) skor++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(s)) skor++;
    return skor;
  }

  String? _validasiLangkah() {
    if (_langkah == 0) {
      if (_nama.text.trim().length < 3) return 'Isi nama lengkap dulu ya (minimal 3 huruf).';
      final email = _email.text.trim();
      if (!email.contains('@') || !email.contains('.')) return 'Format email sepertinya belum benar.';
      final hp = _hp.text.replaceAll(RegExp(r'[^0-9]'), '');
      if (hp.isNotEmpty && hp.length < 9) return 'Nomor HP terlalu pendek, cek lagi ya.';
    } else if (_langkah == 1) {
      if (_rtPilihan == null) {
        return _daftarRt.isEmpty
            ? 'Daftar RT belum termuat. Pastikan server menyala, lalu buka ulang halaman ini.'
            : 'Pilih RT/RW tempat tinggal dulu.';
      }
    } else {
      if (_password.text.length < 8) return 'Kata sandi minimal 8 karakter.';
      if (_konfirmasi.text != _password.text) return 'Konfirmasi kata sandi belum sama.';
    }
    return null;
  }

  void _lanjut() {
    final salah = _validasiLangkah();
    if (salah != null) {
      setState(() => _galat = salah);
      return;
    }
    setState(() => _galat = null);
    if (_langkah < 2) {
      _halaman.nextPage(duration: const Duration(milliseconds: 420), curve: Curves.easeOutCubic);
    } else {
      _daftar();
    }
  }

  void _kembali() {
    setState(() => _galat = null);
    if (_langkah > 0) {
      _halaman.previousPage(duration: const Duration(milliseconds: 380), curve: Curves.easeOutCubic);
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _daftar() async {
    setState(() {
      _memuat = true;
      _galat = null;
    });
    try {
      await api.register(
        idRt: _rtPilihan!.id,
        nama: _nama.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        nomorRumah: _rumah.text.trim().isEmpty ? null : _rumah.text.trim(),
        nomorHp: _hp.text.trim().isEmpty ? null : _hp.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _memuat = false;
        _sukses = true;
      });
      await Future.delayed(const Duration(milliseconds: 2100));
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const MainShell()), (_) => false);
    } on ApiException catch (e) {
      setState(() => _galat = e.pesan);
    } catch (_) {
      setState(() => _galat = 'Tidak dapat terhubung ke server. Pastikan server menyala.');
    } finally {
      if (mounted) setState(() => _memuat = false);
    }
  }

  Widget _label(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 7, top: 16),
        child: Text(teks, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: kTinta)),
      );

  Widget _kotakGalat() {
    if (_galat == null) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_rounded, size: 18, color: Color(0xFFDC2626)),
          const SizedBox(width: 8),
          Expanded(child: Text(_galat!, style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13, height: 1.4))),
        ],
      ),
    );
  }

  Widget _kepalaLangkah(int i) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: gradBiru,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: kBiru.withValues(alpha: 0.35), blurRadius: 12, offset: const Offset(0, 5))],
          ),
          child: Icon(_ikonLangkah[i], color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_judulLangkah[i], style: const TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: kTinta)),
              Text(
                i == 0
                    ? 'Nama, email, dan nomor HP kamu.'
                    : i == 1
                        ? 'Terhubung ke lingkungan RT/RW tempat tinggalmu.'
                        : 'Jaga akunmu dengan kata sandi yang kuat.',
                style: const TextStyle(fontSize: 12.5, color: kAbu, height: 1.35),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _halamanDataDiri() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _kepalaLangkah(0),
          _label('Nama Lengkap'),
          TextField(
            controller: _nama,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(hintText: 'Nama sesuai KTP', prefixIcon: Icon(Icons.person_rounded, size: 20)),
          ),
          _label('Email'),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(hintText: 'nama@email.com', prefixIcon: Icon(Icons.mail_rounded, size: 20)),
          ),
          _label('Nomor HP (opsional)'),
          TextField(
            controller: _hp,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(hintText: '08xxxxxxxxxx', prefixIcon: Icon(Icons.phone_rounded, size: 20)),
          ),
          _kotakGalat(),
        ],
      ),
    );
  }

  Widget _halamanAlamat() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _kepalaLangkah(1),
          _label('RT / RW Tempat Tinggal'),
          DropdownButtonFormField<Rt>(
            value: _rtPilihan,
            decoration: const InputDecoration(prefixIcon: Icon(Icons.location_on_rounded, size: 20)),
            hint: const Text('Memuat daftar RT...'),
            items: _daftarRt.map((rt) => DropdownMenuItem(value: rt, child: Text(rt.label))).toList(),
            onChanged: (v) => setState(() => _rtPilihan = v),
          ),
          _label('Alamat / Nomor Rumah'),
          TextField(
            controller: _rumah,
            decoration: const InputDecoration(hintText: 'Mis. Blok F15 No. 23', prefixIcon: Icon(Icons.house_rounded, size: 20)),
          ),
          Container(
            margin: const EdgeInsets.only(top: 18),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(14)),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_user_rounded, size: 19, color: kBiru),
                SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Akun barumu akan diverifikasi Pak RT agar hanya warga asli lingkungan ini yang terdaftar.',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF1E40AF), height: 1.45),
                  ),
                ),
              ],
            ),
          ),
          _kotakGalat(),
        ],
      ),
    );
  }

  Widget _halamanKeamanan() {
    final skor = _skorSandi;
    final labelSkor = skor <= 1 ? 'Lemah' : (skor <= 3 ? 'Sedang' : 'Kuat');
    final warnaSkor = skor <= 1
        ? const Color(0xFFDC2626)
        : (skor <= 3 ? const Color(0xFFD97706) : const Color(0xFF059669));
    Widget syarat(String teks, bool ok) => Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Row(
            children: [
              Icon(ok ? Icons.check_circle_rounded : Icons.circle_outlined,
                  size: 15, color: ok ? const Color(0xFF059669) : const Color(0xFFCBD5E1)),
              const SizedBox(width: 7),
              Text(teks, style: TextStyle(fontSize: 12.5, color: ok ? const Color(0xFF065F46) : kAbu)),
            ],
          ),
        );
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _kepalaLangkah(2),
          _label('Kata Sandi'),
          TextField(
            controller: _password,
            obscureText: !_lihatSandi,
            decoration: InputDecoration(
              hintText: 'Minimal 8 karakter',
              prefixIcon: const Icon(Icons.lock_rounded, size: 20),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _lihatSandi = !_lihatSandi),
                icon: Icon(_lihatSandi ? Icons.visibility_off_rounded : Icons.visibility_rounded, size: 20),
              ),
            ),
          ),
          if (_password.text.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: List.generate(4, (i) {
                final aktif = skor >= i + 1;
                return Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 6,
                    margin: EdgeInsets.only(right: i == 3 ? 0 : 6),
                    decoration: BoxDecoration(
                      color: aktif ? warnaSkor : const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 7),
            Text('Kekuatan kata sandi: $labelSkor',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: warnaSkor)),
            syarat('Minimal 8 karakter', _password.text.length >= 8),
            syarat('Mengandung angka', RegExp(r'[0-9]').hasMatch(_password.text)),
            syarat('Mengandung huruf besar', RegExp(r'[A-Z]').hasMatch(_password.text)),
          ],
          _label('Konfirmasi Kata Sandi'),
          TextField(
            controller: _konfirmasi,
            obscureText: !_lihatSandi,
            decoration: const InputDecoration(hintText: 'Ulangi kata sandi', prefixIcon: Icon(Icons.lock_reset_rounded, size: 20)),
          ),
          _kotakGalat(),
        ],
      ),
    );
  }

  Widget _layarSukses() {
    return Container(
      decoration: const BoxDecoration(gradient: gradBiru),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 34),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.4, end: 1),
                duration: const Duration(milliseconds: 650),
                curve: Curves.elasticOut,
                builder: (_, skala, anak) => Transform.scale(scale: skala, child: anak),
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 30, offset: const Offset(0, 14))],
                  ),
                  child: const Icon(Icons.check_rounded, size: 52, color: Color(0xFF059669)),
                ),
              ),
              const SizedBox(height: 26),
              const Text('Akun Berhasil Dibuat!',
                  style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'Selamat datang di Info Warga, ${_nama.text.trim()}.\nKamu langsung masuk ke beranda...',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13.5, height: 1.55),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_sukses) return Scaffold(body: _layarSukses());
    return Scaffold(
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _latar,
            builder: (context, _) {
              final t = Curves.easeInOut.transform(_latar.value);
              return Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: const [Color(0xFF172554), Color(0xFF1E40AF), Color(0xFF2563EB), Color(0xFF38BDF8)],
                          stops: const [0, 0.42, 0.75, 1],
                          begin: Alignment(-1 + 0.3 * t, -1),
                          end: Alignment(1, 1 - 0.3 * t),
                        ),
                      ),
                    ),
                  ),
                  Positioned(top: -50 + 20 * t, right: -40 + 14 * t, child: const _Lingkaran(ukuran: 190, alfa: 0.09)),
                  Positioned(top: 190 - 14 * t, left: -70 + 10 * t, child: const _Lingkaran(ukuran: 140, alfa: 0.06)),
                ],
              );
            },
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 8, 22, 4),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: _kembali,
                        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 21),
                        style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: 0.16)),
                      ),
                      const SizedBox(width: 6),
                      const Apung(jarak: 2.5, durasiMs: 3200, child: LogoBadge(ukuran: 40, diAtasGelap: true)),
                      const SizedBox(width: 11),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Daftar sebagai Warga',
                                style: TextStyle(color: Colors.white, fontSize: 19.5, fontWeight: FontWeight.w800)),
                            Text('Registrasi berbasis alamat RT/RW',
                                style: TextStyle(color: Color(0xFFBFDBFE), fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 14),
                  child: Row(
                    children: [
                      Text('Langkah ${_langkah + 1} dari 3',
                          style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text(_judulLangkah[_langkah],
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12.5)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    children: List.generate(3, (i) {
                      final aktif = i <= _langkah;
                      return Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          height: 5,
                          margin: EdgeInsets.only(right: i == 2 ? 0 : 7),
                          decoration: BoxDecoration(
                            color: aktif ? Colors.white : Colors.white.withValues(alpha: 0.28),
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: kLatar,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: PageView(
                            controller: _halaman,
                            physics: const NeverScrollableScrollPhysics(),
                            onPageChanged: (i) => setState(() {
                              _langkah = i;
                              _galat = null;
                            }),
                            children: [
                              Muncul(tundaMs: 40, child: _halamanDataDiri()),
                              Muncul(tundaMs: 40, child: _halamanAlamat()),
                              Muncul(tundaMs: 40, child: _halamanKeamanan()),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.fromLTRB(22, 12, 22, 18),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                            boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 18, offset: Offset(0, -6))],
                          ),
                          child: Row(
                            children: [
                              if (_langkah > 0)
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: OutlinedButton(
                                      onPressed: _memuat ? null : _kembali,
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(vertical: 15),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                        side: const BorderSide(color: kGaris),
                                        foregroundColor: kTinta,
                                      ),
                                      child: const Text('Kembali', style: TextStyle(fontWeight: FontWeight.w700)),
                                    ),
                                  ),
                                ),
                              Expanded(
                                flex: _langkah > 0 ? 2 : 1,
                                child: TombolGradien(
                                  label: _langkah < 2 ? 'Lanjut' : 'Daftar & Masuk',
                                  memuat: _memuat,
                                  onTekan: _memuat ? null : _lanjut,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Lingkaran dekorasi lembut di atas gradien.
class _Lingkaran extends StatelessWidget {
  final double ukuran;
  final double alfa;
  const _Lingkaran({required this.ukuran, required this.alfa});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: alfa)),
    );
  }
}

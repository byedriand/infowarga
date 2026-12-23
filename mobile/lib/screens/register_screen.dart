import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';
import '../tema.dart';
import 'login_screen.dart';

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
  String? _galat;

  static const _judulLangkah = ['Data Diri', 'Alamat Tinggal', 'Keamanan Akun'];
  static const _ikonLangkah = [Icons.person_rounded, Icons.home_rounded, Icons.shield_rounded];

  @override
  void initState() {
    super.initState();
    _latar = AnimationController(vsync: this, duration: const Duration(seconds: 8))..value = 0.3;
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
      final hp = _hp.text.replaceAll(RegExp(r'[^0-9+]'), '');
      if (hp.isEmpty) return 'Nomor HP aktif wajib diisi ya.';
      if (!RegExp(r'^(\+62|62|0)8\d{7,12}$').hasMatch(hp)) {
        return 'Nomor HP tidak valid. Gunakan nomor aktif, contoh 081234567890.';
      }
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
      final pesan = await api.register(
        idRt: _rtPilihan!.id,
        nama: _nama.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        nomorRumah: _rumah.text.trim().isEmpty ? null : _rumah.text.trim(),
        nomorHp: _hp.text.trim(),
      );
      if (!mounted) return;
      setState(() => _memuat = false);
      await tampilPerayaan(
        context,
        judul: 'Satu Langkah Lagi!',
        pesan: '$pesan\nSetelah terverifikasi, masuk dengan email dan kata sandi yang baru kamu buat.',
        ikon: Icons.how_to_reg_rounded,
        gradien: gradHijau,
      );
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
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
        child: Text(teks, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: Colors.white.withValues(alpha: 0.92))),
      );

  Widget _kotakGalat() {
    if (_galat == null) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFDC2626).withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF87171).withValues(alpha: 0.55)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_rounded, size: 18, color: Color(0xFFFCA5A5)),
          const SizedBox(width: 8),
          Expanded(child: Text(_galat!, style: const TextStyle(color: Color(0xFFFECACA), fontSize: 13, height: 1.4))),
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
              Text(_judulLangkah[i], style: const TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: Colors.white)),
              Text(
                i == 0
                    ? 'Nama, Gmail aktif, dan nomor HP aktif kamu.'
                    : i == 1
                        ? 'Terhubung ke lingkungan RT/RW tempat tinggalmu.'
                        : 'Jaga akunmu dengan kata sandi yang kuat.',
                style: TextStyle(fontSize: 12.5, color: Colors.white.withValues(alpha: 0.72), height: 1.35),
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
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            decoration: dekorasiKaca('Nama', Icons.person_rounded, petunjuk: 'Nama sesuai KTP'),
          ),
          _label('Gmail Aktif'),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            decoration: dekorasiKaca('Email', Icons.mail_rounded, petunjuk: 'nama@gmail.com'),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Row(
              children: [
                const Icon(Icons.mark_email_read_rounded, size: 14, color: Color(0xFF7DD3FC)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text('Tautan aktivasi akun dikirim ke Gmail ini.',
                      style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          _label('Nomor HP Aktif'),
          TextField(
            controller: _hp,
            keyboardType: TextInputType.phone,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            decoration: dekorasiKaca('HP', Icons.phone_rounded, petunjuk: '08xxxxxxxxxx'),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Row(
              children: [
                const Icon(Icons.verified_user_rounded, size: 14, color: Color(0xFF7DD3FC)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text('Nomor aktif milikmu sendiri — diverifikasi Pak RT.',
                      style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w600)),
                ),
              ],
            ),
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
            dropdownColor: const Color(0xFF1E40AF),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            iconEnabledColor: const Color(0xFF7DD3FC),
            decoration: dekorasiKaca('RT', Icons.location_on_rounded, petunjuk: 'Pilih RT / RW'),
            hint: Text('Memuat daftar RT...', style: TextStyle(color: Colors.white.withValues(alpha: 0.55))),
            items: _daftarRt.map((rt) => DropdownMenuItem(value: rt, child: Text(rt.label))).toList(),
            onChanged: (v) => setState(() => _rtPilihan = v),
          ),
          _label('Alamat / Nomor Rumah'),
          TextField(
            controller: _rumah,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            decoration: dekorasiKaca('Rumah', Icons.house_rounded, petunjuk: 'Mis. Blok F15 No. 23'),
          ),
          Container(
            margin: const EdgeInsets.only(top: 18),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white.withValues(alpha: 0.24))),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_user_rounded, size: 19, color: Color(0xFF7DD3FC)),
                SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Akun barumu akan diverifikasi Pak RT agar hanya warga asli lingkungan ini yang terdaftar.',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFFDBEAFE), height: 1.45),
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
                  size: 15, color: ok ? const Color(0xFF34D399) : Colors.white.withValues(alpha: 0.35)),
              const SizedBox(width: 7),
              Text(teks, style: TextStyle(fontSize: 12.5, color: ok ? const Color(0xFFA7F3D0) : Colors.white.withValues(alpha: 0.65))),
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
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            decoration: dekorasiKaca(
              'Sandi',
              Icons.lock_rounded,
              petunjuk: 'Minimal 8 karakter',
              akhir: IconButton(
                onPressed: () => setState(() => _lihatSandi = !_lihatSandi),
                icon: Icon(
                  _lihatSandi ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                  size: 20,
                  color: Colors.white.withValues(alpha: 0.75),
                ),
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
                      color: aktif ? warnaSkor : Colors.white.withValues(alpha: 0.18),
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
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            decoration: dekorasiKaca('Konfirmasi', Icons.lock_reset_rounded, petunjuk: 'Ulangi kata sandi'),
          ),
          _kotakGalat(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withValues(alpha: 0.16),
                          Colors.white.withValues(alpha: 0.07),
                        ],
                      ),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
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
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                            border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.20))),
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
                                        side: BorderSide(color: Colors.white.withValues(alpha: 0.40)),
                                        foregroundColor: Colors.white,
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

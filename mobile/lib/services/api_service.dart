import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config.dart';
import '../models/models.dart';

class ApiException implements Exception {
  final String pesan;
  final bool jaringan;
  ApiException(this.pesan, {this.jaringan = false});
  @override
  String toString() => pesan;
}

class ApiService {
  String? _token;

  Future<void> muatToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
  }

  bool get sudahLogin => _token != null;

  Future<void> _simpanToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<void> hapusToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  dynamic _decode(http.Response res) {
    final body = res.body.isEmpty ? null : jsonDecode(res.body);
    if (res.statusCode >= 200 && res.statusCode < 300) return body;
    String pesan = 'Terjadi kesalahan (${res.statusCode}).';
    if (body is Map && body['errors'] is Map) {
      final errs = body['errors'] as Map;
      if (errs.isNotEmpty) pesan = (errs.values.first as List).first.toString();
    } else if (body is Map && body['message'] != null) {
      pesan = body['message'].toString();
    }
    throw ApiException(pesan);
  }

  // Semua panggilan dibungkus: timeout 15 detik + pesan ramah saat offline.
  Future<dynamic> _panggil(Future<http.Response> Function() aksi) async {
    try {
      return _decode(await aksi().timeout(const Duration(seconds: 15)));
    } on ApiException {
      rethrow;
    } catch (_) {
      throw ApiException(
        'Tidak ada koneksi ke server. Periksa internet/Wi-Fi kamu, lalu coba lagi.',
        jaringan: true,
      );
    }
  }

  Future<dynamic> _get(String path) =>
      _panggil(() => http.get(Uri.parse('$kBaseUrl$path'), headers: _headers));

  Future<dynamic> _post(String path, Map<String, dynamic> data) => _panggil(
      () => http.post(Uri.parse('$kBaseUrl$path'), headers: _headers, body: jsonEncode(data)));

  Future<dynamic> _delete(String path) =>
      _panggil(() => http.delete(Uri.parse('$kBaseUrl$path'), headers: _headers));

  Future<List<Rt>> daftarRt() async {
    final data = await _get('/rt') as List;
    return data.map((e) => Rt.fromJson(e)).toList();
  }

  Future<Pengguna> login(String email, String password) async {
    final data = await _post('/login', {'email': email, 'password': password}) as Map<String, dynamic>;
    await _simpanToken(data['token'] as String);
    return Pengguna.fromJson(data['pengguna']);
  }

  Future<String> register({
    required int nomorRt, required int nomorRw, required String nama, required String email, required String password,
    String? nomorRumah, String? nomorHp,
  }) async {
    final data = await _post('/register', {
      'nomor_rt': nomorRt, 'nomor_rw': nomorRw, 'nama': nama, 'email': email, 'password': password,
      'nomor_rumah': nomorRumah, 'nomor_hp': nomorHp,
    }) as Map<String, dynamic>;
    return (data['pesan'] ?? 'Pendaftaran diterima. Periksa Gmail kamu untuk verifikasi.') as String;
  }

  Future<String> lupaSandi(String email) async {
    final data = await _post('/lupa-sandi', {'email': email}) as Map<String, dynamic>;
    return (data['pesan'] ?? 'Tautan atur ulang dikirim ke Gmail kamu.') as String;
  }

  Future<String> kirimUlangVerifikasi(String email) async {
    final data = await _post('/kirim-ulang-verifikasi', {'email': email}) as Map<String, dynamic>;
    return (data['pesan'] ?? 'Tautan verifikasi baru dikirim ke Gmail kamu.') as String;
  }

  Future<Pengguna> profil() async => Pengguna.fromJson(await _get('/profil'));

  Future<void> simpanTokenFcm(String token) async {
    await _post('/notifikasi/token', {'token': token});
  }

  Future<Pengguna> perbaruiProfil({
    required String nama,
    String? nomorRumah,
    String? nomorHp,
    List<int>? fotoBytes,
    bool hapusFoto = false,
  }) async {
    final req = http.MultipartRequest('POST', Uri.parse('$kBaseUrl/profil'));
    req.headers['Accept'] = 'application/json';
    if (_token != null) req.headers['Authorization'] = 'Bearer $_token';
    req.fields['nama'] = nama;
    req.fields['nomor_rumah'] = nomorRumah ?? '';
    req.fields['nomor_hp'] = nomorHp ?? '';
    if (hapusFoto) req.fields['hapus_foto'] = '1';
    if (fotoBytes != null) {
      req.files.add(http.MultipartFile.fromBytes('foto', fotoBytes, filename: 'foto-profil.jpg'));
    }
    final res = await http.Response.fromStream(await req.send());
    return Pengguna.fromJson(_decode(res) as Map<String, dynamic>);
  }

  Future<void> logout() async {
    try { await _post('/logout', {}); } catch (_) {}
    await hapusToken();
  }

  Future<List<Pengumuman>> pengumuman() async {
    final data = await _get('/pengumuman') as List;
    return data.map((e) => Pengumuman.fromJson(e)).toList();
  }

  Future<List<Berita>> berita() async {
    final data = await _get('/berita') as List;
    return data.map((e) => Berita.fromJson(e)).toList();
  }

  Future<List<Aspirasi>> aspirasiSaya({bool arsip = false}) async {
    final data = await _get(arsip ? '/aspirasi?arsip=1' : '/aspirasi') as List;
    return data.map((e) => Aspirasi.fromJson(e)).toList();
  }

  Future<void> arsipkanAspirasi(int id) async {
    await _post('/aspirasi/$id/arsipkan', {});
  }

  Future<void> kembalikanAspirasi(int id) async {
    await _post('/aspirasi/$id/kembalikan', {});
  }

  Future<Aspirasi> detailAspirasi(int id) async =>
      Aspirasi.fromJson(await _get('/aspirasi/$id'));

  Future<void> kirimAspirasi(String kategori, String judul, String isi, {List<int>? lampiranBytes, String? namaLampiran}) async {
    if (lampiranBytes == null) {
      await _post('/aspirasi', {'kategori': kategori, 'judul': judul, 'isi': isi});
      return;
    }
    final req = http.MultipartRequest('POST', Uri.parse('$kBaseUrl/aspirasi'));
    req.headers['Accept'] = 'application/json';
    if (_token != null) req.headers['Authorization'] = 'Bearer $_token';
    req.fields['kategori'] = kategori;
    req.fields['judul'] = judul;
    req.fields['isi'] = isi;
    req.files.add(http.MultipartFile.fromBytes('gambar', lampiranBytes, filename: namaLampiran ?? 'lampiran-aspirasi.jpg'));
    final res = await http.Response.fromStream(await req.send());
    _decode(res);
  }

  Future<List<NotifikasiItem>> notifikasi() async {
    final data = await _get('/notifikasi') as List;
    return data.map((e) => NotifikasiItem.fromJson(e)).toList();
  }

  Future<int> notifikasiBelumDibaca() async {
    final data = await _get('/notifikasi/belum-dibaca') as Map<String, dynamic>;
    return data['belum_dibaca'] as int;
  }

  Future<void> bacaNotifikasi(int idPenerima) async {
    await _post('/notifikasi/$idPenerima/baca', {});
  }

  Future<void> bacaSemuaNotifikasi() async {
    await _post('/notifikasi/baca-semua', {});
  }

  Future<void> hapusNotifikasi(int idPenerima) async {
    await _delete('/notifikasi/$idPenerima');
  }

  Future<void> hapusSemuaNotifikasi() async {
    await _delete('/notifikasi');
  }
}

final api = ApiService();

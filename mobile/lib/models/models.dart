// Lampiran kini bisa berupa foto maupun dokumen; dua fungsi ini membedakannya dari URL-nya.
bool urlLampiranGambar(String? url) {
  if (url == null) return false;
  final b = url.split('?').first.toLowerCase();
  return b.endsWith('.jpg') || b.endsWith('.jpeg') || b.endsWith('.png') || b.endsWith('.webp') || b.endsWith('.gif');
}

String? namaLampiranDariUrl(String? url) {
  if (url == null) return null;
  return Uri.decodeComponent(url.split('?').first.split('/').last);
}

class Rt {
  final int id;
  final String nomorRt, nomorRw, namaWilayah;
  Rt({required this.id, required this.nomorRt, required this.nomorRw, required this.namaWilayah});
  factory Rt.fromJson(Map<String, dynamic> j) => Rt(
        id: j['id'], nomorRt: j['nomor_rt'], nomorRw: j['nomor_rw'], namaWilayah: j['nama_wilayah']);
  String get label => 'RT $nomorRt / RW $nomorRw — $namaWilayah';
}

class Pengguna {
  final int id;
  final String nama, email, peran;
  final String? nomorRumah, nomorHp, fotoUrl;
  final bool terverifikasi;
  final Rt? rt;
  Pengguna({required this.id, required this.nama, required this.email, required this.peran, this.nomorRumah, this.nomorHp, this.fotoUrl, this.rt, this.terverifikasi = false});
  factory Pengguna.fromJson(Map<String, dynamic> j) => Pengguna(
        id: j['id'], nama: j['nama'], email: j['email'], peran: j['peran'],
        nomorRumah: j['nomor_rumah'], nomorHp: j['nomor_hp'], fotoUrl: j['foto_url'] as String?,
        terverifikasi: j['terverifikasi'] == true || j['terverifikasi'] == 1,
        rt: j['rt'] != null ? Rt.fromJson(j['rt']) : null);
}

class Pengumuman {
  final int id;
  final String judul, isi;
  final DateTime tanggalTerbit;
  final String penerbit;
  final String? penerbitPeran;
  final String? gambarUrl;
  Pengumuman({required this.id, required this.judul, required this.isi, required this.tanggalTerbit, required this.penerbit, this.penerbitPeran, this.gambarUrl});
  factory Pengumuman.fromJson(Map<String, dynamic> j) => Pengumuman(
        id: j['id'], judul: j['judul'], isi: j['isi'],
        tanggalTerbit: DateTime.parse(j['tanggal_terbit']).toLocal(),
        penerbit: (j['penerbit']?['nama'] ?? 'Pengurus RT') as String,
        penerbitPeran: j['penerbit']?['peran'] as String?,
        gambarUrl: j['gambar_url'] as String?);
  // Label penanda penulis sesuai peran pengurus, bukan nama akun mentah.
  String get labelPenerbit => switch (penerbitPeran) {
        'pak_rt' => 'Pak RT',
        'sekretaris' => 'Sekretaris RT',
        _ => penerbit,
      };
  bool get lampiranGambar => urlLampiranGambar(gambarUrl);
  String? get namaLampiran => namaLampiranDariUrl(gambarUrl);
}

class Berita {
  final int id;
  final String kategori, judul, deskripsi;
  final DateTime tanggalLaporan;
  final String? pelapor, pelaporPeran;
  final String? gambarUrl;
  Berita({required this.id, required this.kategori, required this.judul, required this.deskripsi, required this.tanggalLaporan, this.pelapor, this.pelaporPeran, this.gambarUrl});
  factory Berita.fromJson(Map<String, dynamic> j) => Berita(
        id: j['id'], kategori: j['kategori'], judul: j['judul'], deskripsi: j['deskripsi'],
        tanggalLaporan: DateTime.parse(j['tanggal_laporan']).toLocal(),
        pelapor: j['pelapor']?['nama'] as String?,
        pelaporPeran: j['pelapor']?['peran'] as String?,
        gambarUrl: j['gambar_url'] as String?);
  String get labelPelapor => switch (pelaporPeran) {
        'pak_rt' => 'Pak RT',
        'sekretaris' => 'Sekretaris RT',
        _ => pelapor ?? 'Pengurus RT',
      };
  bool get lampiranGambar => urlLampiranGambar(gambarUrl);
  String? get namaLampiran => namaLampiranDariUrl(gambarUrl);
}

class RiwayatStatus {
  final String status;
  final String? catatan;
  final DateTime waktu;
  final String? gambarUrl;
  RiwayatStatus({required this.status, this.catatan, required this.waktu, this.gambarUrl});
  factory RiwayatStatus.fromJson(Map<String, dynamic> j) => RiwayatStatus(
        status: j['status'], catatan: j['catatan'], waktu: DateTime.parse(j['created_at']).toLocal(),
        gambarUrl: j['gambar_url'] as String?);
  bool get lampiranGambar => urlLampiranGambar(gambarUrl);
  String? get namaLampiran => namaLampiranDariUrl(gambarUrl);
}

class Aspirasi {
  final int id;
  final String kategori, judul, isi, status;
  final DateTime dibuat;
  final String? gambarUrl;
  final bool terarsipWarga;
  final List<RiwayatStatus> riwayat;
  Aspirasi({required this.id, required this.kategori, required this.judul, required this.isi, required this.status, required this.dibuat, this.gambarUrl, this.terarsipWarga = false, this.riwayat = const []});
  factory Aspirasi.fromJson(Map<String, dynamic> j) => Aspirasi(
        id: j['id'], kategori: j['kategori'], judul: j['judul'], isi: j['isi'], status: j['status'],
        gambarUrl: j['gambar_url'] as String?,
        terarsipWarga: j['diarsipkan_warga_pada'] != null,
        dibuat: DateTime.parse(j['created_at']).toLocal(),
        riwayat: ((j['riwayat_status'] as List?) ?? []).map((e) => RiwayatStatus.fromJson(e)).toList());
  static const Map<String, String> labelStatus = {
    'menunggu': 'Menunggu',
    'divalidasi': 'Divalidasi',
    'diterima': 'Diterima',
    'dapat_ditangani_rt': 'Dapat Ditangani RT',
    'sedang_ditindaklanjuti': 'Sedang Ditindaklanjuti',
    'selesai': 'Selesai',
  };
bool get lampiranGambar => urlLampiranGambar(gambarUrl);
  String? get namaLampiran => namaLampiranDariUrl(gambarUrl);
  String get label => labelStatus[status] ?? status;
}

class NotifikasiItem {
  final int idPenerima;
  final String judul, pesan, jenis;
  final bool sudahDibaca;
  final DateTime waktu;
  NotifikasiItem({required this.idPenerima, required this.judul, required this.pesan, required this.jenis, required this.sudahDibaca, required this.waktu});
  factory NotifikasiItem.fromJson(Map<String, dynamic> j) {
    final n = j['notifikasi'] as Map<String, dynamic>;
    return NotifikasiItem(
      idPenerima: j['id'], judul: n['judul'], pesan: n['pesan'], jenis: n['jenis'],
      sudahDibaca: j['sudah_dibaca'] == true || j['sudah_dibaca'] == 1,
      waktu: DateTime.parse(j['created_at']).toLocal());
  }
}

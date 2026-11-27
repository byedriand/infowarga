# Info Warga — Aplikasi Mobile Warga + Dashboard Web Pengurus

Dibangun mengikuti ketentuan Proposal UTS Startup Digital Info Warga (Kelompok 1):

| Bagian | Teknologi (sesuai proposal) | Isi |
|---|---|---|
| Aplikasi mobile (Warga) | Flutter + Dart | Login/registrasi berbasis alamat RT/RW, Beranda, Pengumuman, Berita Penting + notifikasi, Aspirasi + lacak status, Profil |
| Website publik + Dashboard Pengurus | Laravel (PHP) + Blade + Tailwind CSS | Landing page publik, dashboard CRUD Pak RT & Sekretaris RT |
| API | Laravel Sanctum (REST) | Jembatan aplikasi mobile ke basis data yang sama |
| Basis data | PostgreSQL (MySQL juga didukung lewat .env) | 9 entitas sesuai ERD proposal: RT, PENGGUNA, ASPIRASI, RIWAYAT_STATUS_ASPIRASI, LAPORAN_BERITA, PENGUMUMAN, NOTIFIKASI, PENERIMA_NOTIFIKASI, RIWAYAT_AKTIVITAS |

## Aturan peran (persis proposal)
- **Warga** — hanya lewat aplikasi mobile. Membaca pengumuman & berita penting, mengirim aspirasi, memantau status aspirasinya sendiri.
- **Sekretaris RT** — dashboard web. Boleh menerbitkan pengumuman & berita operasional, **TIDAK bisa melihat isi aspirasi warga** (di dashboard tampil terkunci, di server pun ditolak).
- **Pak RT** — dashboard web, admin utama. Satu-satunya yang bisa melihat semua aspirasi dan mengubah statusnya.

Alur status aspirasi: Menunggu -> Divalidasi -> Diterima -> Dapat Ditangani RT -> Sedang Ditindaklanjuti -> Selesai.

## Landing page & login pengurus
- Alamat `/` adalah landing page publik: perkenalan Info Warga + tombol **Unduh Aplikasi**.
  Di landing page **tidak ada** tombol/menu login pengurus.
- Login pengurus hanya lewat alamat khusus yang tidak ditautkan di mana pun: `/pengurus/masuk`.
  Bagikan alamat itu hanya ke Pak RT & Sekretaris.

## Cara menjalankan
1. Backend + web: baca `backend-web/SETUP.md` (Laravel dibuat dulu dengan composer, lalu folder di sini ditimpa/overlay).
2. Mobile: baca `mobile/SETUP.md` (flutter create, lalu timpa `lib/` + `pubspec.yaml`).

## Akun demo (dari seeder)
| Peran | Email | Kata sandi |
|---|---|---|
| Pak RT | pakrt@infowarga.test | password |
| Sekretaris RT | sekretaris@infowarga.test | password |
| Warga (mobile) | warga@infowarga.test | password |

RT percontohan pada seeder: RT 005 / RW 012, Jl. Pluto Utara (sesuai wilayah survei proposal).

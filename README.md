# Info Warga — Aplikasi Mobile Warga + Dashboard Web Pengurus

![Laravel](https://img.shields.io/badge/Laravel-12.x-FF2D20?logo=laravel&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-8.2%2B-777BB4?logo=php&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.x-06B6D4?logo=tailwindcss&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![License](https://img.shields.io/badge/License-Academic%20%2F%20MIT-green)

Dibangun mengikuti ketentuan Proposal UTS Startup Digital Info Warga (Kelompok 1): aplikasi informasi & komunikasi lingkungan RT/RW dengan pemisahan platform yang tegas — **warga memakai aplikasi mobile, pengurus memakai dashboard web**.

| Bagian | Teknologi (sesuai proposal) | Isi |
|---|---|---|
| Aplikasi mobile (Warga) | Flutter + Dart | Login/registrasi berbasis alamat RT/RW, Beranda, Pengumuman, Berita Penting + notifikasi, Aspirasi + lacak status, Profil |
| Website publik + Dashboard Pengurus | Laravel (PHP) + Blade + Tailwind CSS | Landing page publik, dashboard CRUD Pak RT & Sekretaris RT |
| API | Laravel Sanctum (REST) | Jembatan aplikasi mobile ke basis data yang sama |
| Basis data | PostgreSQL (target proposal; SQLite/MySQL didukung lewat .env) | 9 entitas sesuai ERD proposal: RT, PENGGUNA, ASPIRASI, RIWAYAT_STATUS_ASPIRASI, LAPORAN_BERITA, PENGUMUMAN, NOTIFIKASI, PENERIMA_NOTIFIKASI, RIWAYAT_AKTIVITAS |

## Aturan peran (persis proposal)
- **Warga** — hanya lewat aplikasi mobile. Membaca pengumuman & berita penting, mengirim aspirasi, memantau status aspirasinya sendiri.
- **Sekretaris RT** — dashboard web. Boleh menerbitkan pengumuman & berita operasional, **TIDAK bisa melihat isi aspirasi warga** (di dashboard tampil terkunci, di server pun ditolak).
- **Pak RT** — dashboard web, admin utama. Satu-satunya yang bisa melihat semua aspirasi dan mengubah statusnya.

Alur status aspirasi (6 tahap): Menunggu → Divalidasi → Diterima → Dapat Ditangani RT → Sedang Ditindaklanjuti → Selesai.

## Landing page & login pengurus
- Alamat `/` adalah landing page publik: perkenalan Info Warga, fitur, alur aspirasi, data survei warga, tim, dan tombol **Unduh Aplikasi**.
  Di landing page **tidak ada** tombol/menu login pengurus.
- Login pengurus hanya lewat alamat khusus yang tidak ditautkan di mana pun: `/pengurus/masuk`.
  Bagikan alamat itu hanya ke Pak RT & Sekretaris.

## Status pengembangan (per 27 November 2026)

**Selesai & terverifikasi berjalan:**
- [x] Backend Laravel: 8 migrasi (9 entitas ERD), model, middleware peran, API Sanctum (auth, pengumuman, berita, aspirasi, notifikasi), seeder data percontohan RT 005/RW 012 Jl. Pluto Utara.
- [x] Landing page publik v3: desain modern beranimasi, logo resmi, statistik survei 25 warga, seksi Tim Kelompok 1; tombol unduh navbar dihapus sesuai masukan.
- [x] Aplikasi mobile berfungsi penuh di HP Android (Poco F7): login warga → data pengumuman/berita/aspirasi tampil dari API.
- [x] Redesign UI mobile v2 mengikuti prototipe proposal (Bab 4.3): header logo + lonceng + avatar, navigasi 6 tab (Beranda, Pengumuman, Berita, Aspirasi, Notifikasi, Profil), kartu Berita Penting, grid menu, filter aspirasi, linimasa status 6 tahap, tema premium selaras landing web. Terverifikasi juga via mode web (`flutter run -d chrome`).
- [x] File Docker untuk jalur deploy VPS (`backend-web/Dockerfile` + `docker-compose.yml` dengan PostgreSQL 16) — sesuai proposal, Docker hanya untuk produksi, bukan pengembangan lokal.

**Berikutnya (menuju 100%):**
- [ ] Uji dashboard admin end-to-end: login Pak RT & Sekretaris, CRUD pengumuman/berita, verifikasi berita, ubah status aspirasi, kunci aspirasi untuk Sekretaris.
- [ ] Uji alur aspirasi ujung-ke-ujung: warga mengirim dari mobile → diproses Pak RT di dashboard → status & notifikasi kembali ke mobile.
- [ ] Build APK rilis (`flutter build apk --release`) dan pasang di tombol unduh landing (`public/unduhan/info-warga.apk`).
- [ ] Foto tim & tautan media sosial pada seksi Tim landing; poles akhir landing.
- [ ] Deploy ke VPS dengan Docker + PostgreSQL.

## Cara menjalankan (pengembangan lokal)
1. Backend + web: baca `backend-web/SETUP.md` (buat proyek Laravel dengan composer, lalu timpa dengan folder `backend-web/` di repo ini), `php artisan migrate:fresh --seed`, lalu `php artisan serve`.
   Untuk diakses HP fisik satu WiFi: `php artisan serve --host=0.0.0.0 --port=8000`.
2. Mobile: baca `mobile/SETUP.md` (`flutter create`, lalu timpa `lib/` + `pubspec.yaml`, `flutter pub get`, `flutter run`).
   Di `mobile/lib/config.dart`, `kBaseUrl` bawaan `10.0.2.2` hanya untuk emulator; untuk HP fisik ganti dengan IP LAN laptop pada salinan proyek lokal — **jangan commit IP LAN ke repo**.

## Akun demo (dari seeder)
| Peran | Email | Kata sandi |
|---|---|---|
| Pak RT | pakrt@infowarga.test | password |
| Sekretaris RT | sekretaris@infowarga.test | password |
| Warga (mobile) | warga@infowarga.test | password |

RT percontohan pada seeder: RT 005 / RW 012, Jl. Pluto Utara (sesuai wilayah survei proposal).

## Tim — Kelompok 1
| Nama | NPM | Peran |
|---|---|---|
| Nayla Rabia Gustari | 20241320034 | CEO dan CPO |
| Muhammad Alvin Ramadhan | 20241320035 | CTO |
| Adrian Ronald Daga | 20241320011 | CFO |

## Catatan perjalanan
- 27 Nov 2026 — Proposal dinyatakan final; pembangunan aplikasi dimulai dari prototipe Figma & ketentuan proposal.
- 27 Nov 2026 — Backend + landing berjalan lokal; repo terisi snapshot awal.
- 27 Nov 2026 — Landing v2 (redesign modern) lalu v3 (logo resmi, seksi Tim, perbaikan kontras).
- 27 Nov 2026 — Mobile jalan di HP fisik (toolchain Android dilengkapi manual: cmdline-tools + OpenJDK 21), login & data API tembus.
- 27 Nov 2026 — Redesign UI mobile v2 sesuai prototipe proposal; README diperbarui mengikuti progress.

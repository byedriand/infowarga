<div align="center">

<img src="docs/screenshots/logo.png" alt="Logo Info Warga" width="110">

# Info Warga

### Inspirasi, Aspirasi, Harmoni.

**Satu aplikasi resmi untuk informasi & komunikasi lingkungan RT/RW** — pengumuman tidak lagi tertimbun chat, berita penting sampai ke semua warga, dan aspirasi bisa dipantau statusnya sampai selesai.

![Laravel](https://img.shields.io/badge/Laravel-12.x-FF2D20?logo=laravel&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-8.2%2B-777BB4?logo=php&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.x-06B6D4?logo=tailwindcss&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)
![License](https://img.shields.io/badge/License-Academic%20%2F%20MIT-green)

</div>

---

## Tentang Info Warga

Info Warga dibangun mengikuti Proposal UTS Startup Digital **Kelompok 1** (RT 02 / RW 14, Jl. Pluto Utara), berdasarkan survei nyata terhadap **25 warga** pada November 2026:

| Temuan survei | Angka |
|---|---|
| Warga yang pernah melewatkan informasi penting lingkungan | **88%** |
| Warga yang pernah/kadang kesulitan menyampaikan aspirasi ke pengurus | **80%** |
| Warga yang tertarik wadah aspirasi khusus & menilai aplikasi info RT membantu | **96%** |
| Warga yang bersedia memakai Info Warga | **88%** |

Sumber informasi warga saat ini tersebar di grup WhatsApp (48%) dan pengeras suara masjid (44%) — mudah tertimbun dan tidak terdokumentasi. Info Warga memusatkannya menjadi satu pintu resmi dengan pemisahan platform yang tegas:

- **Warga → aplikasi mobile** (Flutter)
- **Pengurus (Pak RT & Pengurus) → dashboard web** (Laravel + Blade + Tailwind CSS)
- Keduanya terhubung ke basis data yang sama melalui **REST API Laravel Sanctum**

## Galeri Tampilan

**Landing page publik** — perkenalan aplikasi, fitur, alur aspirasi, data survei, dan tim:

![Landing page Info Warga](docs/screenshots/landing.png)

**Dashboard web pengurus & pemrosesan aspirasi:**

![Dashboard Pak RT](docs/screenshots/web-dashboard.png)

![Detail aspirasi](docs/screenshots/web-detail-aspirasi.png)

**Tagihan langganan RT via QRIS:**

![Tagihan langganan](docs/screenshots/web-tagihan.png)

**Aplikasi mobile warga** (bahasa visual biru profesional):

| Beranda | Detail aspirasi & linimasa | Notifikasi |
|---|---|---|
| ![Beranda mobile](docs/screenshots/mobile-beranda.png) | ![Detail aspirasi mobile](docs/screenshots/mobile-detail-aspirasi.png) | ![Notifikasi mobile](docs/screenshots/mobile-notifikasi.png) |

| Masuk sebagai warga | Lupa kata sandi |
|---|---|
| ![Login mobile](docs/screenshots/mobile-login.png) | ![Lupa kata sandi mobile](docs/screenshots/mobile-lupa-sandi.png) |

## Fitur

### Warga (aplikasi mobile)

- **Onboarding 3 slide** + **registrasi wizard 3 langkah** berbasis alamat RT/RW dengan **Gmail aktif + nomor HP aktif wajib**
- **Verifikasi dua lapis**: tautan aktivasi dikirim ke Gmail warga (email resmi dari akun proyek), lalu Pak RT memverifikasi bahwa pendaftar benar warga RT tersebut — aspirasi hanya bisa dikirim setelah keduanya lolos
- **Lupa kata sandi & kirim ulang verifikasi** lewat halaman khusus, tautan reset sekali pakai dikirim ke Gmail
- **Beranda premium**: sapaan real-time mengikuti jam (pagi/siang/sore/malam berikon cuaca), carousel sorotan berita penting & pengumuman terbaru yang digeser manual dengan panah, ubin menu kaca biru berchip ikon gradasi, dan ringkasan aspirasi — di atas latar biru pekat dengan dock navigasi kaca
- **Pengumuman & Berita Penting** dengan lampiran foto/dokumen (nama file tampil sesuai nama aslinya), lembar baca ala aplikasi berita (foto hero, isi per paragraf), dan penanda penerbit (Pak RT / Pengurus RT)
- **Pengalaman modern**: font Plus Jakarta Sans, umpan balik haptik, transisi tab & halaman halus, dan **tanpa animasi otomatis** — aplikasi diam sepenuhnya saat tidak disentuh, sehingga mulus di HP kelas bawah sekalipun
- **Aspirasi berbukti**: warga menyampaikan saran/keluhan/laporan **dengan lampiran foto atau dokumen** (PDF, Word, Excel, ZIP — maks 20 MB), lalu memantau perjalanan statusnya tahap demi tahap
- **Foto bukti dari Pak RT** pada setiap perubahan status — bisa diketuk untuk tampil layar penuh (pinch-to-zoom)
- **Notifikasi**: tandai semua dibaca, geser untuk menghapus, bersihkan semua
- **Profil lengkap**: foto profil, ubah data diri, dan **arsip pribadi** untuk aspirasi yang sudah selesai

### Pak RT (dashboard web — admin utama)

- **Dashboard statistik** + lencana antrean di sidebar (aspirasi menunggu, berita menunggu verifikasi, warga belum terverifikasi) dan riwayat aktivitas berlabel peran
- **CRUD Pengumuman & Berita Penting** dengan lampiran foto/dokumen, pencarian, dan arsip berkala (paginasi)
- **Verifikasi** berita dari Pengurus dan akun warga baru
- **Pemrosesan aspirasi**: ubah status 6 tahap + catatan + **lampiran bukti**; status **Selesai terkunci** (hijau, tidak dapat diubah lagi)
- **Arsip aspirasi** + hapus permanen dua tahap dari dalam arsip
- **Kelola Pengurus**: Pak RT menambahkan akun Pengurus (Gmail aktif masing-masing, kata sandi sementara sekali tampil) dan mengatur ulang kata sandi pengurus/warga yang lupa
- **Profil pengurus**: foto, data diri, dan ganti kata sandi

### Pengurus RT (dashboard web)

- Menerbitkan pengumuman & berita operasional
- **Tidak dapat melihat isi aspirasi warga** — di dashboard tampil terkunci, dan di server pun aksesnya ditolak (sesuai proposal)

## Alur Aspirasi (6 Tahap)

```mermaid
flowchart LR
    A[Menunggu] --> B[Divalidasi]
    B --> C[Diterima]
    C --> D[Dapat Ditangani RT]
    D --> E[Sedang Ditindaklanjuti]
    E --> F[Selesai]
```

Setiap perpindahan tahap tercatat di riwayat dengan waktu, pelaku (berlabel peran), catatan, dan lampiran bukti — warga menerima notifikasi dan dapat mengikuti seluruh perjalanannya dari aplikasi.

## Siklus Hidup Aspirasi

Mengikuti praktik sistem aduan resmi: **data aspirasi tidak pernah dihapus otomatis**, karena aspirasi yang selesai berubah fungsi menjadi catatan & bukti penanganan.

- **Arsip Pak RT** — aspirasi selesai diarsipkan agar daftar aktif rapi; tetap tersimpan dan dapat dikembalikan kapan pun
- **Arsip pribadi warga** — warga menyembunyikan aspirasi selesainya dari daftar sendiri; catatan resmi di Pak RT tidak ikut hilang
- **Hapus permanen** — hanya oleh Pak RT, hanya dari dalam arsip (dua tahap, seperti tempat sampah), beserta seluruh riwayat dan berkas lampirannya

## Aturan Peran & Keamanan

- Login pengurus **tersembunyi**: tidak ditautkan di halaman publik mana pun, hanya melalui alamat khusus `/pengurus/masuk` (di landing tersedia pintasan keyboard untuk pengurus)
- Middleware peran di server: rute detail/status aspirasi khusus Pak RT; isi aspirasi Pengurus dikunci di tampilan **dan** ditolak di server
- API mobile memakai token Sanctum; berkas lampiran dilayani lewat rute media khusus (aman untuk aplikasi web & mobile)
- Validasi unggahan di server: jenis berkas terbatas (gambar & dokumen kantor) maks **20 MB**

## Teknologi & Data

| Bagian | Teknologi |
|---|---|
| Aplikasi mobile (Warga) | Flutter + Dart |
| Website publik + dashboard pengurus | Laravel 12 (PHP 8.2+) + Blade + Tailwind CSS 3 |
| API | Laravel Sanctum (REST) |
| Basis data | PostgreSQL 16 (target produksi via Docker); SQLite untuk pengembangan lokal |
| Deploy | Docker Compose (disiapkan untuk VPS) |

Basis data mengikuti ERD proposal — **9 entitas**: RT, PENGGUNA, ASPIRASI, RIWAYAT_STATUS_ASPIRASI, LAPORAN_BERITA, PENGUMUMAN, NOTIFIKASI, PENERIMA_NOTIFIKASI, RIWAYAT_AKTIVITAS.

## Menjalankan Secara Lokal

1. **Backend + web** — ikuti `backend-web/SETUP.md`: buat proyek Laravel, timpa dengan folder `backend-web/` dari repo ini, `php artisan migrate:fresh --seed`, lalu jalankan server. Di Windows tersedia `InfoWarga-Backend.bat` (dengan pintasan Startup) agar backend menyala otomatis saat login — melayani web di `127.0.0.1:8000` dan API untuk HP di IP LAN.
2. **Mobile** — ikuti `mobile/SETUP.md`: `flutter create`, timpa `lib/` + `pubspec.yaml`, tempatkan `assets/logo.png`, `flutter pub get`, `flutter run`. File `mobile/lib/config.dart` di repo memakai `10.0.2.2` (emulator); untuk HP fisik ganti dengan IP LAN laptop **pada salinan lokal saja — jangan commit IP LAN**.

## Akun Pengurus Awal (dari seeder)

| Peran | Email | Kata sandi |
|---|---|---|
| Pak RT | pakrt@infowarga.test | password |
| Pengurus RT | sekretaris@infowarga.test | password |
| Warga (mobile) | warga@infowarga.test | password |

Wilayah percontohan: RT 02 / RW 14, Jl. Pluto Utara (wilayah survei proposal).

## Status Pengembangan (per 15 Desember 2026)

**Selesai & terverifikasi berjalan ujung-ke-ujung:**

- [x] Backend Laravel: 13 migrasi (9 entitas ERD + foto profil + lampiran + arsip dua sisi), model, middleware peran, API Sanctum, seeder RT 02/RW 14
- [x] Landing page publik: hero beranimasi + mockup HP, statistik survei, alur 6 tahap, seksi Tim, halaman unduh — tanpa tautan login pengurus
- [x] Login pengurus tersembunyi dengan desain premium (jam WIB langsung, kartu sambutan per peran)
- [x] Dashboard pengurus: statistik, lencana antrean sidebar, riwayat aktivitas berlabel peran & jam WIB, modal konfirmasi, toast sukses
- [x] CRUD pengumuman/berita dengan lampiran foto **dan dokumen**, pencarian, arsip, verifikasi berita & warga, edit data warga, profil pengurus
- [x] Pemrosesan aspirasi 6 tahap + lampiran bukti dua arah (warga ↔ Pak RT), tampil foto antar-platform, status Selesai terkunci hijau
- [x] Siklus hidup aspirasi: arsip Pak RT, arsip pribadi warga, hapus permanen dua tahap
- [x] Mobile: onboarding, registrasi wizard, Beranda premium, 6 tab, ubah profil + foto, notifikasi terkelola, penampil foto layar penuh
- [x] Bahasa visual mobile final: satu keluarga biru profesional (kaca + chip ikon gradasi berwarna), kepala tab selaras, kartu notifikasi kaca gelap, lembar baca berita/pengumuman per paragraf
- [x] Kinerja mobile: tanpa animasi otomatis (gerakan hanya dari interaksi), tab tersembunyi berhenti menggambar, gambar didekode seukuran tampil, bayangan dirampingkan
- [x] Nama lampiran tampil sesuai nama file asli di web & mobile
- [x] Zona waktu WIB dipastikan di server; backend menyala otomatis di Windows (pintasan Startup)
- [x] Mobile berjalan di HP fisik (Poco F7) dan mode web; logo resmi transparan di web & mobile

**Menuju 100%:**

- [ ] Build APK rilis dan pasang di tombol unduh landing (`public/unduhan/info-warga.apk`)
- [ ] Uji menyeluruh peran Pengurus (kunci aspirasi di semua rute)
- [ ] Foto tim & tautan media sosial pada seksi Tim landing
- [ ] Deploy ke VPS dengan Docker + PostgreSQL

## Struktur Repo

Repo ini menyimpan **overlay kode tulisan tangan**; proyek Laravel & Flutter lengkap dibuat ulang dari scaffold (lihat SETUP) lalu ditimpa overlay ini.

```
infowarga/
├── backend-web/     # Overlay Laravel: app, routes, views, migrations, SETUP.md
├── mobile/          # Sumber Flutter: lib, pubspec.yaml, SETUP.md
└── docs/screenshots/  # Galeri tampilan aplikasi
```

## Tim — Kelompok 1

| Nama | NPM | Peran |
|---|---|---|
| Nayla Rabia Gustari | 20241320034 | CEO dan CPO |
| Muhammad Alvin Ramadhan | 20241320035 | CTO |
| Adrian Ronald Daga | 20241320011 | CFO |

## Catatan Perjalanan

- **27 Nov 2026** — Proposal final; pembangunan dimulai. Backend + landing berjalan, mobile terpasang di HP fisik, redesign UI sesuai prototipe.
- **29 Nov 2026** — Dashboard & CRUD pengurus dirombak premium; fitur lampiran foto; arsip & pencarian; profil pengurus; zona waktu WIB; onboarding mobile 3 slide; wizard registrasi; rombak total UI mobile.
- **30 Nov 2026** — Onboarding & Beranda premium; ubah profil warga; foto tampil antar-platform (rute media CORS); label peran di semua byline; lencana antrean sidebar; lampiran umum foto + dokumen; backend otomatis; kunci status Selesai; arsip aspirasi dua sisi; README & galeri diperbarui.
- **2 Des 2026** — Galeri screenshot live di repo dengan data contoh yang dirapikan; verifikasi peran Pengurus (isi aspirasi terkunci); kepala dashboard web biru.
- **15 Des 2026** — Bahasa visual mobile dirombak profesional satu keluarga biru (ubin kaca, chip ikon gradasi, pin lokasi merah, DARURAT solid); sapaan real-time berikon cuaca; carousel manual mulus; kepala tab selaras; lembar baca ala aplikasi berita; nama lampiran sesuai file asli; nol animasi otomatis demi kelancaran di HP kelas bawah; paket poles modern (haptik, transisi halus, status bar terang).

<div align="center">

*Info Warga — dikelola Kelompok 1 untuk lingkungan RT 02 / RW 14, Jl. Pluto Utara.*

</div>

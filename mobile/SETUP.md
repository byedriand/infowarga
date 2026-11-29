# Setup Aplikasi Mobile Info Warga (Flutter)

## 1. Buat proyek Flutter (di laptop kamu)
```powershell
flutter create info_warga_mobile
```

## 2. Timpa file
Salin `lib/` dan `pubspec.yaml` dari folder `mobile` ini ke proyek Flutter, timpa yang lama. Lalu:
```powershell
flutter pub get
```

**Logo (file biner, tidak disimpan di repo):** buat folder `assets/` di proyek
Flutter dan simpan logo resmi Info Warga di sana dengan nama persis
`assets/logo.png`. Tanpa file ini build gagal karena pubspec mendaftarkannya.
Ikon peluncur Android (mipmap) dibuat dari logo yang sama.

## 3. Atur alamat API
Edit `lib/config.dart`:
- Emulator Android: `http://10.0.2.2:8000/api` (bawaan)
- HP fisik: IP LAN laptop kamu, mis. `http://192.168.1.10:8000/api`,
  dan jalankan backend dengan `php artisan serve --host=0.0.0.0`

## 4. Jalankan
```powershell
flutter run
```
Login demo: warga@infowarga.test / password

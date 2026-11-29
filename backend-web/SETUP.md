# Setup Backend + Web Info Warga (Laravel)

Folder ini adalah OVERLAY: isinya ditimpa ke proyek Laravel baru. Urutannya:

## 1. Buat proyek Laravel (di laptop kamu)
```powershell
composer create-project laravel/laravel info-warga-web
cd info-warga-web
php artisan install:api
```
`install:api` memasang Laravel Sanctum + routes/api.php (dibutuhkan API mobile).

## 2. Timpa dengan file dari folder ini
Salin isi folder `backend-web` (app/, routes/, database/, resources/) ke dalam
folder proyek Laravel, timpa file yang sama namanya. JANGAN menimpa `.env`,
`composer.json`, dan `vendor/`.

## 3. Daftarkan middleware peran
Di `bootstrap/app.php`, di dalam `->withMiddleware(function (Middleware $middleware) { ... })` tambahkan:
```php
$middleware->alias([
    'peran' => \App\Http\Middleware\RoleMiddleware::class,
]);
```

## 4. Atur database di .env
PostgreSQL (sesuai proposal):
```
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=info_warga
DB_USERNAME=postgres
DB_PASSWORD=isi_sendiri
```
Atau MySQL: ganti DB_CONNECTION=mysql, port 3306.

## 4b. Atur zona waktu di .env (WAJIB agar jam tampil WIB)
Laravel bawaan memakai UTC, jadi semua jam di dashboard & aplikasi tampil
7 jam lebih awal. Tambahkan/ubah baris ini di `.env`:
```
APP_TIMEZONE=Asia/Jakarta
```
Lalu jalankan `php artisan config:clear`. Catatan lama yang sudah tersimpan
saat masih UTC tetap terbaca jam UTC-nya; catatan baru akurat WIB.

## 5. Migrasi + data awal
```powershell
php artisan migrate:fresh --seed
php artisan serve
```
Akun demo: pakrt@infowarga.test / sekretaris@infowarga.test / warga@infowarga.test — semua kata sandi `password`.

## 6. Alamat penting
- Landing page publik: http://127.0.0.1:8000/
- Unduh aplikasi: http://127.0.0.1:8000/unduh-aplikasi (letakkan APK final di public/unduhan/info-warga.apk)
- Login pengurus (tersembunyi, jangan ditautkan): http://127.0.0.1:8000/pengurus/masuk
- API mobile: http://127.0.0.1:8000/api/...

## 7. Tailwind
View memakai Tailwind via CDN + font Plus Jakarta Sans (cukup untuk MVP).
Untuk produksi, ganti dengan build Vite bawaan Laravel.

<?php
use App\Http\Controllers\Api\AspirasiController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\BeritaController;
use App\Http\Controllers\Api\MediaController;
use App\Http\Controllers\Api\NotifikasiController;
use App\Http\Controllers\Api\PengumumanController;
use Illuminate\Support\Facades\Route;

// API untuk aplikasi mobile Info Warga (Flutter).
Route::get('/rt', [AuthController::class, 'daftarRt']);
Route::get('/media/{path}', [MediaController::class, 'tampil'])->where('path', '.*');
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/lupa-sandi', [AuthController::class, 'lupaSandi']);
Route::post('/kirim-ulang-verifikasi', [AuthController::class, 'kirimUlangVerifikasi']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/profil', [AuthController::class, 'profil']);
    Route::post('/profil', [AuthController::class, 'perbaruiProfil']);
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/pengumuman', [PengumumanController::class, 'index']);
    Route::get('/pengumuman/{pengumuman}', [PengumumanController::class, 'show']);
    Route::get('/berita', [BeritaController::class, 'index']);
    Route::get('/berita/{berita}', [BeritaController::class, 'show']);
    Route::get('/aspirasi', [AspirasiController::class, 'index']);
    Route::post('/aspirasi', [AspirasiController::class, 'store']);
    Route::get('/aspirasi/{aspirasi}', [AspirasiController::class, 'show']);
    Route::post('/aspirasi/{aspirasi}/arsipkan', [AspirasiController::class, 'arsipkan']);
    Route::post('/aspirasi/{aspirasi}/kembalikan', [AspirasiController::class, 'kembalikan']);
    Route::get('/notifikasi', [NotifikasiController::class, 'index']);
    Route::post('/notifikasi/token', [NotifikasiController::class, 'simpanToken']);
    Route::get('/notifikasi/belum-dibaca', [NotifikasiController::class, 'jumlahBelumDibaca']);
    Route::post('/notifikasi/{penerima}/baca', [NotifikasiController::class, 'baca']);
    Route::post('/notifikasi/baca-semua', [NotifikasiController::class, 'bacaSemua']);
    Route::delete('/notifikasi/{penerima}', [NotifikasiController::class, 'hapus']);
    Route::delete('/notifikasi', [NotifikasiController::class, 'hapusSemua']);
});

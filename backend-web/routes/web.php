<?php
use App\Http\Controllers\Web\AdminAspirasiController;
use App\Http\Controllers\Web\AdminAuthController;
use App\Http\Controllers\Web\AdminBeritaController;
use App\Http\Controllers\Web\AdminPengumumanController;
use App\Http\Controllers\Web\AdminWargaController;
use App\Http\Controllers\Web\DashboardController;
use App\Http\Controllers\Web\LandingController;
use Illuminate\Support\Facades\Route;

// ---------- Publik: landing page ----------
// Halaman pertama yang dikunjungi semua orang. TIDAK ada login pengurus di sini.
Route::get('/', [LandingController::class, 'index'])->name('landing');
Route::get('/unduh-aplikasi', [LandingController::class, 'unduhAplikasi'])->name('unduh');

// ---------- Login pengurus (tersembunyi, tidak ditautkan dari landing) ----------
Route::get('/pengurus/masuk', [AdminAuthController::class, 'formLogin'])->middleware('guest')->name('pengurus.login');
Route::post('/pengurus/masuk', [AdminAuthController::class, 'login'])->middleware('guest');
Route::post('/pengurus/keluar', [AdminAuthController::class, 'logout'])->middleware('auth')->name('pengurus.logout');

// ---------- Dashboard pengurus ----------
Route::prefix('pengurus')->middleware(['auth', 'peran:pak_rt,sekretaris'])->name('admin.')->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    Route::resource('/pengumuman', AdminPengumumanController::class)->except(['show']);
    Route::resource('/berita', AdminBeritaController::class)->except(['show'])->parameters(['berita' => 'berita']);
    Route::post('/berita/{berita}/verifikasi', [AdminBeritaController::class, 'verifikasi'])
        ->middleware('peran:pak_rt')->name('berita.verifikasi');
    Route::get('/aspirasi', [AdminAspirasiController::class, 'index'])->name('aspirasi.index');
    Route::get('/aspirasi/{aspirasi}', [AdminAspirasiController::class, 'show'])
        ->middleware('peran:pak_rt')->name('aspirasi.show');
    Route::post('/aspirasi/{aspirasi}/status', [AdminAspirasiController::class, 'ubahStatus'])
        ->middleware('peran:pak_rt')->name('aspirasi.status');
    Route::get('/warga', [AdminWargaController::class, 'index'])->name('warga.index');
    Route::post('/warga/{warga}/verifikasi', [AdminWargaController::class, 'verifikasi'])
        ->middleware('peran:pak_rt')->name('warga.verifikasi');
});

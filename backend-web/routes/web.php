<?php
use App\Http\Controllers\Web\AdminAspirasiController;
use App\Http\Controllers\Web\AkunController;
use App\Http\Controllers\Web\AdminAuthController;
use App\Http\Controllers\Web\AdminBeritaController;
use App\Http\Controllers\Web\AdminPengumumanController;
use App\Http\Controllers\Web\AdminPengurusController;
use App\Http\Controllers\Web\AdminTagihanController;
use App\Http\Controllers\Web\AdminWargaController;
use App\Http\Controllers\Web\DashboardController;
use App\Http\Controllers\Web\LandingController;
use App\Http\Controllers\Web\ProfilController;
use Illuminate\Support\Facades\Route;

// ---------- Publik: landing page ----------
// Halaman pertama yang dikunjungi semua orang. TIDAK ada login pengurus di sini.
Route::get('/', [LandingController::class, 'index'])->name('landing');
Route::get('/unduh-aplikasi', [LandingController::class, 'unduhAplikasi'])->name('unduh');

// ---------- Verifikasi email & reset kata sandi warga (tautan dari Gmail) ----------
Route::get('/verifikasi-email/{token}', [AkunController::class, 'verifikasiEmail'])->name('akun.verifikasi');
Route::get('/reset-sandi/{token}', [AkunController::class, 'formReset'])->name('akun.reset.form');
Route::post('/reset-sandi', [AkunController::class, 'reset'])->name('akun.reset');
Route::get('/pengurus/lupa-sandi', [AkunController::class, 'formLupaPengurus'])->name('akun.lupa-pengurus.form');
Route::post('/pengurus/lupa-sandi', [AkunController::class, 'kirimLupaPengurus'])->middleware('throttle:5,10')->name('akun.lupa-pengurus');
Route::get('/konfirmasi-bayar/{pembayaran}', [AdminTagihanController::class, 'konfirmasi'])
    ->middleware('signed')->name('tagihan.konfirmasi');

// ---------- Login pengurus (tersembunyi, tidak ditautkan dari landing) ----------
Route::get('/pengurus/masuk', [AdminAuthController::class, 'formLogin'])->name('pengurus.login');
Route::post('/pengurus/masuk', [AdminAuthController::class, 'login']);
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
    Route::post('/aspirasi/{aspirasi}/arsipkan', [AdminAspirasiController::class, 'arsipkan'])
        ->middleware('peran:pak_rt')->name('aspirasi.arsipkan');
    Route::post('/aspirasi/{aspirasi}/kembalikan', [AdminAspirasiController::class, 'kembalikan'])
        ->middleware('peran:pak_rt')->name('aspirasi.kembalikan');
    Route::delete('/aspirasi/{aspirasi}', [AdminAspirasiController::class, 'hapusPermanen'])
        ->middleware('peran:pak_rt')->name('aspirasi.hapus');
    Route::get('/warga', [AdminWargaController::class, 'index'])->name('warga.index');
    Route::post('/warga/{warga}/verifikasi', [AdminWargaController::class, 'verifikasi'])
        ->middleware('peran:pak_rt')->name('warga.verifikasi');
    Route::get('/warga/{warga}/ubah', [AdminWargaController::class, 'edit'])
        ->middleware('peran:pak_rt')->name('warga.edit');
    Route::put('/warga/{warga}', [AdminWargaController::class, 'update'])
        ->middleware('peran:pak_rt')->name('warga.update');
    Route::post('/warga/{warga}/reset-sandi', [AdminWargaController::class, 'resetSandi'])
        ->middleware('peran:pak_rt')->name('warga.reset-sandi');
    Route::delete('/warga/{warga}', [AdminWargaController::class, 'destroy'])
        ->middleware('peran:pak_rt')->name('warga.destroy');
    Route::get('/pengurus', [AdminPengurusController::class, 'index'])
        ->middleware('peran:pak_rt')->name('pengurus.index');
    Route::post('/pengurus', [AdminPengurusController::class, 'store'])
        ->middleware('peran:pak_rt')->name('pengurus.store');
    Route::post('/pengurus/{pengurus}/reset-sandi', [AdminPengurusController::class, 'resetSandi'])
        ->middleware('peran:pak_rt')->name('pengurus.reset-sandi');
    Route::get('/pengurus/{pengurus}/ubah', [AdminPengurusController::class, 'edit'])
        ->middleware('peran:pak_rt')->name('pengurus.edit');
    Route::put('/pengurus/{pengurus}', [AdminPengurusController::class, 'update'])
        ->middleware('peran:pak_rt')->name('pengurus.update');
    Route::delete('/pengurus/{pengurus}', [AdminPengurusController::class, 'destroy'])
        ->middleware('peran:pak_rt')->name('pengurus.destroy');
    Route::get('/tagihan', [AdminTagihanController::class, 'index'])->name('tagihan.index');
    Route::post('/tagihan', [AdminTagihanController::class, 'store'])->name('tagihan.store');
    Route::delete('/tagihan/{pembayaran}', [AdminTagihanController::class, 'destroy'])->name('tagihan.destroy');
    Route::get('/profil', [ProfilController::class, 'edit'])->name('profil.edit');
    Route::put('/profil', [ProfilController::class, 'update'])->name('profil.update');
    Route::put('/profil/sandi', [ProfilController::class, 'updateSandi'])->name('profil.sandi');
});

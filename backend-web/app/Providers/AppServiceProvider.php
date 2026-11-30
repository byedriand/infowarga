<?php

namespace App\Providers;

use App\Models\Aspirasi;
use App\Models\BeritaPenting;
use App\Models\User;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Zona waktu aplikasi dipatok ke WIB (Asia/Jakarta) di level kode,
        // supaya semua jam yang tercatat dan ditampilkan -- dashboard,
        // riwayat aktivitas, aspirasi, notifikasi -- akurat mengikuti WIB,
        // tidak lagi mundur 7 jam mengikuti bawaan UTC Laravel.
        date_default_timezone_set('Asia/Jakarta');
        config(['app.timezone' => 'Asia/Jakarta']);

        // Lencana jumlah antrean di sidebar pengurus: aspirasi menunggu
        // diproses, berita menunggu verifikasi, warga belum terverifikasi
        // -- terhitung per RT milik pengurus yang sedang masuk.
        View::composer('layouts.admin', function ($view) {
            $u = auth()->user();
            if ($u) {
                $view->with('lencana', [
                    'aspirasi' => Aspirasi::where('id_rt', $u->id_rt)->where('status', 'menunggu')->count(),
                    'berita' => BeritaPenting::where('id_rt', $u->id_rt)->where('status_verifikasi', 'menunggu')->count(),
                    'warga' => User::where('id_rt', $u->id_rt)->where('peran', 'warga')->where('terverifikasi', false)->count(),
                ]);
            }
        });
    }
}

<?php

namespace App\Providers;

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
    }
}

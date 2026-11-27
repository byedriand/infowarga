<?php
namespace App\Support;

use App\Models\RiwayatAktivitas;
use Illuminate\Support\Facades\Auth;

class Aktivitas
{
    public static function catat(string $aktivitas, ?string $keterangan = null): void
    {
        RiwayatAktivitas::create([
            'id_pengguna' => Auth::id(),
            'aktivitas' => $aktivitas,
            'keterangan' => $keterangan,
        ]);
    }
}

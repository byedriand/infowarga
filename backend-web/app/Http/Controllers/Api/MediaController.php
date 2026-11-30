<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Storage;

class MediaController extends Controller
{
    // Menyajikan berkas unggahan (foto pengumuman, berita, profil) lewat
    // aplikasi dengan header CORS terbuka. Berkas statis /storage tidak
    // membawa header CORS, sehingga foto gagal dimuat aplikasi Flutter
    // web (CanvasKit) yang mengambil gambar lintas origin; rute ini
    // memperbaikinya untuk semua konteks (web, Chrome preview, HP).
    public function tampil(string $path)
    {
        abort_unless(Storage::disk('public')->exists($path), 404);
        $mime = Storage::disk('public')->mimeType($path) ?: 'application/octet-stream';
        return response(Storage::disk('public')->get($path), 200, [
            'Content-Type' => $mime,
            'Access-Control-Allow-Origin' => '*',
            'Cache-Control' => 'public, max-age=86400',
        ]);
    }
}

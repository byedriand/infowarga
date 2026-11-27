<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Pengumuman;
use Illuminate\Support\Facades\File;
use Symfony\Component\HttpFoundation\BinaryFileResponse;

class LandingController extends Controller
{
    // Halaman publik. Tidak ada tautan login pengurus di halaman ini.
    public function index()
    {
        $pengumumanTerbaru = Pengumuman::with('penerbit:id,nama,peran')
            ->orderByDesc('tanggal_terbit')->limit(3)->get();
        return view('landing.index', compact('pengumumanTerbaru'));
    }

    // Tombol "Unduh Aplikasi" di landing page.
    public function unduhAplikasi()
    {
        $apk = public_path('unduhan/info-warga.apk');
        if (File::exists($apk)) {
            return response()->download($apk, 'InfoWarga.apk');
        }
        return view('landing.unduh');
    }
}

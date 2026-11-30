<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Aspirasi;
use App\Models\BeritaPenting;
use App\Models\Pengumuman;
use App\Models\RiwayatAktivitas;
use App\Models\User;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();
        $idRt = $user->id_rt;
        $statistik = [
            'warga' => User::where('id_rt', $idRt)->where('peran', 'warga')->count(),
            'pengumuman' => Pengumuman::where('id_rt', $idRt)->count(),
            'berita' => BeritaPenting::where('id_rt', $idRt)->count(),
            'aspirasi_masuk' => Aspirasi::where('id_rt', $idRt)->count(),
            'aspirasi_menunggu' => Aspirasi::where('id_rt', $idRt)->where('status', 'menunggu')->count(),
        ];
        $aspirasiTerbaru = Aspirasi::with('pengirim:id,nama,foto')
            ->where('id_rt', $idRt)->orderByDesc('created_at')->limit(5)->get();
        $aktivitas = RiwayatAktivitas::with('pengguna:id,nama,peran')
            ->orderByDesc('created_at')->limit(5)->get();
        return view('admin.dashboard', compact('statistik', 'aspirasiTerbaru', 'aktivitas', 'user'));
    }
}

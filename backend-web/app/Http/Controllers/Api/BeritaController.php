<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\BeritaPenting;
use Illuminate\Http\Request;

class BeritaController extends Controller
{
    // Warga hanya melihat berita penting yang sudah terverifikasi pengurus.
    public function index(Request $request)
    {
        $list = BeritaPenting::with('pelapor:id,nama,peran')
            ->where('id_rt', $request->user()->id_rt)
            ->where('status_verifikasi', 'terverifikasi')
            ->orderByDesc('tanggal_laporan')->get();
        return response()->json($list);
    }

    public function show(Request $request, BeritaPenting $berita)
    {
        abort_if($berita->id_rt !== $request->user()->id_rt || $berita->status_verifikasi !== 'terverifikasi', 404);
        return response()->json($berita->load('pelapor:id,nama,peran'));
    }
}

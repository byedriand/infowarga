<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Aspirasi;
use App\Models\RiwayatStatusAspirasi;
use App\Support\Aktivitas;
use Illuminate\Http\Request;

class AspirasiController extends Controller
{
    // Warga hanya bisa melihat aspirasinya sendiri.
    public function index(Request $request)
    {
        $list = Aspirasi::where('id_pengirim', $request->user()->id)
            ->orderByDesc('created_at')->get();
        return response()->json($list);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'kategori' => 'required|in:saran,keluhan,laporan',
            'judul' => 'required|string|max:150',
            'isi' => 'required|string',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
        ]);
        $pathGambar = $request->hasFile('gambar') ? $request->file('gambar')->store('aspirasi', 'public') : null;
        $aspirasi = Aspirasi::create([
            'id_rt' => $request->user()->id_rt,
            'id_pengirim' => $request->user()->id,
            'kategori' => $data['kategori'], 'judul' => $data['judul'], 'isi' => $data['isi'],
            'gambar' => $pathGambar,
            'status' => 'menunggu',
        ]);
        RiwayatStatusAspirasi::create([
            'id_aspirasi' => $aspirasi->id, 'status' => 'menunggu',
            'catatan' => 'Aspirasi terkirim oleh warga.', 'diubah_oleh' => $request->user()->id,
        ]);
        Aktivitas::catat('Mengirim aspirasi', $aspirasi->judul);
        return response()->json($aspirasi, 201);
    }

    public function show(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_pengirim !== $request->user()->id, 404);
        return response()->json($aspirasi->load(['riwayatStatus.pengubah:id,nama,peran']));
    }
}

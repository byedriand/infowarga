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
        // Daftar utama menyembunyikan aspirasi yang diarsipkan warga sendiri;
        // ?arsip=1 menampilkan lemari arsip pribadi warga.
        $list = Aspirasi::where('id_pengirim', $request->user()->id)
            ->when($request->boolean('arsip'),
                fn ($q) => $q->whereNotNull('diarsipkan_warga_pada'),
                fn ($q) => $q->whereNull('diarsipkan_warga_pada'))
            ->orderByDesc('created_at')->get();
        return response()->json($list);
    }

    // Warga mengarsipkan aspirasi selesainya dari daftar pribadi. Ini HANYA
    // menyembunyikan dari tampilan warga; catatan resmi di Pak RT tetap utuh
    // dan aspirasi tidak pernah terhapus otomatis.
    public function arsipkan(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_pengirim !== $request->user()->id, 404);
        if ($aspirasi->status !== 'selesai') {
            return response()->json(['message' => 'Hanya aspirasi yang sudah selesai yang dapat diarsipkan.'], 422);
        }
        $aspirasi->update(['diarsipkan_warga_pada' => now()]);
        return response()->json(['message' => 'Aspirasi diarsipkan dari daftarmu.']);
    }

    // Kembalikan aspirasi dari arsip pribadi ke daftar utama warga.
    public function kembalikan(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_pengirim !== $request->user()->id, 404);
        $aspirasi->update(['diarsipkan_warga_pada' => null]);
        return response()->json(['message' => 'Aspirasi dikembalikan ke daftar.']);
    }

    public function store(Request $request)
    {
        if (!$request->user()->terverifikasi) {
            return response()->json(['message' => 'Akunmu belum diverifikasi Pak RT. Aspirasi bisa dikirim setelah Pak RT memverifikasi pendaftaranmu.'], 403);
        }
        $data = $request->validate([
            'kategori' => 'required|in:saran,keluhan,laporan',
            'judul' => 'required|string|max:150',
            'isi' => 'required|string',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
        ]);
        $pathGambar = $request->hasFile('gambar') ? \App\Support\Lampiran::simpan($request->file('gambar'), 'aspirasi') : null;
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

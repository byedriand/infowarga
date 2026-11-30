<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Aspirasi;
use App\Models\Notifikasi;
use App\Models\PenerimaNotifikasi;
use App\Models\RiwayatStatusAspirasi;
use App\Support\Aktivitas;
use Illuminate\Http\Request;

class AdminAspirasiController extends Controller
{
    // Daftar aspirasi. Untuk Sekretaris, isi aspirasi TIDAK dikirim ke tampilan
    // (judul tampil, isi dikunci) sesuai ketentuan proposal.
    public function index(Request $request)
    {
        $list = Aspirasi::with('pengirim:id,nama,foto')
            ->where('id_rt', $request->user()->id_rt)
            ->when($request->filled('cari'), function ($q) use ($request) {
                $cari = $request->input('cari');
                $q->where(function ($sub) use ($cari) {
                    $sub->where('judul', 'like', "%{$cari}%")
                        ->orWhere('isi', 'like', "%{$cari}%")
                        ->orWhereHas('pengirim', function ($w) use ($cari) {
                            $w->where('nama', 'like', "%{$cari}%");
                        });
                });
            })
            ->when(
                $request->filled('status') && array_key_exists($request->input('status'), Aspirasi::STATUS_ALUR),
                function ($q) use ($request) {
                    $q->where('status', $request->input('status'));
                }
            )
            ->orderByDesc('created_at')->paginate(10)->withQueryString();
        $bisaLihatIsi = $request->user()->isPakRt();
        return view('admin.aspirasi.index', compact('list', 'bisaLihatIsi'));
    }

    // Detail aspirasi hanya untuk Pak RT.
    public function show(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_rt !== $request->user()->id_rt, 404);
        abort_if(!$request->user()->isPakRt(), 403, 'Isi aspirasi hanya dapat dilihat Pak RT.');
        $aspirasi->load(['pengirim', 'riwayatStatus.pengubah:id,nama,peran']);
        return view('admin.aspirasi.show', compact('aspirasi'));
    }

    // Perubahan status hanya oleh Pak RT, mengikuti alur status proposal.
    public function ubahStatus(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_rt !== $request->user()->id_rt, 404);
        abort_if(!$request->user()->isPakRt(), 403, 'Hanya Pak RT yang dapat mengubah status aspirasi.');
        // Status Selesai adalah tahap akhir: terkunci, tidak dapat diubah lagi.
        if ($aspirasi->status === 'selesai') {
            return back()->withErrors(['status' => 'Aspirasi ini sudah selesai. Status akhir tidak dapat diubah lagi.']);
        }
        $data = $request->validate([
            'status' => 'required|in:' . implode(',', array_keys(Aspirasi::STATUS_ALUR)),
            'catatan' => 'nullable|string|max:500',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
        ]);
        $pathGambar = $request->hasFile('gambar') ? $request->file('gambar')->store('aspirasi', 'public') : null;
        $aspirasi->update(['status' => $data['status']]);
        RiwayatStatusAspirasi::create([
            'id_aspirasi' => $aspirasi->id, 'status' => $data['status'],
            'catatan' => $data['catatan'] ?? null, 'gambar' => $pathGambar,
            'diubah_oleh' => $request->user()->id,
        ]);
        $notif = Notifikasi::create([
            'id_rt' => $aspirasi->id_rt, 'jenis' => 'status_aspirasi',
            'judul' => 'Status aspirasi berubah',
            'pesan' => 'Aspirasi "' . $aspirasi->judul . '" kini berstatus ' . $aspirasi->labelStatus() . '.',
            'referensi_tipe' => 'aspirasi', 'referensi_id' => $aspirasi->id,
        ]);
        PenerimaNotifikasi::create(['id_notifikasi' => $notif->id, 'id_pengguna' => $aspirasi->id_pengirim]);
        Aktivitas::catat('Mengubah status aspirasi', $aspirasi->judul . ' -> ' . $aspirasi->labelStatus());
        return back()->with('sukses', 'Status aspirasi diperbarui.');
    }
}

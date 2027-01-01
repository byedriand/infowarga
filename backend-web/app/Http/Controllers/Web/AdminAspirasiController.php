<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Aspirasi;
use App\Models\Notifikasi;
use App\Models\PenerimaNotifikasi;
use App\Models\RiwayatStatusAspirasi;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class AdminAspirasiController extends Controller
{
    // Daftar aspirasi. Untuk Pengurus, isi aspirasi TIDAK dikirim ke tampilan
    // (judul tampil, isi dikunci) sesuai ketentuan proposal.
    public function index(Request $request)
    {
        // Tab Arsip memisahkan aspirasi selesai yang sudah dirapikan Pak RT
        // dari daftar aktif; data tidak pernah hilang hanya karena diarsipkan.
        $tampilArsip = $request->boolean('arsip');
        $list = Aspirasi::with('pengirim:id,nama,foto')
            ->where('id_rt', $request->user()->id_rt)
            ->when($tampilArsip,
                fn ($q) => $q->whereNotNull('diarsipkan_pada'),
                fn ($q) => $q->whereNull('diarsipkan_pada'))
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
        $jumlahArsip = Aspirasi::where('id_rt', $request->user()->id_rt)->whereNotNull('diarsipkan_pada')->count();
        return view('admin.aspirasi.index', compact('list', 'bisaLihatIsi', 'tampilArsip', 'jumlahArsip'));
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
        $pathGambar = $request->hasFile('gambar') ? \App\Support\Lampiran::simpan($request->file('gambar'), 'aspirasi') : null;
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
        \App\Support\Fcm::kirimKePengguna([$aspirasi->id_pengirim], $notif->judul, $notif->pesan);
        Aktivitas::catat('Mengubah status aspirasi', $aspirasi->judul . ' -> ' . $aspirasi->labelStatus());
        return back()->with('sukses', 'Status aspirasi diperbarui.');
    }

    // Arsipkan aspirasi yang sudah selesai agar daftar aktif tetap rapi.
    // Data, riwayat, dan lampiran TIDAK dihapus — dapat dikembalikan kapan pun.
    public function arsipkan(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_rt !== $request->user()->id_rt, 404);
        abort_if(!$request->user()->isPakRt(), 403, 'Hanya Pak RT yang dapat mengarsipkan aspirasi.');
        if ($aspirasi->status !== 'selesai') {
            return back()->withErrors(['arsip' => 'Hanya aspirasi yang sudah selesai yang dapat diarsipkan.']);
        }
        $aspirasi->update(['diarsipkan_pada' => now()]);
        Aktivitas::catat('Mengarsipkan aspirasi', $aspirasi->judul);
        return back()->with('sukses', 'Aspirasi diarsipkan. Data tetap tersimpan dan dapat dikembalikan dari tab Arsip.');
    }

    // Kembalikan aspirasi dari arsip ke daftar aktif.
    public function kembalikan(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_rt !== $request->user()->id_rt, 404);
        abort_if(!$request->user()->isPakRt(), 403, 'Hanya Pak RT yang dapat mengembalikan aspirasi.');
        $aspirasi->update(['diarsipkan_pada' => null]);
        Aktivitas::catat('Mengembalikan aspirasi dari arsip', $aspirasi->judul);
        return back()->with('sukses', 'Aspirasi dikembalikan ke daftar aktif.');
    }

    // Hapus permanen HANYA dari arsip (dua tahap, seperti tempat sampah):
    // berkas lampiran warga dan foto bukti ikut dibersihkan dari penyimpanan.
    public function hapusPermanen(Request $request, Aspirasi $aspirasi)
    {
        abort_if($aspirasi->id_rt !== $request->user()->id_rt, 404);
        abort_if(!$request->user()->isPakRt(), 403, 'Hanya Pak RT yang dapat menghapus aspirasi.');
        if (!$aspirasi->diarsipkan_pada) {
            return back()->withErrors(['arsip' => 'Arsipkan aspirasi terlebih dahulu sebelum menghapus permanen.']);
        }
        if ($aspirasi->gambar) Storage::disk('public')->delete($aspirasi->gambar);
        foreach ($aspirasi->riwayatStatus as $r) {
            if ($r->gambar) Storage::disk('public')->delete($r->gambar);
        }
        $aspirasi->riwayatStatus()->delete();
        $judul = $aspirasi->judul;
        $aspirasi->delete();
        Aktivitas::catat('Menghapus permanen aspirasi', $judul);
        return redirect()->route('admin.aspirasi.index', ['arsip' => 1])
            ->with('sukses', 'Aspirasi beserta riwayat dan lampirannya dihapus permanen.');
    }
}

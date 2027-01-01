<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\BeritaPenting;
use App\Models\Notifikasi;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class AdminBeritaController extends Controller
{
    public function index(Request $request)
    {
        $list = BeritaPenting::with('pelapor:id,nama,peran')
            ->where('id_rt', $request->user()->id_rt)
            ->when($request->filled('cari'), function ($q) use ($request) {
                $kata = '%' . $request->input('cari') . '%';
                $q->where(fn ($w) => $w->where('judul', 'like', $kata)->orWhere('deskripsi', 'like', $kata));
            })
            ->orderByDesc('tanggal_laporan')->paginate(10)->withQueryString();
        return view('admin.berita.index', compact('list'));
    }

    public function create() { return view('admin.berita.form', ['item' => null]); }

    public function store(Request $request)
    {
        $data = $request->validate([
            'kategori' => 'required|in:duka,keamanan,darurat,fasilitas,lainnya',
            'judul' => 'required|string|max:150', 'deskripsi' => 'required|string',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
        ]);
        $gambar = $request->hasFile('gambar') ? \App\Support\Lampiran::simpan($request->file('gambar'), 'berita') : null;
        $item = BeritaPenting::create([
            'id_rt' => $request->user()->id_rt, 'id_pelapor' => $request->user()->id,
            'kategori' => $data['kategori'], 'judul' => $data['judul'], 'deskripsi' => $data['deskripsi'],
            'gambar' => $gambar,
            'status_verifikasi' => $request->user()->isPakRt() ? 'terverifikasi' : 'menunggu',
            'tanggal_laporan' => now(),
        ]);
        if ($item->status_verifikasi === 'terverifikasi') {
            Notifikasi::siarkan($item->id_rt, 'berita_penting', 'Berita penting: ' . $item->judul, $item->deskripsi, 'berita', $item->id, $item->lampiran_gambar ? $item->gambar_url : null);
        }
        Aktivitas::catat('Menerbitkan berita penting', $item->judul);
        return redirect()->route('admin.berita.index')->with('sukses', 'Berita penting disimpan.');
    }

    public function edit(Request $request, BeritaPenting $berita)
    {
        abort_if($berita->id_rt !== $request->user()->id_rt, 404);
        return view('admin.berita.form', ['item' => $berita]);
    }

    public function update(Request $request, BeritaPenting $berita)
    {
        abort_if($berita->id_rt !== $request->user()->id_rt, 404);
        $data = $request->validate([
            'kategori' => 'required|in:duka,keamanan,darurat,fasilitas,lainnya',
            'judul' => 'required|string|max:150', 'deskripsi' => 'required|string',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
            'hapus_gambar' => 'nullable|boolean',
        ]);
        $isi = ['kategori' => $data['kategori'], 'judul' => $data['judul'], 'deskripsi' => $data['deskripsi']];
        if ($request->hasFile('gambar')) {
            if ($berita->gambar) Storage::disk('public')->delete($berita->gambar);
            $isi['gambar'] = \App\Support\Lampiran::simpan($request->file('gambar'), 'berita');
        } elseif ($request->boolean('hapus_gambar')) {
            if ($berita->gambar) Storage::disk('public')->delete($berita->gambar);
            $isi['gambar'] = null;
        }
        $berita->update($isi);
        Aktivitas::catat('Mengubah berita penting', $berita->judul);
        return redirect()->route('admin.berita.index')->with('sukses', 'Berita penting diperbarui.');
    }

    // Verifikasi hanya oleh Pak RT (admin utama).
    public function verifikasi(Request $request, BeritaPenting $berita)
    {
        abort_if($berita->id_rt !== $request->user()->id_rt, 404);
        $data = $request->validate(['status_verifikasi' => 'required|in:terverifikasi,ditolak']);
        $berita->update(['status_verifikasi' => $data['status_verifikasi']]);
        if ($data['status_verifikasi'] === 'terverifikasi') {
            Notifikasi::siarkan($berita->id_rt, 'berita_penting', 'Berita penting: ' . $berita->judul, $berita->deskripsi, 'berita', $berita->id, $berita->lampiran_gambar ? $berita->gambar_url : null);
        }
        Aktivitas::catat('Verifikasi berita penting', $berita->judul . ' -> ' . $data['status_verifikasi']);
        return back()->with('sukses', 'Status verifikasi berita diperbarui.');
    }

    public function destroy(Request $request, BeritaPenting $berita)
    {
        abort_if($berita->id_rt !== $request->user()->id_rt, 404);
        Aktivitas::catat('Menghapus berita penting', $berita->judul);
        if ($berita->gambar) Storage::disk('public')->delete($berita->gambar);
        $berita->delete();
        return redirect()->route('admin.berita.index')->with('sukses', 'Berita penting dihapus.');
    }
}

<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Notifikasi;
use App\Models\Pengumuman;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class AdminPengumumanController extends Controller
{
    public function index(Request $request)
    {
        $list = Pengumuman::with('penerbit:id,nama,peran')
            ->where('id_rt', $request->user()->id_rt)
            ->when($request->filled('cari'), function ($q) use ($request) {
                $kata = '%' . $request->input('cari') . '%';
                $q->where(fn ($w) => $w->where('judul', 'like', $kata)->orWhere('isi', 'like', $kata));
            })
            ->orderByDesc('tanggal_terbit')->paginate(10)->withQueryString();
        return view('admin.pengumuman.index', compact('list'));
    }

    public function create() { return view('admin.pengumuman.form', ['item' => null]); }

    public function store(Request $request)
    {
        $data = $request->validate([
            'judul' => 'required|string|max:150', 'isi' => 'required|string',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
        ]);
        $gambar = $request->hasFile('gambar') ? \App\Support\Lampiran::simpan($request->file('gambar'), 'pengumuman') : null;
        $item = Pengumuman::create([
            'id_rt' => $request->user()->id_rt, 'id_penerbit' => $request->user()->id,
            'judul' => $data['judul'], 'isi' => $data['isi'], 'gambar' => $gambar, 'tanggal_terbit' => now(),
        ]);
        Notifikasi::siarkan($item->id_rt, 'pengumuman', 'Pengumuman baru', $item->judul, 'pengumuman', $item->id, $item->lampiran_gambar ? $item->gambar_url : null);
        Aktivitas::catat('Menerbitkan pengumuman', $item->judul);
        return redirect()->route('admin.pengumuman.index')->with('sukses', 'Pengumuman diterbitkan dan notifikasi terkirim ke warga.');
    }

    public function edit(Request $request, Pengumuman $pengumuman)
    {
        abort_if($pengumuman->id_rt !== $request->user()->id_rt, 404);
        return view('admin.pengumuman.form', ['item' => $pengumuman]);
    }

    public function update(Request $request, Pengumuman $pengumuman)
    {
        abort_if($pengumuman->id_rt !== $request->user()->id_rt, 404);
        $data = $request->validate([
            'judul' => 'required|string|max:150', 'isi' => 'required|string',
            'gambar' => 'nullable|file|mimes:jpg,jpeg,png,webp,pdf,doc,docx,xls,xlsx,ppt,pptx,txt,zip|max:20480',
            'hapus_gambar' => 'nullable|boolean',
        ]);
        $isi = ['judul' => $data['judul'], 'isi' => $data['isi']];
        if ($request->hasFile('gambar')) {
            if ($pengumuman->gambar) Storage::disk('public')->delete($pengumuman->gambar);
            $isi['gambar'] = \App\Support\Lampiran::simpan($request->file('gambar'), 'pengumuman');
        } elseif ($request->boolean('hapus_gambar')) {
            if ($pengumuman->gambar) Storage::disk('public')->delete($pengumuman->gambar);
            $isi['gambar'] = null;
        }
        $pengumuman->update($isi);
        Aktivitas::catat('Mengubah pengumuman', $pengumuman->judul);
        return redirect()->route('admin.pengumuman.index')->with('sukses', 'Pengumuman diperbarui.');
    }

    public function destroy(Request $request, Pengumuman $pengumuman)
    {
        abort_if($pengumuman->id_rt !== $request->user()->id_rt, 404);
        Aktivitas::catat('Menghapus pengumuman', $pengumuman->judul);
        if ($pengumuman->gambar) Storage::disk('public')->delete($pengumuman->gambar);
        $pengumuman->delete();
        return redirect()->route('admin.pengumuman.index')->with('sukses', 'Pengumuman dihapus.');
    }
}

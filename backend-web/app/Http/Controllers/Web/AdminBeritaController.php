<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\BeritaPenting;
use App\Models\Notifikasi;
use App\Support\Aktivitas;
use Illuminate\Http\Request;

class AdminBeritaController extends Controller
{
    public function index(Request $request)
    {
        $list = BeritaPenting::with('pelapor:id,nama,peran')
            ->where('id_rt', $request->user()->id_rt)
            ->orderByDesc('tanggal_laporan')->paginate(10);
        return view('admin.berita.index', compact('list'));
    }

    public function create() { return view('admin.berita.form', ['item' => null]); }

    public function store(Request $request)
    {
        $data = $request->validate([
            'kategori' => 'required|in:duka,keamanan,darurat,fasilitas,lainnya',
            'judul' => 'required|string|max:150', 'deskripsi' => 'required|string',
        ]);
        $item = BeritaPenting::create([
            'id_rt' => $request->user()->id_rt, 'id_pelapor' => $request->user()->id,
            'kategori' => $data['kategori'], 'judul' => $data['judul'], 'deskripsi' => $data['deskripsi'],
            'status_verifikasi' => $request->user()->isPakRt() ? 'terverifikasi' : 'menunggu',
            'tanggal_laporan' => now(),
        ]);
        if ($item->status_verifikasi === 'terverifikasi') {
            Notifikasi::siarkan($item->id_rt, 'berita_penting', 'Berita penting: ' . $item->judul, $item->deskripsi, 'berita', $item->id);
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
        ]);
        $berita->update($data);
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
            Notifikasi::siarkan($berita->id_rt, 'berita_penting', 'Berita penting: ' . $berita->judul, $berita->deskripsi, 'berita', $berita->id);
        }
        Aktivitas::catat('Verifikasi berita penting', $berita->judul . ' -> ' . $data['status_verifikasi']);
        return back()->with('sukses', 'Status verifikasi berita diperbarui.');
    }

    public function destroy(Request $request, BeritaPenting $berita)
    {
        abort_if($berita->id_rt !== $request->user()->id_rt, 404);
        Aktivitas::catat('Menghapus berita penting', $berita->judul);
        $berita->delete();
        return redirect()->route('admin.berita.index')->with('sukses', 'Berita penting dihapus.');
    }
}

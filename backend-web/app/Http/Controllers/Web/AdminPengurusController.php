<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class AdminPengurusController extends Controller
{
    // Kelola akun pengurus RT (Pak RT & Pengurus). Hanya Pak RT.
    // Email memakai Gmail aktif milik pengurus sendiri sebagai identitas masuk;
    // kata sandi Info Warga dibuatkan sementara lalu diganti sendiri oleh pengurus.
    public function index(Request $request)
    {
        $list = User::where('id_rt', $request->user()->id_rt)
            ->whereIn('peran', ['pak_rt', 'sekretaris'])
            ->orderByRaw("CASE WHEN peran = 'pak_rt' THEN 0 ELSE 1 END")
            ->orderBy('nama')->get();
        return view('admin.pengurus.index', compact('list'));
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'nama' => 'required|string|max:100',
            'email' => ['required', 'email', 'max:150', Rule::unique('pengguna', 'email')],
            'nomor_hp' => 'nullable|string|max:20',
        ]);
        $sandi = Str::password(12);
        $pengurus = User::create([
            'id_rt' => $request->user()->id_rt,
            'nama' => $data['nama'],
            'email' => $data['email'],
            'nomor_hp' => $data['nomor_hp'] ?? null,
            'peran' => 'sekretaris',
            'terverifikasi' => true,
            'password' => Hash::make($sandi),
        ]);
        Aktivitas::catat('Menambah pengurus', 'Pengurus RT — ' . $pengurus->nama);
        return back()->with('sukses', 'Akun Pengurus RT dibuat.')
            ->with('sandi_sementara', ['nama' => $pengurus->nama, 'email' => $pengurus->email, 'sandi' => $sandi]);
    }

    // Pak RT membetulkan data Pengurus RT (nama, Gmail, HP).
    public function edit(Request $request, User $pengurus)
    {
        abort_if($pengurus->id_rt !== $request->user()->id_rt || $pengurus->peran !== 'sekretaris', 404);
        return view('admin.pengurus.form', ['item' => $pengurus]);
    }

    public function update(Request $request, User $pengurus)
    {
        abort_if($pengurus->id_rt !== $request->user()->id_rt || $pengurus->peran !== 'sekretaris', 404);
        $data = $request->validate([
            'nama' => 'required|string|max:100',
            'email' => ['required', 'email', 'max:150', Rule::unique('pengguna', 'email')->ignore($pengurus->id)],
            'nomor_hp' => 'nullable|string|max:20',
        ]);
        $pengurus->update($data);
        Aktivitas::catat('Mengubah data pengurus', 'Pengurus RT — ' . $pengurus->nama);
        return redirect()->route('admin.pengurus.index')->with('sukses', 'Data Pengurus RT diperbarui.');
    }

    // Hapus akun Pengurus RT (mis. sudah tidak menjabat / salah buat).
    // Pengumuman & berita yang pernah ia terbitkan ikut terhapus (cascade).
    public function destroy(Request $request, User $pengurus)
    {
        abort_if($pengurus->id_rt !== $request->user()->id_rt || $pengurus->peran !== 'sekretaris', 404);
        $nama = $pengurus->nama;
        $pengurus->tokens()->delete();
        $pengurus->delete();
        Aktivitas::catat('Menghapus pengurus', 'Pengurus RT — ' . $nama);
        return back()->with('sukses', 'Akun Pengurus RT ' . $nama . ' dihapus.');
    }

    // Atur ulang kata sandi Pengurus (mis. lupa sandi): sandi sementara baru.
    public function resetSandi(Request $request, User $pengurus)
    {
        abort_if($pengurus->id_rt !== $request->user()->id_rt || $pengurus->peran !== 'sekretaris', 404);
        $sandi = Str::password(12);
        $pengurus->update(['password' => Hash::make($sandi)]);
        Aktivitas::catat('Mengatur ulang sandi pengurus', 'Pengurus RT — ' . $pengurus->nama);
        return back()->with('sukses', 'Kata sandi Pengurus RT diatur ulang.')
            ->with('sandi_sementara', ['nama' => $pengurus->nama, 'email' => $pengurus->email, 'sandi' => $sandi]);
    }
}

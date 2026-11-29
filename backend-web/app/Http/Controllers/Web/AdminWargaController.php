<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class AdminWargaController extends Controller
{
    // Data warga satu RT; verifikasi akun warga oleh Pak RT.
    public function index(Request $request)
    {
        $list = User::where('id_rt', $request->user()->id_rt)
            ->where('peran', 'warga')->orderBy('nama')->paginate(15);
        return view('admin.warga.index', compact('list'));
    }

    public function verifikasi(Request $request, User $warga)
    {
        abort_if($warga->id_rt !== $request->user()->id_rt || $warga->peran !== 'warga', 404);
        $warga->update(['terverifikasi' => !$warga->terverifikasi]);
        Aktivitas::catat('Verifikasi warga', $warga->nama . ' -> ' . ($warga->terverifikasi ? 'terverifikasi' : 'belum'));
        return back()->with('sukses', 'Status verifikasi warga diperbarui.');
    }

    // Pak RT dapat membetulkan data warga yang tidak sesuai (nama, email, alamat, HP).
    public function edit(Request $request, User $warga)
    {
        abort_if($warga->id_rt !== $request->user()->id_rt || $warga->peran !== 'warga', 404);
        return view('admin.warga.form', ['item' => $warga]);
    }

    public function update(Request $request, User $warga)
    {
        abort_if($warga->id_rt !== $request->user()->id_rt || $warga->peran !== 'warga', 404);
        $data = $request->validate([
            'nama' => 'required|string|max:100',
            'email' => ['required', 'email', 'max:150', Rule::unique('pengguna', 'email')->ignore($warga->id)],
            'nomor_rumah' => 'nullable|string|max:50',
            'nomor_hp' => 'nullable|string|max:20',
        ]);
        $warga->update($data);
        Aktivitas::catat('Mengubah data warga', $warga->nama);
        return redirect()->route('admin.warga.index')->with('sukses', 'Data warga diperbarui.');
    }
}

<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;

class ProfilController extends Controller
{
    // Profil akun pengurus yang sedang masuk (Pak RT / Sekretaris).
    public function edit(Request $request)
    {
        return view('admin.profil', ['user' => $request->user()]);
    }

    public function update(Request $request)
    {
        $user = $request->user();
        $data = $request->validate([
            'nama' => 'required|string|max:100',
            'email' => ['required', 'email', 'max:150', Rule::unique('pengguna', 'email')->ignore($user->id)],
            'nomor_hp' => 'nullable|string|max:20',
            'foto' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:20480',
            'hapus_foto' => 'nullable|boolean',
        ]);
        $isi = ['nama' => $data['nama'], 'email' => $data['email'], 'nomor_hp' => $data['nomor_hp']];
        if ($request->hasFile('foto')) {
            if ($user->foto) Storage::disk('public')->delete($user->foto);
            $isi['foto'] = $request->file('foto')->store('profil', 'public');
        } elseif ($request->boolean('hapus_foto')) {
            if ($user->foto) Storage::disk('public')->delete($user->foto);
            $isi['foto'] = null;
        }
        $user->update($isi);
        Aktivitas::catat('Memperbarui profil');
        return back()->with('sukses', 'Profil diperbarui.');
    }

    public function updateSandi(Request $request)
    {
        $data = $request->validate([
            'kata_sandi_lama' => 'required|current_password',
            'kata_sandi_baru' => 'required|string|min:8|confirmed',
        ]);
        $request->user()->update(['password' => Hash::make($data['kata_sandi_baru'])]);
        Aktivitas::catat('Mengubah kata sandi');
        return back()->with('sukses', 'Kata sandi berhasil diubah.');
    }
}

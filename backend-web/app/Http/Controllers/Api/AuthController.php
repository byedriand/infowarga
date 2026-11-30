<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Rt;
use App\Models\User;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function daftarRt()
    {
        return response()->json(Rt::orderBy('nomor_rt')->get());
    }

    public function register(Request $request)
    {
        $data = $request->validate([
            'id_rt' => 'required|exists:rt,id',
            'nama' => 'required|string|max:100',
            'email' => 'required|email|unique:pengguna,email',
            'password' => 'required|string|min:8',
            'nomor_rumah' => 'nullable|string|max:50',
            'nomor_hp' => 'nullable|string|max:20',
        ]);
        $user = User::create([
            'id_rt' => $data['id_rt'], 'nama' => $data['nama'], 'email' => $data['email'],
            'password' => Hash::make($data['password']), 'peran' => 'warga',
            'nomor_rumah' => $data['nomor_rumah'] ?? null, 'nomor_hp' => $data['nomor_hp'] ?? null,
        ]);
        $token = $user->createToken('info-warga-mobile')->plainTextToken;
        return response()->json(['token' => $token, 'pengguna' => $user->load('rt')], 201);
    }

    public function login(Request $request)
    {
        $data = $request->validate(['email' => 'required|email', 'password' => 'required|string']);
        $user = User::where('email', $data['email'])->first();
        if (!$user || !Hash::check($data['password'], $user->password)) {
            throw ValidationException::withMessages(['email' => ['Email atau kata sandi salah.']]);
        }
        if ($user->peran !== 'warga') {
            throw ValidationException::withMessages(['email' => ['Akun pengurus masuk lewat dashboard web, bukan aplikasi mobile.']]);
        }
        $token = $user->createToken('info-warga-mobile')->plainTextToken;
        return response()->json(['token' => $token, 'pengguna' => $user->load('rt')]);
    }

    public function profil(Request $request)
    {
        return response()->json($request->user()->load('rt'));
    }

    public function perbaruiProfil(Request $request)
    {
        $data = $request->validate([
            'nama' => 'required|string|max:100',
            'nomor_rumah' => 'nullable|string|max:50',
            'nomor_hp' => 'nullable|string|max:20',
            'foto' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:20480',
            'hapus_foto' => 'nullable|boolean',
        ]);
        $user = $request->user();
        $user->nama = $data['nama'];
        $user->nomor_rumah = $data['nomor_rumah'] ?? null;
        $user->nomor_hp = $data['nomor_hp'] ?? null;
        if ($request->hasFile('foto')) {
            if ($user->foto) {
                Storage::disk('public')->delete($user->foto);
            }
            $user->foto = $request->file('foto')->store('profil', 'public');
        } elseif (!empty($data['hapus_foto'])) {
            if ($user->foto) {
                Storage::disk('public')->delete($user->foto);
            }
            $user->foto = null;
        }
        $user->save();
        return response()->json($user->load('rt'));
    }

    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();
        return response()->json(['pesan' => 'Berhasil keluar.']);
    }
}

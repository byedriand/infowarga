<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Rt;
use App\Models\User;
use App\Support\Aktivitas;
use App\Support\EmailAkun;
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
            'nomor_rt' => 'required|integer|min:1|max:15',
            'nomor_rw' => 'required|integer|min:1|max:15',
            'nama' => 'required|string|max:100',
            'email' => 'required|email|unique:pengguna,email',
            'password' => 'required|string|min:8',
            'nomor_rumah' => 'nullable|string|max:50',
            'nomor_hp' => ['required', 'string', 'regex:/^(\+62|62|0)8\d{7,12}$/'],
        ], [
            'nomor_hp.required' => 'Nomor HP aktif wajib diisi.',
            'nomor_hp.regex' => 'Nomor HP tidak valid. Gunakan nomor aktif Indonesia, contoh 081234567890.',
        ]);
        // RT/RW harus sudah terdaftar (punya Pak RT); selain itu ditolak.
        $rt = Rt::where('nomor_rt', str_pad($data['nomor_rt'], 3, '0', STR_PAD_LEFT))
            ->where('nomor_rw', str_pad($data['nomor_rw'], 3, '0', STR_PAD_LEFT))
            ->first();
        if (!$rt) {
            throw ValidationException::withMessages([
                'nomor_rt' => ['RT ' . str_pad($data['nomor_rt'], 2, '0', STR_PAD_LEFT)
                    . ' / RW ' . str_pad($data['nomor_rw'], 2, '0', STR_PAD_LEFT)
                    . ' tidak tersedia. Lingkungan ini belum terdaftar di Info Warga — periksa lagi nomor RT/RW kamu atau hubungi Pak RT.'],
            ]);
        }
        $hp = preg_replace('/\D/', '', $data['nomor_hp']);
        if (str_starts_with($hp, '62')) $hp = '0' . substr($hp, 2);
        $user = User::create([
            'id_rt' => $rt->id, 'nama' => $data['nama'], 'email' => $data['email'],
            'password' => Hash::make($data['password']), 'peran' => 'warga',
            'nomor_rumah' => $data['nomor_rumah'] ?? null, 'nomor_hp' => $hp,
        ]);
        // Akun aktif setelah tautan verifikasi di Gmail diklik.
        try { EmailAkun::kirimVerifikasi($user); } catch (\Throwable $e) { report($e); }
        return response()->json([
            'pesan' => 'Pendaftaran diterima. Kami mengirim tautan verifikasi ke ' . $user->email . ' — klik tautan itu untuk mengaktifkan akun, lalu masuk.',
            'pengguna' => $user->load('rt'),
        ], 201);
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
        if (!$user->email_terverifikasi_pada) {
            throw ValidationException::withMessages(['email' => ['Email belum terverifikasi. Klik tautan verifikasi yang kami kirim ke Gmail kamu, atau minta kirim ulang.']]);
        }
        $token = $user->createToken('info-warga-mobile')->plainTextToken;
        return response()->json(['token' => $token, 'pengguna' => $user->load('rt')]);
    }

    // Lupa kata sandi: tautan reset dikirim ke Gmail aktif warga.
    // Jawaban selalu sama agar tidak membocorkan email mana yang terdaftar.
    public function lupaSandi(Request $request)
    {
        $data = $request->validate(['email' => 'required|email']);
        $user = User::where('email', $data['email'])->where('peran', 'warga')->first();
        if ($user) {
            try { EmailAkun::kirimReset($user); } catch (\Throwable $e) { report($e); }
        }
        return response()->json(['pesan' => 'Jika email itu terdaftar, tautan atur ulang kata sandi sudah kami kirim ke Gmail tersebut. Periksa kotak masuk dan folder Spam.']);
    }

    public function kirimUlangVerifikasi(Request $request)
    {
        $data = $request->validate(['email' => 'required|email']);
        $user = User::where('email', $data['email'])->where('peran', 'warga')
            ->whereNull('email_terverifikasi_pada')->first();
        if ($user) {
            try { EmailAkun::kirimVerifikasi($user); } catch (\Throwable $e) { report($e); }
        }
        return response()->json(['pesan' => 'Jika akun itu menunggu verifikasi, tautan baru sudah kami kirim ke Gmail tersebut.']);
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

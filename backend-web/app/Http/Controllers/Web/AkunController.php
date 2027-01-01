<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Support\EmailAkun;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AkunController extends Controller
{
    // Tautan dari email verifikasi warga.
    public function verifikasiEmail(Request $request, string $token)
    {
        $user = User::where('email', $request->query('email'))->first();
        if ($user && EmailAkun::pakaiToken($user->email, $token, 'verifikasi')) {
            $user->update(['email_terverifikasi_pada' => now()]);
            return view('akun.halaman', [
                'judul' => 'Email Terverifikasi',
                'status' => 'berhasil',
                'pesan' => 'Akunmu sudah aktif. Silakan kembali ke aplikasi Info Warga dan masuk dengan email serta kata sandi yang kamu buat saat mendaftar.',
            ]);
        }
        return view('akun.halaman', [
            'judul' => 'Tautan Tidak Berlaku',
            'status' => 'gagal',
            'pesan' => 'Tautan verifikasi ini sudah kedaluwarsa atau pernah dipakai. Buka aplikasi Info Warga, coba masuk, lalu minta kirim ulang email verifikasi.',
        ]);
    }

    // Form lupa kata sandi pengurus (Pak RT / Pengurus RT) dari halaman masuk dashboard.
    public function formLupaPengurus()
    {
        return view('akun.halaman', [
            'judul' => 'Lupa Kata Sandi Pengurus',
            'pesan' => 'Masukkan Gmail aktif yang terdaftar sebagai pengurus. Tautan untuk membuat kata sandi baru kami kirim ke Gmail tersebut, berlaku 60 menit.',
            'formLupaPengurus' => true,
        ]);
    }

    public function kirimLupaPengurus(Request $request)
    {
        $data = $request->validate(['email' => 'required|email']);
        $user = User::where('email', $data['email'])->whereIn('peran', ['pak_rt', 'sekretaris'])->first();
        if ($user) {
            try { EmailAkun::kirimReset($user); } catch (\Throwable $e) { report($e); }
        }
        return view('akun.halaman', [
            'judul' => 'Periksa Gmail Kamu',
            'tanpaLangkah' => true,
            'status' => 'berhasil',
            'pesan' => 'Jika Gmail tersebut terdaftar sebagai pengurus, tautan atur ulang kata sandi sudah kami kirim. Periksa kotak masuk atau folder Spam, lalu klik tautannya sebelum 60 menit.',
        ]);
    }

    // Form kata sandi baru dari tautan email reset.
    public function formReset(Request $request, string $token)
    {
        return view('akun.halaman', [
            'judul' => 'Atur Ulang Kata Sandi',
            'pesan' => 'Buat kata sandi baru untuk akun ' . $request->query('email') . '. Setelah disimpan, masuk lagi lewat aplikasi Info Warga.',
            'formReset' => true,
            'email' => $request->query('email'),
            'token' => $token,
        ]);
    }

    public function reset(Request $request)
    {
        $data = $request->validate([
            'email' => 'required|email',
            'token' => 'required|string',
            'password' => 'required|string|min:8|confirmed',
        ]);
        $user = User::where('email', $data['email'])->first();
        if (!$user || !EmailAkun::pakaiToken($user->email, $data['token'], 'reset')) {
            return view('akun.halaman', [
                'judul' => 'Tautan Tidak Berlaku',
            'status' => 'gagal',
                'pesan' => 'Tautan atur ulang ini sudah kedaluwarsa atau pernah dipakai. Minta tautan baru lewat menu Lupa Kata Sandi di aplikasi.',
            ]);
        }
        $user->update([
            'password' => $data['password'],
            'email_terverifikasi_pada' => $user->email_terverifikasi_pada ?? now(),
        ]);
        $user->tokens()->delete();
        return view('akun.halaman', [
            'judul' => 'Kata Sandi Diperbarui',
                'status' => 'berhasil',
            'pesan' => 'Kata sandi barumu sudah tersimpan. Silakan masuk lagi lewat aplikasi Info Warga.',
        ]);
    }
}

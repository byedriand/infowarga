<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Support\Aktivitas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AdminAuthController extends Controller
{
    // Login pengurus TIDAK ditautkan dari landing page.
    // Alamatnya dibagikan langsung ke Pak RT & Sekretaris: /pengurus/masuk
    public function formLogin()
    {
        // Pengurus yang sesinya masih aktif langsung diarahkan ke dashboard.
        // (Middleware 'guest' bawaan Laravel memantulkan ke alamat bawaan
        // yang tidak dipakai aplikasi ini, jadi pemeriksaan dilakukan di sini.)
        if (Auth::check() && Auth::user()->isPengurus()) {
            return redirect()->route('admin.dashboard');
        }
        return view('admin.login');
    }

    public function login(Request $request)
    {
        $data = $request->validate(['email' => 'required|email', 'password' => 'required|string']);
        if (!Auth::attempt($data)) {
            return back()->withErrors(['email' => 'Email atau kata sandi salah.'])->onlyInput('email');
        }
        if (!Auth::user()->isPengurus()) {
            Auth::logout();
            return back()->withErrors(['email' => 'Akun warga masuk lewat aplikasi mobile Info Warga.']);
        }
        $request->session()->regenerate();
        Aktivitas::catat('Pengurus masuk dashboard');
        $user = Auth::user();
        $labelPeran = $user->peran === 'pak_rt' ? 'Pak RT' : 'Sekretaris RT';
        return redirect()->route('admin.dashboard')
            ->with('sukses', 'Selamat datang, '.$user->nama.'! Kamu masuk sebagai '.$labelPeran.'.');
    }

    public function logout(Request $request)
    {
        Aktivitas::catat('Pengurus keluar dashboard');
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect('/');
    }
}

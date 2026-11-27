<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Support\Aktivitas;
use Illuminate\Http\Request;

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
}

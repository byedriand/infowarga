<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\PenerimaNotifikasi;
use Illuminate\Http\Request;

class NotifikasiController extends Controller
{
    public function index(Request $request)
    {
        $list = PenerimaNotifikasi::with('notifikasi')
            ->where('id_pengguna', $request->user()->id)
            ->orderByDesc('created_at')->get();
        return response()->json($list);
    }

    public function baca(Request $request, PenerimaNotifikasi $penerima)
    {
        abort_if($penerima->id_pengguna !== $request->user()->id, 404);
        $penerima->update(['sudah_dibaca' => true]);
        return response()->json($penerima->load('notifikasi'));
    }

    public function jumlahBelumDibaca(Request $request)
    {
        $n = PenerimaNotifikasi::where('id_pengguna', $request->user()->id)->where('sudah_dibaca', false)->count();
        return response()->json(['belum_dibaca' => $n]);
    }

    public function bacaSemua(Request $request)
    {
        PenerimaNotifikasi::where('id_pengguna', $request->user()->id)
            ->where('sudah_dibaca', false)
            ->update(['sudah_dibaca' => true]);
        return response()->json(['ok' => true]);
    }

    // Menghapus notifikasi dari daftar milik warga itu sendiri; baris
    // penerima lain atas notifikasi yang sama tidak ikut terhapus.
    public function hapus(Request $request, PenerimaNotifikasi $penerima)
    {
        abort_if($penerima->id_pengguna !== $request->user()->id, 404);
        $penerima->delete();
        return response()->json(['ok' => true]);
    }

    public function hapusSemua(Request $request)
    {
        PenerimaNotifikasi::where('id_pengguna', $request->user()->id)->delete();
        return response()->json(['ok' => true]);
    }
}

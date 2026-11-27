<?php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Pengumuman;
use Illuminate\Http\Request;

class PengumumanController extends Controller
{
    public function index(Request $request)
    {
        $list = Pengumuman::with('penerbit:id,nama,peran')
            ->where('id_rt', $request->user()->id_rt)
            ->orderByDesc('tanggal_terbit')->get();
        return response()->json($list);
    }

    public function show(Request $request, Pengumuman $pengumuman)
    {
        abort_if($pengumuman->id_rt !== $request->user()->id_rt, 404);
        return response()->json($pengumuman->load('penerbit:id,nama,peran'));
    }
}

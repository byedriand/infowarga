<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\PembayaranLangganan;
use App\Support\Aktivitas;
use App\Support\Lampiran;
use Illuminate\Http\Request;

// Tagihan langganan Info Warga: RT membayar ke tim pengembang via QRIS,
// lalu mengunggah bukti. Tim mengonfirmasi, masa aktif bertambah 1 bulan.
// Selama masa perkenalan dashboard tidak dikunci walau belum membayar.
class AdminTagihanController extends Controller
{
    public const TARIF = 50000;

    public function index(Request $request)
    {
        $rt = $request->user()->rt;
        $riwayat = PembayaranLangganan::where('id_rt', $rt->id)
            ->with('pembayar')->latest()->paginate(10);
        return view('admin.tagihan.index', [
            'rt' => $rt,
            'riwayat' => $riwayat,
            'tarif' => self::TARIF,
            'periode' => now()->translatedFormat('F Y'),
            'qrisAda' => file_exists(public_path('qris-info-warga.png')),
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'bukti' => 'required|file|mimes:jpg,jpeg,png,webp,pdf|max:20480',
        ], [
            'bukti.required' => 'Unggah bukti pembayaran QRIS dulu ya.',
        ]);
        $rt = $request->user()->rt;
        PembayaranLangganan::create([
            'id_rt' => $rt->id,
            'id_pembayar' => $request->user()->id,
            'periode' => now()->translatedFormat('F Y'),
            'jumlah' => self::TARIF,
            'metode' => 'qris',
            'bukti' => Lampiran::simpan($data['bukti'], 'bukti-bayar'),
            'status' => 'menunggu',
        ]);
        Aktivitas::catat('Mengirim bukti pembayaran langganan', $rt->label());
        return back()->with('sukses', 'Bukti pembayaran terkirim. Tim Info Warga akan mengonfirmasi, masa aktif bertambah setelah terkonfirmasi.');
    }
}

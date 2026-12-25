<?php
namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\PembayaranLangganan;
use App\Support\Aktivitas;
use App\Support\Lampiran;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Storage;

// Tagihan langganan Info Warga: RT membayar ke tim pengembang via QRIS,
// lalu mengunggah bukti. Tim mengonfirmasi, masa aktif bertambah 1 bulan.
// Selama masa perkenalan dashboard tidak dikunci walau belum membayar.
class AdminTagihanController extends Controller
{
    public static function tarif(): int { return (int) env('TARIF_LANGGANAN', 50000); }

    public function index(Request $request)
    {
        $rt = $request->user()->rt;
        $riwayat = PembayaranLangganan::where('id_rt', $rt->id)
            ->with('pembayar')->latest()->paginate(10);
        // Keadaan tagihan: perkenalan | lunas | segera (H-7) | telat
        $sampai = $rt->langganan_sampai ? Carbon::parse($rt->langganan_sampai) : null;
        $keadaan = 'perkenalan';
        if ($sampai) {
            $keadaan = $sampai->isPast() ? 'telat'
                : ($sampai->diffInDays(now()) <= 7 ? 'segera' : 'lunas');
        }
        return view('admin.tagihan.index', [
            'rt' => $rt,
            'riwayat' => $riwayat,
            'tarif' => self::tarif(),
            'periode' => now()->translatedFormat('F Y'),
            'qrisAda' => file_exists(public_path('qris-info-warga.png')),
            'keadaan' => $keadaan,
            'sampai' => $sampai,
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
            'jumlah' => self::tarif(),
            'metode' => 'qris',
            'bukti' => Lampiran::simpan($data['bukti'], 'bukti-bayar'),
            'status' => 'menunggu',
        ]);
        Aktivitas::catat('Mengirim bukti pembayaran langganan', $rt->label());
        // Bukti diteruskan ke Gmail tim untuk dikonfirmasi.
        try {
            $bayar = PembayaranLangganan::where('id_rt', $rt->id)->latest()->first();
            Mail::send('emails.bukti-bayar', [
                'rt' => $rt, 'pembayar' => $request->user(),
                'jumlah' => self::tarif(), 'periode' => $bayar->periode,
            ], function ($m) use ($bayar) {
                $m->to('infowargaukri@gmail.com')
                    ->subject('Bukti Pembayaran Langganan Info Warga — ' . $bayar->periode)
                    ->attach(Storage::disk('public')->path($bayar->bukti));
            });
        } catch (\Throwable $e) { report($e); }
        return back()->with('bayar_sukses', true);
    }
}

<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PembayaranLangganan extends Model
{
    protected $table = 'pembayaran_langganan';
    protected $fillable = ['id_rt', 'id_pembayar', 'periode', 'jumlah', 'metode', 'bukti', 'status', 'dikonfirmasi_pada'];
    protected $casts = ['dikonfirmasi_pada' => 'datetime'];

    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
    public function pembayar() { return $this->belongsTo(User::class, 'id_pembayar'); }

    public function getBuktiUrlAttribute(): ?string
    {
        return $this->bukti ? url('/api/media/' . $this->bukti) : null;
    }
}

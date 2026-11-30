<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RiwayatAktivitas extends Model
{
    protected $table = 'riwayat_aktivitas';
    protected $fillable = ['id_pengguna', 'aktivitas', 'keterangan'];
    protected $appends = ['label_pelaku'];
    public function pengguna() { return $this->belongsTo(User::class, 'id_pengguna'); }
    // Nama tampil pelaku di dashboard mengikuti label tampil penggunanya:
    // peran untuk pengurus (Pak RT / Sekretaris RT), nama untuk warga.
    public function getLabelPelakuAttribute(): string
    {
        return $this->pengguna?->label_tampil ?? $this->pengguna?->nama ?? 'Sistem';
    }
}

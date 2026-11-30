<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RiwayatStatusAspirasi extends Model
{
    protected $table = 'riwayat_status_aspirasi';
    protected $fillable = ['id_aspirasi', 'status', 'catatan', 'gambar', 'diubah_oleh'];
    protected $appends = ['gambar_url'];
    // URL foto bukti lewat rute media API (ber-header CORS),
    // mengikuti host yang sedang dipakai (localhost / IP LAN / domain).
    public function getGambarUrlAttribute(): ?string
    {
        return $this->gambar ? request()->getSchemeAndHttpHost() . '/api/media/' . $this->gambar : null;
    }
    public function aspirasi() { return $this->belongsTo(Aspirasi::class, 'id_aspirasi'); }
    public function pengubah() { return $this->belongsTo(User::class, 'diubah_oleh'); }
}

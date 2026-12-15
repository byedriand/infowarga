<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RiwayatStatusAspirasi extends Model
{
    protected $table = 'riwayat_status_aspirasi';
    protected $fillable = ['id_aspirasi', 'status', 'catatan', 'gambar', 'diubah_oleh'];
    protected $appends = ['gambar_url', 'lampiran_nama', 'lampiran_gambar'];
    // URL foto bukti lewat rute media API (ber-header CORS),
    // mengikuti host yang sedang dipakai (localhost / IP LAN / domain).
    public function getGambarUrlAttribute(): ?string
    {
        return $this->gambar ? request()->getSchemeAndHttpHost() . '/api/media/' . $this->gambar : null;
    }

    // Nama berkas lampiran (foto atau dokumen) untuk ditampilkan ke pengguna.
    public function getLampiranNamaAttribute(): ?string
    {
        return \App\Support\Lampiran::namaTampil($this->gambar);
    }
    // True bila lampiran berupa gambar yang dapat ditampilkan langsung.
    public function getLampiranGambarAttribute(): bool
    {
        return $this->gambar && in_array(strtolower(pathinfo($this->gambar, PATHINFO_EXTENSION)), ['jpg', 'jpeg', 'png', 'webp', 'gif']);
    }
    public function aspirasi() { return $this->belongsTo(Aspirasi::class, 'id_aspirasi'); }
    public function pengubah() { return $this->belongsTo(User::class, 'diubah_oleh'); }
}

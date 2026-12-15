<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Pengumuman extends Model
{
    protected $table = 'pengumuman';
    protected $fillable = ['id_rt', 'id_penerbit', 'judul', 'isi', 'gambar', 'tanggal_terbit'];
    protected $appends = ['gambar_url', 'lampiran_nama', 'lampiran_gambar'];
    protected function casts(): array { return ['tanggal_terbit' => 'datetime']; }
    // URL lengkap lampiran foto lewat rute media API (ber-header CORS),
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
    public function penerbit() { return $this->belongsTo(User::class, 'id_penerbit'); }
    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
}

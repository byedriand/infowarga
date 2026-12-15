<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

// Entitas LAPORAN_BERITA pada ERD proposal (berita penting lingkungan).
class BeritaPenting extends Model
{
    protected $table = 'laporan_berita';
    protected $fillable = ['id_rt', 'id_pelapor', 'kategori', 'judul', 'deskripsi', 'gambar', 'status_verifikasi', 'tanggal_laporan'];
    protected $appends = ['gambar_url', 'lampiran_nama', 'lampiran_gambar'];
    protected function casts(): array { return ['tanggal_laporan' => 'datetime']; }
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
    public function pelapor() { return $this->belongsTo(User::class, 'id_pelapor'); }
    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
}

<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Aspirasi extends Model
{
    protected $table = 'aspirasi';
    protected $fillable = ['id_rt', 'id_pengirim', 'kategori', 'judul', 'isi', 'gambar', 'status', 'diarsipkan_pada', 'diarsipkan_warga_pada'];
    protected function casts(): array { return ['diarsipkan_pada' => 'datetime', 'diarsipkan_warga_pada' => 'datetime']; }
    protected $appends = ['gambar_url', 'lampiran_nama', 'lampiran_gambar'];
    // URL foto lampiran warga lewat rute media API (ber-header CORS),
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

    public const STATUS_ALUR = [
        'menunggu' => 'Menunggu',
        'divalidasi' => 'Divalidasi',
        'diterima' => 'Diterima',
        'dapat_ditangani_rt' => 'Dapat Ditangani RT',
        'sedang_ditindaklanjuti' => 'Sedang Ditindaklanjuti',
        'selesai' => 'Selesai',
    ];

    public function pengirim() { return $this->belongsTo(User::class, 'id_pengirim'); }
    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
    public function riwayatStatus() { return $this->hasMany(RiwayatStatusAspirasi::class, 'id_aspirasi')->orderBy('created_at'); }
    public function labelStatus(): string { return self::STATUS_ALUR[$this->status] ?? $this->status; }
}

<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

// Entitas LAPORAN_BERITA pada ERD proposal (berita penting lingkungan).
class BeritaPenting extends Model
{
    protected $table = 'laporan_berita';
    protected $fillable = ['id_rt', 'id_pelapor', 'kategori', 'judul', 'deskripsi', 'status_verifikasi', 'tanggal_laporan'];
    protected function casts(): array { return ['tanggal_laporan' => 'datetime']; }
    public function pelapor() { return $this->belongsTo(User::class, 'id_pelapor'); }
    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
}

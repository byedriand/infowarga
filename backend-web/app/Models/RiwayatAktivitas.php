<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RiwayatAktivitas extends Model
{
    protected $table = 'riwayat_aktivitas';
    protected $fillable = ['id_pengguna', 'aktivitas', 'keterangan'];
    protected $appends = ['label_pelaku'];
    public function pengguna() { return $this->belongsTo(User::class, 'id_pengguna'); }
    // Nama tampil pelaku di dashboard: peran pengurus (bukan nama akun
    // mentah seperti "Admin"), agar jelas siapa yang bertindak.
    public function getLabelPelakuAttribute(): string
    {
        return match ($this->pengguna?->peran) {
            'pak_rt' => 'Pak RT',
            'sekretaris' => 'Sekretaris RT',
            default => $this->pengguna?->nama ?? 'Sistem',
        };
    }
}

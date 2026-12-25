<?php
namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $table = 'pengguna';

    protected $fillable = [
        'id_rt', 'nama', 'email', 'password', 'peran',
        'nomor_rumah', 'nomor_hp', 'foto', 'terverifikasi', 'email_terverifikasi_pada',
    ];

    protected $appends = ['foto_url', 'label_tampil'];

    // URL lengkap foto profil lewat rute media API (ber-header CORS),
    // mengikuti host yang sedang dipakai (localhost / IP LAN / domain).
    public function getFotoUrlAttribute(): ?string
    {
        return $this->foto ? request()->getSchemeAndHttpHost() . '/api/media/' . $this->foto : null;
    }

    // Nama tampil di dashboard & aplikasi: pengurus ditampilkan perannya
    // (Pak RT / Pengurus RT), warga ditampilkan namanya sendiri.
    public function getLabelTampilAttribute(): string
    {
        return match ($this->peran) {
            'pak_rt' => 'Pak RT',
            'sekretaris' => 'Pengurus RT',
            default => $this->nama,
        };
    }

    protected $hidden = ['password', 'remember_token'];

    protected function casts(): array
    {
        return ['password' => 'hashed', 'terverifikasi' => 'boolean', 'email_terverifikasi_pada' => 'datetime'];
    }

    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
    public function aspirasiKirim() { return $this->hasMany(Aspirasi::class, 'id_pengirim'); }
    public function isPakRt(): bool { return $this->peran === 'pak_rt'; }
    public function isSekretaris(): bool { return $this->peran === 'sekretaris'; } // peran Pengurus RT
    public function isPengurus(): bool { return in_array($this->peran, ['pak_rt', 'sekretaris']); }
}

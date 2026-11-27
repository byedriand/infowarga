<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RiwayatAktivitas extends Model
{
    protected $table = 'riwayat_aktivitas';
    protected $fillable = ['id_pengguna', 'aktivitas', 'keterangan'];
    public function pengguna() { return $this->belongsTo(User::class, 'id_pengguna'); }
}

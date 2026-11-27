<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RiwayatStatusAspirasi extends Model
{
    protected $table = 'riwayat_status_aspirasi';
    protected $fillable = ['id_aspirasi', 'status', 'catatan', 'diubah_oleh'];
    public function aspirasi() { return $this->belongsTo(Aspirasi::class, 'id_aspirasi'); }
    public function pengubah() { return $this->belongsTo(User::class, 'diubah_oleh'); }
}

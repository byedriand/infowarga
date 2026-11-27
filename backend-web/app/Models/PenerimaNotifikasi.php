<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class PenerimaNotifikasi extends Model
{
    protected $table = 'penerima_notifikasi';
    protected $fillable = ['id_notifikasi', 'id_pengguna', 'sudah_dibaca'];
    protected function casts(): array { return ['sudah_dibaca' => 'boolean']; }
    public function notifikasi() { return $this->belongsTo(Notifikasi::class, 'id_notifikasi'); }
    public function pengguna() { return $this->belongsTo(User::class, 'id_pengguna'); }
}

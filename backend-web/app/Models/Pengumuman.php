<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Pengumuman extends Model
{
    protected $table = 'pengumuman';
    protected $fillable = ['id_rt', 'id_penerbit', 'judul', 'isi', 'tanggal_terbit'];
    protected function casts(): array { return ['tanggal_terbit' => 'datetime']; }
    public function penerbit() { return $this->belongsTo(User::class, 'id_penerbit'); }
    public function rt() { return $this->belongsTo(Rt::class, 'id_rt'); }
}

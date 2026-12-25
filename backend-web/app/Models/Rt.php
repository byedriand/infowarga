<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Rt extends Model
{
    protected $table = 'rt';
    protected $fillable = ['nomor_rt', 'nomor_rw', 'nama_wilayah', 'alamat', 'langganan_sampai'];
    public function pengguna() { return $this->hasMany(User::class, 'id_rt'); }
    public function label(): string { return 'RT ' . $this->nomor_rt . ' / RW ' . $this->nomor_rw . ' — ' . $this->nama_wilayah; }
}

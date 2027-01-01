<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Notifikasi extends Model
{
    protected $table = 'notifikasi';
    protected $fillable = ['id_rt', 'jenis', 'judul', 'pesan', 'referensi_tipe', 'referensi_id'];
    public function penerima() { return $this->hasMany(PenerimaNotifikasi::class, 'id_notifikasi'); }

    // Buat notifikasi untuk semua warga pada satu RT.
    public static function siarkan(int $idRt, string $jenis, string $judul, string $pesan, ?string $refTipe = null, ?int $refId = null, ?string $gambar = null): self
    {
        $notif = self::create([
            'id_rt' => $idRt, 'jenis' => $jenis, 'judul' => $judul, 'pesan' => $pesan,
            'referensi_tipe' => $refTipe, 'referensi_id' => $refId,
        ]);
        $warga = User::where('id_rt', $idRt)->where('peran', 'warga')->pluck('id');
        foreach ($warga as $idWarga) {
            PenerimaNotifikasi::create(['id_notifikasi' => $notif->id, 'id_pengguna' => $idWarga]);
        }
        \App\Support\Fcm::kirimKePengguna($warga->all(), $judul, $pesan, $gambar);
        return $notif;
    }
}

<?php
namespace Database\Seeders;

use App\Models\Aspirasi;
use App\Models\BeritaPenting;
use App\Models\Pengumuman;
use App\Models\RiwayatStatusAspirasi;
use App\Models\Rt;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $rt = Rt::create([
            'nomor_rt' => '005', 'nomor_rw' => '012',
            'nama_wilayah' => 'Jl. Pluto Utara',
            'alamat' => 'Jl. Pluto Utara, Margahayu Raya, Bandung',
        ]);

        $pakRt = User::create([
            'id_rt' => $rt->id, 'nama' => 'Asep Purnama', 'email' => 'pakrt@infowarga.test',
            'password' => Hash::make('password'), 'peran' => 'pak_rt', 'terverifikasi' => true,
        ]);
        $sekretaris = User::create([
            'id_rt' => $rt->id, 'nama' => 'Sekretaris RT 005', 'email' => 'sekretaris@infowarga.test',
            'password' => Hash::make('password'), 'peran' => 'sekretaris', 'terverifikasi' => true,
        ]);
        $warga = User::create([
            'id_rt' => $rt->id, 'nama' => 'Warga Contoh', 'email' => 'warga@infowarga.test',
            'password' => Hash::make('password'), 'peran' => 'warga',
            'nomor_rumah' => 'Blok F15 No. 23', 'terverifikasi' => true,
        ]);

        Pengumuman::create([
            'id_rt' => $rt->id, 'id_penerbit' => $pakRt->id,
            'judul' => 'Kerja Bakti Minggu Ini',
            'isi' => 'Kerja bakti membersihkan saluran air dilaksanakan Minggu pukul 07.00 WIB. Warga dimohon membawa peralatan masing-masing.',
        ]);
        Pengumuman::create([
            'id_rt' => $rt->id, 'id_penerbit' => $sekretaris->id,
            'judul' => 'Jadwal Ronda Malam',
            'isi' => 'Jadwal ronda malam bulan ini dapat dilihat di pos keamanan. Petugas ronda dimohon hadir tepat waktu.',
        ]);
        BeritaPenting::create([
            'id_rt' => $rt->id, 'id_pelapor' => $pakRt->id, 'kategori' => 'keamanan',
            'judul' => 'Waspada Pencurian Kendaraan',
            'deskripsi' => 'Dilaporkan percobaan pencurian kendaraan di sekitar Blok F. Warga dimohon mengunci ganda kendaraan dan melapor bila melihat aktivitas mencurigakan.',
            'status_verifikasi' => 'terverifikasi',
        ]);

        $aspirasi = Aspirasi::create([
            'id_rt' => $rt->id, 'id_pengirim' => $warga->id, 'kategori' => 'keluhan',
            'judul' => 'Lampu jalan mati di Blok F',
            'isi' => 'Lampu penerangan jalan di Blok F mati sejak tiga hari lalu. Mohon diteruskan ke pihak terkait agar segera diperbaiki.',
            'status' => 'sedang_ditindaklanjuti',
        ]);
        foreach (['menunggu', 'divalidasi', 'diterima', 'dapat_ditangani_rt', 'sedang_ditindaklanjuti'] as $st) {
            RiwayatStatusAspirasi::create([
                'id_aspirasi' => $aspirasi->id, 'status' => $st,
                'catatan' => $st === 'menunggu' ? 'Aspirasi terkirim oleh warga.' : null,
                'diubah_oleh' => $st === 'menunggu' ? $warga->id : $pakRt->id,
            ]);
        }
    }
}

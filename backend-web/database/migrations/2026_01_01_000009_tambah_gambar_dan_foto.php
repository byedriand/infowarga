<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

// Lampiran foto opsional untuk pengumuman & berita penting, serta foto profil pengguna.
return new class extends Migration {
    public function up(): void {
        Schema::table('pengumuman', function (Blueprint $table) {
            $table->string('gambar')->nullable()->after('isi');
        });
        Schema::table('laporan_berita', function (Blueprint $table) {
            $table->string('gambar')->nullable()->after('deskripsi');
        });
        Schema::table('pengguna', function (Blueprint $table) {
            $table->string('foto')->nullable()->after('nomor_hp');
        });
    }
    public function down(): void {
        Schema::table('pengumuman', function (Blueprint $table) { $table->dropColumn('gambar'); });
        Schema::table('laporan_berita', function (Blueprint $table) { $table->dropColumn('gambar'); });
        Schema::table('pengguna', function (Blueprint $table) { $table->dropColumn('foto'); });
    }
};

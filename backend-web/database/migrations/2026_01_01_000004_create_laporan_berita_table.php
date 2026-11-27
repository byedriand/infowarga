<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('laporan_berita', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_rt')->constrained('rt')->cascadeOnDelete();
            $table->foreignId('id_pelapor')->constrained('pengguna')->cascadeOnDelete();
            $table->enum('kategori', ['duka', 'keamanan', 'darurat', 'fasilitas', 'lainnya'])->default('lainnya');
            $table->string('judul');
            $table->text('deskripsi');
            $table->enum('status_verifikasi', ['menunggu', 'terverifikasi', 'ditolak'])->default('menunggu');
            $table->timestamp('tanggal_laporan')->useCurrent();
            $table->timestamps();
        });
    }
    public function down(): void { Schema::dropIfExists('laporan_berita'); }
};

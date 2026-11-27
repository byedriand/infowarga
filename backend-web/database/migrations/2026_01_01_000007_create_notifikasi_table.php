<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('notifikasi', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_rt')->constrained('rt')->cascadeOnDelete();
            $table->enum('jenis', ['pengumuman', 'berita_penting', 'status_aspirasi'])->default('pengumuman');
            $table->string('judul');
            $table->text('pesan');
            $table->string('referensi_tipe')->nullable();
            $table->unsignedBigInteger('referensi_id')->nullable();
            $table->timestamps();
        });
        Schema::create('penerima_notifikasi', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_notifikasi')->constrained('notifikasi')->cascadeOnDelete();
            $table->foreignId('id_pengguna')->constrained('pengguna')->cascadeOnDelete();
            $table->boolean('sudah_dibaca')->default(false);
            $table->timestamps();
        });
    }
    public function down(): void {
        Schema::dropIfExists('penerima_notifikasi');
        Schema::dropIfExists('notifikasi');
    }
};

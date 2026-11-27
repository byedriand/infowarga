<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('aspirasi', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_rt')->constrained('rt')->cascadeOnDelete();
            $table->foreignId('id_pengirim')->constrained('pengguna')->cascadeOnDelete();
            $table->enum('kategori', ['saran', 'keluhan', 'laporan'])->default('saran');
            $table->string('judul');
            $table->text('isi');
            $table->enum('status', ['menunggu', 'divalidasi', 'diterima', 'dapat_ditangani_rt', 'sedang_ditindaklanjuti', 'selesai'])->default('menunggu');
            $table->timestamps();
        });
    }
    public function down(): void { Schema::dropIfExists('aspirasi'); }
};

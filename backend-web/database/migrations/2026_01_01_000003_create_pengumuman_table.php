<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::create('pengumuman', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_rt')->constrained('rt')->cascadeOnDelete();
            $table->foreignId('id_penerbit')->constrained('pengguna')->cascadeOnDelete();
            $table->string('judul');
            $table->text('isi');
            $table->timestamp('tanggal_terbit')->useCurrent();
            $table->timestamps();
        });
    }
    public function down(): void { Schema::dropIfExists('pengumuman'); }
};

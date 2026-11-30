<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

// Foto bukti opsional pada setiap perubahan status aspirasi oleh Pak RT.
return new class extends Migration {
    public function up(): void {
        Schema::table('riwayat_status_aspirasi', function (Blueprint $table) {
            $table->string('gambar')->nullable()->after('catatan');
        });
    }
    public function down(): void {
        Schema::table('riwayat_status_aspirasi', function (Blueprint $table) { $table->dropColumn('gambar'); });
    }
};

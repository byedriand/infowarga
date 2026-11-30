<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

// Penanda arsip aspirasi: aspirasi selesai yang diarsipkan Pak RT disembunyikan
// dari daftar aktif tanpa menghapus data (riwayat & bukti tetap tersimpan).
return new class extends Migration {
    public function up(): void {
        Schema::table('aspirasi', function (Blueprint $table) {
            $table->timestamp('diarsipkan_pada')->nullable()->after('status');
        });
    }
    public function down(): void {
        Schema::table('aspirasi', function (Blueprint $table) { $table->dropColumn('diarsipkan_pada'); });
    }
};

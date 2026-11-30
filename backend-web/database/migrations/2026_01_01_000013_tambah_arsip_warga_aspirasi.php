<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

// Penanda arsip pribadi warga: aspirasi selesai dapat disembunyikan warga dari
// daftarnya sendiri tanpa menghapus catatan resmi yang tersimpan di Pak RT.
return new class extends Migration {
    public function up(): void {
        Schema::table('aspirasi', function (Blueprint $table) {
            $table->timestamp('diarsipkan_warga_pada')->nullable()->after('diarsipkan_pada');
        });
    }
    public function down(): void {
        Schema::table('aspirasi', function (Blueprint $table) { $table->dropColumn('diarsipkan_warga_pada'); });
    }
};

<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('pengguna', function (Blueprint $table) {
            $table->timestamp('email_terverifikasi_pada')->nullable();
        });
        // Akun awal (pengurus & warga lama) dianggap sudah terverifikasi.
        DB::table('pengguna')->update(['email_terverifikasi_pada' => now()]);

        Schema::create('token_email', function (Blueprint $table) {
            $table->id();
            $table->string('email', 150)->index();
            $table->string('token', 64); // hash SHA-256 dari token asli
            $table->string('jenis', 20); // verifikasi | reset
            $table->timestamp('kedaluwarsa_pada');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('token_email');
        Schema::table('pengguna', function (Blueprint $table) {
            $table->dropColumn('email_terverifikasi_pada');
        });
    }
};

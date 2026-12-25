<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::table('rt', function (Blueprint $table) {
            $table->date('langganan_sampai')->nullable();
        });
        Schema::create('pembayaran_langganan', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_rt')->constrained('rt')->cascadeOnDelete();
            $table->foreignId('id_pembayar')->nullable()->constrained('pengguna')->nullOnDelete();
            $table->string('periode', 20);
            $table->unsignedInteger('jumlah')->default(50000);
            $table->string('metode', 30)->default('qris');
            $table->string('bukti')->nullable();
            $table->string('status', 20)->default('menunggu'); // menunggu|terkonfirmasi|ditolak
            $table->timestamp('dikonfirmasi_pada')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pembayaran_langganan');
        Schema::table('rt', function (Blueprint $table) {
            $table->dropColumn('langganan_sampai');
        });
    }
};

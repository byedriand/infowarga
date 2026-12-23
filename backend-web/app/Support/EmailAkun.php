<?php
namespace App\Support;

use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Str;

// Verifikasi email & reset kata sandi lewat Gmail aktif pengguna.
// Token asli hanya ada di email; database menyimpan hash-nya.
class EmailAkun
{
    public static function kirimVerifikasi(User $user): void
    {
        $token = self::buatToken($user->email, 'verifikasi', 60 * 24);
        $url = url('/verifikasi-email/' . $token . '?email=' . urlencode($user->email));
        self::kirim($user, 'Verifikasi Email Info Warga',
            'Halo ' . $user->nama . ",\n\nTerima kasih sudah mendaftar di Info Warga. Klik tautan berikut untuk mengaktifkan akunmu:\n\n" . $url .
            "\n\nTautan berlaku 24 jam. Jika kamu tidak merasa mendaftar, abaikan email ini.\n\nInfo Warga — Inspirasi, Aspirasi, Harmoni.");
    }

    public static function kirimReset(User $user): void
    {
        $token = self::buatToken($user->email, 'reset', 60);
        $url = url('/reset-sandi/' . $token . '?email=' . urlencode($user->email));
        self::kirim($user, 'Atur Ulang Kata Sandi Info Warga',
            'Halo ' . $user->nama . ",\n\nKami menerima permintaan atur ulang kata sandi akun Info Warga milikmu. Klik tautan berikut untuk membuat kata sandi baru:\n\n" . $url .
            "\n\nTautan berlaku 60 menit dan hanya bisa dipakai satu kali. Jika kamu tidak memintanya, abaikan email ini — kata sandimu tidak berubah.\n\nInfo Warga — Inspirasi, Aspirasi, Harmoni.");
    }

    // Cek token; bila sah, token langsung dihapus (sekali pakai).
    public static function pakaiToken(string $email, string $token, string $jenis): bool
    {
        $row = DB::table('token_email')
            ->where('email', $email)->where('jenis', $jenis)
            ->where('token', hash('sha256', $token))
            ->where('kedaluwarsa_pada', '>', now())->first();
        if (!$row) {
            return false;
        }
        DB::table('token_email')->where('id', $row->id)->delete();
        return true;
    }

    private static function buatToken(string $email, string $jenis, int $menit): string
    {
        DB::table('token_email')->where('email', $email)->where('jenis', $jenis)->delete();
        $token = Str::random(64);
        DB::table('token_email')->insert([
            'email' => $email,
            'token' => hash('sha256', $token),
            'jenis' => $jenis,
            'kedaluwarsa_pada' => now()->addMinutes($menit),
            'created_at' => now(),
            'updated_at' => now(),
        ]);
        return $token;
    }

    private static function kirim(User $user, string $judul, string $isi): void
    {
        Mail::raw($isi, function ($pesan) use ($user, $judul) {
            $pesan->to($user->email, $user->nama)->subject($judul);
        });
    }
}

<?php
namespace App\Support;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Http;

// Kirim push notification Firebase Cloud Messaging (HTTP v1).
// Aktif bila file service account ada di storage/app/firebase.json
// (unduh dari Firebase Console > Project settings > Service accounts).
class Fcm
{
    public static function kirimKePengguna(array $idPengguna, string $judul, string $pesan, ?string $gambar = null): void
    {
        try {
            $berkas = storage_path('app/firebase.json');
            if (!file_exists($berkas) || empty($idPengguna)) return;
            $sa = json_decode(file_get_contents($berkas), true);
            $tokenAkses = self::tokenAkses($sa);
            if (!$tokenAkses) return;
            $tokens = DB::table('token_perangkat')->whereIn('id_pengguna', $idPengguna)->pluck('token');
            foreach ($tokens as $token) {
                $resp = Http::withToken($tokenAkses)->post(
                    "https://fcm.googleapis.com/v1/projects/{$sa['project_id']}/messages:send",
                    ['message' => [
                        'token' => $token,
                        'notification' => array_filter(['title' => $judul, 'body' => $pesan, 'image' => $gambar]),
                        'android' => ['priority' => 'high', 'notification' => array_filter(['channel_id' => 'info_warga', 'sound' => 'default', 'image' => $gambar])],
                    ]]
                );
                if ($resp->status() === 404) {
                    DB::table('token_perangkat')->where('token', $token)->delete();
                }
            }
        } catch (\Throwable $e) {
            report($e);
        }
    }

    private static function tokenAkses(array $sa): ?string
    {
        $cache = storage_path('app/fcm-token.json');
        if (file_exists($cache)) {
            $c = json_decode(file_get_contents($cache), true);
            if (($c['kedaluwarsa'] ?? 0) > time() + 60) return $c['token'];
        }
        $header = self::b64(json_encode(['alg' => 'RS256', 'typ' => 'JWT']));
        $klaim = self::b64(json_encode([
            'iss' => $sa['client_email'],
            'scope' => 'https://www.googleapis.com/auth/firebase.messaging',
            'aud' => 'https://oauth2.googleapis.com/token',
            'iat' => time(), 'exp' => time() + 3600,
        ]));
        openssl_sign("$header.$klaim", $tanda, $sa['private_key'], 'sha256WithRSAEncryption');
        $jwt = "$header.$klaim." . self::b64($tanda);
        $resp = Http::asForm()->post('https://oauth2.googleapis.com/token', [
            'grant_type' => 'urn:ietf:params:oauth:grant-type:jwt-bearer',
            'assertion' => $jwt,
        ]);
        $token = $resp->json('access_token');
        if ($token) {
            file_put_contents($cache, json_encode(['token' => $token, 'kedaluwarsa' => time() + 3500]));
        }
        return $token;
    }

    private static function b64(string $s): string
    {
        return rtrim(strtr(base64_encode($s), '+/', '-_'), '=');
    }
}

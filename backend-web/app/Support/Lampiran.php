<?php
namespace App\Support;

use Illuminate\Http\UploadedFile;
use Illuminate\Support\Str;

/**
 * Penyimpanan lampiran dengan nama file asli tetap terbaca.
 *
 * File disimpan sebagai "<acak8>__<nama asli>" agar tidak saling
 * menimpa bila dua lampiran bernama sama, sementara nama yang
 * ditampilkan ke pengguna tetap nama aslinya (bukan hash anonim).
 */
class Lampiran
{
    public static function simpan(UploadedFile $file, string $folder): string
    {
        $asli = $file->getClientOriginalName();
        // Bersihkan karakter yang tidak aman untuk nama file / URL,
        // sisanya dipertahankan apa adanya (termasuk spasi).
        $bersih = preg_replace('/[^\p{L}\p{N} ._\-()]/u', '_', $asli);
        $bersih = trim($bersih, " .");
        if ($bersih === '' || !str_contains($bersih, '.')) {
            $ekstensi = $file->getClientOriginalExtension() ?: $file->extension();
            $bersih = 'lampiran' . ($ekstensi ? '.' . $ekstensi : '');
        }
        // Batasi panjang agar aman di semua filesystem.
        if (mb_strlen($bersih) > 120) {
            $ekstensi = pathinfo($bersih, PATHINFO_EXTENSION);
            $inti = mb_substr(pathinfo($bersih, PATHINFO_FILENAME), 0, 110);
            $bersih = $inti . ($ekstensi ? '.' . $ekstensi : '');
        }
        return $file->storeAs($folder, Str::random(8) . '__' . $bersih, 'public');
    }

    /** Nama tampilan dari path tersimpan: buang awalan acak "<acak8>__". */
    public static function namaTampil(?string $path): ?string
    {
        if (!$path) {
            return null;
        }
        $nama = basename($path);
        $pos = strpos($nama, '__');
        return $pos !== false ? substr($nama, $pos + 2) : $nama;
    }
}

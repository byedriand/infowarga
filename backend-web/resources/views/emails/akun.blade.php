<!DOCTYPE html>
<html lang="id">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"></head>
<body style="margin:0;padding:0;background:#0B1E4B;font-family:'Segoe UI',Arial,sans-serif;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:linear-gradient(135deg,#172554,#1E40AF 55%,#2563EB);padding:36px 16px;">
<tr><td align="center">
<table role="presentation" width="560" cellpadding="0" cellspacing="0" style="max-width:560px;width:100%;background:#ffffff;border-radius:24px;overflow:hidden;box-shadow:0 24px 60px rgba(2,12,40,.45);">
  <tr><td style="background:linear-gradient(120deg,#172554,#1E40AF 60%,#0EA5E9);padding:30px 36px;">
    <div style="color:#7DD3FC;font-size:11px;font-weight:800;letter-spacing:2.2px;">APLIKASI RESMI LINGKUNGAN RT</div>
    <div style="color:#ffffff;font-size:30px;font-weight:800;margin-top:8px;letter-spacing:-.4px;">Info Warga</div>
    <div style="color:#BAE6FD;font-size:13px;font-weight:600;margin-top:4px;">Inspirasi, Aspirasi, Harmoni.</div>
  </td></tr>
  <tr><td style="padding:34px 36px 8px;">
    <div style="color:#0F172A;font-size:21px;font-weight:800;">{{ $judul }}</div>
    <p style="color:#475569;font-size:15px;line-height:1.65;margin:14px 0 0;">Halo <b style="color:#0F172A;">{{ $nama }}</b>,</p>
    <p style="color:#475569;font-size:15px;line-height:1.65;margin:10px 0 0;">{{ $isi }}</p>
  </td></tr>
  <tr><td align="center" style="padding:28px 36px 6px;">
    <a href="{{ $url }}" style="display:inline-block;background:linear-gradient(90deg,#1E40AF,#2563EB,#0EA5E9);color:#ffffff;text-decoration:none;font-size:16px;font-weight:800;padding:16px 38px;border-radius:16px;box-shadow:0 12px 28px rgba(37,99,235,.4);">{{ $tombol }}</a>
    <p style="color:#94A3B8;font-size:12.5px;line-height:1.6;margin:18px 0 0;">{{ $catatan }}</p>
    <p style="color:#94A3B8;font-size:12px;line-height:1.6;margin:14px 0 0;word-break:break-all;">Tombol tidak bisa diklik? Salin tautan ini:<br><a href="{{ $url }}" style="color:#2563EB;">{{ $url }}</a></p>
  </td></tr>
  <tr><td style="padding:26px 36px 32px;">
    <div style="border-top:1px solid #E2E8F0;padding-top:18px;color:#94A3B8;font-size:12.5px;line-height:1.6;">
      Email ini dikirim otomatis oleh sistem Info Warga. Jangan balas email ini.<br>
      <b style="color:#64748B;">Info Warga</b> — pengumuman resmi, berita penting, dan aspirasi warga RT dalam satu genggaman.
    </div>
  </td></tr>
</table>
<div style="color:#93C5FD;font-size:12px;margin-top:20px;">RT 005 / RW 012 · Jl. Pluto Utara</div>
</td></tr>
</table>
</body>
</html>

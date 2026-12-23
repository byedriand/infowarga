<!DOCTYPE html>
<html lang="id">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"></head>
<body style="margin:0;padding:0;background:#081638;font-family:'Segoe UI',Arial,sans-serif;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:radial-gradient(900px 500px at 85% -10%,#0EA5E9 0%,transparent 55%),radial-gradient(800px 480px at -10% 110%,#4F46E5 0%,transparent 55%),linear-gradient(150deg,#0B1E4B,#172554 45%,#1E40AF 80%,#2563EB);padding:44px 16px;">
<tr><td align="center">
<table role="presentation" width="600" cellpadding="0" cellspacing="0" style="max-width:600px;width:100%;background:#ffffff;border-radius:28px;overflow:hidden;box-shadow:0 34px 80px rgba(2,12,40,.55);">
  <tr><td style="background:radial-gradient(420px 220px at 92% -30%,rgba(125,211,252,.75) 0%,transparent 60%),linear-gradient(120deg,#172554,#1E40AF 58%,#0284C7);padding:38px 40px 34px;">
    <table role="presentation" cellpadding="0" cellspacing="0"><tr>
      <td style="background:#ffffff;border-radius:16px;padding:10px 14px;font-size:24px;font-weight:900;color:#1E40AF;letter-spacing:-.5px;">IW</td>
      <td style="padding-left:16px;">
        <div style="color:#7DD3FC;font-size:10.5px;font-weight:800;letter-spacing:2.4px;">APLIKASI RESMI LINGKUNGAN RT</div>
        <div style="color:#ffffff;font-size:32px;font-weight:900;margin-top:5px;letter-spacing:-.5px;line-height:1.05;">Info Warga</div>
        <div style="color:#BAE6FD;font-size:13.5px;font-weight:600;margin-top:5px;">Inspirasi, Aspirasi, Harmoni.</div>
      </td>
    </tr></table>
    <div style="margin-top:26px;">
      <span style="display:inline-block;background:rgba(255,255,255,.14);border:1px solid rgba(255,255,255,.35);color:#E0F2FE;font-size:11.5px;font-weight:700;padding:7px 13px;border-radius:99px;margin:0 6px 8px 0;">&#128227; Pengumuman resmi</span>
      <span style="display:inline-block;background:rgba(255,255,255,.14);border:1px solid rgba(255,255,255,.35);color:#E0F2FE;font-size:11.5px;font-weight:700;padding:7px 13px;border-radius:99px;margin:0 6px 8px 0;">&#128240; Berita terverifikasi</span>
      <span style="display:inline-block;background:rgba(255,255,255,.14);border:1px solid rgba(255,255,255,.35);color:#E0F2FE;font-size:11.5px;font-weight:700;padding:7px 13px;border-radius:99px;margin:0 0 8px 0;">&#128172; Aspirasi terpantau</span>
    </div>
  </td></tr>
  <tr><td style="padding:38px 40px 4px;">
    <div style="display:inline-block;background:#EFF6FF;border:1px solid #BFDBFE;color:#1D4ED8;font-size:11px;font-weight:800;letter-spacing:1.6px;padding:6px 12px;border-radius:99px;">{{ strtoupper($judul) }}</div>
    <div style="color:#0F172A;font-size:26px;font-weight:900;letter-spacing:-.4px;margin-top:16px;line-height:1.2;">Halo, {{ $nama }} &#128075;</div>
    <p style="color:#475569;font-size:15.5px;line-height:1.7;margin:14px 0 0;">{{ $isi }}</p>
  </td></tr>
  <tr><td align="center" style="padding:30px 40px 4px;">
    <a href="{{ $url }}" style="display:inline-block;background:linear-gradient(90deg,#1E40AF,#2563EB 55%,#0EA5E9);color:#ffffff;text-decoration:none;font-size:17px;font-weight:900;padding:18px 46px;border-radius:18px;box-shadow:0 16px 34px rgba(37,99,235,.45);">{{ $tombol }} &rarr;</a>
    <p style="color:#94A3B8;font-size:12.5px;line-height:1.65;margin:20px 0 0;">{{ $catatan }}</p>
  </td></tr>
  <tr><td style="padding:24px 40px 0;">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#F8FAFC;border:1px solid #E2E8F0;border-radius:16px;">
      <tr><td style="padding:16px 20px;color:#64748B;font-size:12.5px;line-height:1.65;word-break:break-all;">
        <b style="color:#334155;">Tombol tidak bisa diklik?</b> Salin tautan ini ke browser:<br>
        <a href="{{ $url }}" style="color:#2563EB;font-weight:600;">{{ $url }}</a>
      </td></tr>
    </table>
  </td></tr>
  <tr><td style="padding:28px 40px 36px;">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
      <td style="border-top:1px solid #E2E8F0;padding-top:20px;color:#94A3B8;font-size:12.5px;line-height:1.65;">
        &#128274; Demi keamanan, jangan bagikan tautan ini ke siapa pun.<br>
        Email ini dikirim otomatis oleh sistem <b style="color:#64748B;">Info Warga</b> — jangan balas email ini.
      </td>
      <td align="right" valign="top" style="border-top:1px solid #E2E8F0;padding-top:20px;color:#1D4ED8;font-size:12.5px;font-weight:800;white-space:nowrap;">RT 005 / RW 012</td>
    </tr></table>
  </td></tr>
</table>
<div style="color:#93C5FD;font-size:12.5px;font-weight:600;margin-top:24px;">Info Warga &middot; Jl. Pluto Utara &middot; Inspirasi, Aspirasi, Harmoni.</div>
</td></tr>
</table>
</body>
</html>

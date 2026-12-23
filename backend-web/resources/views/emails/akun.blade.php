<!DOCTYPE html>
<html lang="id">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"></head>
<body style="margin:0;padding:0;background:#E8EEF6;font-family:'Segoe UI',Helvetica,Arial,sans-serif;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:linear-gradient(180deg,#DCE7F5,#EEF2F7 320px);padding:48px 16px;">
<tr><td align="center">
<table role="presentation" width="580" cellpadding="0" cellspacing="0" style="max-width:580px;width:100%;background:#ffffff;border:1px solid #D5DFEE;border-radius:18px;overflow:hidden;box-shadow:0 18px 44px rgba(15,35,75,.14);">
  <tr><td style="background:linear-gradient(120deg,#13265C,#1E40AF 62%,#0369A1);padding:32px 44px;">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
      <td>
        <div style="color:#7DD3FC;font-size:10.5px;font-weight:800;letter-spacing:2.4px;">APLIKASI RESMI LINGKUNGAN RT</div>
        <div style="color:#ffffff;font-size:28px;font-weight:800;letter-spacing:-.4px;margin-top:7px;">Info Warga</div>
        <div style="color:#BAE6FD;font-size:13px;font-weight:600;margin-top:4px;">Inspirasi, Aspirasi, Harmoni.</div>
      </td>
      <td align="right" valign="top">
        <span style="display:inline-block;border:1px solid rgba(255,255,255,.4);background:rgba(255,255,255,.12);color:#E0F2FE;font-size:11px;font-weight:700;padding:6px 12px;border-radius:99px;">RT 005 / RW 012</span>
      </td>
    </tr></table>
  </td></tr>
  <tr><td style="padding:36px 44px 0;">
    <div style="color:#2563EB;font-size:11.5px;font-weight:800;letter-spacing:1.8px;">{{ strtoupper($judul) }}</div>
    <div style="color:#0F172A;font-size:26px;font-weight:800;letter-spacing:-.4px;line-height:1.25;margin-top:12px;">Halo, {{ $nama }}</div>
    <p style="color:#475569;font-size:15px;line-height:1.72;margin:16px 0 0;">{{ $isi }}</p>
  </td></tr>
  <tr><td style="padding:30px 44px 0;">
    <a href="{{ $url }}" style="display:inline-block;background:linear-gradient(90deg,#1E40AF,#2563EB);color:#ffffff;text-decoration:none;font-size:15.5px;font-weight:700;padding:16px 36px;border-radius:12px;box-shadow:0 10px 24px rgba(37,99,235,.32);">{{ $tombol }}</a>
    <p style="color:#94A3B8;font-size:12.5px;line-height:1.65;margin:18px 0 0;">{{ $catatan }}</p>
  </td></tr>
  <tr><td style="padding:26px 44px 0;">
    <div style="background:#F8FAFC;border:1px solid #E6ECF4;border-radius:12px;padding:16px 20px;color:#64748B;font-size:12.5px;line-height:1.65;word-break:break-all;">
      Tombol tidak berfungsi? Salin tautan berikut ke browser Anda:<br>
      <a href="{{ $url }}" style="color:#1D4ED8;font-weight:600;">{{ $url }}</a>
    </div>
  </td></tr>
  <tr><td style="padding:30px 44px 38px;">
    <div style="border-top:1px solid #E6ECF4;padding-top:22px;color:#94A3B8;font-size:12.5px;line-height:1.7;">
      Demi keamanan akun, jangan bagikan tautan ini kepada siapa pun. Tim Info Warga tidak pernah meminta kata sandi melalui email.<br><br>
      Hormat kami,<br>
      <b style="color:#334155;">Tim Info Warga</b><br>
      Inspirasi, Aspirasi, Harmoni.
    </div>
  </td></tr>
</table>
<div style="color:#94A3B8;font-size:12px;margin-top:22px;line-height:1.6;">Email ini dikirim otomatis oleh sistem Info Warga. Mohon tidak membalas email ini.<br>Jl. Pluto Utara &middot; RT 005 / RW 012</div>
</td></tr>
</table>
</body>
</html>

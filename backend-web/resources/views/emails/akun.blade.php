<!DOCTYPE html>
<html lang="id">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"></head>
<body style="margin:0;padding:0;background:#EEF2F7;font-family:'Segoe UI',Helvetica,Arial,sans-serif;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#EEF2F7;padding:48px 16px;">
<tr><td align="center">
<table role="presentation" width="580" cellpadding="0" cellspacing="0" style="max-width:580px;width:100%;background:#ffffff;border:1px solid #DCE4EF;border-radius:14px;overflow:hidden;box-shadow:0 10px 34px rgba(15,35,75,.10);">
  <tr><td style="height:5px;background:linear-gradient(90deg,#172554,#1E40AF 55%,#0EA5E9);font-size:0;line-height:0;">&nbsp;</td></tr>
  <tr><td style="padding:34px 44px 0;">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr>
      <td>
        <div style="color:#172554;font-size:23px;font-weight:800;letter-spacing:-.3px;">Info Warga</div>
        <div style="color:#64748B;font-size:12.5px;font-weight:600;margin-top:3px;">Aplikasi Informasi &amp; Komunikasi Lingkungan RT</div>
      </td>
      <td align="right" valign="top">
        <span style="display:inline-block;border:1px solid #BFDBFE;background:#EFF6FF;color:#1D4ED8;font-size:11px;font-weight:700;padding:6px 12px;border-radius:99px;">RT 005 / RW 012</span>
      </td>
    </tr></table>
    <div style="border-bottom:1px solid #E6ECF4;margin-top:26px;"></div>
  </td></tr>
  <tr><td style="padding:32px 44px 0;">
    <div style="color:#2563EB;font-size:11.5px;font-weight:800;letter-spacing:1.8px;">{{ strtoupper($judul) }}</div>
    <div style="color:#0F172A;font-size:25px;font-weight:800;letter-spacing:-.4px;line-height:1.25;margin-top:12px;">Halo, {{ $nama }}</div>
    <p style="color:#475569;font-size:15px;line-height:1.7;margin:16px 0 0;">{{ $isi }}</p>
  </td></tr>
  <tr><td style="padding:30px 44px 0;">
    <a href="{{ $url }}" style="display:inline-block;background:#1E40AF;color:#ffffff;text-decoration:none;font-size:15.5px;font-weight:700;padding:15px 34px;border-radius:10px;">{{ $tombol }}</a>
    <p style="color:#94A3B8;font-size:12.5px;line-height:1.65;margin:18px 0 0;">{{ $catatan }}</p>
  </td></tr>
  <tr><td style="padding:26px 44px 0;">
    <div style="background:#F8FAFC;border:1px solid #E6ECF4;border-radius:10px;padding:16px 20px;color:#64748B;font-size:12.5px;line-height:1.65;word-break:break-all;">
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

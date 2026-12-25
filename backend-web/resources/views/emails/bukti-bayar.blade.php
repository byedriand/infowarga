<div style="font-family:Arial,sans-serif;max-width:560px;margin:0 auto;color:#1e293b">
  <div style="background:#172554;color:#fff;padding:24px 28px;border-radius:16px 16px 0 0">
    <div style="font-size:11px;letter-spacing:2px;color:#7dd3fc;font-weight:bold">INFO WARGA — TAGIHAN LANGGANAN</div>
    <div style="font-size:22px;font-weight:bold;margin-top:6px">Bukti Pembayaran Masuk</div>
  </div>
  <div style="border:1px solid #e2e8f0;border-top:0;padding:24px 28px;border-radius:0 0 16px 16px">
    <p style="margin:0 0 14px">Ada bukti pembayaran langganan baru yang menunggu konfirmasi tim:</p>
    <table style="width:100%;border-collapse:collapse;font-size:14px">
      <tr><td style="padding:7px 0;color:#64748b">Lingkungan</td><td style="padding:7px 0;font-weight:bold;text-align:right">{{ $rt->label() }}</td></tr>
      <tr><td style="padding:7px 0;color:#64748b">Dibayar oleh</td><td style="padding:7px 0;font-weight:bold;text-align:right">{{ $pembayar->nama }} ({{ $pembayar->label_tampil }})</td></tr>
      <tr><td style="padding:7px 0;color:#64748b">Periode</td><td style="padding:7px 0;font-weight:bold;text-align:right">{{ $periode }}</td></tr>
      <tr><td style="padding:7px 0;color:#64748b">Jumlah</td><td style="padding:7px 0;font-weight:bold;text-align:right">Rp{{ number_format($jumlah, 0, ',', '.') }}</td></tr>
    </table>
    <p style="margin:16px 0 0;font-size:13px;color:#64748b">Bukti pembayaran terlampir di email ini. Periksa mutasi QRIS dulu, kalau sudah masuk klik tombol di bawah.</p>
    <p style="margin:18px 0 0;text-align:center">
      <a href="{{ $tautanKonfirmasi }}" style="display:inline-block;background:linear-gradient(90deg,#1d4ed8,#0ea5e9);color:#fff;text-decoration:none;font-weight:bold;font-size:14px;padding:13px 28px;border-radius:12px">Konfirmasi Pembayaran</a>
    </p>
    <p style="margin:12px 0 0;font-size:11px;color:#94a3b8;text-align:center">Tautan ini khusus tim Info Warga. Jangan diteruskan ke pihak lain.</p>
  </div>
</div>

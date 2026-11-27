<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Info Warga — Inspirasi, Aspirasi, Harmoni</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
<style>body{font-family:'Plus Jakarta Sans',sans-serif}</style>
</head>
<body class="bg-white text-slate-800">
<header class="max-w-6xl mx-auto flex items-center justify-between px-6 py-5">
  <div class="text-2xl font-extrabold text-blue-700">Info Warga</div>
  <nav class="hidden md:flex gap-6 text-sm font-semibold text-slate-600">
    <a href="#fitur" class="hover:text-blue-700">Fitur</a>
    <a href="#pengumuman" class="hover:text-blue-700">Pengumuman</a>
    <a href="#tentang" class="hover:text-blue-700">Tentang</a>
  </nav>
  <a href="{{ route('unduh') }}" class="bg-blue-700 text-white px-4 py-2 rounded-xl font-bold text-sm hover:bg-blue-800">Unduh Aplikasi</a>
</header>

<section class="bg-gradient-to-b from-blue-700 to-blue-600 text-white">
  <div class="max-w-6xl mx-auto px-6 py-16 md:py-24 grid md:grid-cols-2 gap-10 items-center">
    <div>
      <h1 class="text-4xl md:text-5xl font-extrabold leading-tight">Inspirasi, Aspirasi, Harmoni.</h1>
      <p class="mt-4 text-blue-100 text-lg">Satu aplikasi untuk informasi resmi lingkungan RT: pengumuman tidak lagi tertimbun chat, berita penting sampai ke semua warga, dan aspirasi bisa dipantau statusnya sampai selesai.</p>
      <div class="mt-8 flex gap-3">
        <a href="{{ route('unduh') }}" class="bg-white text-blue-800 px-6 py-3 rounded-2xl font-extrabold shadow hover:bg-blue-50">Unduh Aplikasi Info Warga</a>
        <a href="#fitur" class="border border-white/60 px-6 py-3 rounded-2xl font-bold hover:bg-white/10">Lihat Fitur</a>
      </div>
      <p class="mt-4 text-sm text-blue-200">Khusus warga — pengurus RT mengelola lewat dashboard web terpisah.</p>
    </div>
    <div class="bg-white/10 rounded-3xl p-6 backdrop-blur">
      <div class="bg-white rounded-2xl p-5 text-slate-800 shadow">
        <div class="font-extrabold text-blue-700">Beranda Warga</div>
        <div class="mt-3 space-y-3 text-sm">
          <div class="bg-blue-50 rounded-xl p-3"><b>Pengumuman</b> — Kerja bakti, jadwal ronda, iuran lingkungan.</div>
          <div class="bg-amber-50 rounded-xl p-3"><b>Berita Penting</b> — Duka, keamanan, darurat, fasilitas + notifikasi.</div>
          <div class="bg-emerald-50 rounded-xl p-3"><b>Aspirasi Saya</b> — Kirim saran/keluhan dan pantau: Menunggu &rarr; Divalidasi &rarr; Diterima &rarr; Ditangani &rarr; Selesai.</div>
        </div>
      </div>
    </div>
  </div>
</section>

<section id="fitur" class="max-w-6xl mx-auto px-6 py-16">
  <h2 class="text-3xl font-extrabold text-center">Fitur Utama</h2>
  <div class="grid md:grid-cols-3 gap-6 mt-10">
    <div class="border rounded-3xl p-6"><div class="text-3xl">📢</div><h3 class="font-bold mt-2">Pengumuman Terpusat</h3><p class="text-sm text-slate-600 mt-1">Semua pengumuman resmi RT tersimpan rapi dan tidak tertimbun percakapan grup.</p></div>
    <div class="border rounded-3xl p-6"><div class="text-3xl">📰</div><h3 class="font-bold mt-2">Berita Penting + Notifikasi</h3><p class="text-sm text-slate-600 mt-1">Berita duka, keamanan, darurat, dan fasilitas diteruskan ke warga dengan notifikasi.</p></div>
    <div class="border rounded-3xl p-6"><div class="text-3xl">💬</div><h3 class="font-bold mt-2">Aspirasi Terlacak</h3><p class="text-sm text-slate-600 mt-1">Warga mengirim aspirasi dan memantau statusnya. Isi aspirasi hanya dapat dilihat Pak RT.</p></div>
  </div>
</section>

<section id="pengumuman" class="bg-slate-50">
  <div class="max-w-6xl mx-auto px-6 py-16">
    <h2 class="text-3xl font-extrabold">Pengumuman Terbaru</h2>
    <div class="grid md:grid-cols-3 gap-6 mt-8">
      @forelse($pengumumanTerbaru as $p)
      <article class="bg-white border rounded-3xl p-5">
        <div class="text-xs text-slate-500">{{ $p->tanggal_terbit->format('d M Y') }} — {{ $p->penerbit->nama }}</div>
        <h3 class="font-bold mt-1">{{ $p->judul }}</h3>
        <p class="text-sm text-slate-600 mt-1">{{ \Illuminate\Support\Str::limit($p->isi, 120) }}</p>
      </article>
      @empty
      <p class="text-slate-500 text-sm">Belum ada pengumuman.</p>
      @endforelse
    </div>
  </div>
</section>

<section id="tentang" class="max-w-6xl mx-auto px-6 py-16 text-center">
  <h2 class="text-3xl font-extrabold">Untuk Lingkungan yang Lebih Informatif</h2>
  <p class="text-slate-600 mt-3 max-w-2xl mx-auto">Info Warga dikembangkan Kelompok 1 untuk mata kuliah Startup Digital, Universitas Kebangsaan Republik Indonesia — berdasarkan survei kebutuhan warga di lingkungan RT percontohan.</p>
  <a href="{{ route('unduh') }}" class="inline-block mt-8 bg-blue-700 text-white px-8 py-3 rounded-2xl font-extrabold hover:bg-blue-800">Unduh Aplikasi</a>
</section>

<footer class="border-t">
  <div class="max-w-6xl mx-auto px-6 py-6 text-sm text-slate-500 flex flex-col md:flex-row justify-between gap-2">
    <span>Info Warga — Inspirasi, Aspirasi, Harmoni.</span>
    <span>Kelompok 1 — Startup Digital UKRI</span>
  </div>
</footer>
</body>
</html>

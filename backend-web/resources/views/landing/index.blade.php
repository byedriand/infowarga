<!DOCTYPE html>
<html lang="id" class="scroll-smooth">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Info Warga — Inspirasi, Aspirasi, Harmoni</title>
<meta name="description" content="Info Warga — satu aplikasi untuk informasi resmi lingkungan RT: pengumuman terpusat, berita penting ber-notifikasi, dan aspirasi warga yang terlacak sampai selesai.">
<script src="https://cdn.tailwindcss.com"></script>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<script>
tailwind.config = { theme: { extend: { fontFamily: { sans: ['"Plus Jakarta Sans"','ui-sans-serif','system-ui'] } } } }
</script>
<style>
  html{scroll-padding-top:96px}
  body{font-family:'Plus Jakarta Sans',ui-sans-serif,system-ui,sans-serif}
  ::selection{background:#2563eb;color:#fff}

  /* ---------- animasi masuk (scroll reveal) ---------- */
  .reveal{opacity:0;transform:translateY(28px);transition:opacity .8s cubic-bezier(.22,.61,.36,1),transform .8s cubic-bezier(.22,.61,.36,1)}
  .reveal.tampak{opacity:1;transform:none}
  .d1{transition-delay:.08s}.d2{transition-delay:.16s}.d3{transition-delay:.24s}
  .d4{transition-delay:.32s}.d5{transition-delay:.40s}.d6{transition-delay:.48s}

  /* ---------- animasi hero ---------- */
  @keyframes naik{from{opacity:0;transform:translateY(26px)}to{opacity:1;transform:none}}
  .naik{opacity:0;animation:naik .9s cubic-bezier(.22,.61,.36,1) forwards}
  @keyframes melayang{0%,100%{transform:translateY(0)}50%{transform:translateY(-12px)}}
  .melayang{animation:melayang 6s ease-in-out infinite}
  .melayang-lambat{animation:melayang 8s ease-in-out infinite}
  @keyframes blob{0%,100%{transform:translate(0,0) scale(1)}33%{transform:translate(28px,-36px) scale(1.12)}66%{transform:translate(-22px,18px) scale(.94)}}
  .blob{animation:blob 16s ease-in-out infinite}
  @keyframes denyut{0%{box-shadow:0 0 0 0 rgba(52,211,153,.55)}70%{box-shadow:0 0 0 9px rgba(52,211,153,0)}100%{box-shadow:0 0 0 0 rgba(52,211,153,0)}}
  .denyut{animation:denyut 2.2s infinite}
  @keyframes geser{from{background-position:0 0}to{background-position:56px 56px}}
  .pola-grid{background-image:linear-gradient(rgba(255,255,255,.07) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,.07) 1px,transparent 1px);background-size:56px 56px;animation:geser 7s linear infinite}
  @keyframes marquee{from{transform:translateX(0)}to{transform:translateX(-50%)}}
  .marquee{display:flex;width:max-content;animation:marquee 30s linear infinite}
  @keyframes kilau{from{transform:translateX(-130%) skewX(-18deg)}to{transform:translateX(240%) skewX(-18deg)}}
  .btn-kilau{position:relative;overflow:hidden}
  .btn-kilau::after{content:'';position:absolute;top:0;bottom:0;width:45%;background:linear-gradient(90deg,transparent,rgba(255,255,255,.5),transparent);transform:translateX(-130%) skewX(-18deg)}
  .btn-kilau:hover::after{animation:kilau .8s ease}

  /* ---------- kartu fitur ---------- */
  .kartu-fitur{transition:transform .45s cubic-bezier(.22,.61,.36,1),box-shadow .45s}
  .kartu-fitur:hover{transform:translateY(-8px);box-shadow:0 24px 48px -18px rgba(29,78,216,.28)}
  .kartu-berita{transition:transform .45s cubic-bezier(.22,.61,.36,1),box-shadow .45s}
  .kartu-berita:hover{transform:translateY(-6px);box-shadow:0 20px 40px -18px rgba(15,23,42,.22)}

  /* ---------- alur aspirasi ---------- */
  #garis-alur{transition:width 1.6s cubic-bezier(.22,.61,.36,1)}
  .langkah .bulat{transition:all .5s}
  .langkah.aktif .bulat{background:#2563eb;color:#fff;border-color:#2563eb;box-shadow:0 10px 24px -8px rgba(37,99,235,.55)}

  /* ---------- navbar saat scroll ---------- */
  #navbar{transition:all .4s}
  #navbar.rapat{background:rgba(255,255,255,.88);backdrop-filter:blur(14px);box-shadow:0 10px 30px -14px rgba(15,23,42,.18)}
  #navbar.rapat .bungkus-nav{padding-top:.8rem;padding-bottom:.8rem}
  .bungkus-nav{transition:padding .4s}

  #hp{transform-style:preserve-3d;transition:transform .5s cubic-bezier(.22,.61,.36,1)}
  @media (prefers-reduced-motion: reduce){
    *,*::before,*::after{animation-duration:.01ms !important;animation-iteration-count:1 !important;transition-duration:.01ms !important}
    .reveal,.naik{opacity:1;transform:none}
  }
</style>
</head>
<body class="bg-white text-slate-800 antialiased overflow-x-hidden">

{{-- ================= NAVBAR ================= --}}
<header id="navbar" class="fixed top-0 inset-x-0 z-50">
  <div class="bungkus-nav max-w-6xl mx-auto flex items-center justify-between px-6 py-5">
    <a href="#" class="flex items-center gap-2.5">
      <span class="w-10 h-10 rounded-2xl bg-gradient-to-br from-blue-700 to-sky-500 grid place-items-center text-white shadow-lg shadow-blue-600/30">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 10.5 12 3l9 7.5"/><path d="M5 9.5V21h14V9.5"/><path d="M9.5 21v-6h5v6"/></svg>
      </span>
      <span class="text-xl font-extrabold tracking-tight text-slate-900">Info<span class="text-blue-700">Warga</span></span>
    </a>
    <nav class="hidden md:flex items-center gap-8 text-sm font-semibold text-slate-600">
      <a href="#fitur" class="hover:text-blue-700 transition">Fitur</a>
      <a href="#alur" class="hover:text-blue-700 transition">Alur Aspirasi</a>
      <a href="#pengumuman" class="hover:text-blue-700 transition">Pengumuman</a>
      <a href="#tentang" class="hover:text-blue-700 transition">Tentang</a>
    </nav>
    <a href="{{ route('unduh') }}" class="btn-kilau bg-blue-700 text-white px-5 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-blue-700/25 hover:bg-blue-800 hover:-translate-y-0.5 transition">
      Unduh Aplikasi
    </a>
  </div>
</header>

{{-- ================= HERO ================= --}}
<section class="relative bg-gradient-to-br from-blue-900 via-blue-700 to-sky-600 text-white overflow-hidden">
  <div class="pola-grid absolute inset-0"></div>
  <div class="blob absolute -top-32 -left-32 w-96 h-96 rounded-full bg-sky-400/30 blur-3xl"></div>
  <div class="blob absolute top-1/3 -right-32 w-[28rem] h-[28rem] rounded-full bg-blue-400/25 blur-3xl" style="animation-delay:-6s"></div>
  <div class="blob absolute -bottom-40 left-1/3 w-80 h-80 rounded-full bg-cyan-300/20 blur-3xl" style="animation-delay:-11s"></div>

  <div class="relative max-w-6xl mx-auto px-6 pt-36 pb-20 md:pt-44 md:pb-28 grid md:grid-cols-2 gap-14 items-center">
    <div>
      <div class="naik inline-flex items-center gap-2 bg-white/10 border border-white/25 backdrop-blur px-4 py-1.5 rounded-full text-[13px] font-semibold" style="animation-delay:.05s">
        <span class="denyut w-2 h-2 rounded-full bg-emerald-400"></span>
        Aplikasi resmi lingkungan RT 005 / RW 012
      </div>
      <h1 class="naik mt-6 text-4xl md:text-[3.4rem] font-extrabold leading-[1.08] tracking-tight" style="animation-delay:.15s">
        Inspirasi, Aspirasi,<br>
        <span class="text-transparent bg-clip-text bg-gradient-to-r from-sky-300 via-cyan-200 to-white">Harmoni.</span>
      </h1>
      <p class="naik mt-5 text-blue-100/95 text-lg leading-relaxed max-w-lg" style="animation-delay:.25s">
        Satu aplikasi untuk informasi resmi lingkungan RT: pengumuman tidak lagi tertimbun chat, berita penting sampai ke semua warga, dan aspirasi bisa dipantau statusnya sampai selesai.
      </p>
      <div class="naik mt-9 flex flex-wrap gap-3" style="animation-delay:.35s">
        <a href="{{ route('unduh') }}" class="btn-kilau bg-white text-blue-800 px-7 py-3.5 rounded-2xl font-extrabold shadow-xl shadow-blue-950/25 hover:-translate-y-0.5 hover:shadow-2xl transition inline-flex items-center gap-2">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v12"/><path d="m7 11 5 5 5-5"/><path d="M4 21h16"/></svg>
          Unduh Aplikasi Info Warga
        </a>
        <a href="#fitur" class="border border-white/50 px-7 py-3.5 rounded-2xl font-bold hover:bg-white/10 hover:-translate-y-0.5 transition">Lihat Fitur</a>
      </div>
      <p class="naik mt-5 text-sm text-blue-200/90" style="animation-delay:.45s">Khusus warga — pengurus RT mengelola lewat dashboard web terpisah.</p>
    </div>

    {{-- mockup HP --}}
    <div class="naik relative mx-auto w-full max-w-[340px]" style="animation-delay:.3s" id="bungkus-hp">
      <div id="hp" class="melayang-lambat relative bg-slate-900 rounded-[2.6rem] p-2.5 shadow-2xl shadow-blue-950/50">
        <div class="bg-slate-50 rounded-[2.1rem] overflow-hidden">
          <div class="bg-gradient-to-r from-blue-800 to-blue-600 text-white px-5 pt-6 pb-5">
            <div class="flex items-center justify-between">
              <div>
                <div class="text-[11px] text-blue-200 font-semibold">SELAMAT PAGI,</div>
                <div class="font-extrabold">Warga RT 005</div>
              </div>
              <div class="relative w-9 h-9 grid place-items-center bg-white/15 rounded-full">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"/><path d="M10.3 21a1.94 1.94 0 0 0 3.4 0"/></svg>
                <span class="absolute top-1.5 right-2 w-2 h-2 bg-rose-400 rounded-full"></span>
              </div>
            </div>
            <div class="mt-4 bg-white/15 rounded-2xl px-4 py-3 text-[13px] font-semibold flex items-center justify-between">
              <span>Jl. Pluto Utara — RT 005 / RW 012</span>
              <span class="text-sky-200">Aktif</span>
            </div>
          </div>
          <div class="p-4 space-y-3 text-slate-800">
            <div class="bg-white rounded-2xl p-3.5 shadow-sm border border-slate-100">
              <div class="flex items-center gap-2 text-[11px] font-extrabold text-blue-700"><span class="w-5 h-5 rounded-md bg-blue-100 grid place-items-center">
                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="m3 11 18-7-4 14-6-4-3 4v-5z"/></svg></span>PENGUMUMAN</div>
              <div class="mt-1.5 text-[13px] font-bold leading-snug">Kerja Bakti Minggu, 07.00 WIB</div>
              <div class="text-[11px] text-slate-500 mt-0.5">Seluruh warga diharapkan membawa peralatan masing-masing.</div>
            </div>
            <div class="bg-white rounded-2xl p-3.5 shadow-sm border border-slate-100">
              <div class="flex items-center gap-2 text-[11px] font-extrabold text-amber-600"><span class="w-5 h-5 rounded-md bg-amber-100 grid place-items-center">
                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M4 22h16"/><path d="M6 18v-7l6-5 6 5v7"/></svg></span>BERITA PENTING <span class="ml-auto bg-rose-100 text-rose-600 px-2 py-0.5 rounded-full text-[10px]">DARURAT</span></div>
              <div class="mt-1.5 text-[13px] font-bold leading-snug">Perbaikan Pipa Air — Selasa Pagi</div>
              <div class="text-[11px] text-slate-500 mt-0.5">Terdampak blok A–C, siapkan tampungan air secukupnya.</div>
            </div>
            <div class="bg-white rounded-2xl p-3.5 shadow-sm border border-slate-100">
              <div class="flex items-center gap-2 text-[11px] font-extrabold text-emerald-600"><span class="w-5 h-5 rounded-md bg-emerald-100 grid place-items-center">
                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8z"/></svg></span>ASPIRASI SAYA</div>
              <div class="mt-1.5 text-[13px] font-bold leading-snug">Lampu jalan gang 3 mati</div>
              <div class="mt-2 h-1.5 bg-slate-100 rounded-full overflow-hidden"><div class="h-full w-2/3 bg-gradient-to-r from-emerald-400 to-teal-500 rounded-full"></div></div>
              <div class="text-[11px] text-emerald-600 font-bold mt-1.5">Sedang Ditindaklanjuti — tahap 5 dari 6</div>
            </div>
          </div>
        </div>
      </div>
      {{-- kartu melayang --}}
      <div class="melayang absolute -left-8 md:-left-16 top-16 bg-white rounded-2xl shadow-xl shadow-blue-950/20 px-4 py-3 flex items-center gap-3" style="animation-delay:-2s">
        <span class="w-9 h-9 rounded-xl bg-rose-100 text-rose-500 grid place-items-center">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"/><path d="M10.3 21a1.94 1.94 0 0 0 3.4 0"/></svg>
        </span>
        <div><div class="text-xs font-extrabold text-slate-800">Berita penting baru</div><div class="text-[11px] text-slate-500">Notifikasi terkirim ke semua warga</div></div>
      </div>
      <div class="melayang absolute -right-4 md:-right-12 bottom-14 bg-white rounded-2xl shadow-xl shadow-blue-950/20 px-4 py-3 flex items-center gap-3" style="animation-delay:-4.5s">
        <span class="w-9 h-9 rounded-xl bg-emerald-100 text-emerald-600 grid place-items-center">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
        </span>
        <div><div class="text-xs font-extrabold text-slate-800">Aspirasi selesai</div><div class="text-[11px] text-slate-500">Status terpantau warga real-time</div></div>
      </div>
    </div>
  </div>

  {{-- marquee --}}
  <div class="relative border-t border-white/15 bg-blue-950/25 py-3.5 overflow-hidden">
    <div class="marquee gap-0 text-[13px] font-bold tracking-[0.18em] text-blue-100/80 uppercase">
      @for($i = 0; $i < 2; $i++)
      <div class="flex shrink-0">
        @foreach(['Pengumuman Terpusat','Berita Duka','Keamanan Lingkungan','Info Darurat','Fasilitas Umum','Aspirasi Terlacak','Notifikasi Langsung','Satu Aplikasi Warga'] as $teks)
        <span class="flex items-center"><span class="px-6">{{ $teks }}</span><span class="w-1.5 h-1.5 rounded-full bg-sky-300/70"></span></span>
        @endforeach
      </div>
      @endfor
    </div>
  </div>
</section>

{{-- ================= STATISTIK SURVEI ================= --}}
<section class="max-w-6xl mx-auto px-6 -mt-2 pt-16 pb-4">
  <div class="reveal grid grid-cols-1 sm:grid-cols-3 gap-6 text-center">
    <div>
      <div class="text-4xl md:text-5xl font-extrabold text-blue-700"><span class="angka" data-target="88">0</span>%</div>
      <p class="mt-2 text-sm text-slate-600 max-w-[16rem] mx-auto">warga pernah melewatkan informasi penting dari RT</p>
    </div>
    <div>
      <div class="text-4xl md:text-5xl font-extrabold text-blue-700"><span class="angka" data-target="80">0</span>%</div>
      <p class="mt-2 text-sm text-slate-600 max-w-[16rem] mx-auto">warga pernah kesulitan menyampaikan aspirasi ke pengurus</p>
    </div>
    <div>
      <div class="text-4xl md:text-5xl font-extrabold text-blue-700"><span class="angka" data-target="96">0</span>%</div>
      <p class="mt-2 text-sm text-slate-600 max-w-[16rem] mx-auto">warga menilai aplikasi informasi RT yang terstruktur akan membantu</p>
    </div>
  </div>
  <p class="reveal text-center text-xs text-slate-400 mt-6">Berdasarkan survei kebutuhan terhadap 25 warga Jl. Pluto Utara, November 2026.</p>
</section>

{{-- ================= FITUR ================= --}}
<section id="fitur" class="max-w-6xl mx-auto px-6 py-16 md:py-20">
  <div class="reveal text-center max-w-2xl mx-auto">
    <span class="text-xs font-extrabold tracking-[0.2em] text-blue-700 bg-blue-50 px-4 py-1.5 rounded-full">FITUR UTAMA</span>
    <h2 class="text-3xl md:text-4xl font-extrabold mt-4 tracking-tight">Semua Kebutuhan Lingkungan,<br class="hidden md:block"> dalam Satu Aplikasi</h2>
    <p class="text-slate-600 mt-3">Dirancang dari masalah nyata di lingkungan RT: informasi tercecer, aspirasi tak terpantau, dan berita penting yang terlambat sampai.</p>
  </div>
  <div class="grid md:grid-cols-3 gap-6 mt-12">
    <div class="kartu-fitur reveal d1 bg-white border border-slate-200/80 rounded-3xl p-7">
      <div class="w-14 h-14 rounded-2xl bg-gradient-to-br from-blue-600 to-sky-500 text-white grid place-items-center shadow-lg shadow-blue-600/30">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><path d="m3 11 18-7-4 14-6-4-3 4v-5z"/><path d="M11.6 16.8a3 3 0 1 1-5.8-1.6"/></svg>
      </div>
      <h3 class="font-extrabold text-lg mt-5">Pengumuman Terpusat</h3>
      <p class="text-sm text-slate-600 mt-2 leading-relaxed">Kerja bakti, jadwal ronda, iuran, sampai agenda warga — semua pengumuman resmi RT tersimpan rapi dan tidak tertimbun percakapan grup.</p>
    </div>
    <div class="kartu-fitur reveal d2 bg-white border border-slate-200/80 rounded-3xl p-7">
      <div class="w-14 h-14 rounded-2xl bg-gradient-to-br from-amber-500 to-orange-500 text-white grid place-items-center shadow-lg shadow-amber-500/30">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9"/><path d="M10.3 21a1.94 1.94 0 0 0 3.4 0"/></svg>
      </div>
      <h3 class="font-extrabold text-lg mt-5">Berita Penting + Notifikasi</h3>
      <p class="text-sm text-slate-600 mt-2 leading-relaxed">Berita duka, keamanan, darurat, dan fasilitas diterbitkan pengurus dan diteruskan ke seluruh warga dengan notifikasi — tidak ada lagi kabar yang terlewat.</p>
    </div>
    <div class="kartu-fitur reveal d3 bg-white border border-slate-200/80 rounded-3xl p-7">
      <div class="w-14 h-14 rounded-2xl bg-gradient-to-br from-emerald-500 to-teal-500 text-white grid place-items-center shadow-lg shadow-emerald-500/30">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8z"/></svg>
      </div>
      <h3 class="font-extrabold text-lg mt-5">Aspirasi Terlacak</h3>
      <p class="text-sm text-slate-600 mt-2 leading-relaxed">Warga mengirim saran dan keluhan, lalu memantau statusnya tahap demi tahap sampai selesai. Isi aspirasi bersifat privat — hanya dapat dilihat Pak RT.</p>
    </div>
  </div>
</section>

{{-- ================= ALUR ASPIRASI ================= --}}
<section id="alur" class="bg-slate-50 border-y border-slate-100">
  <div class="max-w-6xl mx-auto px-6 py-16 md:py-20">
    <div class="reveal text-center max-w-2xl mx-auto">
      <span class="text-xs font-extrabold tracking-[0.2em] text-blue-700 bg-blue-100/70 px-4 py-1.5 rounded-full">ALUR ASPIRASI</span>
      <h2 class="text-3xl md:text-4xl font-extrabold mt-4 tracking-tight">Dari Terkirim sampai Selesai,<br class="hidden md:block"> Selalu Terpantau</h2>
      <p class="text-slate-600 mt-3">Setiap aspirasi melewati enam tahap yang jelas. Warga tahu persis aspirasinya sedang di mana — tanpa perlu bertanya berulang kali.</p>
    </div>
    <div class="relative mt-14" id="bungkus-alur">
      <div class="hidden md:block absolute top-6 left-[8%] right-[8%] h-1 bg-slate-200 rounded-full"></div>
      <div id="garis-alur" class="hidden md:block absolute top-6 left-[8%] h-1 w-0 bg-gradient-to-r from-blue-600 to-sky-400 rounded-full"></div>
      <div class="grid grid-cols-2 md:grid-cols-6 gap-8 md:gap-4">
        @foreach(['Menunggu','Divalidasi','Diterima','Dapat Ditangani RT','Sedang Ditindaklanjuti','Selesai'] as $i => $tahap)
        <div class="langkah reveal text-center" style="transition-delay:{{ $i * 0.1 }}s">
          <div class="bulat relative z-10 w-12 h-12 mx-auto rounded-full bg-white border-2 border-slate-300 grid place-items-center font-extrabold text-slate-500">{{ $i + 1 }}</div>
          <div class="mt-3 text-[13px] font-bold leading-snug px-1">{{ $tahap }}</div>
        </div>
        @endforeach
      </div>
    </div>
    <div class="reveal grid md:grid-cols-3 gap-6 mt-16">
      <div class="bg-white rounded-3xl border border-slate-200/80 p-6">
        <div class="font-extrabold">Warga</div>
        <p class="text-sm text-slate-600 mt-1.5 leading-relaxed">Memakai aplikasi mobile: membaca pengumuman & berita penting, mengirim aspirasi, dan memantau statusnya.</p>
      </div>
      <div class="bg-white rounded-3xl border border-slate-200/80 p-6">
        <div class="font-extrabold">Sekretaris RT</div>
        <p class="text-sm text-slate-600 mt-1.5 leading-relaxed">Membantu lewat dashboard web: menerbitkan pengumuman dan berita operasional. Tidak dapat melihat isi aspirasi warga.</p>
      </div>
      <div class="bg-white rounded-3xl border border-slate-200/80 p-6">
        <div class="font-extrabold">Pak RT</div>
        <p class="text-sm text-slate-600 mt-1.5 leading-relaxed">Admin utama di dashboard web: memverifikasi berita, membaca seluruh aspirasi, dan memperbarui status penanganannya.</p>
      </div>
    </div>
  </div>
</section>

{{-- ================= PENGUMUMAN ================= --}}
<section id="pengumuman" class="max-w-6xl mx-auto px-6 py-16 md:py-20">
  <div class="reveal flex flex-wrap items-end justify-between gap-4">
    <div>
      <span class="text-xs font-extrabold tracking-[0.2em] text-blue-700 bg-blue-50 px-4 py-1.5 rounded-full">DARI PENGURUS RT</span>
      <h2 class="text-3xl md:text-4xl font-extrabold mt-4 tracking-tight">Pengumuman Terbaru</h2>
    </div>
    <p class="text-sm text-slate-500 max-w-xs">Pengumuman selengkapnya beserta notifikasinya tersedia di aplikasi Info Warga.</p>
  </div>
  <div class="grid md:grid-cols-3 gap-6 mt-10">
    @forelse($pengumumanTerbaru as $p)
    <article class="kartu-berita reveal bg-white border border-slate-200/80 rounded-3xl p-6 flex flex-col">
      <div class="flex items-center gap-3">
        <div class="w-11 h-11 shrink-0 rounded-2xl bg-blue-700 text-white grid place-items-center leading-none">
          <div class="text-center"><div class="text-base font-extrabold">{{ $p->tanggal_terbit->format('d') }}</div><div class="text-[9px] font-bold tracking-wider">{{ strtoupper($p->tanggal_terbit->format('M')) }}</div></div>
        </div>
        <div class="text-xs text-slate-500 leading-snug">{{ $p->tanggal_terbit->format('d M Y') }}<br>oleh {{ $p->penerbit->nama }}</div>
      </div>
      <h3 class="font-extrabold mt-4 leading-snug">{{ $p->judul }}</h3>
      <p class="text-sm text-slate-600 mt-1.5 leading-relaxed">{{ \Illuminate\Support\Str::limit($p->isi, 120) }}</p>
    </article>
    @empty
    <p class="text-slate-500 text-sm">Belum ada pengumuman.</p>
    @endforelse
  </div>
</section>

{{-- ================= TENTANG / CTA ================= --}}
<section id="tentang" class="max-w-6xl mx-auto px-6 pb-20">
  <div class="reveal relative overflow-hidden rounded-[2rem] bg-gradient-to-br from-blue-800 via-blue-700 to-sky-600 text-white px-8 py-14 md:p-16 text-center">
    <div class="blob absolute -top-24 -right-24 w-72 h-72 rounded-full bg-sky-400/30 blur-3xl"></div>
    <div class="blob absolute -bottom-28 -left-20 w-72 h-72 rounded-full bg-cyan-300/20 blur-3xl" style="animation-delay:-7s"></div>
    <div class="relative">
      <h2 class="text-3xl md:text-4xl font-extrabold tracking-tight">Untuk Lingkungan yang Lebih Informatif</h2>
      <p class="text-blue-100 mt-4 max-w-2xl mx-auto leading-relaxed">Info Warga dikembangkan Kelompok 1 untuk mata kuliah Startup Digital, Universitas Kebangsaan Republik Indonesia — berdasarkan survei kebutuhan warga di lingkungan RT percontohan.</p>
      <a href="{{ route('unduh') }}" class="btn-kilau inline-flex items-center gap-2 mt-9 bg-white text-blue-800 px-8 py-3.5 rounded-2xl font-extrabold shadow-xl shadow-blue-950/25 hover:-translate-y-0.5 transition">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v12"/><path d="m7 11 5 5 5-5"/><path d="M4 21h16"/></svg>
        Unduh Aplikasi Sekarang
      </a>
      <p class="text-xs text-blue-200 mt-4">Gratis untuk warga — registrasi cukup dengan alamat RT/RW.</p>
    </div>
  </div>
</section>

<footer class="border-t border-slate-100 bg-slate-50/60">
  <div class="max-w-6xl mx-auto px-6 py-10 flex flex-col md:flex-row items-center justify-between gap-4">
    <div class="flex items-center gap-2.5">
      <span class="w-8 h-8 rounded-xl bg-gradient-to-br from-blue-700 to-sky-500 grid place-items-center text-white">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 10.5 12 3l9 7.5"/><path d="M5 9.5V21h14V9.5"/><path d="M9.5 21v-6h5v6"/></svg>
      </span>
      <div class="text-sm"><span class="font-extrabold text-slate-800">Info Warga</span> <span class="text-slate-500">— Inspirasi, Aspirasi, Harmoni.</span></div>
    </div>
    <div class="text-sm text-slate-500">Kelompok 1 — Startup Digital · Universitas Kebangsaan Republik Indonesia</div>
  </div>
</footer>

<button id="ke-atas" aria-label="Kembali ke atas" class="fixed bottom-6 right-6 z-50 w-11 h-11 rounded-full bg-blue-700 text-white shadow-xl shadow-blue-700/30 grid place-items-center opacity-0 pointer-events-none transition-all duration-500 hover:bg-blue-800">
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19V5"/><path d="m5 12 7-7 7 7"/></svg>
</button>

<script>
// navbar memadat saat scroll + tombol ke atas
const navbar = document.getElementById('navbar');
const keAtas = document.getElementById('ke-atas');
addEventListener('scroll', () => {
  navbar.classList.toggle('rapat', scrollY > 24);
  const tampil = scrollY > 600;
  keAtas.style.opacity = tampil ? '1' : '0';
  keAtas.style.pointerEvents = tampil ? 'auto' : 'none';
}, { passive: true });
keAtas.addEventListener('click', () => scrollTo({ top: 0, behavior: 'smooth' }));

// animasi muncul saat elemen masuk layar
const io = new IntersectionObserver(es => es.forEach(e => {
  if (e.isIntersecting) { e.target.classList.add('tampak'); io.unobserve(e.target); }
}), { threshold: 0.15 });
document.querySelectorAll('.reveal').forEach(el => io.observe(el));

// angka statistik berjalan
const ioAngka = new IntersectionObserver(es => es.forEach(e => {
  if (!e.isIntersecting) return;
  ioAngka.unobserve(e.target);
  const target = +e.target.dataset.target, t0 = performance.now(), dur = 1500;
  (function tik(t) {
    const p = Math.min((t - t0) / dur, 1);
    e.target.textContent = Math.round(target * (1 - Math.pow(1 - p, 3)));
    if (p < 1) requestAnimationFrame(tik);
  })(t0);
}), { threshold: 0.5 });
document.querySelectorAll('.angka').forEach(el => ioAngka.observe(el));

// garis alur aspirasi terisi + langkah menyala bertahap
const bungkusAlur = document.getElementById('bungkus-alur');
if (bungkusAlur) {
  const ioAlur = new IntersectionObserver(es => es.forEach(e => {
    if (!e.isIntersecting) return;
    ioAlur.unobserve(e.target);
    document.getElementById('garis-alur').style.width = '84%';
    bungkusAlur.querySelectorAll('.langkah').forEach((el, i) =>
      setTimeout(() => el.classList.add('aktif'), 200 + i * 220));
  }), { threshold: 0.35 });
  ioAlur.observe(bungkusAlur);
}

// efek miring halus pada mockup HP mengikuti mouse
const bungkusHp = document.getElementById('bungkus-hp'), hp = document.getElementById('hp');
if (bungkusHp && matchMedia('(hover:hover)').matches) {
  bungkusHp.addEventListener('mousemove', e => {
    const r = bungkusHp.getBoundingClientRect();
    const x = (e.clientX - r.left) / r.width - 0.5, y = (e.clientY - r.top) / r.height - 0.5;
    hp.style.transform = `rotateY(${x * 7}deg) rotateX(${-y * 7}deg)`;
  });
  bungkusHp.addEventListener('mouseleave', () => hp.style.transform = '');
}
</script>
</body>
</html>

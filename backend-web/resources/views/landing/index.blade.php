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

  /* ---------- teks navbar: terang di atas hero, gelap saat rapat ---------- */
  #navbar .merek{color:#fff;transition:color .4s}
  #navbar .merek-aksen{color:#7dd3fc;transition:color .4s}
  #navbar .tautan{color:rgba(255,255,255,.88);text-shadow:0 1px 10px rgba(30,58,138,.35)}
  #navbar .tautan:hover{color:#fff}
  #navbar.rapat .merek{color:#0f172a}
  #navbar.rapat .merek-aksen{color:#1d4ed8}
  #navbar.rapat .tautan{color:#475569;text-shadow:none}
  #navbar.rapat .tautan:hover{color:#1d4ed8}

  /* ---------- kartu tim ---------- */
  .kartu-tim{transition:transform .45s cubic-bezier(.22,.61,.36,1),box-shadow .45s}
  .kartu-tim:hover{transform:translateY(-8px);box-shadow:0 26px 50px -20px rgba(29,78,216,.30)}
  .sosmed{transition:all .3s}
  .sosmed:hover{transform:translateY(-3px)}

  #hp{transform-style:preserve-3d;transition:transform .5s cubic-bezier(.22,.61,.36,1)}
  @media (prefers-reduced-motion: reduce){
    *,*::before,*::after{animation-duration:.01ms !important;animation-iteration-count:1 !important;transition-duration:.01ms !important}
    .reveal,.naik{opacity:1;transform:none}
  }
</style>
</head>
<body class="bg-white text-slate-800 antialiased overflow-x-hidden">
@php($logo = 'data:image/webp;base64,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')

{{-- ================= NAVBAR ================= --}}
<header id="navbar" class="fixed top-0 inset-x-0 z-50">
  <div class="bungkus-nav max-w-6xl mx-auto flex items-center justify-between px-6 py-5">
    <a href="#" class="flex items-center gap-3">
      <img src="{{ $logo }}" alt="Logo Info Warga" class="w-11 h-11 rounded-2xl shadow-lg shadow-blue-950/25 ring-1 ring-white/40">
      <span class="merek text-xl font-extrabold tracking-tight">Info<span class="merek-aksen">Warga</span></span>
    </a>
    <nav class="hidden md:flex items-center gap-8 text-sm font-semibold">
      <a href="#fitur" class="tautan transition">Fitur</a>
      <a href="#alur" class="tautan transition">Alur Aspirasi</a>
      <a href="#pengumuman" class="tautan transition">Pengumuman</a>
      <a href="#tim" class="tautan transition">Tim</a>
      <a href="#tentang" class="tautan transition">Tentang</a>
    </nav>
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

{{-- ================= TIM PENGEMBANG ================= --}}
<section id="tim" class="max-w-6xl mx-auto px-6 pb-20">
  <div class="reveal text-center max-w-2xl mx-auto">
    <span class="text-xs font-extrabold tracking-[0.2em] text-blue-700 bg-blue-50 px-4 py-1.5 rounded-full">TIM PENGEMBANG</span>
    <h2 class="text-3xl md:text-4xl font-extrabold mt-4 tracking-tight">Kelompok 1 — Tim di Balik Info Warga</h2>
    <p class="text-slate-600 mt-3">Tiga mahasiswa Sistem Informasi Universitas Kebangsaan Republik Indonesia yang merancang, membangun, dan mengembangkan Info Warga pada mata kuliah Startup Digital.</p>
  </div>
  @php($tim = [
    ['nama' => 'Nayla Rabia Gustari', 'peran' => 'CEO dan CPO', 'npm' => '20241320034', 'inisial' => 'NRG', 'grad' => 'from-indigo-600 via-blue-600 to-sky-500', 'github' => '#', 'ig' => '#'],
    ['nama' => 'Muhammad Alvin Ramadhan', 'peran' => 'CTO', 'npm' => '20241320035', 'inisial' => 'MAR', 'grad' => 'from-blue-800 via-blue-600 to-sky-500', 'github' => '#', 'ig' => '#'],
    ['nama' => 'Adrian Ronald Daga', 'peran' => 'CFO', 'npm' => '20241320011', 'inisial' => 'ARD', 'grad' => 'from-sky-700 via-sky-600 to-cyan-500', 'github' => 'https://github.com/byedriand', 'ig' => '#'],
  ])
  <div class="grid md:grid-cols-3 gap-6 mt-12">
    @foreach($tim as $a)
    <div class="kartu-tim reveal bg-white border border-slate-200/80 rounded-[1.75rem] overflow-hidden text-center" style="transition-delay:{{ $loop->index * 0.12 }}s">
      <div class="relative h-48 bg-gradient-to-br {{ $a['grad'] }} grid place-items-center overflow-hidden">
        <div class="pola-grid absolute inset-0 opacity-60"></div>
        <div class="blob absolute -top-10 -right-10 w-36 h-36 rounded-full bg-white/15 blur-2xl"></div>
        {{-- slot foto anggota: ganti lingkaran inisial ini dengan <img> foto asli bila sudah tersedia --}}
        <div class="relative w-24 h-24 rounded-full bg-white/15 ring-4 ring-white/45 backdrop-blur grid place-items-center text-white text-[1.7rem] font-extrabold tracking-wide shadow-xl">{{ $a['inisial'] }}</div>
      </div>
      <div class="p-6">
        <h3 class="font-extrabold text-lg leading-tight">{{ $a['nama'] }}</h3>
        <span class="inline-block mt-2.5 bg-blue-700 text-white text-[11px] font-extrabold tracking-wider px-3.5 py-1.5 rounded-full shadow-md shadow-blue-700/25">{{ $a['peran'] }}</span>
        <div class="text-xs text-slate-400 font-semibold mt-3">NPM {{ $a['npm'] }}</div>
        <div class="flex justify-center gap-2.5 mt-5">
          <a href="{{ $a['github'] }}" @if($a['github'] !== '#') target="_blank" rel="noopener" @endif class="sosmed inline-flex items-center gap-1.5 bg-slate-900 text-white text-xs font-bold px-4 py-2.5 rounded-full hover:bg-blue-700">
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="m8 7-5 5 5 5"/><path d="m16 7 5 5-5 5"/></svg>
            GitHub
          </a>
          <a href="{{ $a['ig'] }}" @if($a['ig'] !== '#') target="_blank" rel="noopener" @endif class="sosmed inline-flex items-center gap-1.5 bg-gradient-to-r from-fuchsia-600 via-rose-500 to-amber-400 text-white text-xs font-bold px-4 py-2.5 rounded-full hover:opacity-90">
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.3" cy="6.7" r="0.8" fill="currentColor" stroke="none"/></svg>
            Instagram
          </a>
        </div>
      </div>
    </div>
    @endforeach
  </div>
</section>

<footer class="border-t border-slate-100 bg-slate-50/60">
  <div class="max-w-6xl mx-auto px-6 py-10 flex flex-col md:flex-row items-center justify-between gap-4">
    <div class="flex items-center gap-2.5">
      <img src="{{ $logo }}" alt="Logo Info Warga" class="w-9 h-9 rounded-xl shadow">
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
<script>
// Jalan pintas pengurus: halaman masuk SENGAJA tidak ditautkan di halaman publik
// (sesuai proposal), jadi pengurus memakai pintasan keyboard ini:
// tekan Ctrl+Shift+L, atau tekan huruf P tiga kali berurutan.
(function () {
  var tujuan = '{{ route('pengurus.login') }}';
  var ketikP = 0, terakhir = 0;
  document.addEventListener('keydown', function (e) {
    if (e.ctrlKey && e.shiftKey && (e.key === 'L' || e.key === 'l')) {
      window.location.href = tujuan;
      return;
    }
    var target = e.target;
    if (target && (target.tagName === 'INPUT' || target.tagName === 'TEXTAREA')) return;
    if (e.key === 'p' || e.key === 'P') {
      var kini = Date.now();
      ketikP = (kini - terakhir < 700) ? ketikP + 1 : 1;
      terakhir = kini;
      if (ketikP >= 3) window.location.href = tujuan;
    }
  });
})();
</script>
</body>
</html>

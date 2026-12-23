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
    <p class="text-sm leading-relaxed text-slate-500 max-w-sm md:text-right md:pb-1">Pengumuman selengkapnya beserta notifikasinya tersedia di aplikasi Info Warga.</p>
  </div>
  <div class="grid md:grid-cols-3 gap-6 mt-10">
    @forelse($pengumumanTerbaru as $p)
    <article class="kartu-berita reveal bg-white border border-slate-200/80 rounded-3xl overflow-hidden flex flex-col">
      @if($p->lampiran_gambar && $p->gambar_url)
      <img src="{{ $p->gambar_url }}" alt="{{ $p->judul }}" class="w-full h-44 object-cover" loading="lazy">
      @endif
      <div class="p-6 flex flex-col grow">
      <div class="flex items-center gap-3">
        <div class="w-11 h-11 shrink-0 rounded-2xl bg-blue-700 text-white grid place-items-center leading-none">
          <div class="text-center"><div class="text-base font-extrabold">{{ $p->tanggal_terbit->format('d') }}</div><div class="text-[9px] font-bold tracking-wider">{{ strtoupper($p->tanggal_terbit->format('M')) }}</div></div>
        </div>
        <div class="text-xs text-slate-500 leading-snug">{{ $p->tanggal_terbit->format('d M Y') }}<br>oleh {{ $p->penerbit->label_tampil ?? $p->penerbit->nama }}</div>
      </div>
      <h3 class="font-extrabold mt-4 leading-snug">{{ $p->judul }}</h3>
      <p class="text-sm text-slate-600 mt-1.5 leading-relaxed">{{ \Illuminate\Support\Str::limit($p->isi, 120) }}</p>
      </div>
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
      <p class="text-blue-100 mt-4 max-w-2xl mx-auto leading-relaxed">Info Warga dikembangkan Kelompok 1, Universitas Kebangsaan Republik Indonesia — berdasarkan survei kebutuhan warga di lingkungan RT percontohan.</p>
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
    <p class="text-slate-600 mt-3">Tiga mahasiswa Sistem Informasi Universitas Kebangsaan Republik Indonesia yang merancang, membangun, dan mengembangkan Info Warga.</p>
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
    <div class="text-sm text-slate-500">Kelompok 1 · Universitas Kebangsaan Republik Indonesia</div>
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
  var tujuan = @auth '{{ route('admin.dashboard') }}' @else '{{ route('pengurus.login') }}' @endauth;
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
